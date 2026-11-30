// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: the sound 6502's program ROM, read from SDRAM through a sys2_cpu_icache.
//
// Drop-in for the core's sys2_audio_rom_bram on the 6502 side (cpu_addr / cpu_data / data_ready,
// with data_ready gating the 6502's clock enable inside sys2_sound_bus). The ROM is not loaded
// here: the T-11 program region of the download stream is followed directly by the audio region
// (stream 0x090000-0x09ffff), so the loader writes both into one contiguous SDRAM region and this
// module reads the audio part of it through its own small cache.
//
// cpu_rom_sel comes from the sound bus (sel_rom): only ROM fetches need the cache. Every other
// 6502 access (RAM, I/O) is ready at once, as with the BRAM version, where the bus parks the ROM
// address at 0x4000 for non-ROM accesses.
//
// A 6502 cycle is about 18 system clocks, a cache hit takes 3-4 and a miss one SDRAM line fill
// (8 words); the 6502 simply waits for a miss, which only stretches that one cycle.
`timescale 1ns/1ps
module sys2_audio_rom_sdram #(
	parameter logic [19:0] STREAM_BASE = 20'h90000   // audio region in the maincpu SDRAM region
) (
	input  logic        clk,
	input  logic        cpu_hold,        // 6502 held in reset: forget the held byte
	input  logic        cpu_rom_sel,
	input  logic [15:0] cpu_addr,
	output logic [7:0]  cpu_data,
	output logic        data_ready,
	// to sys2_cpu_icache
	output logic        rom_req,
	output logic [19:0] rom_addr,
	input  logic [15:0] rom_rdata,
	input  logic        rom_ack
);

logic        have;          // held byte is valid for cur_addr
logic [15:0] cur_addr;
logic [7:0]  held;

always_ff @(posedge clk) begin
	if (cpu_hold) begin
		have    <= 1'b0;
		rom_req <= 1'b0;
	end else if (rom_req) begin
		if (rom_ack) begin
			rom_req <= 1'b0;
			held    <= cur_addr[0] ? rom_rdata[15:8] : rom_rdata[7:0];
			have    <= 1'b1;
		end
	end else if (cpu_rom_sel && (!have || cpu_addr != cur_addr)) begin
		cur_addr <= cpu_addr;
		have     <= 1'b0;
		rom_req  <= 1'b1;
	end
end

assign rom_addr   = STREAM_BASE | {4'd0, cur_addr};
assign cpu_data   = held;
assign data_ready = !cpu_rom_sel || (have && cpu_addr == cur_addr && !rom_req && !cpu_hold);

endmodule
