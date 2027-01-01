// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: Atari System 2 (Paperboy, 720 Degrees, APB, Super Sprint, Championship Sprint)
// for the Sipeed Tang Nano 20K
//
// A port of RetroShrimp's Arcade-AtariSystem2_MiSTer core, using the board layer of Dan
// MacDonald's NanoDeco (SNES pads, menu, SPI-flash ROM loader, HDMI + I2S audio).
//
// This file replaces the MiSTer `emu` glue (atarisys2.sv). The game logic below it is the
// MiSTer core's RTL; the changes for the Tang are listed in README.md. In short:
//   * The game id, slapstic type and flags come from the header of the image the menu loads
//     (on MiSTer, from the MRA's descriptor). The wheels and 720's stick use D-pad versions of
//     the core's analog helpers (src/sys2_dpad_controls.sv).
//   * Both CPU programs live in SDRAM: the T-11's through the core's own sys2_cpu_icache (the
//     720/APB path on MiSTer, here with Paperboy's and the Sprints' ROM-window mirrors folded in
//     front of it), the
//     6502's through a second, small cache (sys2_audio_rom_sdram). They share the arbiter's
//     client 0 (sys2_c0_share).
//   * Every video RAM is one true dual-port block RAM instead of two or three copies.
//   * 32.4 MHz system clock; the pixel enable is fractional so that the arcade frame lasts exactly
//     one 640x480/60 Hz HDMI frame, and a 8-line buffer replaces MiSTer's scaler.
//   * ROMs come from the SPI flash: the MRA's index-0 download stream, run-length coded.

module nanosys2(
    input         sys_clk,      // 27 MHz

    // HDMI
    output  [2:0] tmds_d_p, tmds_d_n,
    output        tmds_clk_p, tmds_clk_n,

    // SNES controllers, same pins as SNESTang/NESTang/NanoDeco
    output        joy1_strb, joy1_clk,
    input         joy1_data,
    output        joy2_strb, joy2_clk,
    input         joy2_data,

    // On-board SPI flash (ROM image after the bitstream)
    output        flash_spi_cs_n,
    output        flash_spi_clk,
    output        flash_spi_mosi,
    input         flash_spi_miso,
    output        flash_spi_wp_n,
    output        flash_spi_hold_n,

    output  [5:0] led,          // active low, see the end of this file

    // On-board MAX98357A I2S amplifier
    output        hp_bck,
    output        hp_ws,
    output        hp_din,
    output        pa_en,

    // UzeTang Board (from NanoDeco): RCA audio jacks and the USER button
    output        rca_l,        // 1-bit sigma-delta DAC, left RCA (pin 52)
    output        rca_r,        // same signal, right RCA (pin 53)
    input         btn_user,     // high when pressed (UzeTang Board, pin 72)
    input         btn_s1,       // the Tang's own S1 button (pin 88), high when pressed

    // Embedded SDRAM
    output        O_sdram_clk,
    output        O_sdram_cke,
    output        O_sdram_cs_n,
    output        O_sdram_cas_n,
    output        O_sdram_ras_n,
    output        O_sdram_wen_n,
    inout  [31:0] IO_sdram_dq,
    output [10:0] O_sdram_addr,
    output  [1:0] O_sdram_ba,
    output  [3:0] O_sdram_dqm
);

`include "rtl/rom/sys2_rom_layout.vh"

localparam [23:0] FLASH_BASE = 24'h100000;      // flash address of the first image header

// ---------------------------------------------------------------------------
// Clocks and resets
wire clk_sys, clk_sdram, clk_tmds, clk_pixel, locked;

tang_pll u_pll(
    .clk27      ( sys_clk   ),
    .clk_sys    ( clk_sys   ),
    .clk_sdram  ( clk_sdram ),
    .clk_tmds   ( clk_tmds  ),
    .clk_pixel  ( clk_pixel ),
    .locked     ( locked    )
);

assign O_sdram_clk = clk_sdram;

reg [7:0] por_cnt = 0;
reg       rst_sys = 1;
reg       locked_once = 0;
always @(posedge clk_sys) begin
    if( locked ) locked_once <= 1;
    if( !locked && !locked_once ) begin
        por_cnt <= 0;
        rst_sys <= 1;
    end else begin
        if( !(&por_cnt) ) por_cnt <= por_cnt + 8'd1;
        rst_sys <= ~&por_cnt;
    end
end

reg [2:0] hrst_s;
always @(posedge clk_pixel) hrst_s <= { hrst_s[1:0], ~locked_once };

// ---------------------------------------------------------------------------
// Pixel enable. The board's pixel clock is 16 MHz: 640x416 = 266240 pixels a frame, 60.096 Hz.
// One HDMI frame (800x525 at 25.2 MHz) is 16.667 ms = 540000 clocks of 32.4 MHz (25.2/32.4 is
// exactly 7/9), so a pixel enable of 266240/540000 = 1664/3375 of the system clock (15.974 MHz)
// makes the arcade frame exactly as long as the HDMI frame. The game runs 0.16% slower than the
// board (it follows the frames); the CPUs and sound chips keep their exact clocks.
wire pix_en;
sys2_frac_cen #(.NUM(1664), .DEN(3375)) u_pix_cen (.clk(clk_sys), .reset(rst_sys), .cen(pix_en));

// ---------------------------------------------------------------------------
// SNES controllers (UzeTang's snes_pad_scan). Buttons, 1 = pressed:
// [11:0] = R L X A RT LT DN UP START SELECT Y B
wire [15:0] pad1_raw, pad2_raw;
wire        pad1_conn, pad2_conn;
wire        pad_latch, pad_clk;

// One scanner for both pads (same timing on both latch/clock pairs)
snes_pad_scan2 #(.FREQ(32_400_000)) u_pads(
    .clk(clk_sys), .rst(rst_sys), .pad_latch(pad_latch), .pad_clk(pad_clk),
    .pad_data({ joy2_data, joy1_data }), .buttons(pad1_raw), .buttons2(pad2_raw),
    .connected(pad1_conn), .connected2(pad2_conn)
);
assign joy1_strb = pad_latch, joy2_strb = pad_latch;
assign joy1_clk  = pad_clk,   joy2_clk  = pad_clk;

wire [11:0] pad1 = pad1_raw[11:0], pad2 = pad2_raw[11:0];
// Paperboy is a one-control-set cabinet (two players alternate), so both pads drive it.
wire [11:0] pads = pad1 | pad2;

// ---------------------------------------------------------------------------
// Menu / loader state machine (as NanoDeco's, with a game list).
// At power-up the loader walks the chain of images in flash (tools/mkflash.py) from FLASH_BASE,
// reading only each header, and notes where each game id's image starts. UP/DOWN pick a game,
// A or START loads it.
localparam [2:0] ST_MENU = 3'd0, ST_LOAD = 3'd1, ST_WAIT = 3'd2, ST_RUN = 3'd3, ST_PROBE = 3'd4;
reg  [2:0] st;
reg  [4:0] avail;              // one bit per game id
reg [11:0] gbase [0:4];        // flash address [23:12] of each game's image
reg  [2:0] sel;                // game id under the cursor
reg  [2:0] nprobe;
reg [23:0] probe_base;
reg        probing;
reg [11:0] pad_l;
reg  [8:0] hold_cnt;
// USER button on the UzeTang Board, or S1 on the Tang itself: back to the menu (as NanoDeco).
// Synchronised, and accepted once it reads pressed at 5 pad scans in a row (16-20 ms).
reg  [2:0] btn_s = 3'd0;
reg  [2:0] btn_cnt = 3'd0;
reg        btn_menu = 1'b0, btn_strb_l = 1'b0;
always @(posedge clk_sys) begin
    btn_s      <= { btn_s[1:0], btn_user | btn_s1 };
    btn_strb_l <= joy1_strb;
    btn_menu   <= 1'b0;
    if( !btn_s[2] ) btn_cnt <= 3'd0;
    else if( joy1_strb & ~btn_strb_l && btn_cnt != 3'd5 ) begin
        btn_cnt <= btn_cnt + 3'd1;
        if( btn_cnt == 3'd4 ) btn_menu <= 1'b1;
    end
end
reg [11:0] wait_cnt;
reg        strb_l;
reg        ld_start;
reg        rom_loaded;
wire       ld_busy, ld_done, ld_error, ioctl_rom;
wire [15:0] ld_dipsw;
wire  [7:0] ld_vol, ld_game, ld_flags, ld_slap;
wire [23:0] ld_next;
reg   [7:0] dip_coin, dip_game;
reg   [7:0] game_id, game_flags, slapstic_type;
wire [11:0] press = pads & ~pad_l;
wire        ldwr_wr_busy;
wire [23:0] ld_base = (st == ST_PROBE) ? probe_base : { gbase[sel], 12'h000 };

// next / previous available game from the cursor (cyclic)
function automatic [2:0] step_sel(input [2:0] s, input [4:0] av, input up);
    reg [2:0] c; integer i; reg found;
    begin
        c = s; found = 0; step_sel = s;
        for( i = 0; i < 5; i = i + 1 ) begin
            if( up ) c = (c == 3'd0) ? 3'd4 : c - 3'd1;
            else     c = (c == 3'd4) ? 3'd0 : c + 3'd1;
            if( !found && av[c] ) begin step_sel = c; found = 1; end
        end
    end
endfunction

always @(posedge clk_sys) begin
    if( rst_sys ) begin
        st         <= ST_PROBE;
        avail      <= 0;
        sel        <= 0;
        nprobe     <= 0;
        probe_base <= FLASH_BASE;
        probing    <= 0;
        pad_l      <= 0;
        hold_cnt   <= 0;
        ld_start   <= 0;
        rom_loaded <= 0;
        dip_coin   <= 8'h00;
        dip_game   <= 8'h00;
        game_id    <= SYS2_GAME_PAPERBOY;
        game_flags <= 8'h01;
        slapstic_type <= SYS2_SLAPSTIC_PAPERBOY;
    end else begin
        pad_l    <= pads;
        ld_start <= 0;
        case( st )
            ST_PROBE: begin
                if( !probing ) begin
                    probing  <= 1;
                    ld_start <= 1;
                end else if( ld_done ) begin
                    probing <= 0;
                    if( ld_error || ld_game > SYS2_GAME_MAX || nprobe == 3'd7 ) begin
                        st  <= ST_MENU;
                        sel <= step_sel(3'd4, avail, 1'b0);      // first game found
                    end else begin
                        avail[ld_game[2:0]] <= 1'b1;
                        gbase[ld_game[2:0]] <= probe_base[23:12];
                        probe_base <= ld_next;
                        nprobe     <= nprobe + 3'd1;
                    end
                end
            end
            ST_MENU: begin
                if( press[4] ) sel <= step_sel(sel, avail, 1'b1);   // UP
                if( press[5] ) sel <= step_sel(sel, avail, 1'b0);   // DOWN
                if( (press[8] | press[3]) && avail[sel] ) begin     // A or START
                    ld_start   <= 1;
                    rom_loaded <= 0;
                    st         <= ST_LOAD;
                end
            end
            ST_LOAD: if( ld_done ) begin
                if( ld_error ) st <= ST_MENU;
                else begin
                    dip_coin      <= ld_dipsw[7:0];
                    dip_game      <= ld_dipsw[15:8];
                    game_id       <= ld_game;
                    game_flags    <= ld_flags;
                    slapstic_type <= ld_slap;
                    wait_cnt      <= 0;
                    st            <= ST_WAIT;
                end
            end
            ST_WAIT: begin  // let the last SDRAM writes finish
                if( ldwr_wr_busy ) wait_cnt <= 0;
                else wait_cnt <= wait_cnt + 12'd1;
                if( &wait_cnt ) begin
                    rom_loaded <= 1;
                    st         <= ST_RUN;
                end
            end
            ST_RUN: begin
                // SELECT+START held for 2 s on either pad returns to the menu
                // (pad scans come every 4 ms: 500 = 2 s)
                strb_l <= joy1_strb;
                if( !(pads[2] & pads[3]) ) hold_cnt <= 0;
                else if( joy1_strb & ~strb_l ) hold_cnt <= hold_cnt + 9'd1;
                if( hold_cnt == 9'd500 || btn_menu ) begin
                    hold_cnt <= 0;
                    st       <= ST_MENU;
                end
            end
            default: st <= ST_MENU;
        endcase
    end
end

// The game is held in reset outside ST_RUN. The SDRAM controller and the loader writer only see
// rst_sys: they must stay up through the download (see the note at sdram_init_reset in the
// MiSTer core's atarisys2.sv).
wire reset = rst_sys | (st != ST_RUN);

// ---------------------------------------------------------------------------
// SPI flash loader -> ioctl-style download stream
wire [26:0] ioctl_addr;
wire  [7:0] ioctl_dout;
wire        ioctl_wr;
wire        ioctl_download = ioctl_rom;

assign flash_spi_wp_n   = 1;
assign flash_spi_hold_n = 1;

flash_loader u_loader(
    .rst        ( rst_sys       ),
    .clk        ( clk_sys       ),
    .start      ( ld_start      ),
    .base       ( ld_base       ),
    .probe      ( st == ST_PROBE ),
    .busy       ( ld_busy       ),
    .done       ( ld_done       ),
    .error      ( ld_error      ),
    .dipsw      ( ld_dipsw      ),
    .snd_vol    ( ld_vol        ),
    .game_id    ( ld_game       ),
    .game_flags ( ld_flags      ),
    .slapstic   ( ld_slap       ),
    .next_base  ( ld_next       ),
    .ioctl_addr ( ioctl_addr    ),
    .ioctl_dout ( ioctl_dout    ),
    .ioctl_wr   ( ioctl_wr      ),
    .ioctl_rom  ( ioctl_rom     ),
    .flash_cs_n ( flash_spi_cs_n),
    .flash_clk  ( flash_spi_clk ),
    .flash_mosi ( flash_spi_mosi),
    .flash_miso ( flash_spi_miso)
);

// Per-game configuration (on MiSTer: the MRA's index-1 descriptor; here from the image header)
wire       tms_present = game_flags[SYS2_FLAG_TMS_PRESENT];
wire       is_pb   = (game_id == SYS2_GAME_PAPERBOY);
wire       is_720  = (game_id == SYS2_GAME_720);
wire       is_apb  = (game_id == SYS2_GAME_APB);
wire       is_spr  = (game_id == SYS2_GAME_SSPRINT) || (game_id == SYS2_GAME_CSPRINT);

// ---------------------------------------------------------------------------
// Download stream -> SDRAM.
// Program region: stream 0x000000-0x09ffff, i.e. the T-11 program (0x00000-0x8ffff) AND the
// 6502 program right after it (0x90000-0x9ffff), as one region. Then tiles and sprites, as on
// MiSTer. The flash supplies a byte every 32 clocks and a word write takes about 12, so the
// writer is driven directly, without the MiSTer core's pacing FIFO.
wire        prg_region = ioctl_download && (ioctl_addr < SYS2_BASE_TILES);
wire        tlw_region = ioctl_download && (ioctl_addr >= SYS2_BASE_TILES) &&
                         (ioctl_addr < SYS2_BASE_TILES + 27'h08_0000);
wire        spw_region = ioctl_download && (ioctl_addr >= SYS2_BASE_SPRITE) &&
                         (ioctl_addr < SYS2_BASE_SPRITE + SYS2_SPRITE_SDRAM_BYTES);
wire        ldw_we     = (prg_region || tlw_region || spw_region) && ioctl_wr;
wire [26:0] ldw_off    = prg_region ? ioctl_addr
                       : tlw_region ? (ioctl_addr - SYS2_BASE_TILES)
                                    : (ioctl_addr - SYS2_BASE_SPRITE);
wire  [7:0] ldw_data   = spw_region ? ~ioctl_dout : ioctl_dout;   // sprites are stored inverted
wire  [2:0] ldw_region = prg_region ? 3'd1 : tlw_region ? 3'd3 : 3'd4;

wire [23:0] ldwr_addr;
wire [15:0] ldwr_wdata;
wire        ldwr_we, ldwr_req;
wire        sdram_ready;

sys2_sdram_loader_writer #(.SDRAM_AW(24), .BASE_MAINCPU(SYS2_MAINCPU_SDRAM_WORD_BASE),
                           .BASE_SPRITE(SYS2_SPRITE_SDRAM_WORD_BASE_LIVE),
                           .BASE_TILES(SYS2_TILES_SDRAM_WORD_BASE)) loader_writer
(
    .clk        (clk_sys),
    .reset      (rst_sys),
    .ld_we      (ldw_we),
    .ld_region  (ldw_region),
    .ld_addr    (ldw_off[19:0]),
    .ld_data    (ldw_data),
    .wr_busy    (ldwr_wr_busy),
    .sdram_addr (ldwr_addr),
    .sdram_wdata(ldwr_wdata),
    .sdram_we   (ldwr_we),
    .sdram_req  (ldwr_req),
    .sdram_ready(sdram_ready)
);

// Character ROM and factory EEPROM: on-chip, loaded straight from the stream
wire [26:0] chars_off   = ioctl_addr - SYS2_BASE_CHARS;
wire sl_wr_chars  = ioctl_download && ioctl_wr && (ioctl_addr >= SYS2_BASE_CHARS) &&
                    (ioctl_addr < SYS2_BASE_CHARS + 27'h4000);     // 16 KiB (Paperboy uses 8)
wire sl_wr_eeprom = ioctl_download && ioctl_wr && (ioctl_addr >= SYS2_BASE_EEPROM) &&
                    (ioctl_addr < SYS2_END_STREAM);

// ---------------------------------------------------------------------------
// Video timing, game clock enables
wire       ce_pix, hblank, hsync, vblank, vsync, scanline_irq, vblank_irq;
wire [9:0] h_count;
wire [8:0] v_count;

// Free-running from power-up (not reset with the game), so the HDMI alignment is made once.
sys2_video_timing_tang video_timing (
    .clk(clk_sys), .reset(rst_sys), .pix_en(pix_en), .ce_pix(ce_pix),
    .h_count(h_count), .v_count(v_count), .hblank(hblank), .hsync(hsync),
    .vblank(vblank), .vsync(vsync), .scanline_irq(scanline_irq), .vblank_irq(vblank_irq)
);

wire cpu_clk_en, adc_clk_en, snd_cpu_en, snd_ym_en, snd_ym_cen_p1, snd_pokey_en;
sys2_tang_clocks clocks (
    .clk(clk_sys), .reset(reset),
    .cpu_clk_en(cpu_clk_en), .adc_clk_en(adc_clk_en), .snd_cpu_en(snd_cpu_en),
    .snd_ym_en(snd_ym_en), .snd_ym_cen_p1(snd_ym_cen_p1), .snd_pokey_en(snd_pokey_en)
);

// ---------------------------------------------------------------------------
// SDRAM controller: the core's sys2_sdram on the low 16 bits of the embedded 2M x 32 SDRAM
// (4 banks x 2048 rows x 256 columns). Word address = { bank[1:0], row[10:0], col[7:0] },
// 2M words; the System 2 image uses the first 0x150000.
wire [23:0] sdram_addr;
wire [15:0] sdram_wdata, sdram_rdata;
wire        sdram_we, sdram_req, sdram_valid;
wire [23:0] pf_brst_addr;
wire  [8:0] pf_brst_len;
wire        pf_brst_req, pf_brst_abort, pf_brst_done, pf_brst_accept, pf_brst_start, pf_brst_valid;
wire [12:0] sd_a;
wire        sd_dqml, sd_dqmh;

wire        ldwr_sel = ~rom_loaded | ldwr_wr_busy;
assign sdram_addr  = ldwr_addr;
assign sdram_wdata = ldwr_wdata;
assign sdram_we    = ldwr_sel & ldwr_we;
assign sdram_req   = ldwr_sel & ldwr_req;

sys2_sdram #(.CLK_MHZ(33), .ROW_BITS(11), .COL_BITS(8)) sdram_ctrl (
    .clk        (clk_sys),
    .reset      (rst_sys),
    .addr       (sdram_addr[20:0]),
    .wdata      (sdram_wdata),
    .we         (sdram_we),
    .req        (sdram_req),
    .rdata      (sdram_rdata),
    .valid      (sdram_valid),
    .ready      (sdram_ready),
    .brst_req   (pf_brst_req),
    .brst_addr  (pf_brst_addr[20:0]),
    .brst_len   (pf_brst_len),
    .brst_abort (pf_brst_abort),
    .brst_busy  (),
    .brst_valid (pf_brst_valid),
    .brst_done  (pf_brst_done),
    .brst_accept(pf_brst_accept),
    .brst_start (pf_brst_start),
    .SDRAM_DQ   (IO_sdram_dq[15:0]),
    .SDRAM_A    (sd_a),
    .SDRAM_BA   (O_sdram_ba),
    .SDRAM_DQML (sd_dqml),
    .SDRAM_DQMH (sd_dqmh),
    .SDRAM_CLK  (),
    .SDRAM_CKE  (O_sdram_cke),
    .SDRAM_nCS  (O_sdram_cs_n),
    .SDRAM_nRAS (O_sdram_ras_n),
    .SDRAM_nCAS (O_sdram_cas_n),
    .SDRAM_nWE  (O_sdram_wen_n)
);
assign O_sdram_addr = sd_a[10:0];
assign O_sdram_dqm  = { 2'b11, sd_dqmh, sd_dqml };
assign IO_sdram_dq[31:16] = 16'hzzzz;

// ---------------------------------------------------------------------------
// T-11 program: SDRAM through the core's instruction cache.
// Paperboy's and the Sprints' MAME regions mirror banked ROMs into several 0x8000 windows, but
// the download stream stores each once and fills the mirror windows with 0xff. The MiSTer core
// folds the mirrors in its block-RAM ROM (sys2_maincpu_rom canon_hi); here the same fold is
// applied in front of the cache. 720 and APB populate their windows directly (on MiSTer they
// read SDRAM through this cache unfolded too).
function automatic [4:0] canon_hi(input [4:0] hi, input pb, input spr);
    begin
        canon_hi = hi;
        if( pb )
            case (hi)
                5'd3,  5'd4,  5'd5:  canon_hi = 5'd2;
                5'd7,  5'd8,  5'd9:  canon_hi = 5'd6;
                5'd11, 5'd12, 5'd13: canon_hi = 5'd10;
                5'd15, 5'd16, 5'd17: canon_hi = 5'd14;
                default:;
            endcase
        else if( spr )
            case (hi)
                5'd4:  canon_hi = 5'd2;
                5'd5:  canon_hi = 5'd3;
                5'd12: canon_hi = 5'd10;
                5'd13: canon_hi = 5'd11;
                5'd16: canon_hi = 5'd14;
                5'd17: canon_hi = 5'd15;
                default:;
            endcase
    end
endfunction

wire        cpu_rom_req;
wire [19:0] cpu_rom_addr;
wire [15:0] rom_rdata;
wire        rom_ack;
reg         cpu_rom_req_q  = 1'b0;
reg  [19:0] cpu_rom_addr_q = 20'd0;
always @(posedge clk_sys) begin
    cpu_rom_req_q  <= cpu_rom_req;
    cpu_rom_addr_q <= { canon_hi(cpu_rom_addr[19:15], is_pb, is_spr), cpu_rom_addr[14:0] };
end

wire        pf_reset = reset | ~rom_loaded;
wire [15:0] arb_rdata;

wire        ic_sd_req, ic_sd_valid;
wire [23:0] ic_sd_addr;
wire  [8:0] ic_sd_len;
sys2_cpu_icache #(.AW(24), .REGION_BASE(SYS2_MAINCPU_SDRAM_WORD_BASE), .LINE_WORDS(8), .LINES(128), .TAG_STYLE("block"))
cpu_icache (
    .clk(clk_sys), .reset(pf_reset), .mem_ready(rom_loaded),
    .rom_req(cpu_rom_req_q), .rom_addr(cpu_rom_addr_q),
    .rom_rdata(rom_rdata), .rom_ack(rom_ack),
    .sd_req(ic_sd_req), .sd_addr(ic_sd_addr), .sd_len(ic_sd_len),
    .sd_valid(ic_sd_valid), .sd_rdata(arb_rdata)
);

// 6502 program: SDRAM through a second, smaller cache (32 lines x 8 words = 512 bytes)
wire [15:0] audio_rom_addr;
wire  [7:0] audio_rom_data;
wire        audio_data_ready, audio_rom_sel;
wire        snd_reset;
wire        arom_req, arom_ack;
wire [19:0] arom_addr;
wire [15:0] arom_rdata;

sys2_audio_rom_sdram #(.STREAM_BASE(20'h90000)) audio_rom (
    .clk(clk_sys), .cpu_hold(reset | snd_reset | ~rom_loaded),
    .cpu_rom_sel(audio_rom_sel), .cpu_addr(audio_rom_addr),
    .cpu_data(audio_rom_data), .data_ready(audio_data_ready),
    .rom_req(arom_req), .rom_addr(arom_addr), .rom_rdata(arom_rdata), .rom_ack(arom_ack)
);

wire        ac_sd_req, ac_sd_valid;
wire [23:0] ac_sd_addr;
wire  [8:0] ac_sd_len;
sys2_cpu_icache #(.AW(24), .REGION_BASE(SYS2_MAINCPU_SDRAM_WORD_BASE), .LINE_WORDS(8), .LINES(32), .TAG_STYLE("block"))
snd_icache (
    .clk(clk_sys), .reset(pf_reset), .mem_ready(rom_loaded),
    .rom_req(arom_req), .rom_addr(arom_addr),
    .rom_rdata(arom_rdata), .rom_ack(arom_ack),
    .sd_req(ac_sd_req), .sd_addr(ac_sd_addr), .sd_len(ac_sd_len),
    .sd_valid(ac_sd_valid), .sd_rdata(arb_rdata)
);

wire        c0_req, c0_valid, c0_done;
wire [23:0] c0_addr;
wire  [8:0] c0_len;
sys2_c0_share #(.AW(24)) c0_share (
    .clk(clk_sys), .reset(pf_reset),
    .a_req(ic_sd_req), .a_addr(ic_sd_addr), .a_len(ic_sd_len), .a_valid(ic_sd_valid),
    .b_req(ac_sd_req), .b_addr(ac_sd_addr), .b_len(ac_sd_len), .b_valid(ac_sd_valid),
    .c0_req(c0_req), .c0_addr(c0_addr), .c0_len(c0_len), .c0_valid(c0_valid), .c0_done(c0_done)
);

// ---------------------------------------------------------------------------
// Sprites (motion objects): sprite ROM reader on the arbiter's client 1
wire  [9:0] mob_video_addr;
wire [15:0] mob_video_data;
wire        sp_req, sp_valid;
wire [13:0] sp_tile;
wire  [3:0] sp_row;
wire [63:0] sp_data;
wire  [8:0] mob_lb_col;
wire        mob_lb_rd_en;
wire  [7:0] mob_lb_data;

wire        sprc_req, sprc_req2, sprc_valid, sprc_done;
wire [23:0] sprc_addr, sprc_addr2;
wire  [8:0] sprc_len, sprc_len2;

sys2_sprite_rom_arb #(.SDRAM_AW(24), .SDRAM_BASE(SYS2_SPRITE_SDRAM_WORD_BASE_LIVE)) sprite_rom (
    .clk(clk_sys), .reset(reset), .spr_big(is_720 | is_apb),
    .sp_req(sp_req), .sp_tile(sp_tile), .sp_row(sp_row), .sp_valid(sp_valid), .sp_data(sp_data),
    .arb_req(sprc_req), .arb_addr(sprc_addr), .arb_len(sprc_len),
    .arb_req2(sprc_req2), .arb_addr2(sprc_addr2), .arb_len2(sprc_len2),
    .arb_valid(sprc_valid), .arb_rdata(arb_rdata), .arb_done(sprc_done)
);

sys2_mob_engine mob_engine (
    .clk(clk_sys), .reset(pf_reset), .ce_pix(ce_pix), .h_count(h_count), .v_count(v_count),
    .start_link(8'd0), .mob_video_addr(mob_video_addr), .mob_video_data(mob_video_data),
    .sp_req(sp_req), .sp_tile(sp_tile), .sp_row(sp_row), .sp_valid(sp_valid), .sp_data(sp_data),
    .rd_col(mob_lb_col), .rd_en(mob_lb_rd_en), .rd_data(mob_lb_data)
);

// ---------------------------------------------------------------------------
// Playfield tiles from SDRAM through the core's line-buffer prefetcher (arbiter client 2)
wire [9:0]  sx_fetch_w;
wire [8:0]  sy_fetch_w;
wire [3:0]  bank0_fetch_w, bank1_fetch_w;
wire [6:0]  pf_rom_col_w;
wire [17:0] pf_rom_addr;
wire [15:0] pf_sdram_data;
wire  [4:0] pf_sdram_attr;
wire        pf_sd_req, pf_sd_req2, pf_sd_valid, pf_sd_done, pf_busy;
wire [23:0] pf_sd_addr, pf_sd_addr2;
wire  [8:0] pf_sd_len, pf_sd_len2;
wire        pfram_req, pfram_bot;
wire [11:0] pfram_addr;
wire [15:0] pf_top_pf_data, pf_bot_pf_data;
wire [15:0] pfram_data = pfram_bot ? pf_bot_pf_data : pf_top_pf_data;

localparam int PF_V_TOTAL = 416;
reg         pf_start = 0, pf_swap = 0, ctl_up = 0, hb_d = 0;
wire [9:0]  pf_look      = 10'(v_count) + 10'd2;
wire [9:0]  pf_next_line = (pf_look >= 10'(PF_V_TOTAL)) ? (pf_look - 10'(PF_V_TOTAL)) : pf_look;
reg   [8:0] pf_pfy;
reg   [9:0] pf_pfx0;
always @(posedge clk_sys) begin
    pf_start <= 1'b0;
    pf_swap  <= 1'b0;
    hb_d     <= hblank;
    if (sdram_ready) ctl_up <= 1'b1;
    if (!reset && ctl_up && hblank && !hb_d) begin
        pf_swap  <= 1'b1;
        pf_pfy   <= 9'(pf_next_line) + sy_fetch_w;
        pf_pfx0  <= sx_fetch_w;
        pf_start <= 1'b1;
    end
end

sys2_pf_linebuf #(.AW(24), .COLS(128), .FILL_COLS(65)) pf_linebuf (
    .clk(clk_sys), .reset(pf_reset), .start(pf_start), .swap(pf_swap),
    .pfy(pf_pfy), .pfx0(pf_pfx0),
    .bank0(bank0_fetch_w), .bank1(bank1_fetch_w),
    .tile_base(24'(SYS2_TILES_SDRAM_WORD_BASE)),
    .code_mask(is_pb ? 14'h0fff : is_720 ? 14'h1fff : 14'h3fff),   // 4096 / 8192 / 16384 tiles
    .ram_req(pfram_req), .ram_grant(1'b1), .ram_addr(pfram_addr),
    .ram_bot(pfram_bot), .ram_data(pfram_data),
    .sd_req(pf_sd_req), .sd_addr(pf_sd_addr), .sd_len(pf_sd_len),
    .sd_req2(pf_sd_req2), .sd_addr2(pf_sd_addr2), .sd_len2(pf_sd_len2),
    .sd_valid(pf_sd_valid), .sd_rdata(arb_rdata), .sd_done(pf_sd_done),
    .rd_col(pf_rom_col_w), .rd_half(pf_rom_addr[0]), .rd_data(pf_sdram_data),
    .rd_attr(pf_sdram_attr),
    .busy(pf_busy)
);

wire [23:0] arb_sd_addr;
wire        arb_sd_req;
sys2_sdram_arb #(.AW(24)) pf_arb (
    .clk(clk_sys), .reset(pf_reset),
    .c0_req(c0_req), .c0_addr(c0_addr), .c0_len(c0_len), .c0_valid(c0_valid), .c0_done(c0_done),
    .c1_req(sprc_req), .c1_addr(sprc_addr), .c1_len(sprc_len),
    .c1_req2(sprc_req2), .c1_addr2(sprc_addr2), .c1_len2(sprc_len2),
    .c1_valid(sprc_valid), .c1_done(sprc_done),
    .c2_req(pf_sd_req), .c2_addr(pf_sd_addr), .c2_len(pf_sd_len),
    .c2_req2(pf_sd_req2), .c2_addr2(pf_sd_addr2), .c2_len2(pf_sd_len2),
    .c2_valid(pf_sd_valid), .c2_done(pf_sd_done),
    .rdata(arb_rdata),
    .sd_addr(arb_sd_addr), .sd_req(arb_sd_req),
    .sd_brst_addr(pf_brst_addr), .sd_brst_len(pf_brst_len), .sd_brst_req(pf_brst_req),
    .sd_brst_abort(pf_brst_abort),
    .sd_ready(sdram_ready), .sd_rdata(sdram_rdata),
    .sd_valid(sdram_valid), .sd_brst_valid(pf_brst_valid),
    .sd_brst_done(pf_brst_done), .sd_brst_accept(pf_brst_accept), .sd_brst_start(pf_brst_start)
);

// ---------------------------------------------------------------------------
// Character ROM (alphanumerics layer), on-chip
wire [13:0] char_addr;
wire  [7:0] char_data;
sys2_char_rom char_rom (
    .clk(clk_sys), .ld_we(sl_wr_chars), .ld_addr(chars_off[13:0]), .ld_data(ioctl_dout),
    .char_addr(char_addr), .char_data(char_data)
);

// ---------------------------------------------------------------------------
// Player controls (SNES, 1 = pressed). On every game: SELECT = coin, L + R together = the
// board's self-test (service) switch, held. Paperboy, 720 and APB have one set of controls
// (players take turns), so both pads drive it; the Sprints give each pad its own car.
//   Paperboy  D-pad = handlebar: LEFT/RIGHT steer (ADC ch0), UP/DOWN speed (ADC ch1)
//             B or Y = Throw Left (IN0 bit 7); A, X or START = Throw Right (IN0 bit 6);
//             either throw also starts a game (TM-275)
//   720       D-pad = the joystick (8 directions, through the core's stick-to-rotation model)
//             B, Y or START = Kick (IN0 bit 7), which also starts a game; A or X = Jump (IN0 bit 6)
//   APB       LEFT/RIGHT = steering wheel (LETA 0); B, Y or UP = gas pedal (ADC ch1);
//             A = Fire (IN0 bit 1); X or START = Siren (IN0 bit 3), which also starts
//   Sprints   LEFT/RIGHT = wheel (LETA 0/1); A, B or UP = gas (ADC ch0/1); START = start
wire [11:0] p1 = is_spr ? pad1 : pads;
wire [11:0] p2 = pad2;
wire m_up    = p1[4], m_down = p1[5], m_left = p1[6], m_right = p1[7];
wire m_coin    = pads[2];
wire m_service = pads[10] & pads[11];
wire m_throw_l = (is_pb & (p1[0] | p1[1])) | (is_720 & (p1[0] | p1[1] | p1[3]));
wire m_throw_r = (is_pb & (p1[8] | p1[9] | p1[3])) | (is_720 & (p1[8] | p1[9])) | (is_apb & p1[8]);
wire m_btn3    = is_apb & (p1[9] | p1[3]);
wire m_start1  = p1[3], m_start2 = p2[3];
wire gas_1     = is_apb ? (p1[0] | p1[1] | p1[4]) : (p1[8] | p1[0] | p1[4]);
wire gas_2     = p2[8] | p2[0] | p2[4];

wire [7:0] steer_x, speed_y;
sys2_analog_axis u_axis_x (.stick_active(1'b0), .axis(8'd0), .dig_pos(m_right), .dig_neg(m_left), .value(steer_x));
sys2_analog_axis u_axis_y (.stick_active(1'b0), .axis(8'd0), .dig_pos(m_down),  .dig_neg(m_up),   .value(speed_y));

// pedals (sys2_analog_map): released 0xff, floored 0xc0
wire [7:0] pedal_1 = gas_1 ? 8'hc0 : 8'hff;
wire [7:0] pedal_2 = gas_2 ? 8'hc0 : 8'hff;
reg [63:0] adc_in;
always @(*) begin
    adc_in = 64'd0;
    case( game_id )
        SYS2_GAME_720:     ;                                    // no ADC channels
        SYS2_GAME_SSPRINT: adc_in[23:0] = { 8'hff, pedal_2, pedal_1 };
        SYS2_GAME_CSPRINT: adc_in[15:0] = { pedal_2, pedal_1 };
        SYS2_GAME_APB:     adc_in[15:8] = pedal_1;              // APB's pedal is on ADC1
        default:           adc_in[15:0] = { speed_y, steer_x }; // Paperboy: ch0 steer, ch1 speed
    endcase
end

reg [1:0] service_sync;
always @(posedge clk_sys) service_sync <= reset ? 2'b00 : { service_sync[0], m_service };
wire service = service_sync[1];

// Wheels and 720's rotary joystick: LETA quadrature, as in the MiSTer core (atarisys2.sv).
// A held LEFT/RIGHT turns a wheel at the steady rate the core's sys2_analog_spin gives a fully
// deflected stick at its default settings. 720's stick: the D-pad direction is the angle the
// joystick shaft turns to (the core's sys2_stick_angle, MAME's "fake joystick"); the shaft's
// rotation drives LETA 1 and its centre disc (sys2_center_disc) LETA 0. The D-pad versions of
// the first two, and a quadrature generator without the core's mouse input, are in
// src/sys2_dpad_controls.sv.
wire        leta_ce_phi2;
wire signed [8:0] ana_d0, ana_d1;
wire              ana_v0, ana_v1;
sys2_dpad_spin u_spin0 (.clk(clk_sys), .reset(reset), .tick(leta_ce_phi2),
    .pos(m_right), .neg(m_left), .delta(ana_d0), .delta_valid(ana_v0));
sys2_dpad_spin u_spin1 (.clk(clk_sys), .reset(reset), .tick(leta_ce_phi2),
    .pos(p2[7]), .neg(p2[6]), .delta(ana_d1), .delta_valid(ana_v1));
wire        [7:0] shaft_pos;
wire signed [8:0] ang_d, ctr_delta;
wire              ang_v, ctr_valid;
sys2_dpad_angle u_angle720 (.clk(clk_sys), .reset(reset), .tick(leta_ce_phi2), .enable(is_720),
    .up(m_up), .down(m_down), .left(m_left), .right(m_right), .pos(shaft_pos),
    .delta(ang_d), .delta_valid(ang_v));
sys2_center_disc u_center (
    .clk(clk_sys), .reset(reset),
    .rot_delta(ang_v ? ang_d : 9'sd0), .rot_valid(ang_v & is_720),
    .ctr_delta(ctr_delta), .ctr_valid(ctr_valid), .pos(shaft_pos)
);
wire [1:0] qx, qy;
sys2_quad_lean u_quad0 (
    .clk(clk_sys), .reset(reset), .ce_step(leta_ce_phi2),
    .delta(is_720 ? ctr_delta : ana_d0), .delta_valid(is_720 ? ctr_valid : ana_v0),
    .quad_x(qx[0]), .quad_y(qy[0])
);
sys2_quad_lean u_quad1 (
    .clk(clk_sys), .reset(reset), .ce_step(leta_ce_phi2),
    .delta(is_720 ? ang_d : ana_d1), .delta_valid(is_720 ? ang_v : ana_v1),
    .quad_x(qx[1]), .quad_y(qy[1])
);
wire [3:0] leta_x = { 1'b1, 1'b0, qx[1], is_pb ? 1'b1 : qx[0] };   // LETA 2 (3rd Super Sprint car) idle
wire [3:0] leta_y = { 1'b1, 1'b0, qy[1], is_pb ? 1'b1 : qy[0] };

// ---------------------------------------------------------------------------
// T-11 main CPU and main board
wire        watchdog_reset;
wire        cpu_hold  = reset | ~rom_loaded;
wire        cpu_reset = cpu_hold | watchdog_reset;

wire irq_vblank_t11 = vblank_irq, irq_scanline_t11 = scanline_irq;   // one clock domain

wire        bus_req, bus_write, bus_ack, bus_error, bus_ifetch;
wire [15:0] bus_addr, bus_wdata, bus_rdata;
wire  [1:0] bus_byte_en;
wire  [3:0] cpu_cp;
wire  [5:0] rom_bank0, rom_bank1;
wire  [1:0] vmmu_bank;
wire  [3:0] irq_enable;
wire  [7:0] snd_cmd, snd_resp;
wire        snd_cmd_pending, resp_pending, irq_snd_cmd_read, irq_snd_resp_write, adc_eoc;
wire [15:0] xscroll, yscroll;
wire        xscroll_strobe, yscroll_strobe;
wire [11:0] alpha_video_addr;
wire [15:0] alpha_video_data;
wire  [7:0] alpha_palette_addr;
wire [15:0] palette_video_data;
wire [11:0] pf_top_render_addr, pf_bot_render_addr;
wire [15:0] pf_top_video_data, pf_bot_video_data;

// Handlebar calibration pinned to the D-pad's travel.
// Paperboy keeps the learned handlebar range in work RAM: speed min/max at 0x0ADE/0x0ADF,
// steering min/max at 0x0AE0/0x0AE1 (octal 5336-5341). It widens them to every reading outside
// them, narrows both by one count every 240 reads (to follow a worn pot), and turns the reading
// into a 0..31 position as 32 * (x - min) / (max - min). The EEPROM's stored calibration starts
// the steering range at zero width (MiSTer MRA: 7F..7F), and with no input it shrinks back to zero
// width after ~8 minutes anyway. Over a zero-width range the position is noise, so the route
// screen's highlight (and its speech) flapped between routes until the D-pad had been pushed both
// ways. A D-pad only ever gives 0x00, 0x80 or 0xFF, so its true range is known: every T-11 write
// to these two words stores min 0x00 / max 0xFF instead. Idle is then always mid-range, and the
// route screen steps one route per D-pad tap and stays there. Checked in MAME 0.264 with the same
// override (see README). Paperboy only.
wire [15:0] bus_wdata_cpu;
wire        cal_word = (bus_addr[15:1] == 15'h056F) || (bus_addr[15:1] == 15'h0570);   // 0x0ADE, 0x0AE0
assign      bus_wdata = (bus_write && cal_word && is_pb) ? 16'hFF00 : bus_wdata_cpu;

t11_core cpu (
    .clk(clk_sys), .reset(cpu_reset), .ce(cpu_clk_en),
    .bus_req(bus_req), .bus_write(bus_write), .bus_ifetch(bus_ifetch), .bus_addr(bus_addr),
    .bus_wdata(bus_wdata_cpu), .bus_byte_en(bus_byte_en), .bus_rdata(bus_rdata),
    .bus_ack(bus_ack), .bus_error(bus_error), .cp(cpu_cp),
    .halt(1'b0), .power_fail(1'b0),
    .reset_out(), .halted(), .waiting(), .retire()
);

sys2_main_bus main_bus (
    .slapstic_type(slapstic_type),
    .clk(clk_sys), .video_clk(clk_sys), .reset(cpu_hold), .cpu_clk_en(cpu_clk_en),
    .irq_snd_cmd_read(irq_snd_cmd_read), .irq_snd_resp_write(irq_snd_resp_write),
    .irq_scanline_32v(irq_scanline_t11), .irq_vblank(irq_vblank_t11),
    .snd_resp(snd_resp),
    .bus_req(bus_req), .bus_write(bus_write), .bus_addr(bus_addr), .bus_wdata(bus_wdata),
    .bus_byte_en(bus_byte_en), .bus_rdata(bus_rdata), .bus_ack(bus_ack), .bus_error(bus_error),
    .rom_req(cpu_rom_req), .rom_addr(cpu_rom_addr), .rom_rdata(rom_rdata), .rom_ack(rom_ack),
    .alpha_video_addr(alpha_video_addr), .alpha_video_data(alpha_video_data),
    .mob_video_addr(mob_video_addr), .mob_video_data(mob_video_data),
    .playfield_top_video_addr(pf_top_render_addr), .playfield_top_video_data(pf_top_video_data),
    .playfield_bottom_video_addr(pf_bot_render_addr), .playfield_bottom_video_data(pf_bot_video_data),
    .playfield_top_pf_addr(pfram_addr), .playfield_top_pf_data(pf_top_pf_data),
    .playfield_bottom_pf_addr(pfram_addr), .playfield_bottom_pf_data(pf_bot_pf_data),
    .palette_video_addr(alpha_palette_addr), .palette_video_data(palette_video_data),
    .rom_bank0(rom_bank0), .rom_bank1(rom_bank1), .vmmu_bank(vmmu_bank),
    .cpu_cp(cpu_cp), .irq_enable(irq_enable),
    .snd_cmd(snd_cmd), .snd_cmd_pending(snd_cmd_pending), .resp_pending(resp_pending),
    .snd_reset(snd_reset),
    .btn1(m_throw_l), .btn2(m_throw_r),
    .start1(m_start1), .start2(m_start2), .start3(1'b0), .btn3(m_btn3),
    .game_id(game_id), .service(service),
    .adc_clk_en(adc_clk_en), .adc_in(adc_in), .adc_eoc(adc_eoc),
    .xscroll(xscroll), .yscroll(yscroll),
    .xscroll_strobe(xscroll_strobe), .yscroll_strobe(yscroll_strobe),
    .watchdog_reset(watchdog_reset)
);

// ---------------------------------------------------------------------------
// Sound board: 6502, YM2151, 2 x POKEY, TMS5220
wire signed [15:0] ym_left, ym_right;
wire signed [5:0]  pokey1_snd, pokey2_snd;
wire signed [13:0] tms_snd;
wire [8:0]         mix_gain_ym, mix_gain_pk, mix_gain_tms;

// MiSTer gates the 6502 until its own region of the stream has arrived; here the whole image
// is in SDRAM before either CPU leaves reset.
sys2_sound_bus sound_bus (
    .leta_present(~is_pb), .game_id(game_id), .tms_present(tms_present),
    .coin_counter(), .lamp(),
    .leta_x(leta_x), .leta_y(leta_y), .leta_ce_phi2(leta_ce_phi2),
    .clk(clk_sys), .reset(reset),
    .snd_cpu_en(snd_cpu_en), .snd_ym_en(snd_ym_en), .snd_ym_cen_p1(snd_ym_cen_p1),
    .snd_pokey_en(snd_pokey_en),
    .snd_reset(snd_reset | ~rom_loaded),
    .snd_cmd(snd_cmd), .snd_cmd_pending(snd_cmd_pending), .resp_pending(resp_pending),
    .snd_resp(snd_resp), .snd_cmd_read(irq_snd_cmd_read), .snd_resp_write(irq_snd_resp_write),
    .coin1_n(~m_coin), .coin2_n(1'b1), .coin3_n(1'b1),
    .self_test_n(~service),
    .dip_coin(dip_coin), .dip_game(dip_game),
    .audio_rom_addr(audio_rom_addr), .audio_rom_data(audio_rom_data),
    .audio_data_ready(audio_data_ready), .audio_rom_sel(audio_rom_sel),
    .eeprom_ld_we(sl_wr_eeprom), .eeprom_ld_addr(ioctl_addr[8:0]), .eeprom_ld_data(ioctl_dout),
    .eeprom_wr(), .eeprom_dump_addr(9'd0), .eeprom_dump_data(),
    .ym_left(ym_left), .ym_right(ym_right), .pokey1_snd(pokey1_snd), .pokey2_snd(pokey2_snd),
    .tms_snd(tms_snd),
    .mix_gain_ym(mix_gain_ym), .mix_gain_pk(mix_gain_pk), .mix_gain_tms(mix_gain_tms)
);

wire signed [15:0] audio_l, audio_r;
sys2_audio_mix_tang u_audio_mix (     // the core's sys2_audio_mix, one time-shared filter engine
    .clk(clk_sys), .ce(snd_pokey_en), .rst(reset),
    .ym_l18({{2{ym_left[15]}}, ym_left}), .ym_r18({{2{ym_right[15]}}, ym_right}),
    .pokey1_snd(pokey1_snd), .pokey2_snd(pokey2_snd), .tms_snd(tms_snd),
    .gain_ym(mix_gain_ym), .gain_pk(mix_gain_pk), .gain_tms(mix_gain_tms),
    .audio_l(audio_l), .audio_r(audio_r)
);

wire signed [16:0] mono_sum = audio_l + audio_r;
wire signed [15:0] audio_mono = mono_sum[16:1];

// UzeTang Board RCA jacks (NanoDeco's DAC): first-order sigma-delta at clk_sys, the same mono
// mix on both pins (System 2 boards are mono; the board's RC filters do the rest)
reg [16:0] sd_acc = 17'd0;
always @(posedge clk_sys) sd_acc <= { 1'b0, sd_acc[15:0] } + { 1'b0, ~audio_mono[15], audio_mono[14:0] };
assign rca_l = sd_acc[16];
assign rca_r = sd_acc[16];

// ---------------------------------------------------------------------------
// Video renderer
// Scroll registers: same clock domain as the CPU here, but the renderer's update rules are
// written for the two-flop synchronised copy, so keep the same two-register delay.
reg [15:0] xscroll_meta, xscroll_sync, yscroll_meta, yscroll_sync;
reg  [2:0] xs_d, ys_d;
always @(posedge clk_sys) begin
    if (reset) begin
        xscroll_meta <= 16'd0; xscroll_sync <= 16'd0;
        yscroll_meta <= 16'd0; yscroll_sync <= 16'd0;
        xs_d <= 3'd0; ys_d <= 3'd0;
    end else begin
        xscroll_meta <= xscroll; xscroll_sync <= xscroll_meta;
        yscroll_meta <= yscroll; yscroll_sync <= yscroll_meta;
        xs_d <= { xs_d[1:0], xscroll_strobe };   // MiSTer's pulse CDC is three flops deep
        ys_d <= { ys_d[1:0], yscroll_strobe };
    end
end

wire [7:0] video_red, video_green, video_blue;
wire       video_hsync, video_vsync, video_de;

sys2_video_render video_render (
    .clk(clk_sys), .reset(reset), .ce_pix(ce_pix), .h_count(h_count), .v_count(v_count),
    .hblank(hblank), .vblank(vblank), .hsync(hsync), .vsync(vsync),
    .xscroll(xscroll_sync), .yscroll(yscroll_sync),
    .xscroll_update(xs_d[2]), .yscroll_update(ys_d[2]),
    .alpha_addr(alpha_video_addr), .alpha_data(alpha_video_data),
    .char_addr(char_addr), .char_data(char_data),
    .pf_top_addr(pf_top_render_addr), .pf_top_data(pf_top_video_data),
    .pf_bot_addr(pf_bot_render_addr), .pf_bot_data(pf_bot_video_data),
    .pf_rom_addr(pf_rom_addr),
    .sx_fetch_o(sx_fetch_w), .sy_fetch_o(sy_fetch_w),
    .bank0_fetch_o(bank0_fetch_w), .bank1_fetch_o(bank1_fetch_w),
    .pf_rom_col(pf_rom_col_w), .pf_rom_data(pf_sdram_data),
    .pf_attr(pf_sdram_attr), .pf_attr_en(1'b1),
    .pal_addr(alpha_palette_addr), .pal_data(palette_video_data),
    .mob_lb_col(mob_lb_col), .mob_lb_rd_en(mob_lb_rd_en), .mob_lb_data(mob_lb_data),
    .red(video_red), .green(video_green), .blue(video_blue),
    .hsync_o(video_hsync), .vsync_o(video_vsync), .de_o(video_de)
);

// ---------------------------------------------------------------------------
// HDMI and speaker
tang_video u_video (
    .clk(clk_sys), .ce_pix(ce_pix),
    .red(video_red), .green(video_green), .blue(video_blue),
    .de(video_de), .vsync(vsync),          // timing VSYNC: runs during the menu too
    .snd_l(audio_l), .snd_r(audio_r),
    .menu_on(st != ST_RUN), .loading(st == ST_LOAD), .avail(avail), .sel(sel),
    .progress(ioctl_addr[21:16] > 6'd39 ? 6'd39 : ioctl_addr[21:16] + 6'd5),
    .clk_pixel(clk_pixel), .clk_tmds(clk_tmds), .hdmi_rst(hrst_s[2]),
    .tmds_d_p(tmds_d_p), .tmds_d_n(tmds_d_n), .tmds_clk_p(tmds_clk_p), .tmds_clk_n(tmds_clk_n)
);

tang_i2s u_i2s (
    .clk(clk_sys), .snd(audio_mono), .bck(hp_bck), .ws(hp_ws), .din(hp_din), .pa_en(pa_en)
);

// ---------------------------------------------------------------------------
// LEDs (active low):
//   0 = loading from flash          1 = game running
//   2 = blinks with the game's frames (every 32 frames)
//   3 = the T-11 fetched program code in the last frame
//   4 = the last frame had a pixel that wasn't black
//   5 = the sound 6502 fetched program code in the last frame
reg  [4:0] dbg_frames = 0;
reg        dbg_main = 0, dbg_main_frame = 0, dbg_snd = 0, dbg_snd_frame = 0;
reg        dbg_lit = 0, dbg_lit_frame = 0, dbg_vb_l = 0;
always @(posedge clk_sys) begin
    dbg_vb_l <= vblank;
    if( vblank & ~dbg_vb_l ) begin
        dbg_frames     <= dbg_frames + 5'd1;
        dbg_lit_frame  <= dbg_lit;   dbg_lit  <= 0;
        dbg_main_frame <= dbg_main;  dbg_main <= 0;
        dbg_snd_frame  <= dbg_snd;   dbg_snd  <= 0;
    end
    if( ce_pix && video_de && (video_red != 0 || video_green != 0 || video_blue != 0) ) dbg_lit <= 1;
    if( rom_ack ) dbg_main <= 1;
    if( arom_ack ) dbg_snd <= 1;
end
wire run = st == ST_RUN;
assign led = ~{ dbg_snd_frame & run, dbg_lit_frame & run, dbg_main_frame & run,
                dbg_frames[4] & run, run, ld_busy };

endmodule
