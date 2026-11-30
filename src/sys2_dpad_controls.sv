// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: D-pad versions of the MiSTer core's analog-to-LETA helpers, for a pad that only has
// eight directions. They keep the behaviour the core's modules have for a digital input and
// drop the arithmetic only an analog stick needs (the Tang has no LUTs to spare for it).

// sys2_analog_spin with a D-pad (through sys2_analog_axis, which gives RIGHT priority): the axis
// is centred or at full deflection, +127 right or -128 left, so the accumulator gains
// (|axis| - deadzone 12) = 115 or 116 a tick and a count comes out each time it passes 2^15
// (acc_bits 15, the core's default rate). Released, it restarts from zero.
module sys2_dpad_spin (
    input                  clk,
    input                  reset,
    input                  tick,        // leta_ce_phi2
    input                  pos,         // RIGHT held
    input                  neg,         // LEFT held
    output reg signed [8:0] delta,
    output reg             delta_valid
);
reg [15:0] acc;
wire       on       = pos | neg;
wire [16:0] acc_next = { 1'b0, acc } + (pos ? 17'd115 : 17'd116);
always @(posedge clk) begin
    delta_valid <= 1'b0;
    delta       <= 9'sd0;
    if( reset ) acc <= 16'd0;
    else if( tick ) begin
        if( !on ) acc <= 16'd0;
        else begin
            acc <= acc_next[15:0];
            if( acc_next[15] ) begin
                acc         <= { 1'b0, acc_next[14:0] };
                delta       <= pos ? 9'sd1 : -9'sd1;
                delta_valid <= 1'b1;
            end
        end
    end
end
endmodule

// sys2_stick_angle with a D-pad: the eight directions are mid-count targets (up 0, up-right
// 18, right 36, ..., up-left 126 of 144 counts a turn), so the CORDIC reduces to a table. As in
// the core's module, on each tick with the stick pointing, the shaft is moved by the shortest
// signed count distance from where it is (pos, from sys2_center_disc) to the target.
module sys2_dpad_angle (
    input                  clk,
    input                  reset,
    input                  tick,
    input                  enable,      // 720 only
    input                  up, down, left, right,
    input            [7:0] pos,         // shaft position, 0..143, 0 = top
    output reg signed [8:0] delta,
    output reg             delta_valid
);
wire       h  = left ^ right, v = up ^ down;
reg  [7:0] tgt;
always @(*) begin
    case( { v & up, v & down, h & left, h & right } )
        4'b1000: tgt = 8'd0;
        4'b1001: tgt = 8'd18;
        4'b0001: tgt = 8'd36;
        4'b0101: tgt = 8'd54;
        4'b0100: tgt = 8'd72;
        4'b0110: tgt = 8'd90;
        4'b0010: tgt = 8'd108;
        default: tgt = 8'd126;    // 4'b1010; centred is caught by `pointing`
    endcase
end
wire pointing = h | v;
reg signed [8:0] dcount;
always @(*) begin
    dcount = $signed({ 1'b0, tgt }) - $signed({ 1'b0, pos });
    if( dcount >  9'sd72 )  dcount = dcount - 9'sd144;
    if( dcount <= -9'sd72 ) dcount = dcount + 9'sd144;
end
always @(posedge clk) begin
    delta_valid <= 1'b0;
    delta       <= 9'sd0;
    if( !reset && tick && enable && pointing && dcount != 9'sd0 ) begin
        delta       <= dcount;
        delta_valid <= 1'b1;
    end
end
endmodule

// sys2_quad_gen without the mouse/spinner input: the requested counts (two quadrature phase
// steps each) go into one backlog, and each step slot (every 4th ce_step, as in the core's
// HOLD_TICKS = 4, one phase step per slot) moves the encoder phase one step toward it.
module sys2_quad_lean (
    input                    clk,
    input                    reset,
    input                    ce_step,
    input      signed [8:0]  delta,
    input                    delta_valid,
    output                   quad_x,
    output                   quad_y
);
reg signed [11:0] backlog;
reg        [1:0]  ph;
reg        [1:0]  hold;
wire signed [11:0] b_next = backlog + (delta_valid ? { {2{delta[8]}}, delta, 1'b0 } : 12'sd0);
wire step_ok = ce_step && hold == 2'd3;
// phase 0..3 -> (x, y) = 00, 10, 11, 01
assign quad_x = ph == 2'd1 || ph == 2'd2;
assign quad_y = ph[1];
always @(posedge clk) begin
    if( reset ) begin
        backlog <= 12'sd0;
        ph      <= 2'd0;
        hold    <= 2'd0;
    end else begin
        if( ce_step ) hold <= hold + 2'd1;
        backlog <= b_next;
        if( step_ok && b_next != 12'sd0 ) begin
            if( b_next[11] ) begin ph <= ph - 2'd1; backlog <= b_next + 12'sd1; end
            else             begin ph <= ph + 2'd1; backlog <= b_next - 12'sd1; end
        end
    end
end
endmodule
