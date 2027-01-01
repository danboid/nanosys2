`timescale 1ns/1ps
// NanoSys2 full-system bench (Verilator 5 --timing).
//   power-up -> flash probe -> menu -> START -> the flash loader copies flash.bin (the image
//   made by tools/mkflash.py) into the SDRAM model -> both CPUs run from SDRAM.
// Self-checks:
//   * every SDRAM word of the program, tile and sprite regions against the image
//   * every T-11 program word the cache returns (after Paperboy's mirror fold) against the image
//   * every 6502 program word its cache returns against the image
//   * the HDMI/arcade alignment happens once and never again
//   * every 640x480 output line reads a source line that is completely written and not yet
//     overwritten in the 8-line buffer
// HDMI frames are written as frame_NNN.ppm.
// With a fake image (random ROM contents) the CPUs execute garbage, which still exercises the
// fetch paths; with a real paperboy image the game should boot.
`ifndef START_BTN
`define START_BTN 0
`endif
module tb;
reg sys_clk = 0;
always #18.5185 sys_clk = ~sys_clk;

wire [2:0] tmds_d_p, tmds_d_n; wire tmds_clk_p, tmds_clk_n;
wire joy1_strb, joy1_clk, joy2_strb, joy2_clk, joy1_data, joy2_data;
wire fcs, fclk, fmosi, fwp, fhold; reg fmiso = 1;
wire [5:0] led; wire hp_bck, hp_ws, hp_din, pa_en;
wire sdram_clk, cke, ncs, ncas, nras, nwe; wire [31:0] dq; wire [10:0] sa; wire [1:0] sba; wire [3:0] dqm;

nanosys2 dut(
    .sys_clk(sys_clk),
    .tmds_d_p(tmds_d_p), .tmds_d_n(tmds_d_n), .tmds_clk_p(tmds_clk_p), .tmds_clk_n(tmds_clk_n),
    .joy1_strb(joy1_strb), .joy1_clk(joy1_clk), .joy1_data(joy1_data),
    .joy2_strb(joy2_strb), .joy2_clk(joy2_clk), .joy2_data(joy2_data),
    .flash_spi_cs_n(fcs), .flash_spi_clk(fclk), .flash_spi_mosi(fmosi), .flash_spi_miso(fmiso),
    .flash_spi_wp_n(fwp), .flash_spi_hold_n(fhold), .led(led),
    .hp_bck(hp_bck), .hp_ws(hp_ws), .hp_din(hp_din), .pa_en(pa_en),
    .rca_l(), .rca_r(), .btn_user(1'b0), .btn_s1(1'b0),
    .O_sdram_clk(sdram_clk), .O_sdram_cke(cke), .O_sdram_cs_n(ncs), .O_sdram_cas_n(ncas),
    .O_sdram_ras_n(nras), .O_sdram_wen_n(nwe), .IO_sdram_dq(dq), .O_sdram_addr(sa),
    .O_sdram_ba(sba), .O_sdram_dqm(dqm));

sdram_model u_sdram(.clk(sdram_clk), .cke(cke), .cs_n(ncs), .ras_n(nras), .cas_n(ncas), .we_n(nwe),
    .addr(sa), .ba(sba), .dqm(dqm), .dq(dq));

// ---- SNES pad 1 (4021 shift registers). [11:0] = R L X A RT LT DN UP START SELECT Y B
reg [11:0] btn1 = 0;
reg [15:0] sh1 = 16'hffff;
always @(posedge joy1_strb or posedge joy1_clk)
    if( joy1_strb ) sh1 <= {4'hf, ~btn1};
    else sh1 <= {1'b1, sh1[15:1]};
assign joy1_data = sh1[0];
assign joy2_data = 1'b1;

// ---- SPI flash: flash.bin is the image written at 0x100000; stream.bin is the selected game's
// decoded download stream (mkflash.py --streams), for the checks
localparam int FBASE = 24'h100000, FMAX = 24'h700000;
reg [7:0] strm [0:24'h224200-1];
reg [7:0] flash [0:FMAX-1];
integer flen;
initial begin
    integer fd;
    fd = $fopen("flash.bin", "rb");
    if( fd == 0 ) begin $display("cannot open flash.bin"); $finish; end
    flen = $fread(flash, fd);
    $fclose(fd);
    $display("flash.bin: %0d bytes", flen);
    fd = $fopen("stream.bin", "rb");
    if( fd == 0 ) begin $display("cannot open stream.bin"); $finish; end
    void'($fread(strm, fd));
    $fclose(fd);
end
function [7:0] fbyte(input [23:0] a);
    fbyte = (a >= FBASE && a < FBASE + flen) ? flash[a-FBASE] : 8'hff;
endfunction
reg [31:0] fsh = 0; reg [5:0] fbits = 0; reg [23:0] faddr = 0; reg fdata_phase = 0; reg [7:0] fout = 0; reg [3:0] fbit = 7;
always @(negedge fcs) begin fbits = 0; fdata_phase = 0; end
always @(posedge fclk) if( !fcs && !fdata_phase ) begin
    fsh = {fsh[30:0], fmosi}; fbits = fbits + 1;
    if( fbits == 32 ) begin
        faddr = fsh[23:0]; fdata_phase = 1; fout = fbyte(faddr); fbit = 7;
        $display("%t flash: command %h address %h", $time, fsh[31:24], faddr);
    end
end
always @(negedge fclk) if( !fcs && fdata_phase ) begin
    fmiso <= fout[fbit[2:0]];
    if( fbit == 0 ) begin faddr = faddr + 1; fout = fbyte(faddr); fbit = 7; end
    else fbit = fbit - 1;
end

// stream byte
function [7:0] sbyte(input [23:0] a); sbyte = strm[a]; endfunction
function [15:0] sword(input [23:0] a); sword = { sbyte(a | 24'd1), sbyte(a & ~24'd1) }; endfunction

integer errors = 0;
integer run_frames = 0;

// ---- program fetch checks
integer n_t11 = 0, n_snd = 0;
reg t11_ack_l = 0, snd_ack_l = 0;
always @(posedge dut.clk_sys) begin
    t11_ack_l <= dut.rom_ack;
    snd_ack_l <= dut.arom_ack;
    if( dut.rom_ack && !t11_ack_l ) begin
        n_t11 = n_t11 + 1;
        if( dut.rom_rdata !== sword({4'd0, dut.cpu_rom_addr_q}) ) begin
            errors = errors + 1;
            if( errors < 20 ) $display("%t T-11 fetch %h: got %h, image has %h", $time,
                dut.cpu_rom_addr_q, dut.rom_rdata, sword({4'd0, dut.cpu_rom_addr_q}));
        end
    end
    if( dut.arom_ack && !snd_ack_l ) begin
        n_snd = n_snd + 1;
        if( dut.arom_rdata !== sword({4'd0, dut.arom_addr}) ) begin
            errors = errors + 1;
            if( errors < 20 ) $display("%t 6502 fetch %h: got %h, image has %h", $time,
                dut.arom_addr, dut.arom_rdata, sword({4'd0, dut.arom_addr}));
        end
    end
end

// ---- HDMI alignment and line-buffer checks
integer nalign = 0;
always @(posedge dut.clk_pixel) if( dut.u_video.align_rst ) begin
    nalign = nalign + 1;
    $display("%t HDMI aligned to the arcade frame (%0d)", $time, nalign);
end

// writer side: which arcade line each slot holds, and whether it is complete
integer slot_line [0:7];
reg     slot_done [0:7];
integer wline = 0;
reg de_l = 0, vs_l = 0;
initial for( int s=0; s<8; s++ ) begin slot_line[s] = -1; slot_done[s] = 0; end
always @(posedge dut.clk_sys) if( dut.ce_pix ) begin
    de_l <= dut.video_de; vs_l <= dut.video_vsync;
    if( dut.video_de && !de_l ) begin slot_line[dut.u_video.wr_line] = wline; slot_done[dut.u_video.wr_line] = 0; end
    if( !dut.video_de && de_l ) begin slot_done[dut.u_video.wr_line] = 1; wline = wline + 1; end
    if( dut.video_vsync && !vs_l ) wline = 0;
end
// reader side, checked when stage 1 loads the first and the last source pixel of a line
integer lb_err = 0, lb_checked = 0;
always @(posedge dut.clk_pixel) if( nalign > 0 && run_frames >= 2 && dut.u_video.in_game && dut.u_video.menu_s[1] == 0 ) begin
    if( dut.u_video.xa == 0 || dut.u_video.xa == 639 ) begin
        lb_checked = lb_checked + 1;
        if( slot_line[dut.u_video.sl[2:0]] != dut.u_video.sl || (dut.u_video.xa == 0 && !slot_done[dut.u_video.sl[2:0]]) ) begin
            lb_err = lb_err + 1;
            if( lb_err < 10 ) $display("%t line buffer: output line %0d x %0d wants source line %0d, slot holds %0d (done %0d)",
                $time, dut.u_video.ya, dut.u_video.xa, dut.u_video.sl, slot_line[dut.u_video.sl[2:0]], slot_done[dut.u_video.sl[2:0]]);
        end
    end
end

// ---- frame grabber
reg [23:0] fb [0:640*480-1];
integer frame = 0, fd, k;
reg [9:0] pcx = 0, pcy = 0;
string fname;
always @(posedge dut.clk_pixel) begin
    pcx <= dut.u_video.cx; pcy <= dut.u_video.cy;
    if( pcx < 640 && pcy < 480 ) fb[pcy*640 + {22'd0, pcx}] <= dut.u_video.rgb;
    if( dut.u_video.cx == 0 && dut.u_video.cy == 480 ) begin
        frame = frame + 1;
        if( dut.st == 3'd3 ) run_frames = run_frames + 1;
        if( frame == 3 || (run_frames > 0 && run_frames % `EVERY == 0) ) begin
            fname = $sformatf("frame_%03d.ppm", frame);
            fd = $fopen(fname, "wb");
            $fwrite(fd, "P6\n640 480\n255\n");
            for( k=0; k<640*480; k=k+1 ) $fwrite(fd, "%c%c%c", fb[k][23:16], fb[k][15:8], fb[k][7:0]);
            $fclose(fd);
            $display("%t wrote %s  state=%0d T-11 fetches=%0d 6502 fetches=%0d led=%b", $time, fname,
                dut.st, n_t11, n_snd, ~led);
        end
    end
end

// ---- SDRAM image check after the load
task automatic check_sdram();
    integer e = 0, n = 0;
    for( int a = 0; a < 24'h220000; a += 2 ) begin
        logic [20:0] w; logic [15:0] want; logic ok;
        ok = 1;
        if( a < 24'h0a0000 )      w = 21'h100000 + 21'(a >> 1);
        else if( a < 24'h120000 ) w = 21'h040000 + 21'((a - 24'h0a0000) >> 1);
        else                      w = 21'h080000 + 21'((a - 24'h120000) >> 1);
        want = sword(24'(a));
        if( a >= 24'h120000 ) want = ~want;      // sprites are stored inverted
        n = n + 1;
        if( u_sdram.mem[w][15:0] !== want ) begin
            e = e + 1;
            if( e < 10 ) $display("SDRAM word %h (stream %h): %h, want %h", w, a, u_sdram.mem[w][15:0], want);
        end
    end
    $display("SDRAM image check: %0d words, %0d wrong", n, e);
    errors = errors + e;
endtask

`ifdef PB_SCRIPT
// Paperboy script: coin, start, then hands off. Logs every ADC conversion the game starts.
always @(posedge dut.clk_sys) if( 0 && dut.main_bus.adc.start )
    $display("%t frame %0d ADC start ch %0d (ch0 in %h ch1 in %h)", $time, run_frames, dut.main_bus.adc.channel,
        dut.adc_in[7:0], dut.adc_in[15:8]);
reg adc_busy_l = 0;
reg thr_l = 0;
reg tms_ws_l = 1;
integer tms_bytes = 0;
always @(posedge dut.clk_sys) begin
    tms_ws_l <= dut.sound_bus.tms_wsn;
    if( tms_ws_l && !dut.sound_bus.tms_wsn ) begin
        tms_bytes++;
        if( tms_bytes % 50 == 1 ) $display("%t frame %0d TMS byte #%0d = %h", $time, run_frames, tms_bytes, dut.sound_bus.tms_dbus);
        if( dut.sound_bus.tms_dbus == 8'h60 ) $display("%t frame %0d SPEAK (byte %0d)", $time, run_frames, tms_bytes);
    end
end
// how long the TMS5220 talks (SPEN), per utterance
reg spen_l = 0; integer spen_from = 0;
always @(posedge dut.clk_sys) begin
    spen_l <= dut.sound_bus.u_tms5220.m_SPEN;
    if( dut.sound_bus.u_tms5220.m_SPEN && !spen_l ) spen_from = run_frames;
    if( !dut.sound_bus.u_tms5220.m_SPEN && spen_l )
        $display("%t frame %0d TALK frames %0d..%0d", $time, run_frames, spen_from, run_frames);
end
integer in0_reads = 0, in0_pressed = 0;
always @(posedge dut.clk_sys) if( dut.bus_ack && !dut.bus_write && dut.bus_addr == 16'h1800 ) begin
    in0_reads++;
    if( dut.bus_rdata[6] == 0 || dut.bus_rdata[7] == 0 ) in0_pressed++;
end
integer fr_l = 0, rd_l = 0, pr_l = 0;
always @(posedge dut.clk_sys) if( run_frames != fr_l ) begin
    if( run_frames >= `START_AT-3 && run_frames <= `START_AT+40 )
        $display("frame %0d: IN0 reads %0d, with a throw down %0d, B=%b pads=%h", fr_l, in0_reads-rd_l, in0_pressed-pr_l, btn1[0], dut.pads);
    fr_l = run_frames; rd_l = in0_reads; pr_l = in0_pressed;
end
always @(posedge dut.clk_sys) if( dut.main_bus.snd_cmd_pending && !snd_pend_l ) $display("%t frame %0d sound command %h (TMS bytes so far %0d)", $time, run_frames, dut.snd_cmd, tms_bytes);
reg snd_pend_l = 0; always @(posedge dut.clk_sys) snd_pend_l <= dut.main_bus.snd_cmd_pending;
always @(posedge dut.clk_sys) begin
    thr_l <= dut.m_throw_r;
    if( dut.m_throw_r != thr_l ) $display("%t frame %0d throw_r = %b (pads %h)", $time, run_frames, dut.m_throw_r, dut.pads);
end
always @(posedge dut.clk_sys) begin
    adc_busy_l <= dut.main_bus.adc.busy;
    if( 0 && adc_busy_l && !dut.main_bus.adc.busy ) $display("%t frame %0d ADC done ch %0d = %h", $time, run_frames, dut.main_bus.adc.sel, dut.main_bus.adc.data);
end
initial begin
    wait( dut.st == 3'd3 ); $display("%t running", $time);
    wait( run_frames == `COIN_AT );   btn1[2] = 1; $display("%t COIN", $time);
    wait( run_frames == `COIN_AT+6 ); btn1[2] = 0;
`ifdef COIN2_AT
    wait( run_frames == `COIN2_AT );   btn1[2] = 1; $display("%t COIN", $time);
    wait( run_frames == `COIN2_AT+6 ); btn1[2] = 0;
`endif
    wait( run_frames == `START_AT );  btn1[`START_BTN] = 1; $display("%t start button %0d", $time, `START_BTN);
    wait( run_frames == `START_AT+30 ); btn1[`START_BTN] = 0;
`ifdef HOLD_BTN
    wait( run_frames == `START_AT+60 ); btn1[`HOLD_BTN] = 1; $display("%t holding button %0d", $time, `HOLD_BTN);
`endif
    wait( run_frames == `RUNFRAMES ); $display("done"); $finish;
end
`endif

`ifdef SND_TEST
// Sound-board test: inject T-11 sound commands straight into the command latch, one every
// 150 frames from frame 300 (as /home/claude/mame/sweepsub.lua does in MAME).
initial begin : snd_test
    reg [7:0] cmds [0:9];
    cmds[0]=8'h54; cmds[1]=8'h57; cmds[2]=8'h5b; cmds[3]=8'h5c; cmds[4]=8'h5e;
    cmds[5]=8'h60; cmds[6]=8'h66; cmds[7]=8'h68; cmds[8]=8'h6e; cmds[9]=8'h7e;
    wait( dut.st == 3'd3 );
    for( int i = 0; i < 10; i++ ) begin
        wait( run_frames == 300 + i*150 );
        @(posedge dut.clk_sys);
        force dut.bus_wdata = { 8'h00, cmds[i] };
        force dut.bus_byte_en = 2'b01;
        force dut.main_bus.wr_command = 1'b1;
        @(posedge dut.clk_sys);
        release dut.bus_wdata; release dut.bus_byte_en; release dut.main_bus.wr_command;
        $display("%t frame %0d INJECT %h", $time, run_frames, cmds[i]);
    end
end
`endif
`ifndef GAME_DOWN
`define GAME_DOWN 0
`endif
task pick_game;
    wait( dut.st == 3'd0 && !dut.probing && dut.nprobe != 0 );
    $display("%t menu, games in flash: %b", $time, dut.avail);
    repeat(400000) @(posedge dut.clk_sys);
    repeat(`GAME_DOWN) begin
        btn1[5] = 1; repeat(700000) @(posedge dut.clk_sys);
        btn1[5] = 0; repeat(700000) @(posedge dut.clk_sys);
    end
    $display("%t cursor on game %0d", $time, dut.sel);
    btn1[3] = 1;                                   // START
    wait( dut.st == 3'd1 ); $display("%t loading", $time);
    btn1[3] = 0;
endtask
`ifdef PB_SCRIPT
initial begin
    wait( dut.st == 3'd0 ); pick_game();
end
`else
initial begin
    wait( dut.st == 3'd0 );
    pick_game();
    wait( dut.st == 3'd3 ); $display("%t running game %0d, DIPs %h %h", $time, dut.game_id, dut.dip_coin, dut.dip_game);
    check_sdram();
    wait( run_frames == `RUNFRAMES );
    $display("T-11 fetches checked: %0d, 6502 fetches checked: %0d", n_t11, n_snd);
    $display("HDMI alignments: %0d (1 expected), line-buffer checks: %0d, errors %0d", nalign, lb_checked, lb_err);
    $display("SDRAM protocol errors: %0d", u_sdram.errors);
    errors = errors + lb_err + u_sdram.errors + (nalign != 1);
    if( errors == 0 ) $display("PASS"); else $display("FAIL (%0d errors)", errors);
    $finish;
end
`endif

endmodule
