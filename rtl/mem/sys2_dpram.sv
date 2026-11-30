// SPDX-License-Identifier: GPL-2.0-or-later
// Tang Nano 20K version of sys2_dpram (Atari System 2 core by RetroShrimp, GPL-2.0-or-later;
// this rewrite is part of the NanoSys2 port, GPL-3.0-or-later as a whole).
//
// The MiSTer version keeps two or three COPIES of every RAM (CPU read copy, video read copy,
// optional prefetcher copy), because Quartus infers M10K as simple dual-port: one write port and
// one read port per copy. The GW2AR-18 has only 46 block RAMs, so here every RAM is ONE copy in a
// true dual-port block RAM:
//
//   port A (clk)       : CPU write + CPU read, same address   (as before)
//   port B (video_clk) : ONE video-side read port
//                        PORT_C = 0 -> serves b_addr/b_rdata  (alpha, MO, colour RAM)
//                        PORT_C = 1 -> serves c_addr/c_rdata  (playfield map, tile prefetcher)
//
// With PORT_C = 1 the b port is NOT implemented and b_rdata reads 0. That is only valid because
// the renderer ignores the playfield map words on its own port when the SDRAM tile path is in use
// (pf_attr_en = 1: colour group and priority come from the prefetcher's line buffer, see
// sys2_pf_linebuf rd_attr), which is the only configuration the Tang build uses.
//
// With a single copy the MiSTer core's "two read copies must agree on a read-during-write" hazard
// (see the original file) cannot arise: there is nothing to disagree with. A read-during-write
// collision now costs at most one stale word on the video side for one pixel or one tile fetch.
`timescale 1ns/1ps
module sys2_dpram #(
	parameter int AW = 11,          // address width; depth = 2**AW
	parameter bit PORT_C = 1'b0
) (
	input  logic           clk,
	input  logic           video_clk,
	input  logic [AW-1:0]  a_addr,
	input  logic [15:0]    a_wdata,
	input  logic [1:0]     a_we,    // per-byte write enable ({high, low})
	output logic [15:0]    a_rdata,
	input  logic [AW-1:0]  b_addr,
	output logic [15:0]    b_rdata,
	input  logic [AW-1:0]  c_addr,
	output logic [15:0]    c_rdata
);

localparam int DEPTH = 1 << AW;

// One 16-bit array with byte write enables. no_rw_check: what port B returns when port A writes
// the same word on the same clock is left open (old or new word). Without it Yosys duplicates
// the RAM to model read-during-write exactly, which is what the single copy is here to avoid.
// Neither the CPU nor the video side relies on read-during-write forwarding (the MiSTer core's
// CPU copy is no_rw_check too).
(* no_rw_check *) logic [15:0] mem [0:DEPTH-1];

always_ff @(posedge clk) begin
	if (a_we[0]) mem[a_addr][7:0]  <= a_wdata[7:0];
	if (a_we[1]) mem[a_addr][15:8] <= a_wdata[15:8];
	a_rdata <= mem[a_addr];
end

wire [AW-1:0] v_addr = PORT_C ? c_addr : b_addr;
logic [15:0]  v_q;
always_ff @(posedge video_clk) v_q <= mem[v_addr];

assign b_rdata = PORT_C ? 16'h0000 : v_q;
assign c_rdata = PORT_C ? v_q : 16'h0000;

endmodule
