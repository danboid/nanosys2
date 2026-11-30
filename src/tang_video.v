// NanoSys2 HDMI output for the Tang Nano 20K: Atari System 2 512x384 -> 640x480 at 60 Hz.
// Adapted from NanoDeco's tang_video.v (Dan MacDonald, GPL-3.0), which in turn uses UzeTang's
// hdmi_lite encoder.
//
// * Output: standard 640x480 at 60 Hz (800x525 total, 25.2 MHz, CEA-861 VIC 1).
// * The arcade raster is 640x416 total, 512x384 visible. The top level sets the arcade pixel
//   enable so that one arcade frame lasts exactly one HDMI frame (60.000 Hz instead of the
//   board's 60.096 Hz, 0.16% slower), so no frame buffer is needed.
// * Scaling 5:4 both ways: 512x384 fills 640x480 exactly, 4:3 as on the cabinet. Every fourth
//   source pixel is drawn twice across, every fourth source line twice down.
// * An 8-line buffer (RGB666, 4 block RAMs) holds the lines between the arcade writer and the
//   HDMI reader. The best phase (computed offline, see README) leaves just over one arcade line
//   of slack on both sides: the HDMI frame must be at (SYNC_X, SYNC_Y) when the arcade's VSYNC
//   (arcade line 392) begins. If it is not, the HDMI timing generator is reset once to that
//   point; from then on both run at exactly the same rate.
// * Text overlay for the menu (40x30 cells of 16x16 pixels, 8x8 font doubled).
// * Audio: 48 kHz stereo samples into HDMI data islands.

module tang_video(
    // system clock domain
    input             clk,
    input             ce_pix,
    input       [7:0] red, green, blue,
    input             de,
    input             vsync,
    input signed [15:0] snd_l, snd_r,

    // menu state (re-synchronised here)
    input             menu_on,
    input             loading,
    input       [4:0] avail,        // games found in flash, one bit per game id
    input       [2:0] sel,          // game id under the cursor
    input       [5:0] progress,     // 0..39 progress bar while loading

    // HDMI clocks
    input             clk_pixel,
    input             clk_tmds,
    input             hdmi_rst,

    output      [2:0] tmds_d_p, tmds_d_n,
    output            tmds_clk_p, tmds_clk_n
);

// ---------------------------------------------------------------------------
// Arcade side: write the visible lines into the line buffer
reg  [8:0] wr_x      = 0;
reg  [2:0] wr_line   = 0;   // arcade line number, mod 8
reg        de_l      = 0, vs_l = 0;
reg        frame_tog = 0;   // toggles at the start of each arcade VSYNC

always @(posedge clk) begin
    if( ce_pix ) begin
        de_l <= de;
        vs_l <= vsync;
        if( de ) wr_x <= wr_x + 9'd1;
        if( ~de & de_l ) begin
            wr_x    <= 9'd0;
            wr_line <= wr_line + 3'd1;
        end
        if( vsync & ~vs_l ) begin
            wr_line   <= 3'd0;
            frame_tog <= ~frame_tog;
        end
    end
end

reg  [17:0] linebuf[0:4095];    // 8 lines of 512 pixels, RGB666
reg  [17:0] lb_q;
reg  [11:0] lb_ra;

always @(posedge clk) if( ce_pix & de ) linebuf[{wr_line, wr_x}] <= { red[7:2], green[7:2], blue[7:2] };
always @(posedge clk_pixel) lb_q <= linebuf[lb_ra];

// ---------------------------------------------------------------------------
// HDMI side
wire [9:0] cx, cy;

reg [2:0] ftog_s = 0;
reg [1:0] menu_s, load_s;
reg [4:0] av_s0, av_s;
reg [2:0] sel_s0, sel_s;
reg [5:0] prog_s0, prog_s;
always @(posedge clk_pixel) begin
    ftog_s  <= { ftog_s[1:0], frame_tog };
    menu_s  <= { menu_s[0], menu_on };
    load_s  <= { load_s[0], loading };
    av_s0   <= avail;  av_s  <= av_s0;
    sel_s0  <= sel;    sel_s <= sel_s0;
    prog_s0 <= progress;
    prog_s  <= prog_s0;
end

// Where the HDMI frame must be when the arcade VSYNC starts: 37.4 output lines before the
// active picture (arcade VSYNC from the timing generator, before the renderer pipeline). The
// synchroniser adds about 3 pixels; the check allows +/- 8.
localparam [9:0] SYNC_X = 10'd621,
                 SYNC_Y = 10'd487;

reg align_rst = 0;
always @(posedge clk_pixel) begin
    align_rst <= 0;
    if( ftog_s[2] != ftog_s[1] ) begin
        if( cy != SYNC_Y || cx < SYNC_X - 10'd8 || cx > SYNC_X + 10'd8 )
            align_rst <= 1;
    end
end

// Pipeline: hdmi_lite registers rgb one clock after it decodes cx, so it expects the colour of
// pixel cx-1. Stage 0 works on pixel cx+1 and the result comes out two clocks later.
wire       wrap = cx == 10'd799;
wire [9:0] xa = wrap ? 10'd0 : cx + 10'd1;
wire [9:0] ya = wrap ? (cy == 10'd524 ? 10'd0 : cy + 10'd1) : cy;
wire       in_game = xa < 10'd640 && ya < 10'd480;

// 5:4 scaling. src = floor(4*xa/5), sl = floor(4*ya/5), kept incrementally: from one output
// pixel/line to the next the phase steps 0..4 and the source advances except into phase 1.
reg  [8:0] src = 0;
reg  [2:0] ph  = 0;
reg  [8:0] sl  = 0;
reg  [2:0] vph = 0;
wire [2:0] ph_n  = ph  == 3'd4 ? 3'd0 : ph  + 3'd1;
wire [2:0] vph_n = vph == 3'd4 ? 3'd0 : vph + 3'd1;
wire [9:0] next_row = cy == 10'd524 ? 10'd0 : cy + 10'd1;
always @(posedge clk_pixel) begin
    if( cx == 10'd798 ) begin       // next clock works on pixel 0 of row next_row
        src <= 9'd0;
        ph  <= 3'd0;
        if( next_row == 10'd0 ) begin
            sl  <= 9'd0;
            vph <= 3'd0;
        end else begin
            vph <= vph_n;
            if( vph_n != 3'd1 ) sl <= sl + 9'd1;
        end
    end else begin
        ph <= ph_n;
        if( ph_n != 3'd1 ) src <= src + 9'd1;
    end
end

// text
wire [5:0] tcol = xa[9:4];
wire [4:0] trow = ya[8:4];
reg  [7:0] txtrom[0:2047];
reg  [7:0] fontrom[0:1023];
reg  [7:0] txt_q;
reg        s1_arrow, s1_hide;
wire [7:0] chr = s1_arrow ? 8'h3e : s1_hide ? 8'h20 : txt_q;
reg        s1_game, s2_game, s1_bar, s2_bar, s1_hi, s2_hi, chr_hi;
reg  [2:0] s1_fx, s2_fx, s1_fy;
reg  [7:0] font_q;

initial $readmemh("menu_text.hex", txtrom);
initial $readmemh("font0.hex", fontrom);

// rows used by the menu (see tools/mktext.py):
//   rows 11-15: the games, by game id   row 19: "no game in flash"
//   row 20: loading message   row 22: progress bar
wire       grow    = trow >= 5'd11 && trow <= 5'd15;
wire [2:0] gidx    = trow[2:0] - 3'd3;          // 11..15 -> 0..4
wire       row_sel = grow && gidx == sel_s;
wire       hide    = (grow && !av_s[gidx]) || (trow == 5'd19 && |av_s);
wire       arrow   = tcol == 6'd9 && row_sel && av_s[gidx];
wire       loadrow = trow == 5'd20 || trow == 5'd22;
wire [10:0] taddr  = { (loadrow && !load_s[1]) ? 5'd0 : trow, tcol };

always @(posedge clk_pixel) begin
    // stage 1
    lb_ra   <= { sl[2:0], src };
    txt_q   <= txtrom[taddr];         // a plain registered read, so it maps to block RAM
    s1_arrow <= arrow;
    s1_hide  <= hide;
    s1_game <= in_game;
    s1_fx   <= xa[3:1];
    s1_fy   <= ya[3:1];
    s1_bar  <= load_s[1] && trow == 5'd22 && tcol < prog_s;
    s1_hi   <= row_sel && av_s[gidx];
    // stage 2
    s2_game <= s1_game;
    s2_fx   <= s1_fx;
    s2_bar  <= s1_bar;
    s2_hi   <= s1_hi;
    chr_hi  <= chr[7];
    font_q  <= fontrom[{ chr[6:0] - 7'h20, s1_fy }];   // font0.hex starts at ASCII 0x20
end

wire        txt_on = font_q[3'd7 - s2_fx] | s2_bar;
wire [17:0] game_rgb = s2_game ? lb_q : 18'd0;
reg  [23:0] rgb;

always @(*) begin
    if( menu_s[1] ) begin
        rgb = txt_on ? ((s2_hi | chr_hi) ? 24'hffd040 : 24'hffffff) : 24'h201810;
    end else begin
        rgb = { game_rgb[17:12], game_rgb[17:16], game_rgb[11:6], game_rgb[11:10],
                game_rgb[5:0], game_rgb[5:4] };
    end
end

// ---------------------------------------------------------------------------
// Audio over HDMI: 48 kHz clock in the pixel domain (25.2 MHz / 525, exact, so the ACR values
// N 6144 / CTS 25200 are exact too), sample handshake with the system clock domain
reg  [9:0] adiv = 0;
reg        clk_audio = 0;
always @(posedge clk_pixel) begin
    adiv <= adiv == 10'd524 ? 10'd0 : adiv + 10'd1;
    if( adiv == 10'd0   ) clk_audio <= 1'b1;
    if( adiv == 10'd262 ) clk_audio <= 1'b0;
end

reg        areq = 0, aack = 0;
reg  [2:0] areq_s = 0, aack_s = 0;
reg signed [15:0] hold_l, hold_r, px_l, px_r;
always @(posedge clk) begin
    areq_s <= { areq_s[1:0], areq };
    if( areq_s[2] != aack ) begin
        hold_l <= snd_l;
        hold_r <= snd_r;
        aack   <= areq_s[2];
    end
end
always @(posedge clk_pixel) begin
    aack_s <= { aack_s[1:0], aack };
    if( adiv == 10'd0 && aack_s[2] == areq ) areq <= ~areq;
    if( aack_s[2] == areq ) begin
        px_l <= hold_l;
        px_r <= hold_r;
    end
end

wire [2:0] tmds;
wire       tmds_clock;
wire [9:0] frame_width, frame_height, screen_width, screen_height;

hdmi_lite #(.START_X(SYNC_X), .START_Y(SYNC_Y)) u_hdmi(
    .clk_pixel_x5       ( clk_tmds      ),
    .clk_pixel          ( clk_pixel     ),
    .clk_audio          ( clk_audio     ),
    .reset              ( hdmi_rst | align_rst ),
    .rgb                ( rgb           ),
    .audio_sample_word0 ( px_l          ),
    .audio_sample_word1 ( px_r          ),
    .tmds               ( tmds          ),
    .tmds_clock         ( tmds_clock    ),
    .cx                 ( cx            ),
    .cy                 ( cy            ),
    .frame_width        ( frame_width   ),
    .frame_height       ( frame_height  ),
    .screen_width       ( screen_width  ),
    .screen_height      ( screen_height )
);

// The open-source flow (Apicula) treats pins 33-40 as true-LVDS pins and needs TLVDS_OBUF;
// Gowin EDA uses ELVDS_OBUF as NESTang does.
`ifdef TANG_TLVDS
TLVDS_OBUF u_tmds_buf[3:0](
`else
ELVDS_OBUF u_tmds_buf[3:0](
`endif
    .I  ( { tmds_clock, tmds }          ),
    .O  ( { tmds_clk_p, tmds_d_p }      ),
    .OB ( { tmds_clk_n, tmds_d_n }      )
);

endmodule
