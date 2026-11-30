// ============================================================================
//  snes_pad2.v - two SNES pads with ONE scanner (NanoSys2).
//  UzeTang's snes_pad_scan (snes_pad.v, GPL-3.0-or-later, from NanoDeco) with
//  two data inputs: both pads share the latch/clock timing (both pads' latch
//  and clock pins are driven with the same signals), so one set of timers
//  serves both and only the shift registers and filters are per pad.
// ============================================================================

`default_nettype none

module snes_pad_scan2 #(
    parameter FREQ = 28_636_360
)(
    input  wire        clk,
    input  wire        rst,
    output reg         pad_latch,
    output reg         pad_clk,
    input  wire [1:0]  pad_data,       // low = pressed (pulled up)
    output reg  [15:0] buttons,        // pad 1, 1 = pressed
    output reg  [15:0] buttons2,       // pad 2
    output reg         connected,
    output reg         connected2
);
    // Slow, generous timing: each bit is sampled 60 us after the clock edge
    // that put it on the line (a SNES samples after 6 us). Some pads and
    // wiring only pull the data line high weakly, and with short settling
    // times a pressed (low) bit then leaks into the next one.
    localparam integer US     = FREQ / 1_000_000;
    localparam integer T_LAT  = 24 * US;        // latch pulse
    localparam integer T_SET  = 96 * US;        // latch fall -> first sample
    localparam integer T_HIGH = 60 * US;        // clock rise -> sample
    localparam integer T_LOW  = 12 * US;        // clock low time
    localparam integer PERIOD = FREQ / 250;     // poll every 4 ms

    localparam [2:0] S_IDLE = 3'd0, S_LATCH = 3'd1, S_SET = 3'd2,
                     S_LOW = 3'd3, S_HIGH = 3'd4;
    reg [2:0]  st;
    reg [19:0] tmr;
    reg [4:0]  nbit;      // samples taken
    reg [16:0] sh, sh2;
    reg [1:0]  dsync, dsync2;
    reg [16:0] prev, prev2;      // previous raw scan (glitch filter)
    reg [1:0]  ccnt, ccnt2;      // consecutive scans with the 17th bit low

    always @(posedge clk) begin dsync <= {dsync[0], pad_data[0]}; dsync2 <= {dsync2[0], pad_data[1]}; end

    // 17 samples: 16 button bits, then the bit after the 16th, which a
    // genuine pad drives low (connection detect, as the Uzebox kernel does)
    wire [16:0] sh_n  = {dsync[1], sh[16:1]};
    wire [16:0] sh2_n = {dsync2[1], sh2[16:1]};

    always @(posedge clk) begin
        if (rst) begin
            st <= S_IDLE; tmr <= 20'd0; nbit <= 5'd0;
            pad_latch <= 1'b0; pad_clk <= 1'b1;
            buttons <= 16'd0; connected <= 1'b0; sh <= 17'h1FFFF;
            prev <= 17'h1FFFF; ccnt <= 2'd0;
            buttons2 <= 16'd0; connected2 <= 1'b0; sh2 <= 17'h1FFFF;
            prev2 <= 17'h1FFFF; ccnt2 <= 2'd0;
        end else begin
            tmr <= tmr + 20'd1;
            case (st)
            S_IDLE: if (tmr >= PERIOD) begin
                tmr <= 20'd0; st <= S_LATCH; pad_latch <= 1'b1;
            end
            S_LATCH: if (tmr >= T_LAT) begin
                tmr <= 20'd0; st <= S_SET; pad_latch <= 1'b0; nbit <= 5'd0;
            end
            S_SET, S_HIGH: if (tmr >= ((st == S_SET) ? T_SET : T_HIGH)) begin
                // sample the bit on the line, then drop the clock
                sh <= sh_n;
                sh2 <= sh2_n;
                tmr <= 20'd0;
                nbit <= nbit + 5'd1;
                if (nbit == 5'd16) begin
                    st <= S_IDLE;
                    prev <= sh_n;
                    if (sh_n[15:0] == prev[15:0])
                        buttons <= ~sh_n[15:0] & 16'h0FFF;
                    if (sh_n[16]) begin
                        ccnt <= 2'd0; connected <= 1'b0;
                    end else if (ccnt != 2'd3)
                        ccnt <= ccnt + 2'd1;
                    else
                        connected <= 1'b1;
                    prev2 <= sh2_n;
                    if (sh2_n[15:0] == prev2[15:0])
                        buttons2 <= ~sh2_n[15:0] & 16'h0FFF;
                    if (sh2_n[16]) begin
                        ccnt2 <= 2'd0; connected2 <= 1'b0;
                    end else if (ccnt2 != 2'd3)
                        ccnt2 <= ccnt2 + 2'd1;
                    else
                        connected2 <= 1'b1;
                end else begin
                    st <= S_LOW; pad_clk <= 1'b0;
                end
            end
            S_LOW: if (tmr >= T_LOW) begin
                // rising edge: the pad shifts the next bit out
                tmr <= 20'd0; st <= S_HIGH; pad_clk <= 1'b1;
            end
            default: st <= S_IDLE;
            endcase
        end
    end
endmodule

`default_nettype wire
