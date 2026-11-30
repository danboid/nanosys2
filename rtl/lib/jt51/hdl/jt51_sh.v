/*  This file is part of JT51.

    JT51 is free software: you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation, either version 3 of the License, or
    (at your option) any later version.

    JT51 is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License
    along with JT51.  If not, see <http://www.gnu.org/licenses/>.
    
    Author: Jose Tejada Gomez. Twitter: @topapate
    Version: 1.0
    Date: 27-10-2016
    */

// The rst scheme makes this module synthesizable as LUT shift register. This
// saves 18% of logic cells at JT51 top level (3347 vs 2747)
// for the reset value to be applied, the reset must be enabled for as many
// clock cycles as stages are in the shift register
module jt51_sh #(parameter width=5, stages=32, rstval=1'b0 ) (
    input                           rst,
    input                           clk,
    input                           cen,
    input       [width-1:0]         din,
    output      [width-1:0]         drop
);

// NanoSys2 (Tang Nano 20K) change: long shift registers are built as RAM delay lines.
// On Gowin parts every flip-flop that is not driven by a LUT needs a pass-through LUT, so a
// width x stages shift register costs width x stages LUTs as well as the flip-flops; jt51 has
// about 3000 such bits. A ring buffer gives the same output: after each cen, drop is the din of
// `stages` cens ago. The original shift register is kept for short ones.
generate
if (stages >= 8 && width*stages >= 64) begin : ram_delay
    localparam AW = $clog2(stages);
    // the large ones (u_reg0op, u_reg1op, u_phsh, u_eg1sh) in block RAM, the rest in LUT RAM
    (* ram_style = (width*stages >= 256) ? "block" : "distributed" *)
    reg [width-1:0] mem [0:stages-1];
    reg [AW-1:0]    wp = 0;
    reg [width-1:0] q  = 0;
    wire [AW-1:0]   wp_n = (wp == stages-1) ? {AW{1'b0}} : wp + 1'd1;
    always @(posedge clk) if (cen) begin
        mem[wp] <= din;
        q       <= mem[wp_n];       // the oldest entry: written stages-1 cens ago
        wp      <= wp_n;
    end
    assign drop = rst ? {width{rstval[0]}} : q;
end else begin : shifter
    reg [stages-1:0] bits[width-1:0];
    genvar i;
    for (i=0; i < width; i=i+1) begin: bit_shifter
        always @(posedge clk) if(cen) begin
            bits[i] <= {bits[i][stages-2:0], din[i]};
        end
        assign drop[i] = rst ? rstval[0] : bits[i][stages-1];
    end
end
endgenerate

endmodule
