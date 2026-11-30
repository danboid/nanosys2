// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: the core's analog audio chain (sys2_audio_mix, SP-275 sheets 9A/9B) with its five
// per-chip filter strips computed by ONE time-shared multiply-accumulate engine.
//
// sys2_audio_mix runs 15 one-pole filters in parallel (per chip: preamp pole -> interstage DC
// block -> 0x187a gain -> output pole; YM L/R, POKEY L/R, TMS), each with its own multiplier and
// 40-bit accumulator, all at the 1.79 MHz audio rate. There are at least 18 system clocks between
// two audio samples, so here one engine does the 15 updates one after the other, in an order in
// which every update reads only values from the previous sample, exactly as the parallel version
// does. The arithmetic is the same, bit for bit (sim/tb_mix.sv checks it against the original).
// Filter state lives in small LUT RAMs instead of 15 x 40 flip-flops.
//
// The final stage (sys2_rcmix: 12 kHz low-pass + DC block on the summed mix) is the core's own
// module. It is fed from a register holding the per-sample sum, so the output is the original
// output delayed by exactly one audio sample (0.56 us).
`timescale 1ns/1ps
module sys2_audio_mix_tang (
	input  logic        clk,
	input  logic        ce,
	input  logic        rst,
	input  logic signed [17:0] ym_l18,
	input  logic signed [17:0] ym_r18,
	input  logic signed [5:0]  pokey1_snd,
	input  logic signed [5:0]  pokey2_snd,
	input  logic signed [13:0] tms_snd,
	input  logic [8:0]  gain_ym,
	input  logic [8:0]  gain_pk,
	input  logic [8:0]  gain_tms,
	output logic signed [15:0] audio_l,
	output logic signed [15:0] audio_r
);

localparam int W = 18, CW = 18, ACW = W + CW + 4;   // as sys2_pole

// ---- inputs, as in sys2_audio_mix
localparam signed [27:0] TMS_PREAMP_Q8 = 28'sd1239;
localparam signed [27:0] TMS_FS_Q8     = 28'sd740;
localparam signed [27:0] TMS_GAIN_Q8   = (TMS_PREAMP_Q8 * TMS_FS_Q8) >>> 8;
wire signed [17:0] ym_in_l = ym_l18 >>> 1;
wire signed [17:0] ym_in_r = ym_r18 >>> 1;
wire signed [17:0] pk_in_l = (18'($signed(pokey1_snd)) + 18'sd32) <<< 9;
wire signed [17:0] pk_in_r = (18'($signed(pokey2_snd)) + 18'sd32) <<< 9;
wire signed [27:0] tms_pre = 18'($signed(tms_snd)) * TMS_GAIN_Q8;
wire signed [17:0] tms_in  = 18'(tms_pre >>> 8);

// gain ramps, as in sys2_audio_mix
logic [8:0] g_ym_q = 9'd256, g_pk_q = 9'd256, g_tms_q = 9'd256;
always_ff @(posedge clk) begin
	if (rst) begin
		g_ym_q <= gain_ym; g_pk_q <= gain_pk; g_tms_q <= gain_tms;
	end else if (ce) begin
		if      (g_ym_q  < gain_ym)  g_ym_q  <= g_ym_q  + 9'd1;
		else if (g_ym_q  > gain_ym)  g_ym_q  <= g_ym_q  - 9'd1;
		if      (g_pk_q  < gain_pk)  g_pk_q  <= g_pk_q  + 9'd1;
		else if (g_pk_q  > gain_pk)  g_pk_q  <= g_pk_q  - 9'd1;
		if      (g_tms_q < gain_tms) g_tms_q <= g_tms_q + 9'd1;
		else if (g_tms_q > gain_tms) g_tms_q <= g_tms_q - 9'd1;
	end
end

// ---- per-sample snapshot (what the parallel filters see at the ce edge)
// chips: 0 YM L, 1 YM R, 2 POKEY L, 3 POKEY R, 4 TMS
logic signed [17:0] in_s [0:4];
logic [8:0] g_s [0:4];
always_ff @(posedge clk) if (ce) begin
	in_s[0] <= ym_in_l; in_s[1] <= ym_in_r; in_s[2] <= pk_in_l; in_s[3] <= pk_in_r; in_s[4] <= tms_in;
	g_s[0] <= g_ym_q; g_s[1] <= g_ym_q; g_s[2] <= g_pk_q; g_s[3] <= g_pk_q; g_s[4] <= g_tms_q;
end

// ---- sequence: steps 0-4 DC block of chip c, 5-9 output pole, 10-14 preamp pole
// pole index = step; the state of pole p is at address p.
logic [3:0] step;
logic       busy;
wire  [2:0] chip  = (step < 4'd5) ? 3'(step) : (step < 4'd10) ? 3'(step - 4'd5) : 3'(step - 4'd10);
wire  [1:0] kind  = (step < 4'd5) ? 2'd0 : (step < 4'd10) ? 2'd1 : 2'd2;   // 0 dc, 1 out, 2 pre
wire  [3:0] pre_of_chip = 4'd10 + 4'(chip);

function automatic [CW:0] coef(input [1:0] k, input [2:0] c);
	case (k)
		2'd0:    coef = 19'd7;                                              // A_HP
		2'd1:    coef = (c == 3'd4) ? 19'd3673 : (c >= 3'd2) ? 19'd3098 : 19'd6574;  // A_OUT
		default: coef = (c == 3'd4) ? 19'd3673 : 19'd6574;                  // A_PRE
	endcase
endfunction

// state RAMs: full accumulator (own read), and a copy of the output field for the upstream read
logic [ACW-1:0] st_q [0:15];
logic [W-1:0]   st_y [0:15];
logic [3:0]     clr_a;
wire            we;
wire  [3:0]     wa = rst ? clr_a : step;
wire [ACW-1:0]  own   = st_q[step];
wire signed [W-1:0] yo = own[CW+W-1:CW];
wire signed [W-1:0] up = st_y[pre_of_chip];      // the chip's preamp output (for the DC step)

logic signed [W-1:0] atten [0:4];
wire signed [W-1:0] x = (kind == 2'd0) ? up : (kind == 2'd1) ? atten[chip] : in_s[chip];
wire signed [W:0]   err  = $signed({x[W-1], x}) - $signed({yo[W-1], yo});
wire signed [ACW-1:0] stp = $signed({1'b0, coef(kind, chip)}) * err;
wire [ACW-1:0]      nxt  = own + stp;

// DC step: interstage high-pass and gain (from the OLD preamp and DC values)
wire signed [W:0]   hp     = $signed({up[W-1], up}) - $signed({yo[W-1], yo});
wire signed [W+9:0] scaled = hp * $signed({1'b0, g_s[chip]});
// output step of the TMS strip: its share of the mix
wire signed [27:0]  tms_w  = yo * 28'sd177;
wire signed [W-1:0] tms_sum = W'(tms_w >>> 8);

assign we = rst | busy;
always_ff @(posedge clk) if (we) begin
	st_q[wa] <= rst ? '0 : nxt;
	st_y[wa] <= rst ? '0 : nxt[CW+W-1:CW];
end

logic signed [W-1:0] mix_l_acc, mix_r_acc, mix_l, mix_r;
always_ff @(posedge clk) begin
	if (rst) begin
		busy  <= 1'b0;
		step  <= 4'd0;
		clr_a <= clr_a + 4'd1;
		mix_l <= '0; mix_r <= '0;
		for (int c = 0; c < 5; c++) atten[c] <= '0;
	end else begin
		if (ce) begin
			busy <= 1'b1;
			step <= 4'd0;
			mix_l_acc <= '0;
			mix_r_acc <= '0;
		end else if (busy) begin
			if (kind == 2'd0) atten[chip] <= W'(scaled >>> 8);
			if (kind == 2'd1) begin
				case (chip)
					3'd0, 3'd2: mix_l_acc <= mix_l_acc + yo;
					3'd1, 3'd3: mix_r_acc <= mix_r_acc + yo;
					default: begin                     // TMS: into both, and the sum is complete
						mix_l <= mix_l_acc + tms_sum;
						mix_r <= mix_r_acc + tms_sum;
					end
				endcase
			end
			if (step == 4'd14) busy <= 1'b0;
			else               step <= step + 4'd1;
		end
	end
end

sys2_rcmix #(.W(18), .A_LP(19'd14245), .A_DC(19'd39)) u_rcmix (
	.clk(clk), .ce(ce), .rst(rst), .bypass(1'b0),
	.mix_l(mix_l), .mix_r(mix_r), .audio_l(audio_l), .audio_r(audio_r)
);

endmodule
