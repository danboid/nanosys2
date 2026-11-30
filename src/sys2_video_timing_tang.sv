// SPDX-License-Identifier: GPL-2.0-or-later
// NanoSys2: sys2_video_timing (Atari System 2 core by RetroShrimp) with an external pixel enable.
//
// The MiSTer core makes its 16 MHz pixel enable by toggling every other 32 MHz clock. On the Tang
// the pixel enable comes from a fractional divider chosen so that one 640x416 arcade frame lasts
// exactly one 800x525 HDMI frame (see nanosys2.sv). pix_en is never high on two clocks in a row
// (its rate is below 1/2), so every module downstream still sees at least one clock between
// pixels, as before.
//
// Timing relationship kept from the original: the counters change on the same edge at which
// ce_pix rises, so everything sampling `if (ce_pix)` sees the new h_count/v_count.
`timescale 1ns/1ps
module sys2_video_timing_tang
(
	input  logic       clk,
	input  logic       reset,
	input  logic       pix_en,      // fractional pixel enable (combinational is fine)
	output logic       ce_pix,
	output logic [9:0] h_count,
	output logic [8:0] v_count,
	output logic       hblank,
	output logic       hsync,
	output logic       vblank,
	output logic       vsync,
	output logic       scanline_irq,
	output logic       vblank_irq
);

localparam logic [9:0] H_ACTIVE   = 10'd512;
localparam logic [9:0] H_LAST     = 10'd639;
localparam logic [9:0] H_SYNC_BEG = 10'd544;
localparam logic [9:0] H_SYNC_END = 10'd608;
localparam logic [8:0] V_ACTIVE   = 9'd384;
localparam logic [8:0] V_LAST     = 9'd415;
localparam logic [8:0] V_SYNC_BEG = 9'd392;
localparam logic [8:0] V_SYNC_END = 9'd400;

logic [8:0] next_v;
always_comb begin
	hblank = h_count >= H_ACTIVE;
	hsync  = (h_count >= H_SYNC_BEG) && (h_count < H_SYNC_END);
	vblank = v_count >= V_ACTIVE;
	vsync  = (v_count >= V_SYNC_BEG) && (v_count < V_SYNC_END);
	next_v = (v_count == V_LAST) ? 9'd0 : v_count + 1'd1;
end

always_ff @(posedge clk) begin
	if (reset) begin
		ce_pix       <= 1'b0;
		h_count      <= H_LAST;
		v_count      <= 9'd415;
		scanline_irq <= 1'b0;
		vblank_irq   <= 1'b0;
	end else begin
		ce_pix       <= pix_en;
		scanline_irq <= 1'b0;
		vblank_irq   <= 1'b0;
		if (pix_en) begin
			if (h_count == H_LAST) begin
				h_count      <= 10'd0;
				v_count      <= next_v;
				scanline_irq <= (next_v[5:0] == 6'd0);
				vblank_irq   <= (next_v == V_ACTIVE);
			end else begin
				h_count <= h_count + 1'd1;
			end
		end
	end
end

endmodule
