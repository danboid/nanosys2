// NanoSys2 clock generation on the Tang Nano 20K (27 MHz crystal).
// Based on NanoDeco's tang_pll.v (Dan MacDonald, GPL-3.0).
//
// PLL A : 27 MHz * 6/5 = 32.4 MHz  system clock: the whole Atari System 2 core and the SDRAM
//         (PFD 5.4 MHz, VCO 518.4 MHz)
//         CLKOUTP 32.4 MHz at 180 degrees -> SDRAM clock pin. The core's controller launches
//         commands on the rising edge and samples read data on the falling edge, i.e. on the
//         SDRAM's own clock edge (the same scheme as on MiSTer and in NanoDeco).
// PLL B : 27 MHz * 14/3 = 126 MHz HDMI bit clock (OSER10 is DDR, 5 x 25.2 MHz)
//         CLKDIV /5 -> 25.2 MHz HDMI pixel clock (640x480 at 60 Hz)
//
// Both come from the same crystal, so 25.2 / 32.4 = 7/9 exactly, which is what lets the arcade
// frame be locked to the HDMI frame without a frame buffer (see nanosys2.sv, "pixel enable").

module tang_pll(
    input  clk27,
    output clk_sys,         // 32.4 MHz
    output clk_sdram,       // 32.4 MHz, 180 degrees
    output clk_tmds,        // 126 MHz
    output clk_pixel,       // 25.2 MHz
    output locked
);

wire lock_a, lock_b;
wire gnd = 1'b0;
assign locked = lock_a & lock_b;

rPLL #(
    .FCLKIN         ( "27"      ),
    .DYN_IDIV_SEL   ( "false"   ),
    .IDIV_SEL       ( 4         ),  // /5
    .DYN_FBDIV_SEL  ( "false"   ),
    .FBDIV_SEL      ( 5         ),  // *6
    .DYN_ODIV_SEL   ( "false"   ),
    .ODIV_SEL       ( 16        ),  // VCO = 518.4 MHz
    .PSDA_SEL       ( "1000"    ),  // not used: DYN_DA_EN
    .DYN_DA_EN      ( "true"    ),  // phase/duty from the PSDA/DUTYDA pins, as NanoDeco
    .DUTYDA_SEL     ( "1000"    ),
    .CLKOUT_FT_DIR  ( 1'b1      ),
    .CLKOUTP_FT_DIR ( 1'b1      ),
    .CLKOUT_DLY_STEP( 0         ),
    .CLKOUTP_DLY_STEP(0         ),
    .CLKFB_SEL      ( "internal"),
    .CLKOUT_BYPASS  ( "false"   ),
    .CLKOUTP_BYPASS ( "false"   ),
    .CLKOUTD_BYPASS ( "false"   ),
    .DYN_SDIV_SEL   ( 2         ),
    .CLKOUTD_SRC    ( "CLKOUT"  ),
    .CLKOUTD3_SRC   ( "CLKOUT"  ),
    .DEVICE         ( "GW2AR-18C")
) u_pll_sys (
    .CLKOUT  ( clk_sys      ),
    .LOCK    ( lock_a       ),
    .CLKOUTP ( clk_sdram    ),
    .CLKOUTD (              ),
    .CLKOUTD3(              ),
    .RESET   ( gnd          ),
    .RESET_P ( gnd          ),
    .CLKIN   ( clk27        ),
    .CLKFB   ( gnd          ),
    .FBDSEL  ( 6'd0         ),
    .IDSEL   ( 6'd0         ),
    .ODSEL   ( 6'd0         ),
    .PSDA    ( 4'd8         ),  // 8 x 22.5 = 180 degrees
    .DUTYDA  ( 4'd0         ),  // falling edge half a period later (8 + 8 = 16 = 0): 50% duty
    .FDLY    ( 4'd0         )
);

rPLL #(
    .FCLKIN         ( "27"      ),
    .DYN_IDIV_SEL   ( "false"   ),
    .IDIV_SEL       ( 2         ),  // /3
    .DYN_FBDIV_SEL  ( "false"   ),
    .FBDIV_SEL      ( 13        ),  // *14
    .DYN_ODIV_SEL   ( "false"   ),
    .ODIV_SEL       ( 8         ),  // VCO = 1008 MHz
    .PSDA_SEL       ( "0000"    ),
    .DYN_DA_EN      ( "false"   ),
    .DUTYDA_SEL     ( "1000"    ),
    .CLKOUT_FT_DIR  ( 1'b1      ),
    .CLKOUTP_FT_DIR ( 1'b1      ),
    .CLKOUT_DLY_STEP( 0         ),
    .CLKOUTP_DLY_STEP(0         ),
    .CLKFB_SEL      ( "internal"),
    .CLKOUT_BYPASS  ( "false"   ),
    .CLKOUTP_BYPASS ( "false"   ),
    .CLKOUTD_BYPASS ( "false"   ),
    .DYN_SDIV_SEL   ( 2         ),
    .CLKOUTD_SRC    ( "CLKOUT"  ),
    .CLKOUTD3_SRC   ( "CLKOUT"  ),
    .DEVICE         ( "GW2AR-18C")
) u_pll_hdmi (
    .CLKOUT  ( clk_tmds     ),
    .LOCK    ( lock_b       ),
    .CLKOUTP (              ),
    .CLKOUTD (              ),
    .CLKOUTD3(              ),
    .RESET   ( gnd          ),
    .RESET_P ( gnd          ),
    .CLKIN   ( clk27        ),
    .CLKFB   ( gnd          ),
    .FBDSEL  ( 6'd0         ),
    .IDSEL   ( 6'd0         ),
    .ODSEL   ( 6'd0         ),
    .PSDA    ( 4'd0         ),
    .DUTYDA  ( 4'd0         ),
    .FDLY    ( 4'd0         )
);

CLKDIV #(.DIV_MODE("5"), .GSREN("false")) u_div5(
    .CLKOUT ( clk_pixel ),
    .HCLKIN ( clk_tmds  ),
    .RESETN ( lock_b    ),
    .CALIB  ( 1'b0      )
);

endmodule
