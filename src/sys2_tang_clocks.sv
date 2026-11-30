// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: chip clock enables for the Atari System 2 core on the Tang Nano 20K.
//
// Same job as the core's sys2_clocks (which is written for a 32 MHz clk_sys), retuned for the
// Tang's 32.4 MHz system clock (27 MHz * 6/5). Every enable is still an exact fractional divider
// (sys2_frac_cen) landing on the real crystal rate:
//
//   T-11 execution  10.000000 MHz = 32.4 * 25/81
//   ADC0809          0.625000 MHz = 32.4 * 25/1296
//   YM2151 cen       3.579545 MHz = 32.4 * 175/1584   (315/88 MHz, the NTSC colourburst)
//   6502 / POKEYs    1.789772 MHz = YM cen / 2
//
// The TMS5220 and LETA enables live inside sys2_sound_bus; their fractions come from the
// SYS2_TMS_* / SYS2_LETA_* macros (build/defines.txt).
`timescale 1ns/1ps
module sys2_tang_clocks (
	input  logic clk,
	input  logic reset,
	output logic cpu_clk_en,
	output logic adc_clk_en,
	output logic snd_cpu_en,
	output logic snd_ym_en,
	output logic snd_ym_cen_p1,
	output logic snd_pokey_en
);

sys2_frac_cen #(.NUM(25),  .DEN(81))   u_cpu_cen (.clk(clk), .reset(reset), .cen(cpu_clk_en));
sys2_frac_cen #(.NUM(25),  .DEN(1296)) u_adc_cen (.clk(clk), .reset(reset), .cen(adc_clk_en));

logic ym_cen;
sys2_frac_cen #(.NUM(175), .DEN(1584)) u_ym_cen  (.clk(clk), .reset(reset), .cen(ym_cen));

logic ym_half;
always_ff @(posedge clk) begin
	if (reset)       ym_half <= 1'b0;
	else if (ym_cen) ym_half <= ~ym_half;
end

assign snd_ym_en     = ym_cen;
assign snd_ym_cen_p1 = ym_cen & ~ym_half;
assign snd_cpu_en    = ym_cen & ~ym_half;
assign snd_pokey_en  = ym_cen & ~ym_half;

endmodule
