// SPDX-License-Identifier: GPL-3.0-or-later
// NanoSys2: TMS5220 speech synthesiser, a Verilog transliteration of the core's rtl/lib/TMS5220.vhd
// (d18c7db's TMS5220, GPL-3.0-or-later, as corrected against MAME by the Atari System 2 core).
//
// Same processes, same register updates on the same I_ENA ticks, same arithmetic widths as the
// GHDL-synthesised VHDL (sim/tb_tms.sv checks O_SPKR, O_RDYn, O_INTn and O_DBUS against it, clock
// for clock). The one structural change is the 128-bit FIFO: the VHDL keeps it as a shift register
// with a variable-position byte insert, which costs about 1900 LUTs on a Gowin part. Here it is a
// circular buffer in eight 16x1 LUT RAM banks. The parser only ever reads bits that are in the
// FIFO (it checks the fill level first), and those read back identically; the bits outside the
// filled part, which the VHDL keeps at zero, are never read.
// Not modelled (unused on System 2, as in the VHDL): serial data out, VSM interface.

module TMS5220 (
    input              I_OSC,
    input              I_ENA,
    input              I_WSn,
    input              I_RSn,
    input              I_DATA,
    input              I_TEST,
    input        [7:0] I_DBUS,
    output       [7:0] O_DBUS,
    output             O_RDYn,
    output             O_INTn,
    output             O_M0, O_M1, O_ADD8, O_ADD4, O_ADD2, O_ADD1, O_ROMCLK,
    output             O_T11, O_IO, O_PRMOUT,
    output signed [13:0] O_SPKR
);

wire clk = I_OSC, ena = I_ENA;

// ---------------------------------------------------------------- tables
function [6:0] energytable(input [3:0] i);
    case (i)
        0: energytable = 0;   1: energytable = 1;   2: energytable = 2;   3: energytable = 3;
        4: energytable = 4;   5: energytable = 6;   6: energytable = 8;   7: energytable = 11;
        8: energytable = 16;  9: energytable = 23; 10: energytable = 33; 11: energytable = 47;
       12: energytable = 63; 13: energytable = 85; 14: energytable = 114; default: energytable = 0;
    endcase
endfunction

function [7:0] pitchtable(input [5:0] i);
    reg [7:0] t [0:63];
    begin
        t[ 0]=0;   t[ 1]=15;  t[ 2]=16;  t[ 3]=17;  t[ 4]=18;  t[ 5]=19;  t[ 6]=20;  t[ 7]=21;
        t[ 8]=22;  t[ 9]=23;  t[10]=24;  t[11]=25;  t[12]=26;  t[13]=27;  t[14]=28;  t[15]=29;
        t[16]=30;  t[17]=31;  t[18]=32;  t[19]=33;  t[20]=34;  t[21]=35;  t[22]=36;  t[23]=37;
        t[24]=38;  t[25]=39;  t[26]=40;  t[27]=41;  t[28]=42;  t[29]=44;  t[30]=46;  t[31]=48;
        t[32]=50;  t[33]=52;  t[34]=53;  t[35]=56;  t[36]=58;  t[37]=60;  t[38]=62;  t[39]=65;
        t[40]=68;  t[41]=70;  t[42]=72;  t[43]=76;  t[44]=78;  t[45]=80;  t[46]=84;  t[47]=86;
        t[48]=91;  t[49]=94;  t[50]=98;  t[51]=101; t[52]=105; t[53]=109; t[54]=114; t[55]=118;
        t[56]=122; t[57]=127; t[58]=132; t[59]=137; t[60]=142; t[61]=148; t[62]=153; t[63]=159;
        pitchtable = t[i];
    end
endfunction

function [6:0] chirptable(input [5:0] i);
    case (i)
        0: chirptable = 0;   1: chirptable = 3;   2: chirptable = 15;  3: chirptable = 40;
        4: chirptable = 76;  5: chirptable = 108; 6: chirptable = 113; 7: chirptable = 80;
        8: chirptable = 37;  9: chirptable = 38; 10: chirptable = 76; 11: chirptable = 68;
       12: chirptable = 26; 13: chirptable = 50; 14: chirptable = 59; 15: chirptable = 19;
       16: chirptable = 55; 17: chirptable = 26; 18: chirptable = 37; 19: chirptable = 31;
       20: chirptable = 29; default: chirptable = 0;
    endcase
endfunction

// ktable(k, i): 10 rows (K1..K10) of 32, 10-bit signed
function signed [9:0] ktable(input [3:0] k, input [4:0] i);
    reg signed [9:0] r [0:31];
    integer n;
    begin
        for (n = 0; n < 32; n = n + 1) r[n] = 0;
        case (k)
        0: begin
            r[ 0]=-501; r[ 1]=-498; r[ 2]=-497; r[ 3]=-495; r[ 4]=-493; r[ 5]=-491; r[ 6]=-488; r[ 7]=-482;
            r[ 8]=-478; r[ 9]=-474; r[10]=-469; r[11]=-464; r[12]=-459; r[13]=-452; r[14]=-445; r[15]=-437;
            r[16]=-412; r[17]=-380; r[18]=-339; r[19]=-288; r[20]=-227; r[21]=-158; r[22]= -81; r[23]=  -1;
            r[24]=  80; r[25]= 157; r[26]= 226; r[27]= 287; r[28]= 337; r[29]= 379; r[30]= 411; r[31]= 436; end
        1: begin
            r[ 0]=-328; r[ 1]=-303; r[ 2]=-274; r[ 3]=-244; r[ 4]=-211; r[ 5]=-175; r[ 6]=-138; r[ 7]= -99;
            r[ 8]= -59; r[ 9]= -18; r[10]=  24; r[11]=  64; r[12]= 105; r[13]= 143; r[14]= 180; r[15]= 215;
            r[16]= 248; r[17]= 278; r[18]= 306; r[19]= 331; r[20]= 354; r[21]= 374; r[22]= 392; r[23]= 408;
            r[24]= 422; r[25]= 435; r[26]= 445; r[27]= 455; r[28]= 463; r[29]= 470; r[30]= 476; r[31]= 506; end
        2: begin
            r[ 0]=-441; r[ 1]=-387; r[ 2]=-333; r[ 3]=-279; r[ 4]=-225; r[ 5]=-171; r[ 6]=-117; r[ 7]= -63;
            r[ 8]=  -9; r[ 9]=  45; r[10]=  98; r[11]= 152; r[12]= 206; r[13]= 260; r[14]= 314; r[15]= 368; end
        3: begin
            r[ 0]=-328; r[ 1]=-273; r[ 2]=-217; r[ 3]=-161; r[ 4]=-106; r[ 5]= -50; r[ 6]=   5; r[ 7]=  61;
            r[ 8]= 116; r[ 9]= 172; r[10]= 228; r[11]= 283; r[12]= 339; r[13]= 394; r[14]= 450; r[15]= 506; end
        4: begin
            r[ 0]=-328; r[ 1]=-282; r[ 2]=-235; r[ 3]=-189; r[ 4]=-142; r[ 5]= -96; r[ 6]= -50; r[ 7]=  -3;
            r[ 8]=  43; r[ 9]=  90; r[10]= 136; r[11]= 182; r[12]= 229; r[13]= 275; r[14]= 322; r[15]= 368; end
        5: begin
            r[ 0]=-256; r[ 1]=-212; r[ 2]=-168; r[ 3]=-123; r[ 4]= -79; r[ 5]= -35; r[ 6]=  10; r[ 7]=  54;
            r[ 8]=  98; r[ 9]= 143; r[10]= 187; r[11]= 232; r[12]= 276; r[13]= 320; r[14]= 365; r[15]= 409; end
        6: begin
            r[ 0]=-308; r[ 1]=-260; r[ 2]=-212; r[ 3]=-164; r[ 4]=-117; r[ 5]= -69; r[ 6]= -21; r[ 7]=  27;
            r[ 8]=  75; r[ 9]= 122; r[10]= 170; r[11]= 218; r[12]= 266; r[13]= 314; r[14]= 361; r[15]= 409; end
        7: begin
            r[ 0]=-256; r[ 1]=-161; r[ 2]= -66; r[ 3]=  29; r[ 4]= 124; r[ 5]= 219; r[ 6]= 314; r[ 7]= 409; end
        8: begin
            r[ 0]=-256; r[ 1]=-176; r[ 2]= -96; r[ 3]= -15; r[ 4]=  65; r[ 5]= 146; r[ 6]= 226; r[ 7]= 307; end
        9: begin
            r[ 0]=-205; r[ 1]=-132; r[ 2]= -59; r[ 3]=  14; r[ 4]=  87; r[ 5]= 160; r[ 6]= 234; r[ 7]= 307; end
        default: ;
        endcase
        ktable = r[i];
    end
endfunction

function [1:0] interp_coeff(input [2:0] ic);
    case (ic)
        0: interp_coeff = 0; 1, 2, 3: interp_coeff = 3; 4, 5: interp_coeff = 2; default: interp_coeff = 1;
    endcase
endfunction

// K1..K10 field widths
function [2:0] kbits(input [3:0] k);
    kbits = (k < 2) ? 3'd5 : (k < 7) ? 3'd4 : 3'd3;
endfunction

// MAME matrix_multiply: k wrapped to 10 bits, running value to 15 bits, (a*b)>>9
function signed [15:0] mat_mul(input [9:0] a, input [14:0] b);
    reg signed [24:0] p;
    begin
        p = $signed(a) * $signed(b);
        mat_mul = p >>> 9;
    end
endfunction

// ---------------------------------------------------------------- state (initial values as the VHDL)
reg  [1:0]  phictr = 0;
reg  [4:0]  m_T    = 1;
reg  [3:0]  m_PC   = 0;
reg  [2:0]  m_IC   = 0;
reg         m_cycA = 1, m_cycB = 0;
reg  [7:0]  m_FIFO_ptr = 0;             // empty bits (the VHDL's initial value is 0, not 128)
reg  [8:0]  m_pitch_count = 0;
reg  [3:0]  new_e = 0, tmp_e = 0;
reg  [6:0]  new_p = 0, tmp_p = 0;
reg  [4:0]  new_k [0:9];
reg  [4:0]  tmp_k [0:9];
reg         m_UF_stop = 0, m_WR_wait = 0, m_WR_pending = 0;
// lattice state and coefficients: LUT RAMs (see "lattice filter" below)
reg         m_DDIS = 0, m_OLDE = 0, m_OLDP = 0, m_RDB_clr = 0, m_RDB_cmd = 0, m_RDB_flag = 0;
reg         m_RST_cmd = 0, m_SXT_cmd = 0, m_RSn_last = 0, m_SPEN = 0, m_TALK = 0, m_TALK_last = 0;
reg         m_TALKD = 0, m_TALKD_last = 0, m_UF = 0, m_WSn_last = 0;
reg         m_bl_last = 0, m_be_last = 0, m_inhibit = 0, m_io_ready = 0, m_irq_pin = 0, m_irq_clr = 0;
reg         f_voiced = 0, f_unvoiced = 0, f_repeat = 0, f_zero = 0, f_stop = 0;
reg         m_pitch_zero = 0, m_zpar = 0, m_uv_zpar = 0;
reg  [7:0]  m_WR_reg = 0, m_DBO = 0;
reg  [12:0] m_RNG = 13'h1fff;
reg signed [14:0] m_exc = 0, m_prev_energy = 0, m_cur_energy = 0, m_cur_pitch = 0, this_sample = 0;

integer n0, n2, n4;
initial begin
    for (n0 = 0; n0 < 10; n0 = n0 + 1) begin
        new_k[n0] = (n0 < 4) ? 5'd0 : (n0 < 7) ? 5'd15 : 5'd7;
        tmp_k[n0] = new_k[n0];
    end
end

wire PHI3 = phictr[1] | phictr[0];
wire PHI4 = ~phictr[1] | phictr[0];
wire m_RST = m_RST_cmd | (~I_WSn & ~I_RSn);
wire bl = m_FIFO_ptr > 8'd64;
wire be = m_FIFO_ptr == 8'd128;
wire ws_fall = m_WSn_last & ~I_WSn & I_RSn;

// ---------------------------------------------------------------- outputs
assign O_DBUS = m_DBO;
assign O_RDYn = ~(m_io_ready | ~m_DDIS);
assign O_INTn = ~m_irq_pin;
assign O_M0 = 1'b1, O_M1 = 1'b1, O_ADD8 = 1'b1, O_ADD4 = 1'b1, O_ADD2 = 1'b1, O_ADD1 = 1'b1;
assign O_ROMCLK = ~phictr[1];
assign O_T11 = 1'b0, O_IO = 1'b0, O_PRMOUT = 1'b1;     // serial out not used on System 2
// wrap to 15 bits (the register already is), then clip to the analog window [-2048, 2047]
assign O_SPKR = (this_sample > 15'sd2047) ? 14'sd2047 : (this_sample < -15'sd2048) ? -14'sd2048 : this_sample[13:0];

// ---------------------------------------------------------------- FIFO: 128 bits, circular, 8 banks
// logical bit L (L = 0 is the oldest, the VHDL's m_FIFO(127)) is physical bit (head + L) mod 128,
// in bank P[2:0], row P[6:3].
reg  [6:0] head = 0;
wire [6:0] fill  = 7'd0 - m_FIFO_ptr[6:0];          // 128 - empty (mod 128), the first free bit
wire [6:0] wpos  = head + fill;
reg        fifo_wr;                                // set by the parser logic below
wire [7:0] rd;                                     // bank b's bit at the head's row
genvar g;
generate for (g = 0; g < 8; g = g + 1) begin : banks
    // bank g: physical bits P with P[2:0] == g, at row P[6:3]
    reg  [15:0] mem = 16'd0;
    wire [3:0]  rrow = head[6:3] + ((g < head[2:0]) ? 4'd1 : 4'd0);
    wire [3:0]  wrow = wpos[6:3] + ((g < wpos[2:0]) ? 4'd1 : 4'd0);
    wire [2:0]  j    = g - wpos[2:0];              // this bank's offset within the byte
    assign rd[g] = mem[rrow];
    always @(posedge clk) if (ena && fifo_wr) mem[wrow] <= m_WR_reg[3'd7 - j];
end endgenerate
// logical bit k (0 = oldest) is in bank (head + k) mod 8
wire [7:0] lbit;
generate for (g = 0; g < 8; g = g + 1) begin : rot
    assign lbit[g] = rd[(head[2:0] + g) & 3'd7];
end endgenerate
// top n bits, MSB = logical bit 0
wire [3:0] f_e  = { lbit[0], lbit[1], lbit[2], lbit[3] };
wire [5:0] f_p  = { lbit[1], lbit[2], lbit[3], lbit[4], lbit[5], lbit[6] };
wire [4:0] f_k5 = { lbit[0], lbit[1], lbit[2], lbit[3], lbit[4] };
wire [4:0] f_k4 = { 1'b0, lbit[0], lbit[1], lbit[2], lbit[3] };
wire [4:0] f_k3 = { 2'b0, lbit[0], lbit[1], lbit[2] };

// ---------------------------------------------------------------- timing generator
always @(posedge clk) if (ena) begin
    phictr <= phictr + 2'd1;
    if (phictr == 2'd3) begin
        m_T <= (m_T == 5'd20) ? 5'd1 : m_T + 5'd1;
        if (m_T == 5'd16 && m_PC != 4'd12) begin
            m_cycA <= ~m_cycA;
            m_cycB <=  m_cycA;
        end
        if (m_cycA && m_T == 5'd16 && m_PC == 4'd12) begin
            m_PC <= 4'd0;
            m_IC <= m_IC + 3'd1;
        end else if (m_cycB && m_T == 5'd16)
            m_PC <= m_PC + 4'd1;
    end
end

// ---------------------------------------------------------------- small processes
always @(posedge clk) if (ena) begin
    // p_READY
    m_io_ready <= !(m_FIFO_ptr < 8'd8);
    // p_RDBF
    if (m_RDB_clr || m_RST) m_RDB_flag <= 1'b0;
    else if (m_RDB_cmd)     m_RDB_flag <= 1'b1;
    // p_IRQ
    m_bl_last   <= bl;
    m_be_last   <= be;
    m_TALK_last <= m_TALK;
    if ((m_TALK_last && !m_TALK) || (!m_bl_last && bl) || (!m_be_last && be)) m_irq_pin <= 1'b1;
    else if (m_irq_clr || m_RST)                                              m_irq_pin <= 1'b0;
    // p_PRNG
    if (m_RST) m_RNG <= 13'h1fff;
    else if (phictr == 2'd3 && m_TALKD) m_RNG <= { m_RNG[11:0], m_RNG[12] ^ m_RNG[3] ^ m_RNG[2] ^ m_RNG[0] };
    // p_PITCH
    if (m_TALKD) begin
        if (m_cycA && m_IC == 3'd7 && m_PC == 4'd12 && m_T == 5'd20 && !PHI3 && m_inhibit) m_pitch_zero <= 1'b1;
        else if (m_cycB && m_IC == 3'd0 && m_PC == 4'd0 && m_T == 5'd20 && !PHI3)          m_pitch_zero <= 1'b0;
        if (phictr == 2'd3 && m_T == 5'd16) begin
            if (($signed({7'd0, m_pitch_count}) + 16'sd1 < $signed({ {1{m_cur_pitch[14]}}, m_cur_pitch })) && !m_pitch_zero)
                m_pitch_count <= m_pitch_count + 9'd1;
            else
                m_pitch_count <= 9'd0;
        end
    end
    // p_RDSEL
    m_RSn_last <= I_RSn;
    m_irq_clr  <= 1'b0;
    if (m_RSn_last && !I_RSn && I_WSn) begin
        if (m_RDB_flag) begin
            m_RDB_clr <= 1'b1;
            m_DBO     <= 8'd0;
        end else begin
            m_RDB_clr <= 1'b0;
            m_irq_clr <= 1'b1;
            m_DBO     <= { m_TALKD | m_SPEN, bl, be, 5'b00000 };
        end
    end
    // p_EXDAT
    if (m_T == 5'd17 && !PHI3) begin
        if (m_OLDP)                       m_exc <= m_RNG[0] ? -15'sd64 : 15'sd64;
        else if (m_pitch_count > 9'd51)   m_exc <= 15'sd0;
        else                              m_exc <= { 8'd0, chirptable(m_pitch_count[5:0]) };
    end
    // p_SPEN
    if (m_RST || m_UF) m_SPEN <= 1'b0;
    else if (f_stop && m_cycA && m_IC == 3'd0 && m_PC == 4'd12 && m_T == 5'd19 && !PHI3) m_SPEN <= 1'b0;
    else if (m_bl_last && !bl && !m_SPEN && !m_UF_stop) m_SPEN <= 1'b1;
    // p_UF_STOP
    if (m_RST || m_SXT_cmd) m_UF_stop <= 1'b0;
    else if (m_UF)          m_UF_stop <= 1'b1;
    // p_PREV
    if (m_RST || m_SXT_cmd || (m_WR_pending && m_DDIS && !m_SPEN && m_bl_last && !bl)) begin
        m_OLDE <= 1'b1;
        m_OLDP <= 1'b1;
    end else if (m_TALKD && m_cycA && m_IC == 3'd7 && m_PC == 4'd12 && m_T == 5'd20 && !PHI4) begin
        m_OLDE <= (new_e == 4'd0);
        m_OLDP <= (new_p == 7'd0);
    end
    // p_TALKD
    if (m_RST) begin
        m_TALK  <= 1'b0;
        m_TALKD <= 1'b0;
    end else if (m_cycA && m_IC == 3'd7 && m_PC == 4'd12 && m_T == 5'd16 && !PHI3) begin
        if (!m_TALK && m_SPEN) m_TALK <= 1'b1;
        m_TALKD <= m_TALK;
    end else if (m_IC == 3'd0 && m_PC == 4'd12 && !m_SPEN)
        m_TALK <= 1'b0;
    // p_CMD
    if (ws_fall) begin
        m_RDB_cmd <= 1'b0;
        m_RST_cmd <= 1'b0;
        m_SXT_cmd <= 1'b0;
        if (!m_DDIS) case (I_DBUS[6:4])
            3'b001: m_RDB_cmd <= 1'b1;
            3'b110: m_SXT_cmd <= 1'b1;
            3'b111: m_RST_cmd <= 1'b1;
            default: ;
        endcase
    end
    // p_DDIS
    m_TALKD_last <= m_TALKD;
    if (m_RST || (m_TALKD_last && !m_TALKD)) m_DDIS <= 1'b0;
    else if (m_SXT_cmd)                      m_DDIS <= 1'b1;
    // p_INHIBIT
    if (m_RST) m_inhibit <= 1'b1;
    else if (m_cycA && m_IC == 3'd0 && m_PC == 4'd12 && m_T == 5'd19 && !PHI3 && m_TALKD)
        m_inhibit <= (!m_OLDP && tmp_p == 7'd0) || (m_OLDP && tmp_p != 7'd0) ||
                     (m_OLDE && tmp_e != 4'd0)  || (m_OLDP && tmp_e == 4'd0);
    // p_ZPAR (the VHDL's "m_SXT_cmd <= '1'" is a comparison and always true)
    if (m_RST || !m_DDIS || (ws_fall && m_DDIS && !m_SPEN && m_FIFO_ptr > 8'd64 && m_FIFO_ptr < 8'd73)) begin
        m_zpar    <= 1'b1;
        m_uv_zpar <= 1'b1;
    end
    if (m_cycA && m_IC == 3'd0 && m_PC == 4'd12 && m_T == 5'd19 && !PHI3 && m_TALKD) begin
        m_zpar    <= 1'b0;
        m_uv_zpar <= (tmp_p == 7'd0) && (tmp_e != 4'd0) && (tmp_e != 4'd15);
    end
end

// ---------------------------------------------------------------- k coefficients
// k[0..9]: written by the interpolator, read by the interpolator and twice by the lattice.
// Three LUT RAM copies (one read port each), all written together. Never reset (as the VHDL).
wire [1:0]  icf    = interp_coeff(m_IC);
wire [3:0]  ki     = m_PC - 4'd2;
wire [3:0]  ju     = 4'd11 - m_T[3:0];      // lattice: u(j) <= u(j+1) - k(j)*x(j), T = 2..11
wire [3:0]  ix     = 4'd12 - m_T[3:0];      // lattice: x(i+1) <= x(i) + k(i)*u(i), T = 4..12
reg  signed [9:0] k_ri [0:15], k_ru [0:15], k_rx [0:15];
integer q;
initial for (q = 0; q < 16; q = q + 1) begin k_ri[q] = 0; k_ru[q] = 0; k_rx[q] = 0; end
reg         k_we;
reg  signed [9:0] k_wd;
always @(posedge clk) if (ena && k_we) begin
    k_ri[ki] <= k_wd; k_ru[ki] <= k_wd; k_rx[ki] <= k_wd;
end
wire signed [9:0]  k_cur = k_ri[ki];
wire signed [9:0]  k_ju  = k_ru[ju];
wire signed [9:0]  k_ix  = k_rx[ix];

// ---------------------------------------------------------------- parameter interpolator
wire signed [9:0]  k_tgt = ktable(ki, new_k[ki]);
wire signed [11:0] dk = k_tgt - k_cur;                      // fits: |difference| <= 1023
wire signed [11:0] de = $signed({8'd0, energytable(new_e)}) - m_cur_energy;   // low 12 bits
wire signed [11:0] dp = $signed({7'd0, pitchtable(new_p[5:0])}) - m_cur_pitch;
wire signed [11:0] dk_s = dk >>> icf;
wire signed [11:0] de_s = de >>> icf;
wire signed [11:0] dp_s = dp >>> icf;
wire        interp = !m_RST && m_cycB && m_T == 5'd20 && !PHI3 && m_TALKD;

always @(*) begin
    k_we = 1'b0;
    k_wd = k_cur + dk_s[9:0];
    if (interp && m_PC >= 4'd2 && m_PC <= 4'd11) begin
        if (m_PC >= 4'd6 && m_uv_zpar) begin k_we = 1'b1; k_wd = 10'sd0; end
        else if (!m_inhibit || m_IC == 3'd0) k_we = 1'b1;
    end
end

always @(posedge clk) if (ena) begin
    if (m_RST) begin
        m_cur_energy <= 15'sd0;
        m_cur_pitch  <= 15'sd0;
    end else if (interp) begin
        case (m_PC)
            4'd0: if (m_zpar) m_cur_energy <= 15'sd0;
                  else if (!m_inhibit || m_IC == 3'd0) m_cur_energy <= m_cur_energy + dp_ext(de_s);
            4'd1: if (m_zpar) m_cur_pitch <= 15'sd0;
                  else if (!m_inhibit || m_IC == 3'd0) m_cur_pitch <= m_cur_pitch + dp_ext(dp_s);
            default: ;
        endcase
    end
end
function signed [14:0] dp_ext(input signed [11:0] v); dp_ext = { {3{v[11]}}, v }; endfunction

// ---------------------------------------------------------------- lattice filter
// u(1..10) and x(1..9) in LUT RAMs, two read copies each; u(0) and x(0) in registers (both are
// also read and written at fixed points). A valid bit per entry stands in for the VHDL's reset of
// the whole array: after m_RST an entry reads 0 until it is written again.
reg  signed [14:0] u_r1 [0:15], u_r2 [0:15], x_r1 [0:15], x_r2 [0:15];
initial for (q = 0; q < 16; q = q + 1) begin u_r1[q] = 0; u_r2[q] = 0; x_r1[q] = 0; x_r2[q] = 0; end
reg  [10:0] u_ok = 0;
reg  [9:0]  x_ok = 0;
reg  signed [14:0] u0 = 0, x0 = 0;
wire [3:0]  ju1 = ju + 4'd1;
wire signed [14:0] u_ju1 = u_ok[ju1] ? u_r1[ju1] : 15'sd0;                // u(j+1), j+1 = 1..10
wire signed [14:0] u_ix  = (ix == 4'd0) ? u0 : (u_ok[ix] ? u_r2[ix] : 15'sd0);
wire signed [14:0] x_ju  = (ju == 4'd0) ? x0 : (x_ok[ju] ? x_r1[ju] : 15'sd0);
wire signed [14:0] x_ix  = (ix == 4'd0) ? x0 : (x_ok[ix] ? x_r2[ix] : 15'sd0);

wire signed [15:0] mm_u = mat_mul(k_ju, x_ju);
wire signed [15:0] mm_x = mat_mul(k_ix, u_ix);
wire signed [15:0] mm_e = mat_mul(m_prev_energy[9:0], 15'(m_exc * 64));
wire signed [15:0] u_new = u_ju1 - mm_u;
wire signed [15:0] x_new = x_ix + mm_x;

wire        lat   = !m_RST && m_TALKD && !PHI4;
wire        u_we  = lat && (m_T == 5'd1 || (m_T >= 5'd2 && m_T <= 5'd11 && ju != 4'd0));
wire [3:0]  u_wa  = (m_T == 5'd1) ? 4'd10 : ju;
wire signed [14:0] u_wd = (m_T == 5'd1) ? mm_e[14:0] : u_new[14:0];
wire        x_we  = lat && m_T >= 5'd4 && m_T <= 5'd12;
wire [3:0]  x_wa  = ix + 4'd1;

always @(posedge clk) if (ena) begin
    if (u_we) begin u_r1[u_wa] <= u_wd; u_r2[u_wa] <= u_wd; end
    if (x_we) begin x_r1[x_wa] <= x_new[14:0]; x_r2[x_wa] <= x_new[14:0]; end
end

always @(posedge clk) if (ena) begin
    if (m_RST) begin
        m_prev_energy <= 15'sd0;
        u_ok <= 11'd0;
        x_ok <= 10'd0;
        u0   <= 15'sd0;
        x0   <= 15'sd0;
    end else if (!m_TALKD) begin
        this_sample <= 15'sd0;
    end else if (!PHI4) begin
        if (u_we) u_ok[u_wa] <= 1'b1;
        if (x_we) x_ok[x_wa] <= 1'b1;
        if (m_T == 5'd2) m_prev_energy <= m_cur_energy;
        if (m_T == 5'd11) u0 <= u_new[14:0];                // u(0), T = 11
        if (m_T == 5'd12) begin
            x0          <= u0;
            this_sample <= u0;
        end
    end
end

// ---------------------------------------------------------------- FIFO and parameter parser
wire        new_frame_rst = m_RST || !m_DDIS ||
                            (ws_fall && m_DDIS && !m_SPEN && m_FIFO_ptr > 8'd64 && m_FIFO_ptr < 8'd73);
wire        parse = m_cycA && m_IC == 3'd0 && m_T == 5'd19 && !PHI3 && m_TALKD;
wire [2:0]  kb    = kbits(ki);
wire        k_take = (m_PC >= 4'd2 && m_PC <= 4'd5) ? (!f_repeat && (f_voiced || f_unvoiced))
                                                     : (!f_repeat && f_voiced);
wire [4:0]  k_field = (kb == 3'd5) ? f_k5 : (kb == 3'd4) ? f_k4 : f_k3;

always @(*) begin
    fifo_wr = 1'b0;
    if (!new_frame_rst && !parse && m_WR_pending) fifo_wr = 1'b1;     // the VHDL's final elsif
end

always @(posedge clk) if (ena) begin
    m_WSn_last <= I_WSn;
    m_UF       <= 1'b0;

    if (m_RST || !m_DDIS) begin
        m_FIFO_ptr <= 8'd128;
        m_WR_wait  <= 1'b0;
    end else if (m_DDIS && ws_fall) begin
        m_WR_reg <= { I_DBUS[0], I_DBUS[1], I_DBUS[2], I_DBUS[3], I_DBUS[4], I_DBUS[5], I_DBUS[6], I_DBUS[7] };
        if (m_FIFO_ptr > 8'd7) m_WR_pending <= 1'b1;
        else                   m_WR_wait    <= 1'b1;
    end

    if (m_WR_wait && !m_WR_pending && m_FIFO_ptr > 8'd7) begin
        m_WR_wait    <= 1'b0;
        m_WR_pending <= 1'b1;
    end

    if (new_frame_rst) begin
        new_e <= 4'd0;
        new_p <= 7'd0;
        for (n4 = 0; n4 < 10; n4 = n4 + 1) begin
            new_k[n4] <= (n4 < 4) ? 5'd0 : (n4 < 7) ? 5'd15 : 5'd7;
            tmp_k[n4] <= (n4 < 4) ? 5'd0 : (n4 < 7) ? 5'd15 : 5'd7;
        end
    end else if (parse) begin
        case (m_PC)
            4'd0: begin   // energy, 4 bits
                if (m_FIFO_ptr <= 8'd124) begin
                    m_FIFO_ptr <= m_FIFO_ptr + 8'd4;
                    head       <= head + 7'd4;
                    tmp_e      <= f_e;
                    if (f_e == 4'd0)       f_zero <= 1'b1;
                    else if (f_e == 4'd15) f_stop <= 1'b1;
                    else begin
                        f_zero   <= 1'b0;
                        f_stop   <= 1'b0;
                        f_voiced <= 1'b1;
                    end
                end else m_UF <= 1'b1;
            end
            4'd1: begin   // repeat 1 bit, pitch 6 bits
                if (!f_zero && !f_stop) begin
                    if (m_FIFO_ptr <= 8'd121) begin
                        m_FIFO_ptr <= m_FIFO_ptr + 8'd7;
                        head       <= head + 7'd7;
                        f_repeat   <= lbit[0];
                        tmp_p      <= { 1'b0, f_p };
                        if (f_p == 6'd0) begin
                            f_voiced   <= 1'b0;
                            f_unvoiced <= 1'b1;
                        end
                    end else m_UF <= 1'b1;
                end
            end
            4'd2, 4'd3, 4'd4, 4'd5, 4'd6, 4'd7, 4'd8, 4'd9, 4'd10, 4'd11: begin
                if (k_take) begin
                    if (m_FIFO_ptr <= 8'd128 - kb) begin
                        m_FIFO_ptr <= m_FIFO_ptr + kb;
                        head       <= head + kb;
                        tmp_k[ki]  <= k_field;
                    end else m_UF <= 1'b1;
                end
            end
            4'd12: begin
                f_voiced   <= 1'b0;
                f_unvoiced <= 1'b0;
                f_zero     <= 1'b0;
                f_stop     <= 1'b0;
                new_e      <= tmp_e;
                new_p      <= tmp_p;
                for (n2 = 0; n2 < 10; n2 = n2 + 1) new_k[n2] <= tmp_k[n2];
            end
            default: ;
        endcase
    end else if (m_WR_pending) begin
        m_WR_pending <= 1'b0;
        m_FIFO_ptr   <= m_FIFO_ptr - 8'd8;
    end
end

endmodule
