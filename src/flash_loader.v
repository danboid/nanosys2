// Streams a ROM image from the Tang Nano 20K's SPI flash into an ioctl-style
// download port. Uses the plain READ (0x03) command, SPI mode 0,
// SCK = clk/4 (8.1 MHz at 32.4 MHz). One byte comes out every 32 clock cycles,
// which leaves the core's SDRAM loader plenty of time to write each word.
// From NanoDeco (Dan MacDonald, GPL-3.0); NanoSys2 changes: "SYS2" magic, a
// run-length coded body (most of an Atari System 2 stream is padding), header
// fields for the two System 2 DIP switch banks and the game descriptor.
//
// The flash holds a chain of game images written by tools/mkflash.py. Each one:
//   bytes 0-3   "SYS2"
//   bytes 4-7   body length in flash bytes (big endian); the next image starts at
//               the first 4 KiB boundary after this one's body
//   byte  8     coin DIP switch (6/7A, POKEY 1), ON = 1
//   byte  9     game DIP switch (5/6A, POKEY 2), ON = 1
//   byte  10    sound volume (0x80 = unity)
//   byte  11    game id (MRA descriptor byte 1)
//   byte  12    game flags (MRA descriptor byte 2; bit 0 = TMS5220 fitted)
//   byte  13    slapstic type (MRA descriptor byte 0)
//   bytes 14-15 reserved
// The body is a list of records that together rebuild the MRA's index-0 download
// stream (tools/mra2rom.py), in order:
//   3-byte big-endian word W, n = W[22:0]
//   W[23] = 0, n > 0: n stream bytes follow
//   W[23] = 1, n > 0: one byte follows; it is repeated n times
//   n = 0:            end of the image
// While a run is repeated the SPI clock stops (the flash keeps its place) and the
// loader still sends one byte every 32 clocks, so the writer sees the same pace.

module flash_loader(
    input             rst,
    input             clk,

    input             start,        // pulse
    input      [23:0] base,         // flash byte address of the image header
    input             probe,        // only read the header
    output reg        busy,
    output reg        done,         // pulse when finished
    output reg        error,        // header missing or bad length

    output reg [15:0] dipsw,        // { game DIP, coin DIP }
    output reg  [7:0] snd_vol,
    output reg  [7:0] game_id,
    output reg  [7:0] game_flags,
    output reg  [7:0] slapstic,
    output     [23:0] next_base,    // where the next image's header would be

    output reg [26:0] ioctl_addr,     // driven from addr (22 bits)
    output reg  [7:0] ioctl_dout,
    output reg        ioctl_wr,
    output reg        ioctl_rom,    // high while the image body is streamed

    output reg        flash_cs_n,
    output reg        flash_clk,
    output reg        flash_mosi,
    input             flash_miso
);

localparam [31:0] MAGIC  = "SYS2";
localparam [23:0] MAXLEN = 24'h400000;  // 4 MB of body at most

reg  [ 1:0] div;
reg  [ 4:0] fdiv;       // pace while repeating a byte
reg  [ 5:0] bitcnt;
reg  [31:0] shout;
reg  [ 7:0] shin;
reg  [23:0] left;       // header: body length; records: bytes left in this record
reg  [23:0] blen;       // body length (for next_base)
reg  [23:0] hbase;
reg  [ 3:0] hcnt;       // header byte counter
reg  [ 1:0] rcnt;       // record header byte counter
reg         rfill;
reg         bad;        // header magic or length wrong
reg  [21:0] addr;       // 4 MB at most
reg  [ 2:0] st;
reg  [ 1:0] rs;         // record sub-state

assign next_base = (hbase + 24'd16 + blen + 24'hfff) & 24'hfff000;

always @(*) ioctl_addr = { 5'd0, addr };

localparam IDLE=3'd0, CMD=3'd1, HEAD=3'd2, CHECK=3'd3, DATA=3'd4, FINISH=3'd5, FILL=3'd6;
localparam RS_HDR=2'd0, RS_VAL=2'd1, RS_BYTES=2'd2;

wire [7:0] byte_in = { shin[6:0], flash_miso };

always @(posedge clk) begin
    if( rst ) begin
        st         <= IDLE;
        busy       <= 0;
        done       <= 0;
        error      <= 0;
        flash_cs_n <= 1;
        flash_clk  <= 0;
        flash_mosi <= 0;
        ioctl_wr   <= 0;
        ioctl_rom  <= 0;
        addr       <= 0;
        ioctl_dout <= 0;
        div        <= 0;
        fdiv       <= 0;
        dipsw      <= 16'h0000;
        snd_vol    <= 8'h80;
        game_id    <= 8'h00;
        game_flags <= 8'h00;
        slapstic   <= 8'h00;
        blen       <= 0;
        hbase      <= 0;
    end else begin
        done     <= 0;
        ioctl_wr <= 0;
        case( st )
            IDLE: if( start ) begin
                busy       <= 1;
                error      <= 0;
                flash_cs_n <= 0;
                shout      <= { 8'h03, base };
                hbase      <= base;
                blen       <= 0;
                bitcnt     <= 6'd32;
                hcnt       <= 0;
                bad        <= 0;
                addr       <= 22'h3fffff;   // incremented before the first write
                div        <= 0;
                st         <= CMD;
            end
            CMD, HEAD, DATA: begin
                div <= div + 2'd1;
                case( div )
                    2'd0: if( st==CMD ) flash_mosi <= shout[31];   // change data while SCK is low
                    2'd1: begin                                    // rising edge: sample
                        flash_clk <= 1;
                        shin      <= byte_in;
                    end
                    2'd3: begin                                    // falling edge
                        flash_clk <= 0;
                        shout     <= { shout[30:0], 1'b0 };
                        bitcnt    <= bitcnt - 6'd1;
                        if( bitcnt==6'd1 ) begin
                            bitcnt <= 6'd8;
                            case( st )
                                CMD:  st <= HEAD;
                                HEAD: begin
                                    hcnt <= hcnt + 4'd1;
                                    case( hcnt )
                                        4'd0: if( shin != MAGIC[31:24] ) bad <= 1;
                                        4'd1: if( shin != MAGIC[23:16] ) bad <= 1;
                                        4'd2: if( shin != MAGIC[15: 8] ) bad <= 1;
                                        4'd3: if( shin != MAGIC[ 7: 0] ) bad <= 1;
                                        4'd4: if( shin != 8'd0 ) bad <= 1;      // length < 16 MB
                                        4'd5,4'd6,4'd7: blen <= { blen[15:0], shin };
                                        4'd8:  dipsw[ 7:0] <= shin;
                                        4'd9:  dipsw[15:8] <= shin;
                                        4'd10: snd_vol     <= shin;
                                        4'd11: game_id     <= shin;
                                        4'd12: game_flags  <= shin;
                                        4'd13: slapstic    <= shin;
                                        default:;
                                    endcase
                                    if( hcnt==4'd15 ) st <= CHECK;
                                end
                                default: begin // DATA: records
                                    case( rs )
                                        RS_HDR: begin
                                            rcnt <= rcnt + 2'd1;
                                            if( rcnt==2'd0 ) begin
                                                rfill <= shin[7];
                                                left  <= { 1'b0, shin[6:0], 16'd0 };
                                            end else if( rcnt==2'd1 )
                                                left[15:8] <= shin;
                                            else begin
                                                left[7:0] <= shin;
                                                rcnt      <= 0;
                                                if( left[22:8]==0 && shin==0 ) st <= FINISH;
                                                else rs <= rfill ? RS_VAL : RS_BYTES;
                                            end
                                        end
                                        RS_VAL: begin
                                            ioctl_dout <= shin;
                                            fdiv       <= 0;
                                            st         <= FILL;  // SCK stays low
                                        end
                                        default: begin   // RS_BYTES
                                            ioctl_dout <= shin;
                                            addr       <= addr + 22'd1;
                                            ioctl_wr   <= 1;
                                            left       <= left - 24'd1;
                                            if( left==24'd1 ) rs <= RS_HDR;
                                        end
                                    endcase
                                end
                            endcase
                        end
                    end
                    default:;
                endcase
            end
            FILL: begin
                fdiv <= fdiv + 5'd1;
                if( fdiv==5'd31 ) begin
                    addr     <= addr + 22'd1;
                    ioctl_wr <= 1;
                    left     <= left - 24'd1;
                    if( left==24'd1 ) begin
                        rs  <= RS_HDR;
                        div <= 0;
                        st  <= DATA;
                    end
                end
            end
            CHECK: begin
                // the SPI clock is held low here; the flash keeps its position
                if( bad || blen == 0 || blen > MAXLEN ) begin
                    error <= 1;
                    st    <= FINISH;
                end else if( probe ) begin
                    st    <= FINISH;
                end else begin
                    ioctl_rom <= 1;
                    div       <= 0;
                    rs        <= RS_HDR;
                    rcnt      <= 0;
                    st        <= DATA;
                end
            end
            FINISH: begin
                flash_cs_n <= 1;
                flash_mosi <= 0;
                ioctl_rom  <= 0;
                busy       <= 0;
                done       <= 1;
                st         <= IDLE;
            end
            default: st <= IDLE;
        endcase
    end
end

endmodule
