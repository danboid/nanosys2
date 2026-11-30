// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: lets two sys2_cpu_icache instances share the SDRAM arbiter's client 0.
//
// On MiSTer the 6502's 48 KiB program sits in block RAM. The Tang's GW2AR-18 cannot spare the
// 24 block RAMs that would take, so the sound program is in SDRAM too, behind a second small
// sys2_cpu_icache, and both caches take turns on the arbiter's single-word-priority client 0.
//
// Protocol of a sys2_cpu_icache fill (and what sys2_sdram_arb expects of c0):
//   sd_req rises with sd_addr/sd_len stable, stays high while LINE_WORDS valid strobes arrive,
//   and drops on the clock after the last one. The arbiter pulses c0_done when the controller
//   retires the burst.
// One owner at a time: a fill is passed through unchanged, and the next owner is only chosen once
// the current one has dropped its request AND the arbiter has retired the burst, with at least one
// idle clock in between so the arbiter's stale-head check (hd_c0) sees c0_req low.
// Client A (the T-11) wins a tie: the main CPU stalls the whole game, the 6502 only its own sound.
`timescale 1ns/1ps
module sys2_c0_share #(
	parameter int AW = 24
) (
	input  logic          clk,
	input  logic          reset,
	// client A
	input  logic          a_req,
	input  logic [AW-1:0] a_addr,
	input  logic [8:0]    a_len,
	output logic          a_valid,
	// client B
	input  logic          b_req,
	input  logic [AW-1:0] b_addr,
	input  logic [8:0]    b_len,
	output logic          b_valid,
	// to sys2_sdram_arb client 0
	output logic          c0_req,
	output logic [AW-1:0] c0_addr,
	output logic [8:0]    c0_len,
	input  logic          c0_valid,
	input  logic          c0_done
);

typedef enum logic [1:0] { S_IDLE, S_A, S_B } st_t;
st_t st;
logic done_seen;

always_ff @(posedge clk) begin
	if (reset) begin
		st        <= S_IDLE;
		done_seen <= 1'b0;
	end else begin
		case (st)
			S_IDLE: begin
				done_seen <= 1'b0;
				if (a_req)      st <= S_A;
				else if (b_req) st <= S_B;
			end
			S_A, S_B: begin
				if (c0_done) done_seen <= 1'b1;
				// owner finished: request dropped and burst retired
				if (!(st == S_A ? a_req : b_req) && (done_seen || c0_done))
					st <= S_IDLE;
			end
			default: st <= S_IDLE;
		endcase
	end
end

wire sel_a = (st == S_A);
wire sel_b = (st == S_B);

assign c0_req  = (sel_a & a_req) | (sel_b & b_req);
assign c0_addr = sel_b ? b_addr : a_addr;
assign c0_len  = sel_b ? b_len  : a_len;
assign a_valid = sel_a & c0_valid;
assign b_valid = sel_b & c0_valid;

endmodule
