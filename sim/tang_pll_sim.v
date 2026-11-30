`timescale 1ns/1ps
// Simulation-only replacement for src/tang_pll.v. As on the board, the 32.4 MHz system clock
// and the 25.2 MHz HDMI pixel clock are in the exact ratio 9:7 (both are multiples of 4.41 ns
// here, so the ratio stays exact and the HDMI alignment never drifts).
module tang_pll(
    input  clk27,
    output reg clk_sys = 0,
    output clk_sdram,
    output reg clk_tmds = 0,
    output reg clk_pixel = 0,
    output reg locked = 0
);
always #15.435 clk_sys   = ~clk_sys;     // 30.870 ns = 7 x 4.41 (32.39 MHz)
always #19.845 clk_pixel = ~clk_pixel;   // 39.690 ns = 9 x 4.41 (25.20 MHz)
assign clk_sdram = ~clk_sys;
initial #1000 locked = 1;
endmodule
