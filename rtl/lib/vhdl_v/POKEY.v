// Generated from rtl/lib/vhdl/POKEY.vhd by tools/vhdl2v.sh (GHDL 4.1 synthesis), for the open-source
// Yosys flow. The original VHDL, with its full header, is next to it in rtl/lib/vhdl.
//
// Copyright (c) MikeJ - May 2004
//
// All rights reserved
//
// Redistribution and use in source and synthezised forms, with or without
// modification, are permitted provided that the following conditions are met:
//
// Redistributions of source code must retain the above copyright notice,
// this list of conditions and the following disclaimer.
//
// Redistributions in synthesized form must reproduce the above copyright
// notice, this list of conditions and the following disclaimer in the
// documentation and/or other materials provided with the distribution.
//
// Neither the name of the author nor the names of other contributors may
// be used to endorse or promote products derived from this software without
// specific prior written permission.
//
// THIS CODE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
// AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT LIMITED TO,
// THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR A PARTICULAR
// PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE AUTHOR OR CONTRIBUTORS BE
// LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL, SPECIAL, EXEMPLARY, OR
// CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT LIMITED TO, PROCUREMENT OF
// SUBSTITUTE GOODS OR SERVICES; LOSS OF USE, DATA, OR PROFITS; OR BUSINESS
// INTERRUPTION) HOWEVER CAUSED AND ON ANY THEORY OF LIABILITY, WHETHER IN
// CONTRACT, STRICT LIABILITY, OR TORT (INCLUDING NEGLIGENCE OR OTHERWISE)
// ARISING IN ANY WAY OUT OF THE USE OF THIS SOFTWARE, EVEN IF ADVISED OF THE
// POSSIBILITY OF SUCH DAMAGE.

module POKEY
  (input  [3:0] ADDR,
   input  [7:0] DIN,
   input  RW_L,
   input  CS,
   input  CS_L,
   input  [7:0] PIN,
   input  ENA,
   input  CLK,
   output [7:0] DOUT,
   output DOUT_OE_L,
   output [5:0] AUDIO_OUT);
  wire we;
  wire oe;
  wire ena_64k_15k;
  reg [4:0] cnt_64k;
  wire ena_64k;
  reg [6:0] cnt_15k;
  wire ena_15k;
  reg [3:0] poly4;
  reg [4:0] poly5;
  reg [8:0] poly9;
  reg [16:0] poly17;
  wire poly_17_9;
  reg [31:0] audf;
  reg [31:0] audc;
  reg [7:0] audctl;
  wire potgo;
  wire [7:0] skctls;
  wire reset;
  wire [7:0] kbcode;
  wire [7:0] random;
  wire [7:0] serin;
  wire [7:0] irqst;
  wire [7:0] skstat;
  wire pot_fin;
  wire [7:0] pot_cnt;
  wire [63:0] pot_val;
  wire [7:0] pin_reg;
  wire [7:0] pin_reg_gated;
  wire [3:0] chan_ena;
  wire [3:0] tone_gen_div;
  reg [31:0] tone_gen_cnt;
  wire [3:0] tone_gen_div_mux;
  wire [3:0] tone_gen_zero;
  reg [31:0] tone_gen_zero_t;
  reg [3:0] chan_done_load;
  wire [3:0] audio_clock;
  wire [3:0] audio_sample;
  reg [3:0] tone_gen_final;
  reg [1:0] hp_capture;
  wire [3:0] channel_output;
  reg [3:0] poly4_hist;
  reg [3:0] poly5_hist;
  reg [3:0] poly917_hist;
  wire n21_o;
  wire n22_o;
  wire n23_o;
  wire n24_o;
  wire n25_o;
  wire n28_o;
  wire n29_o;
  wire n30_o;
  wire n32_o;
  wire n40_o;
  wire [4:0] n43_o;
  wire [4:0] n45_o;
  wire n48_o;
  wire n51_o;
  wire [6:0] n54_o;
  wire [6:0] n56_o;
  wire n59_o;
  wire n71_o;
  wire n72_o;
  wire [2:0] n78_o;
  wire n79_o;
  wire n80_o;
  wire n81_o;
  wire n82_o;
  wire [3:0] n83_o;
  wire [3:0] n84_o;
  wire n85_o;
  wire n86_o;
  wire n87_o;
  wire n88_o;
  wire [4:0] n89_o;
  wire n91_o;
  wire n94_o;
  wire n96_o;
  wire n97_o;
  wire n98_o;
  wire n99_o;
  wire [7:0] n100_o;
  wire [8:0] n101_o;
  wire n103_o;
  wire n106_o;
  wire n108_o;
  wire [7:0] n109_o;
  wire n110_o;
  wire n111_o;
  wire n112_o;
  wire n113_o;
  wire [6:0] n114_o;
  wire [3:0] n116_o;
  wire [4:0] n118_o;
  wire [8:0] n120_o;
  wire [16:0] n121_o;
  wire [16:0] n123_o;
  wire n144_o;
  wire [7:0] n145_o;
  wire n146_o;
  wire [7:0] n147_o;
  wire n148_o;
  wire n149_o;
  wire [7:0] n150_o;
  wire n155_o;
  wire n157_o;
  wire n159_o;
  wire n161_o;
  wire n163_o;
  wire n165_o;
  wire n167_o;
  wire n169_o;
  wire n171_o;
  wire n173_o;
  wire n175_o;
  wire n177_o;
  wire n179_o;
  wire n181_o;
  wire n183_o;
  wire [14:0] n184_o;
  wire [7:0] n185_o;
  reg [7:0] n186_o;
  wire [7:0] n187_o;
  reg [7:0] n188_o;
  wire [7:0] n189_o;
  reg [7:0] n190_o;
  wire [7:0] n191_o;
  reg [7:0] n192_o;
  wire [7:0] n193_o;
  reg [7:0] n194_o;
  wire [7:0] n195_o;
  reg [7:0] n196_o;
  wire [7:0] n197_o;
  reg [7:0] n198_o;
  wire [7:0] n199_o;
  reg [7:0] n200_o;
  reg [7:0] n201_o;
  reg n206_o;
  reg [7:0] n209_o;
  wire [31:0] n210_o;
  wire [31:0] n212_o;
  wire n218_o;
  wire [1:0] n234_o;
  wire n236_o;
  wire n239_o;
  wire [7:0] n247_o;
  wire n249_o;
  wire [7:0] n250_o;
  wire n252_o;
  wire [7:0] n253_o;
  wire n255_o;
  wire [7:0] n256_o;
  wire n258_o;
  wire [7:0] n259_o;
  wire n261_o;
  wire [7:0] n262_o;
  wire n264_o;
  wire [7:0] n265_o;
  wire n267_o;
  wire [7:0] n268_o;
  wire n270_o;
  wire n272_o;
  wire n274_o;
  wire n276_o;
  wire n278_o;
  wire n280_o;
  wire n282_o;
  wire n284_o;
  wire n286_o;
  wire [15:0] n287_o;
  reg [7:0] n291_o;
  wire [7:0] n293_o;
  wire n298_o;
  wire n299_o;
  wire n300_o;
  wire [7:0] n303_o;
  wire [7:0] n304_o;
  wire [7:0] n306_o;
  wire n312_o;
  wire n314_o;
  wire n316_o;
  wire n318_o;
  wire n323_o;
  wire n324_o;
  wire n325_o;
  wire n326_o;
  wire [7:0] n327_o;
  wire [7:0] n328_o;
  wire n329_o;
  wire n330_o;
  wire n331_o;
  wire n332_o;
  wire [7:0] n333_o;
  wire [7:0] n334_o;
  wire n335_o;
  wire n336_o;
  wire n337_o;
  wire n338_o;
  wire [7:0] n339_o;
  wire [7:0] n340_o;
  wire n341_o;
  wire n342_o;
  wire n343_o;
  wire n344_o;
  wire [7:0] n345_o;
  wire [7:0] n346_o;
  wire n347_o;
  wire n348_o;
  wire n349_o;
  wire n350_o;
  wire [7:0] n351_o;
  wire [7:0] n352_o;
  wire n353_o;
  wire n354_o;
  wire n355_o;
  wire n356_o;
  wire [7:0] n357_o;
  wire [7:0] n358_o;
  wire n359_o;
  wire n360_o;
  wire n361_o;
  wire n362_o;
  wire [7:0] n363_o;
  wire [7:0] n364_o;
  wire n365_o;
  wire n366_o;
  wire n367_o;
  wire n368_o;
  wire [7:0] n369_o;
  wire [7:0] n370_o;
  wire [63:0] n371_o;
  wire n375_o;
  wire [7:0] n377_o;
  wire n382_o;
  wire n384_o;
  wire n385_o;
  wire n386_o;
  wire n387_o;
  wire n389_o;
  wire n390_o;
  wire n391_o;
  wire [7:0] n398_o;
  wire n400_o;
  wire n401_o;
  wire n402_o;
  wire n405_o;
  wire [7:0] n406_o;
  wire n408_o;
  wire n409_o;
  wire n410_o;
  wire n413_o;
  wire [7:0] n414_o;
  wire n416_o;
  wire n417_o;
  wire n418_o;
  wire n421_o;
  wire [7:0] n422_o;
  wire n424_o;
  wire n425_o;
  wire n426_o;
  wire n429_o;
  wire n435_o;
  wire n438_o;
  wire n439_o;
  wire n440_o;
  wire n441_o;
  wire n442_o;
  wire n443_o;
  wire [1:0] n446_o;
  wire [1:0] n447_o;
  wire [1:0] n448_o;
  wire n450_o;
  wire n451_o;
  wire n452_o;
  wire n453_o;
  wire n454_o;
  wire n455_o;
  wire n456_o;
  wire n457_o;
  wire n458_o;
  wire [1:0] n461_o;
  wire [1:0] n462_o;
  wire [1:0] n463_o;
  wire [1:0] n464_o;
  wire [1:0] n465_o;
  wire n466_o;
  wire n469_o;
  wire n470_o;
  wire n471_o;
  wire n472_o;
  wire n473_o;
  wire n474_o;
  wire [1:0] n477_o;
  wire [1:0] n478_o;
  wire [1:0] n479_o;
  wire n481_o;
  wire n482_o;
  wire n483_o;
  wire n484_o;
  wire n485_o;
  wire n486_o;
  wire n487_o;
  wire n488_o;
  wire n489_o;
  wire [1:0] n492_o;
  wire [1:0] n493_o;
  wire [1:0] n494_o;
  wire [1:0] n495_o;
  wire [1:0] n496_o;
  wire [3:0] n497_o;
  wire n498_o;
  wire [7:0] n501_o;
  wire [3:0] n502_o;
  wire n503_o;
  wire n504_o;
  wire n505_o;
  wire [7:0] n507_o;
  wire [7:0] n510_o;
  wire [7:0] n511_o;
  wire [7:0] n512_o;
  wire n513_o;
  wire n514_o;
  wire [7:0] n519_o;
  wire n520_o;
  wire [3:0] n521_o;
  wire n522_o;
  wire [6:0] n523_o;
  wire n524_o;
  wire [7:0] n525_o;
  wire [3:0] n526_o;
  wire n527_o;
  wire [7:0] n530_o;
  wire [3:0] n531_o;
  wire n532_o;
  wire n533_o;
  wire n534_o;
  wire [7:0] n536_o;
  wire [7:0] n539_o;
  wire [7:0] n540_o;
  wire [7:0] n541_o;
  wire n542_o;
  wire n543_o;
  wire [7:0] n547_o;
  wire n548_o;
  wire [3:0] n549_o;
  wire n550_o;
  wire [6:0] n551_o;
  wire n552_o;
  wire [7:0] n553_o;
  wire [3:0] n554_o;
  wire n555_o;
  wire [7:0] n558_o;
  wire [3:0] n559_o;
  wire n560_o;
  wire n561_o;
  wire n562_o;
  wire [7:0] n564_o;
  wire [7:0] n567_o;
  wire [7:0] n568_o;
  wire [7:0] n569_o;
  wire n570_o;
  wire n571_o;
  wire [7:0] n575_o;
  wire n576_o;
  wire [3:0] n577_o;
  wire n578_o;
  wire [6:0] n579_o;
  wire n580_o;
  wire [7:0] n581_o;
  wire [3:0] n582_o;
  wire n583_o;
  wire [7:0] n586_o;
  wire [3:0] n587_o;
  wire n588_o;
  wire n589_o;
  wire n590_o;
  wire [7:0] n592_o;
  wire [7:0] n595_o;
  wire [7:0] n596_o;
  wire [7:0] n597_o;
  wire n598_o;
  wire n599_o;
  wire [7:0] n601_o;
  wire n602_o;
  wire [3:0] n603_o;
  wire n604_o;
  wire [6:0] n605_o;
  wire n606_o;
  wire [7:0] n607_o;
  wire [3:0] n608_o;
  wire [31:0] n610_o;
  wire [31:0] n612_o;
  wire [3:0] n614_o;
  wire n628_o;
  wire n629_o;
  wire n630_o;
  wire n631_o;
  wire n632_o;
  wire [1:0] n633_o;
  wire [1:0] n634_o;
  wire [1:0] n635_o;
  wire n636_o;
  wire n637_o;
  wire n638_o;
  wire n639_o;
  wire n640_o;
  wire [1:0] n641_o;
  wire [1:0] n642_o;
  wire [1:0] n643_o;
  wire [2:0] n647_o;
  wire n648_o;
  wire [3:0] n649_o;
  wire [2:0] n650_o;
  wire n651_o;
  wire [3:0] n652_o;
  wire [2:0] n653_o;
  wire [3:0] n654_o;
  wire n666_o;
  wire n667_o;
  wire n668_o;
  wire n669_o;
  wire n670_o;
  wire n671_o;
  wire n672_o;
  wire n673_o;
  wire n674_o;
  wire n675_o;
  wire n676_o;
  wire n677_o;
  wire n678_o;
  wire n679_o;
  wire n680_o;
  wire n681_o;
  wire n682_o;
  wire n683_o;
  wire n684_o;
  wire n685_o;
  wire n686_o;
  wire n687_o;
  wire n688_o;
  wire n689_o;
  wire n690_o;
  wire n691_o;
  wire n692_o;
  wire n693_o;
  wire n694_o;
  wire n695_o;
  wire n696_o;
  wire n697_o;
  wire n698_o;
  wire n699_o;
  wire n700_o;
  wire n701_o;
  wire n702_o;
  wire n703_o;
  wire n704_o;
  wire n705_o;
  wire n706_o;
  wire n707_o;
  wire n708_o;
  wire n709_o;
  wire n712_o;
  wire n713_o;
  wire n714_o;
  wire n716_o;
  wire n717_o;
  wire n718_o;
  wire [1:0] n719_o;
  wire n723_o;
  wire n724_o;
  wire n726_o;
  wire n727_o;
  wire n728_o;
  wire n729_o;
  wire n730_o;
  wire n731_o;
  wire n732_o;
  wire n734_o;
  wire n735_o;
  wire n736_o;
  wire n737_o;
  wire n738_o;
  wire n739_o;
  wire n740_o;
  wire n741_o;
  wire n742_o;
  wire n743_o;
  wire n744_o;
  wire n745_o;
  wire n746_o;
  wire n747_o;
  wire n748_o;
  wire n749_o;
  wire n750_o;
  wire n751_o;
  wire n752_o;
  wire n753_o;
  wire n754_o;
  wire n755_o;
  wire n756_o;
  wire n757_o;
  wire n758_o;
  wire n759_o;
  wire n760_o;
  wire n761_o;
  wire n762_o;
  wire n763_o;
  wire n764_o;
  wire n765_o;
  wire n766_o;
  wire n767_o;
  wire n768_o;
  wire n769_o;
  wire n770_o;
  wire [3:0] n771_o;
  wire [1:0] n773_o;
  wire n783_o;
  wire [3:0] n784_o;
  wire n785_o;
  wire [3:0] n786_o;
  wire [3:0] n788_o;
  wire [3:0] n789_o;
  wire n790_o;
  wire [3:0] n791_o;
  wire n792_o;
  wire [3:0] n793_o;
  wire [3:0] n795_o;
  wire [3:0] n796_o;
  wire n797_o;
  wire [3:0] n798_o;
  wire n799_o;
  wire [3:0] n800_o;
  wire [3:0] n802_o;
  wire [3:0] n803_o;
  wire n804_o;
  wire [3:0] n805_o;
  wire n806_o;
  wire [3:0] n807_o;
  wire [3:0] n809_o;
  wire [3:0] n810_o;
  wire [15:0] n811_o;
  wire [3:0] n812_o;
  wire [3:0] n815_o;
  wire [31:0] n819_o;
  wire [15:0] n820_o;
  wire [3:0] n821_o;
  wire [3:0] n824_o;
  wire [31:0] n828_o;
  wire [31:0] n829_o;
  wire [15:0] n830_o;
  wire [3:0] n831_o;
  wire [3:0] n834_o;
  wire [31:0] n838_o;
  wire [31:0] n839_o;
  wire [15:0] n840_o;
  wire [3:0] n841_o;
  wire [3:0] n844_o;
  wire [31:0] n848_o;
  wire [31:0] n849_o;
  wire [9:0] n850_o;
  wire [31:0] n851_o;
  wire n853_o;
  wire n855_o;
  wire [9:0] n857_o;
  wire [31:0] n858_o;
  wire [31:0] n860_o;
  wire [31:0] n862_o;
  wire [30:0] n863_o;
  wire [5:0] n864_o;
  wire n865_o;
  wire n866_o;
  wire [4:0] n867_o;
  wire [5:0] n868_o;
  wire [5:0] n870_o;
  wire [4:0] n881_o;
  reg [4:0] n882_q;
  wire n883_o;
  reg n884_q;
  wire [6:0] n885_o;
  reg [6:0] n886_q;
  wire n887_o;
  reg n888_q;
  wire [3:0] n889_o;
  reg [3:0] n890_q;
  wire [4:0] n891_o;
  reg [4:0] n892_q;
  wire [8:0] n893_o;
  reg [8:0] n894_q;
  wire [16:0] n895_o;
  reg [16:0] n896_q;
  wire [31:0] n897_o;
  reg [31:0] n898_q;
  wire [31:0] n899_o;
  reg [31:0] n900_q;
  wire [7:0] n901_o;
  reg [7:0] n902_q;
  reg n907_q;
  wire [7:0] n912_o;
  reg [7:0] n913_q;
  reg n914_q;
  reg [7:0] n915_q;
  reg [63:0] n916_q;
  reg [7:0] n917_q;
  wire [3:0] n918_o;
  wire [3:0] n919_o;
  reg [3:0] n920_q;
  wire [31:0] n921_o;
  reg [31:0] n922_q;
  wire [3:0] n923_o;
  wire [3:0] n924_o;
  wire [31:0] n925_o;
  reg [31:0] n926_q;
  wire [3:0] n927_o;
  reg [3:0] n928_q;
  wire [3:0] n929_o;
  wire [3:0] n930_o;
  wire [3:0] n931_o;
  reg [3:0] n932_q;
  wire [1:0] n933_o;
  reg [1:0] n934_q;
  wire [3:0] n935_o;
  wire [3:0] n936_o;
  reg [3:0] n937_q;
  wire [3:0] n938_o;
  reg [3:0] n939_q;
  wire [3:0] n940_o;
  reg [3:0] n941_q;
  wire [5:0] n942_o;
  reg [5:0] n943_q;
  wire [7:0] n945_data; // mem_rd
  wire [7:0] n947_data; // mem_rd
  wire [7:0] n949_data; // mem_rd
  wire [7:0] n951_data; // mem_rd
  assign DOUT = n293_o;
  assign DOUT_OE_L = n32_o;
  assign AUDIO_OUT = n943_q;
  /* rtl/lib/vhdl/POKEY.vhd:82:16  */
  assign we = n25_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:83:16  */
  assign oe = n30_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:85:16  */
  assign ena_64k_15k = n72_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:86:16  */
  always @*
    cnt_64k = n882_q; // (isignal)
  initial
    cnt_64k = 5'b00000;
  /* rtl/lib/vhdl/POKEY.vhd:87:16  */
  assign ena_64k = n884_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:88:16  */
  always @*
    cnt_15k = n886_q; // (isignal)
  initial
    cnt_15k = 7'b0000000;
  /* rtl/lib/vhdl/POKEY.vhd:89:16  */
  assign ena_15k = n888_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:91:16  */
  always @*
    poly4 = n890_q; // (isignal)
  initial
    poly4 = 4'b0001;
  /* rtl/lib/vhdl/POKEY.vhd:92:16  */
  always @*
    poly5 = n892_q; // (isignal)
  initial
    poly5 = 5'b00001;
  /* rtl/lib/vhdl/POKEY.vhd:93:16  */
  always @*
    poly9 = n894_q; // (isignal)
  initial
    poly9 = 9'b011111111;
  /* rtl/lib/vhdl/POKEY.vhd:94:16  */
  always @*
    poly17 = n896_q; // (isignal)
  initial
    poly17 = 17'b11111111101111111;
  /* rtl/lib/vhdl/POKEY.vhd:95:16  */
  assign poly_17_9 = n149_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:98:16  */
  always @*
    audf = n898_q; // (isignal)
  initial
    audf = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:99:16  */
  always @*
    audc = n900_q; // (isignal)
  initial
    audc = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:100:16  */
  always @*
    audctl = n902_q; // (isignal)
  initial
    audctl = 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:103:16  */
  assign potgo = n907_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:106:16  */
  assign skctls = n913_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:107:16  */
  assign reset = n239_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:109:16  */
  assign kbcode = 8'b11111111; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:110:16  */
  assign random = n150_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:111:16  */
  assign serin = 8'b11111111; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:112:16  */
  assign irqst = 8'b11110111; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:113:16  */
  assign skstat = 8'b11111111; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:115:16  */
  assign pot_fin = n914_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:116:16  */
  assign pot_cnt = n915_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:117:16  */
  assign pot_val = n916_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:118:16  */
  assign pin_reg = n917_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:119:16  */
  assign pin_reg_gated = n377_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:121:16  */
  assign chan_ena = n918_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:122:16  */
  assign tone_gen_div = n920_q; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:123:16  */
  always @*
    tone_gen_cnt = n922_q; // (isignal)
  initial
    tone_gen_cnt = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:124:16  */
  assign tone_gen_div_mux = n923_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:125:16  */
  assign tone_gen_zero = n924_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:126:16  */
  always @*
    tone_gen_zero_t = n926_q; // (isignal)
  initial
    tone_gen_zero_t = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:127:16  */
  always @*
    chan_done_load = n928_q; // (isignal)
  initial
    chan_done_load = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:132:16  */
  assign audio_clock = n929_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:133:16  */
  assign audio_sample = n930_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:134:16  */
  always @*
    tone_gen_final = n932_q; // (isignal)
  initial
    tone_gen_final = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:136:16  */
  always @*
    hp_capture = n934_q; // (isignal)
  initial
    hp_capture = 2'b00;
  /* rtl/lib/vhdl/POKEY.vhd:145:16  */
  assign channel_output = n935_o; // (signal)
  /* rtl/lib/vhdl/POKEY.vhd:245:16  */
  always @*
    poly4_hist = n937_q; // (isignal)
  initial
    poly4_hist = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:246:16  */
  always @*
    poly5_hist = n939_q; // (isignal)
  initial
    poly5_hist = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:247:16  */
  always @*
    poly917_hist = n941_q; // (isignal)
  initial
    poly917_hist = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:252:24  */
  assign n21_o = ~CS_L;
  /* rtl/lib/vhdl/POKEY.vhd:252:34  */
  assign n22_o = n21_o & CS;
  /* rtl/lib/vhdl/POKEY.vhd:252:46  */
  assign n23_o = ~RW_L;
  /* rtl/lib/vhdl/POKEY.vhd:252:41  */
  assign n24_o = n22_o & n23_o;
  /* rtl/lib/vhdl/POKEY.vhd:252:56  */
  assign n25_o = n24_o & ENA;
  /* rtl/lib/vhdl/POKEY.vhd:257:24  */
  assign n28_o = ~CS_L;
  /* rtl/lib/vhdl/POKEY.vhd:257:34  */
  assign n29_o = n28_o & CS;
  /* rtl/lib/vhdl/POKEY.vhd:257:41  */
  assign n30_o = n29_o & RW_L;
  /* rtl/lib/vhdl/POKEY.vhd:259:22  */
  assign n32_o = ~oe;
  /* rtl/lib/vhdl/POKEY.vhd:272:36  */
  assign n40_o = cnt_64k == 5'b00000;
  /* rtl/lib/vhdl/POKEY.vhd:276:52  */
  assign n43_o = cnt_64k - 5'b00001;
  /* rtl/lib/vhdl/POKEY.vhd:272:25  */
  assign n45_o = n40_o ? 5'b11011 : n43_o;
  /* rtl/lib/vhdl/POKEY.vhd:272:25  */
  assign n48_o = n40_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:280:36  */
  assign n51_o = cnt_15k == 7'b0000000;
  /* rtl/lib/vhdl/POKEY.vhd:284:52  */
  assign n54_o = cnt_15k - 7'b0000001;
  /* rtl/lib/vhdl/POKEY.vhd:280:25  */
  assign n56_o = n51_o ? 7'b1110001 : n54_o;
  /* rtl/lib/vhdl/POKEY.vhd:280:25  */
  assign n59_o = n51_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:291:27  */
  assign n71_o = audctl[0];
  /* rtl/lib/vhdl/POKEY.vhd:291:17  */
  assign n72_o = n71_o ? ena_15k : ena_64k;
  /* rtl/lib/vhdl/POKEY.vhd:336:47  */
  assign n78_o = poly4[2:0];
  /* rtl/lib/vhdl/POKEY.vhd:336:72  */
  assign n79_o = poly4[3];
  /* rtl/lib/vhdl/POKEY.vhd:336:85  */
  assign n80_o = poly4[2];
  /* rtl/lib/vhdl/POKEY.vhd:336:76  */
  assign n81_o = n79_o ^ n80_o;
  /* rtl/lib/vhdl/POKEY.vhd:336:62  */
  assign n82_o = ~n81_o;
  /* rtl/lib/vhdl/POKEY.vhd:336:60  */
  assign n83_o = {n78_o, n82_o};
  /* rtl/lib/vhdl/POKEY.vhd:337:47  */
  assign n84_o = poly5[3:0];
  /* rtl/lib/vhdl/POKEY.vhd:337:72  */
  assign n85_o = poly5[4];
  /* rtl/lib/vhdl/POKEY.vhd:337:85  */
  assign n86_o = poly5[2];
  /* rtl/lib/vhdl/POKEY.vhd:337:76  */
  assign n87_o = n85_o ^ n86_o;
  /* rtl/lib/vhdl/POKEY.vhd:337:62  */
  assign n88_o = ~n87_o;
  /* rtl/lib/vhdl/POKEY.vhd:337:60  */
  assign n89_o = {n84_o, n88_o};
  /* rtl/lib/vhdl/POKEY.vhd:340:43  */
  assign n91_o = poly9 == 9'b000000000;
  /* rtl/lib/vhdl/POKEY.vhd:340:33  */
  assign n94_o = n91_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:341:48  */
  assign n96_o = poly9[0];
  /* rtl/lib/vhdl/POKEY.vhd:341:61  */
  assign n97_o = poly9[5];
  /* rtl/lib/vhdl/POKEY.vhd:341:52  */
  assign n98_o = n96_o ^ n97_o;
  /* rtl/lib/vhdl/POKEY.vhd:341:65  */
  assign n99_o = n98_o ^ n94_o;
  /* rtl/lib/vhdl/POKEY.vhd:341:88  */
  assign n100_o = poly9[8:1];
  /* rtl/lib/vhdl/POKEY.vhd:341:81  */
  assign n101_o = {n99_o, n100_o};
  /* rtl/lib/vhdl/POKEY.vhd:344:44  */
  assign n103_o = poly17 == 17'b00000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:344:33  */
  assign n106_o = n103_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:345:62  */
  assign n108_o = poly17[0];
  /* rtl/lib/vhdl/POKEY.vhd:346:62  */
  assign n109_o = poly17[16:9];
  /* rtl/lib/vhdl/POKEY.vhd:347:62  */
  assign n110_o = poly17[8];
  /* rtl/lib/vhdl/POKEY.vhd:347:76  */
  assign n111_o = poly17[13];
  /* rtl/lib/vhdl/POKEY.vhd:347:66  */
  assign n112_o = n110_o ^ n111_o;
  /* rtl/lib/vhdl/POKEY.vhd:347:81  */
  assign n113_o = n112_o ^ n106_o;
  /* rtl/lib/vhdl/POKEY.vhd:348:62  */
  assign n114_o = poly17[7:1];
  /* rtl/lib/vhdl/POKEY.vhd:330:25  */
  assign n116_o = reset ? 4'b0001 : n83_o;
  /* rtl/lib/vhdl/POKEY.vhd:330:25  */
  assign n118_o = reset ? 5'b00001 : n89_o;
  /* rtl/lib/vhdl/POKEY.vhd:330:25  */
  assign n120_o = reset ? 9'b011111111 : n101_o;
  assign n121_o = {n108_o, n109_o, n113_o, n114_o};
  /* rtl/lib/vhdl/POKEY.vhd:330:25  */
  assign n123_o = reset ? 17'b11111111101111111 : n121_o;
  /* rtl/lib/vhdl/POKEY.vhd:360:27  */
  assign n144_o = audctl[7];
  /* rtl/lib/vhdl/POKEY.vhd:361:43  */
  assign n145_o = poly9[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:362:43  */
  assign n146_o = poly9[0];
  /* rtl/lib/vhdl/POKEY.vhd:364:44  */
  assign n147_o = poly17[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:365:44  */
  assign n148_o = poly17[0];
  /* rtl/lib/vhdl/POKEY.vhd:360:17  */
  assign n149_o = n144_o ? n146_o : n148_o;
  /* rtl/lib/vhdl/POKEY.vhd:360:17  */
  assign n150_o = n144_o ? n145_o : n147_o;
  /* rtl/lib/vhdl/POKEY.vhd:382:33  */
  assign n155_o = ADDR == 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:383:33  */
  assign n157_o = ADDR == 4'b0001;
  /* rtl/lib/vhdl/POKEY.vhd:384:33  */
  assign n159_o = ADDR == 4'b0010;
  /* rtl/lib/vhdl/POKEY.vhd:385:33  */
  assign n161_o = ADDR == 4'b0011;
  /* rtl/lib/vhdl/POKEY.vhd:386:33  */
  assign n163_o = ADDR == 4'b0100;
  /* rtl/lib/vhdl/POKEY.vhd:387:33  */
  assign n165_o = ADDR == 4'b0101;
  /* rtl/lib/vhdl/POKEY.vhd:388:33  */
  assign n167_o = ADDR == 4'b0110;
  /* rtl/lib/vhdl/POKEY.vhd:389:33  */
  assign n169_o = ADDR == 4'b0111;
  /* rtl/lib/vhdl/POKEY.vhd:390:33  */
  assign n171_o = ADDR == 4'b1000;
  /* rtl/lib/vhdl/POKEY.vhd:391:33  */
  assign n173_o = ADDR == 4'b1001;
  /* rtl/lib/vhdl/POKEY.vhd:392:33  */
  assign n175_o = ADDR == 4'b1010;
  /* rtl/lib/vhdl/POKEY.vhd:393:33  */
  assign n177_o = ADDR == 4'b1011;
  /* rtl/lib/vhdl/POKEY.vhd:395:33  */
  assign n179_o = ADDR == 4'b1101;
  /* rtl/lib/vhdl/POKEY.vhd:396:33  */
  assign n181_o = ADDR == 4'b1110;
  /* rtl/lib/vhdl/POKEY.vhd:397:33  */
  assign n183_o = ADDR == 4'b1111;
  assign n184_o = {n183_o, n181_o, n179_o, n177_o, n175_o, n173_o, n171_o, n169_o, n167_o, n165_o, n163_o, n161_o, n159_o, n157_o, n155_o};
  assign n185_o = audf[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n186_o = n185_o;
      15'b010000000000000: n186_o = n185_o;
      15'b001000000000000: n186_o = n185_o;
      15'b000100000000000: n186_o = n185_o;
      15'b000010000000000: n186_o = n185_o;
      15'b000001000000000: n186_o = n185_o;
      15'b000000100000000: n186_o = n185_o;
      15'b000000010000000: n186_o = n185_o;
      15'b000000001000000: n186_o = DIN;
      15'b000000000100000: n186_o = n185_o;
      15'b000000000010000: n186_o = n185_o;
      15'b000000000001000: n186_o = n185_o;
      15'b000000000000100: n186_o = n185_o;
      15'b000000000000010: n186_o = n185_o;
      15'b000000000000001: n186_o = n185_o;
      default: n186_o = n185_o;
    endcase
  assign n187_o = audf[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n188_o = n187_o;
      15'b010000000000000: n188_o = n187_o;
      15'b001000000000000: n188_o = n187_o;
      15'b000100000000000: n188_o = n187_o;
      15'b000010000000000: n188_o = n187_o;
      15'b000001000000000: n188_o = n187_o;
      15'b000000100000000: n188_o = n187_o;
      15'b000000010000000: n188_o = n187_o;
      15'b000000001000000: n188_o = n187_o;
      15'b000000000100000: n188_o = n187_o;
      15'b000000000010000: n188_o = DIN;
      15'b000000000001000: n188_o = n187_o;
      15'b000000000000100: n188_o = n187_o;
      15'b000000000000010: n188_o = n187_o;
      15'b000000000000001: n188_o = n187_o;
      default: n188_o = n187_o;
    endcase
  assign n189_o = audf[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n190_o = n189_o;
      15'b010000000000000: n190_o = n189_o;
      15'b001000000000000: n190_o = n189_o;
      15'b000100000000000: n190_o = n189_o;
      15'b000010000000000: n190_o = n189_o;
      15'b000001000000000: n190_o = n189_o;
      15'b000000100000000: n190_o = n189_o;
      15'b000000010000000: n190_o = n189_o;
      15'b000000001000000: n190_o = n189_o;
      15'b000000000100000: n190_o = n189_o;
      15'b000000000010000: n190_o = n189_o;
      15'b000000000001000: n190_o = n189_o;
      15'b000000000000100: n190_o = DIN;
      15'b000000000000010: n190_o = n189_o;
      15'b000000000000001: n190_o = n189_o;
      default: n190_o = n189_o;
    endcase
  assign n191_o = audf[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n192_o = n191_o;
      15'b010000000000000: n192_o = n191_o;
      15'b001000000000000: n192_o = n191_o;
      15'b000100000000000: n192_o = n191_o;
      15'b000010000000000: n192_o = n191_o;
      15'b000001000000000: n192_o = n191_o;
      15'b000000100000000: n192_o = n191_o;
      15'b000000010000000: n192_o = n191_o;
      15'b000000001000000: n192_o = n191_o;
      15'b000000000100000: n192_o = n191_o;
      15'b000000000010000: n192_o = n191_o;
      15'b000000000001000: n192_o = n191_o;
      15'b000000000000100: n192_o = n191_o;
      15'b000000000000010: n192_o = n191_o;
      15'b000000000000001: n192_o = DIN;
      default: n192_o = n191_o;
    endcase
  assign n193_o = audc[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n194_o = n193_o;
      15'b010000000000000: n194_o = n193_o;
      15'b001000000000000: n194_o = n193_o;
      15'b000100000000000: n194_o = n193_o;
      15'b000010000000000: n194_o = n193_o;
      15'b000001000000000: n194_o = n193_o;
      15'b000000100000000: n194_o = n193_o;
      15'b000000010000000: n194_o = DIN;
      15'b000000001000000: n194_o = n193_o;
      15'b000000000100000: n194_o = n193_o;
      15'b000000000010000: n194_o = n193_o;
      15'b000000000001000: n194_o = n193_o;
      15'b000000000000100: n194_o = n193_o;
      15'b000000000000010: n194_o = n193_o;
      15'b000000000000001: n194_o = n193_o;
      default: n194_o = n193_o;
    endcase
  assign n195_o = audc[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n196_o = n195_o;
      15'b010000000000000: n196_o = n195_o;
      15'b001000000000000: n196_o = n195_o;
      15'b000100000000000: n196_o = n195_o;
      15'b000010000000000: n196_o = n195_o;
      15'b000001000000000: n196_o = n195_o;
      15'b000000100000000: n196_o = n195_o;
      15'b000000010000000: n196_o = n195_o;
      15'b000000001000000: n196_o = n195_o;
      15'b000000000100000: n196_o = DIN;
      15'b000000000010000: n196_o = n195_o;
      15'b000000000001000: n196_o = n195_o;
      15'b000000000000100: n196_o = n195_o;
      15'b000000000000010: n196_o = n195_o;
      15'b000000000000001: n196_o = n195_o;
      default: n196_o = n195_o;
    endcase
  assign n197_o = audc[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n198_o = n197_o;
      15'b010000000000000: n198_o = n197_o;
      15'b001000000000000: n198_o = n197_o;
      15'b000100000000000: n198_o = n197_o;
      15'b000010000000000: n198_o = n197_o;
      15'b000001000000000: n198_o = n197_o;
      15'b000000100000000: n198_o = n197_o;
      15'b000000010000000: n198_o = n197_o;
      15'b000000001000000: n198_o = n197_o;
      15'b000000000100000: n198_o = n197_o;
      15'b000000000010000: n198_o = n197_o;
      15'b000000000001000: n198_o = DIN;
      15'b000000000000100: n198_o = n197_o;
      15'b000000000000010: n198_o = n197_o;
      15'b000000000000001: n198_o = n197_o;
      default: n198_o = n197_o;
    endcase
  assign n199_o = audc[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n200_o = n199_o;
      15'b010000000000000: n200_o = n199_o;
      15'b001000000000000: n200_o = n199_o;
      15'b000100000000000: n200_o = n199_o;
      15'b000010000000000: n200_o = n199_o;
      15'b000001000000000: n200_o = n199_o;
      15'b000000100000000: n200_o = n199_o;
      15'b000000010000000: n200_o = n199_o;
      15'b000000001000000: n200_o = n199_o;
      15'b000000000100000: n200_o = n199_o;
      15'b000000000010000: n200_o = n199_o;
      15'b000000000001000: n200_o = n199_o;
      15'b000000000000100: n200_o = n199_o;
      15'b000000000000010: n200_o = DIN;
      15'b000000000000001: n200_o = n199_o;
      default: n200_o = n199_o;
    endcase
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n201_o = audctl;
      15'b010000000000000: n201_o = audctl;
      15'b001000000000000: n201_o = audctl;
      15'b000100000000000: n201_o = audctl;
      15'b000010000000000: n201_o = audctl;
      15'b000001000000000: n201_o = audctl;
      15'b000000100000000: n201_o = DIN;
      15'b000000010000000: n201_o = audctl;
      15'b000000001000000: n201_o = audctl;
      15'b000000000100000: n201_o = audctl;
      15'b000000000010000: n201_o = audctl;
      15'b000000000001000: n201_o = audctl;
      15'b000000000000100: n201_o = audctl;
      15'b000000000000010: n201_o = audctl;
      15'b000000000000001: n201_o = audctl;
      default: n201_o = audctl;
    endcase
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n206_o = 1'b0;
      15'b010000000000000: n206_o = 1'b0;
      15'b001000000000000: n206_o = 1'b0;
      15'b000100000000000: n206_o = 1'b1;
      15'b000010000000000: n206_o = 1'b0;
      15'b000001000000000: n206_o = 1'b0;
      15'b000000100000000: n206_o = 1'b0;
      15'b000000010000000: n206_o = 1'b0;
      15'b000000001000000: n206_o = 1'b0;
      15'b000000000100000: n206_o = 1'b0;
      15'b000000000010000: n206_o = 1'b0;
      15'b000000000001000: n206_o = 1'b0;
      15'b000000000000100: n206_o = 1'b0;
      15'b000000000000010: n206_o = 1'b0;
      15'b000000000000001: n206_o = 1'b0;
      default: n206_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/POKEY.vhd:381:25  */
  always @*
    case (n184_o)
      15'b100000000000000: n209_o = DIN;
      15'b010000000000000: n209_o = skctls;
      15'b001000000000000: n209_o = skctls;
      15'b000100000000000: n209_o = skctls;
      15'b000010000000000: n209_o = skctls;
      15'b000001000000000: n209_o = skctls;
      15'b000000100000000: n209_o = skctls;
      15'b000000010000000: n209_o = skctls;
      15'b000000001000000: n209_o = skctls;
      15'b000000000100000: n209_o = skctls;
      15'b000000000010000: n209_o = skctls;
      15'b000000000001000: n209_o = skctls;
      15'b000000000000100: n209_o = skctls;
      15'b000000000000010: n209_o = skctls;
      15'b000000000000001: n209_o = skctls;
      default: n209_o = skctls;
    endcase
  assign n210_o = {n192_o, n190_o, n188_o, n186_o};
  assign n212_o = {n200_o, n198_o, n196_o, n194_o};
  /* rtl/lib/vhdl/POKEY.vhd:380:17  */
  assign n218_o = we ? n206_o : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:408:27  */
  assign n234_o = skctls[1:0];
  /* rtl/lib/vhdl/POKEY.vhd:408:40  */
  assign n236_o = n234_o == 2'b00;
  /* rtl/lib/vhdl/POKEY.vhd:408:17  */
  assign n239_o = n236_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:448:61  */
  assign n247_o = pot_val[63:56];
  /* rtl/lib/vhdl/POKEY.vhd:448:33  */
  assign n249_o = ADDR == 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:449:61  */
  assign n250_o = pot_val[55:48];
  /* rtl/lib/vhdl/POKEY.vhd:449:33  */
  assign n252_o = ADDR == 4'b0001;
  /* rtl/lib/vhdl/POKEY.vhd:450:61  */
  assign n253_o = pot_val[47:40];
  /* rtl/lib/vhdl/POKEY.vhd:450:33  */
  assign n255_o = ADDR == 4'b0010;
  /* rtl/lib/vhdl/POKEY.vhd:451:61  */
  assign n256_o = pot_val[39:32];
  /* rtl/lib/vhdl/POKEY.vhd:451:33  */
  assign n258_o = ADDR == 4'b0011;
  /* rtl/lib/vhdl/POKEY.vhd:452:61  */
  assign n259_o = pot_val[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:452:33  */
  assign n261_o = ADDR == 4'b0100;
  /* rtl/lib/vhdl/POKEY.vhd:453:61  */
  assign n262_o = pot_val[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:453:33  */
  assign n264_o = ADDR == 4'b0101;
  /* rtl/lib/vhdl/POKEY.vhd:454:61  */
  assign n265_o = pot_val[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:454:33  */
  assign n267_o = ADDR == 4'b0110;
  /* rtl/lib/vhdl/POKEY.vhd:455:61  */
  assign n268_o = pot_val[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:455:33  */
  assign n270_o = ADDR == 4'b0111;
  /* rtl/lib/vhdl/POKEY.vhd:456:33  */
  assign n272_o = ADDR == 4'b1000;
  /* rtl/lib/vhdl/POKEY.vhd:457:33  */
  assign n274_o = ADDR == 4'b1001;
  /* rtl/lib/vhdl/POKEY.vhd:458:33  */
  assign n276_o = ADDR == 4'b1010;
  /* rtl/lib/vhdl/POKEY.vhd:459:33  */
  assign n278_o = ADDR == 4'b1011;
  /* rtl/lib/vhdl/POKEY.vhd:460:33  */
  assign n280_o = ADDR == 4'b1100;
  /* rtl/lib/vhdl/POKEY.vhd:461:33  */
  assign n282_o = ADDR == 4'b1101;
  /* rtl/lib/vhdl/POKEY.vhd:462:33  */
  assign n284_o = ADDR == 4'b1110;
  /* rtl/lib/vhdl/POKEY.vhd:463:33  */
  assign n286_o = ADDR == 4'b1111;
  assign n287_o = {n286_o, n284_o, n282_o, n280_o, n278_o, n276_o, n274_o, n272_o, n270_o, n267_o, n264_o, n261_o, n258_o, n255_o, n252_o, n249_o};
  /* rtl/lib/vhdl/POKEY.vhd:447:25  */
  always @*
    case (n287_o)
      16'b1000000000000000: n291_o = skstat;
      16'b0100000000000000: n291_o = irqst;
      16'b0010000000000000: n291_o = serin;
      16'b0001000000000000: n291_o = 8'b11111111;
      16'b0000100000000000: n291_o = 8'b11111111;
      16'b0000010000000000: n291_o = random;
      16'b0000001000000000: n291_o = kbcode;
      16'b0000000100000000: n291_o = pin_reg_gated;
      16'b0000000010000000: n291_o = n268_o;
      16'b0000000001000000: n291_o = n265_o;
      16'b0000000000100000: n291_o = n262_o;
      16'b0000000000010000: n291_o = n259_o;
      16'b0000000000001000: n291_o = n256_o;
      16'b0000000000000100: n291_o = n253_o;
      16'b0000000000000010: n291_o = n250_o;
      16'b0000000000000001: n291_o = n247_o;
      default: n291_o = 8'b00000000;
    endcase
  /* rtl/lib/vhdl/POKEY.vhd:446:17  */
  assign n293_o = oe ? n291_o : 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:475:50  */
  assign n298_o = skctls[2];
  /* rtl/lib/vhdl/POKEY.vhd:475:40  */
  assign n299_o = ena_15k | n298_o;
  /* rtl/lib/vhdl/POKEY.vhd:475:62  */
  assign n300_o = ENA & n299_o;
  /* rtl/lib/vhdl/POKEY.vhd:476:44  */
  assign n303_o = pot_cnt + 8'b00000001;
  /* rtl/lib/vhdl/POKEY.vhd:475:17  */
  assign n304_o = n300_o ? n303_o : pot_cnt;
  /* rtl/lib/vhdl/POKEY.vhd:473:17  */
  assign n306_o = potgo ? 8'b00000000 : n304_o;
  /* rtl/lib/vhdl/POKEY.vhd:488:40  */
  assign n312_o = pot_cnt == 8'b11100100;
  /* rtl/lib/vhdl/POKEY.vhd:488:25  */
  assign n314_o = n312_o ? 1'b1 : pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:486:25  */
  assign n316_o = potgo ? 1'b0 : n314_o;
  /* rtl/lib/vhdl/POKEY.vhd:483:17  */
  assign n318_o = reset ? 1'b1 : n316_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n323_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n324_o = pin_reg[0];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n325_o = ~n324_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n326_o = n325_o & n323_o;
  assign n327_o = pot_val[63:56];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n328_o = n326_o ? pot_cnt : n327_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n329_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n330_o = pin_reg[1];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n331_o = ~n330_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n332_o = n331_o & n329_o;
  assign n333_o = pot_val[55:48];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n334_o = n332_o ? pot_cnt : n333_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n335_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n336_o = pin_reg[2];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n337_o = ~n336_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n338_o = n337_o & n335_o;
  assign n339_o = pot_val[47:40];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n340_o = n338_o ? pot_cnt : n339_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n341_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n342_o = pin_reg[3];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n343_o = ~n342_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n344_o = n343_o & n341_o;
  assign n345_o = pot_val[39:32];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n346_o = n344_o ? pot_cnt : n345_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n347_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n348_o = pin_reg[4];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n349_o = ~n348_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n350_o = n349_o & n347_o;
  assign n351_o = pot_val[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n352_o = n350_o ? pot_cnt : n351_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n353_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n354_o = pin_reg[5];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n355_o = ~n354_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n356_o = n355_o & n353_o;
  assign n357_o = pot_val[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n358_o = n356_o ? pot_cnt : n357_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n359_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n360_o = pin_reg[6];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n361_o = ~n360_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n362_o = n361_o & n359_o;
  assign n363_o = pot_val[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n364_o = n362_o ? pot_cnt : n363_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:37  */
  assign n365_o = ~pot_fin;
  /* rtl/lib/vhdl/POKEY.vhd:498:56  */
  assign n366_o = pin_reg[7];
  /* rtl/lib/vhdl/POKEY.vhd:498:60  */
  assign n367_o = ~n366_o;
  /* rtl/lib/vhdl/POKEY.vhd:498:44  */
  assign n368_o = n367_o & n365_o;
  assign n369_o = pot_val[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:498:25  */
  assign n370_o = n368_o ? pot_cnt : n369_o;
  assign n371_o = {n328_o, n334_o, n340_o, n346_o, n352_o, n358_o, n364_o, n370_o};
  /* rtl/lib/vhdl/POKEY.vhd:512:34  */
  // NanoSys2: ALLPOT follows the DIP switches whenever the chip is out of reset, as in MAME
  // (pokey_device::read, ALLPOT with an allpot callback), not only during a pot scan; see POKEY.vhd.
  assign n375_o = reset;
  /* rtl/lib/vhdl/POKEY.vhd:512:17  */
  assign n377_o = n375_o ? 8'b00000000 : pin_reg;
  /* rtl/lib/vhdl/POKEY.vhd:521:27  */
  assign n382_o = audctl[6];
  /* rtl/lib/vhdl/POKEY.vhd:528:17  */
  assign n384_o = n386_o ? 1'b1 : ena_64k_15k;
  /* rtl/lib/vhdl/POKEY.vhd:528:27  */
  assign n385_o = audctl[4];
  /* rtl/lib/vhdl/POKEY.vhd:528:17  */
  assign n386_o = n382_o & n385_o;
  /* rtl/lib/vhdl/POKEY.vhd:534:27  */
  assign n387_o = audctl[5];
  /* rtl/lib/vhdl/POKEY.vhd:541:17  */
  assign n389_o = n391_o ? 1'b1 : ena_64k_15k;
  /* rtl/lib/vhdl/POKEY.vhd:541:27  */
  assign n390_o = audctl[3];
  /* rtl/lib/vhdl/POKEY.vhd:541:17  */
  assign n391_o = n387_o & n390_o;
  /* rtl/lib/vhdl/POKEY.vhd:551:41  */
  assign n398_o = tone_gen_cnt[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:551:45  */
  assign n400_o = n398_o == 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:551:72  */
  assign n401_o = chan_ena[0];
  /* rtl/lib/vhdl/POKEY.vhd:551:59  */
  assign n402_o = n401_o & n400_o;
  /* rtl/lib/vhdl/POKEY.vhd:551:25  */
  assign n405_o = n402_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:551:41  */
  assign n406_o = tone_gen_cnt[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:551:45  */
  assign n408_o = n406_o == 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:551:72  */
  assign n409_o = chan_ena[1];
  /* rtl/lib/vhdl/POKEY.vhd:551:59  */
  assign n410_o = n409_o & n408_o;
  /* rtl/lib/vhdl/POKEY.vhd:551:25  */
  assign n413_o = n410_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:551:41  */
  assign n414_o = tone_gen_cnt[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:551:45  */
  assign n416_o = n414_o == 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:551:72  */
  assign n417_o = chan_ena[2];
  /* rtl/lib/vhdl/POKEY.vhd:551:59  */
  assign n418_o = n417_o & n416_o;
  /* rtl/lib/vhdl/POKEY.vhd:551:25  */
  assign n421_o = n418_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:551:41  */
  assign n422_o = tone_gen_cnt[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:551:45  */
  assign n424_o = n422_o == 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:551:72  */
  assign n425_o = chan_ena[3];
  /* rtl/lib/vhdl/POKEY.vhd:551:59  */
  assign n426_o = n425_o & n424_o;
  /* rtl/lib/vhdl/POKEY.vhd:551:25  */
  assign n429_o = n426_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/POKEY.vhd:572:35  */
  assign n435_o = audctl[4];
  /* rtl/lib/vhdl/POKEY.vhd:575:55  */
  assign n438_o = tone_gen_zero_t[29];
  /* rtl/lib/vhdl/POKEY.vhd:575:89  */
  assign n439_o = tone_gen_zero_t[21];
  /* rtl/lib/vhdl/POKEY.vhd:575:66  */
  assign n440_o = n439_o & n438_o;
  /* rtl/lib/vhdl/POKEY.vhd:575:119  */
  assign n441_o = chan_done_load[0];
  /* rtl/lib/vhdl/POKEY.vhd:575:123  */
  assign n442_o = ~n441_o;
  /* rtl/lib/vhdl/POKEY.vhd:575:100  */
  assign n443_o = n442_o & n440_o;
  assign n446_o = {1'b1, 1'b1};
  assign n447_o = {1'b0, 1'b0};
  /* rtl/lib/vhdl/POKEY.vhd:575:33  */
  assign n448_o = n443_o ? n446_o : n447_o;
  /* rtl/lib/vhdl/POKEY.vhd:580:61  */
  assign n450_o = tone_gen_zero[0];
  /* rtl/lib/vhdl/POKEY.vhd:582:67  */
  assign n451_o = tone_gen_zero_t[26];
  /* rtl/lib/vhdl/POKEY.vhd:582:93  */
  assign n452_o = chan_done_load[0];
  /* rtl/lib/vhdl/POKEY.vhd:582:75  */
  assign n453_o = ~n452_o;
  /* rtl/lib/vhdl/POKEY.vhd:582:71  */
  assign n454_o = n451_o & n453_o;
  /* rtl/lib/vhdl/POKEY.vhd:583:67  */
  assign n455_o = tone_gen_zero_t[18];
  /* rtl/lib/vhdl/POKEY.vhd:583:93  */
  assign n456_o = chan_done_load[1];
  /* rtl/lib/vhdl/POKEY.vhd:583:75  */
  assign n457_o = ~n456_o;
  /* rtl/lib/vhdl/POKEY.vhd:583:71  */
  assign n458_o = n455_o & n457_o;
  assign n461_o = {n458_o, n454_o};
  /* rtl/lib/vhdl/POKEY.vhd:572:25  */
  assign n462_o = n435_o ? n448_o : n461_o;
  assign n463_o = {1'b1, 1'b1};
  assign n464_o = {n450_o, 1'b1};
  /* rtl/lib/vhdl/POKEY.vhd:572:25  */
  assign n465_o = n435_o ? n464_o : n463_o;
  /* rtl/lib/vhdl/POKEY.vhd:589:35  */
  assign n466_o = audctl[3];
  /* rtl/lib/vhdl/POKEY.vhd:592:55  */
  assign n469_o = tone_gen_zero_t[13];
  /* rtl/lib/vhdl/POKEY.vhd:592:89  */
  assign n470_o = tone_gen_zero_t[5];
  /* rtl/lib/vhdl/POKEY.vhd:592:66  */
  assign n471_o = n470_o & n469_o;
  /* rtl/lib/vhdl/POKEY.vhd:592:119  */
  assign n472_o = chan_done_load[2];
  /* rtl/lib/vhdl/POKEY.vhd:592:123  */
  assign n473_o = ~n472_o;
  /* rtl/lib/vhdl/POKEY.vhd:592:100  */
  assign n474_o = n473_o & n471_o;
  assign n477_o = {1'b1, 1'b1};
  assign n478_o = {1'b0, 1'b0};
  /* rtl/lib/vhdl/POKEY.vhd:592:33  */
  assign n479_o = n474_o ? n477_o : n478_o;
  /* rtl/lib/vhdl/POKEY.vhd:597:61  */
  assign n481_o = tone_gen_zero[2];
  /* rtl/lib/vhdl/POKEY.vhd:599:67  */
  assign n482_o = tone_gen_zero_t[10];
  /* rtl/lib/vhdl/POKEY.vhd:599:93  */
  assign n483_o = chan_done_load[2];
  /* rtl/lib/vhdl/POKEY.vhd:599:75  */
  assign n484_o = ~n483_o;
  /* rtl/lib/vhdl/POKEY.vhd:599:71  */
  assign n485_o = n482_o & n484_o;
  /* rtl/lib/vhdl/POKEY.vhd:600:67  */
  assign n486_o = tone_gen_zero_t[2];
  /* rtl/lib/vhdl/POKEY.vhd:600:93  */
  assign n487_o = chan_done_load[3];
  /* rtl/lib/vhdl/POKEY.vhd:600:75  */
  assign n488_o = ~n487_o;
  /* rtl/lib/vhdl/POKEY.vhd:600:71  */
  assign n489_o = n486_o & n488_o;
  assign n492_o = {n489_o, n485_o};
  /* rtl/lib/vhdl/POKEY.vhd:589:25  */
  assign n493_o = n466_o ? n479_o : n492_o;
  assign n494_o = {1'b1, 1'b1};
  assign n495_o = {n481_o, 1'b1};
  /* rtl/lib/vhdl/POKEY.vhd:589:25  */
  assign n496_o = n466_o ? n495_o : n494_o;
  assign n497_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:608:46  */
  assign n498_o = n497_o[0];
  /* rtl/lib/vhdl/POKEY.vhd:611:64  */
  assign n501_o = audf[31:24];
  assign n502_o = {n496_o, n465_o};
  /* rtl/lib/vhdl/POKEY.vhd:612:48  */
  assign n503_o = n502_o[0];
  /* rtl/lib/vhdl/POKEY.vhd:612:72  */
  assign n504_o = chan_ena[0];
  /* rtl/lib/vhdl/POKEY.vhd:612:59  */
  assign n505_o = n504_o & n503_o;
  /* rtl/lib/vhdl/POKEY.vhd:614:72  */
  assign n507_o = tone_gen_cnt[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:614:76  */
  assign n510_o = n507_o - 8'b00000001;
  assign n511_o = tone_gen_cnt[31:24];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n512_o = n505_o ? n510_o : n511_o;
  assign n513_o = chan_done_load[0];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n514_o = n505_o ? 1'b0 : n513_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n519_o = n498_o ? n501_o : n512_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n520_o = n498_o ? 1'b1 : n514_o;
  assign n521_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:617:61  */
  assign n522_o = n521_o[0];
  /* rtl/lib/vhdl/POKEY.vhd:618:85  */
  assign n523_o = tone_gen_zero_t[30:24];
  /* rtl/lib/vhdl/POKEY.vhd:618:113  */
  assign n524_o = tone_gen_zero[0];
  /* rtl/lib/vhdl/POKEY.vhd:618:98  */
  assign n525_o = {n523_o, n524_o};
  assign n526_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:608:46  */
  assign n527_o = n526_o[1];
  /* rtl/lib/vhdl/POKEY.vhd:611:64  */
  assign n530_o = audf[23:16];
  assign n531_o = {n496_o, n465_o};
  /* rtl/lib/vhdl/POKEY.vhd:612:48  */
  assign n532_o = n531_o[1];
  /* rtl/lib/vhdl/POKEY.vhd:612:72  */
  assign n533_o = chan_ena[1];
  /* rtl/lib/vhdl/POKEY.vhd:612:59  */
  assign n534_o = n533_o & n532_o;
  /* rtl/lib/vhdl/POKEY.vhd:614:72  */
  assign n536_o = tone_gen_cnt[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:614:76  */
  assign n539_o = n536_o - 8'b00000001;
  assign n540_o = tone_gen_cnt[23:16];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n541_o = n534_o ? n539_o : n540_o;
  assign n542_o = chan_done_load[1];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n543_o = n534_o ? 1'b0 : n542_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n547_o = n527_o ? n530_o : n541_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n548_o = n527_o ? 1'b1 : n543_o;
  assign n549_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:617:61  */
  assign n550_o = n549_o[1];
  /* rtl/lib/vhdl/POKEY.vhd:618:85  */
  assign n551_o = tone_gen_zero_t[22:16];
  /* rtl/lib/vhdl/POKEY.vhd:618:113  */
  assign n552_o = tone_gen_zero[1];
  /* rtl/lib/vhdl/POKEY.vhd:618:98  */
  assign n553_o = {n551_o, n552_o};
  assign n554_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:608:46  */
  assign n555_o = n554_o[2];
  /* rtl/lib/vhdl/POKEY.vhd:611:64  */
  assign n558_o = audf[15:8];
  assign n559_o = {n496_o, n465_o};
  /* rtl/lib/vhdl/POKEY.vhd:612:48  */
  assign n560_o = n559_o[2];
  /* rtl/lib/vhdl/POKEY.vhd:612:72  */
  assign n561_o = chan_ena[2];
  /* rtl/lib/vhdl/POKEY.vhd:612:59  */
  assign n562_o = n561_o & n560_o;
  /* rtl/lib/vhdl/POKEY.vhd:614:72  */
  assign n564_o = tone_gen_cnt[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:614:76  */
  assign n567_o = n564_o - 8'b00000001;
  assign n568_o = tone_gen_cnt[15:8];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n569_o = n562_o ? n567_o : n568_o;
  assign n570_o = chan_done_load[2];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n571_o = n562_o ? 1'b0 : n570_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n575_o = n555_o ? n558_o : n569_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n576_o = n555_o ? 1'b1 : n571_o;
  assign n577_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:617:61  */
  assign n578_o = n577_o[2];
  /* rtl/lib/vhdl/POKEY.vhd:618:85  */
  assign n579_o = tone_gen_zero_t[14:8];
  /* rtl/lib/vhdl/POKEY.vhd:618:113  */
  assign n580_o = tone_gen_zero[2];
  /* rtl/lib/vhdl/POKEY.vhd:618:98  */
  assign n581_o = {n579_o, n580_o};
  assign n582_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:608:46  */
  assign n583_o = n582_o[3];
  /* rtl/lib/vhdl/POKEY.vhd:611:64  */
  assign n586_o = audf[7:0];
  assign n587_o = {n496_o, n465_o};
  /* rtl/lib/vhdl/POKEY.vhd:612:48  */
  assign n588_o = n587_o[3];
  /* rtl/lib/vhdl/POKEY.vhd:612:72  */
  assign n589_o = chan_ena[3];
  /* rtl/lib/vhdl/POKEY.vhd:612:59  */
  assign n590_o = n589_o & n588_o;
  /* rtl/lib/vhdl/POKEY.vhd:614:72  */
  assign n592_o = tone_gen_cnt[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:614:76  */
  assign n595_o = n592_o - 8'b00000001;
  assign n596_o = tone_gen_cnt[7:0];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n597_o = n590_o ? n595_o : n596_o;
  assign n598_o = chan_done_load[3];
  /* rtl/lib/vhdl/POKEY.vhd:612:33  */
  assign n599_o = n590_o ? 1'b0 : n598_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n601_o = n583_o ? n586_o : n597_o;
  /* rtl/lib/vhdl/POKEY.vhd:608:33  */
  assign n602_o = n583_o ? 1'b1 : n599_o;
  assign n603_o = {n493_o, n462_o};
  /* rtl/lib/vhdl/POKEY.vhd:617:61  */
  assign n604_o = n603_o[3];
  /* rtl/lib/vhdl/POKEY.vhd:618:85  */
  assign n605_o = tone_gen_zero_t[6:0];
  /* rtl/lib/vhdl/POKEY.vhd:618:113  */
  assign n606_o = tone_gen_zero[3];
  /* rtl/lib/vhdl/POKEY.vhd:618:98  */
  assign n607_o = {n605_o, n606_o};
  assign n608_o = {n604_o, n578_o, n550_o, n522_o};
  assign n610_o = {n519_o, n547_o, n575_o, n601_o};
  assign n612_o = {n525_o, n553_o, n581_o, n607_o};
  assign n614_o = {n602_o, n576_o, n548_o, n520_o};
  /* rtl/lib/vhdl/POKEY.vhd:626:27  */
  assign n628_o = audctl[4];
  /* rtl/lib/vhdl/POKEY.vhd:627:60  */
  assign n629_o = tone_gen_div[0];
  /* rtl/lib/vhdl/POKEY.vhd:628:60  */
  assign n630_o = tone_gen_div[1];
  /* rtl/lib/vhdl/POKEY.vhd:630:60  */
  assign n631_o = tone_gen_div[0];
  /* rtl/lib/vhdl/POKEY.vhd:631:60  */
  assign n632_o = tone_gen_div[1];
  assign n633_o = {n632_o, n631_o};
  assign n634_o = {n630_o, n629_o};
  /* rtl/lib/vhdl/POKEY.vhd:626:17  */
  assign n635_o = n628_o ? n634_o : n633_o;
  /* rtl/lib/vhdl/POKEY.vhd:634:27  */
  assign n636_o = audctl[3];
  /* rtl/lib/vhdl/POKEY.vhd:635:60  */
  assign n637_o = tone_gen_div[2];
  /* rtl/lib/vhdl/POKEY.vhd:636:60  */
  assign n638_o = tone_gen_div[3];
  /* rtl/lib/vhdl/POKEY.vhd:638:60  */
  assign n639_o = tone_gen_div[2];
  /* rtl/lib/vhdl/POKEY.vhd:639:60  */
  assign n640_o = tone_gen_div[3];
  assign n641_o = {n640_o, n639_o};
  assign n642_o = {n638_o, n637_o};
  /* rtl/lib/vhdl/POKEY.vhd:634:17  */
  assign n643_o = n636_o ? n642_o : n641_o;
  /* rtl/lib/vhdl/POKEY.vhd:649:51  */
  assign n647_o = poly4_hist[2:0];
  /* rtl/lib/vhdl/POKEY.vhd:649:73  */
  assign n648_o = poly4[3];
  /* rtl/lib/vhdl/POKEY.vhd:649:66  */
  assign n649_o = {n647_o, n648_o};
  /* rtl/lib/vhdl/POKEY.vhd:650:51  */
  assign n650_o = poly5_hist[2:0];
  /* rtl/lib/vhdl/POKEY.vhd:650:73  */
  assign n651_o = poly5[4];
  /* rtl/lib/vhdl/POKEY.vhd:650:66  */
  assign n652_o = {n650_o, n651_o};
  /* rtl/lib/vhdl/POKEY.vhd:651:53  */
  assign n653_o = poly917_hist[2:0];
  /* rtl/lib/vhdl/POKEY.vhd:651:66  */
  assign n654_o = {n653_o, poly_17_9};
  /* rtl/lib/vhdl/POKEY.vhd:682:43  */
  assign n666_o = poly5_hist[0];
  /* rtl/lib/vhdl/POKEY.vhd:683:43  */
  assign n667_o = poly4_hist[0];
  /* rtl/lib/vhdl/POKEY.vhd:684:45  */
  assign n668_o = poly917_hist[0];
  /* rtl/lib/vhdl/POKEY.vhd:687:36  */
  assign n669_o = audc[31];
  /* rtl/lib/vhdl/POKEY.vhd:687:40  */
  assign n670_o = ~n669_o;
  /* rtl/lib/vhdl/POKEY.vhd:688:74  */
  assign n671_o = tone_gen_div_mux[0];
  /* rtl/lib/vhdl/POKEY.vhd:688:54  */
  assign n672_o = n666_o & n671_o;
  /* rtl/lib/vhdl/POKEY.vhd:690:67  */
  assign n673_o = tone_gen_div_mux[0];
  /* rtl/lib/vhdl/POKEY.vhd:687:25  */
  assign n674_o = n670_o ? n672_o : n673_o;
  /* rtl/lib/vhdl/POKEY.vhd:694:36  */
  assign n675_o = audc[30];
  /* rtl/lib/vhdl/POKEY.vhd:694:25  */
  assign n676_o = n675_o ? n667_o : n668_o;
  /* rtl/lib/vhdl/POKEY.vhd:682:43  */
  assign n677_o = poly5_hist[1];
  /* rtl/lib/vhdl/POKEY.vhd:683:43  */
  assign n678_o = poly4_hist[1];
  /* rtl/lib/vhdl/POKEY.vhd:684:45  */
  assign n679_o = poly917_hist[1];
  /* rtl/lib/vhdl/POKEY.vhd:687:36  */
  assign n680_o = audc[23];
  /* rtl/lib/vhdl/POKEY.vhd:687:40  */
  assign n681_o = ~n680_o;
  /* rtl/lib/vhdl/POKEY.vhd:688:74  */
  assign n682_o = tone_gen_div_mux[1];
  /* rtl/lib/vhdl/POKEY.vhd:688:54  */
  assign n683_o = n677_o & n682_o;
  /* rtl/lib/vhdl/POKEY.vhd:690:67  */
  assign n684_o = tone_gen_div_mux[1];
  /* rtl/lib/vhdl/POKEY.vhd:687:25  */
  assign n685_o = n681_o ? n683_o : n684_o;
  /* rtl/lib/vhdl/POKEY.vhd:694:36  */
  assign n686_o = audc[22];
  /* rtl/lib/vhdl/POKEY.vhd:694:25  */
  assign n687_o = n686_o ? n678_o : n679_o;
  /* rtl/lib/vhdl/POKEY.vhd:682:43  */
  assign n688_o = poly5_hist[2];
  /* rtl/lib/vhdl/POKEY.vhd:683:43  */
  assign n689_o = poly4_hist[2];
  /* rtl/lib/vhdl/POKEY.vhd:684:45  */
  assign n690_o = poly917_hist[2];
  /* rtl/lib/vhdl/POKEY.vhd:687:36  */
  assign n691_o = audc[15];
  /* rtl/lib/vhdl/POKEY.vhd:687:40  */
  assign n692_o = ~n691_o;
  /* rtl/lib/vhdl/POKEY.vhd:688:74  */
  assign n693_o = tone_gen_div_mux[2];
  /* rtl/lib/vhdl/POKEY.vhd:688:54  */
  assign n694_o = n688_o & n693_o;
  /* rtl/lib/vhdl/POKEY.vhd:690:67  */
  assign n695_o = tone_gen_div_mux[2];
  /* rtl/lib/vhdl/POKEY.vhd:687:25  */
  assign n696_o = n692_o ? n694_o : n695_o;
  /* rtl/lib/vhdl/POKEY.vhd:694:36  */
  assign n697_o = audc[14];
  /* rtl/lib/vhdl/POKEY.vhd:694:25  */
  assign n698_o = n697_o ? n689_o : n690_o;
  /* rtl/lib/vhdl/POKEY.vhd:682:43  */
  assign n699_o = poly5_hist[3];
  /* rtl/lib/vhdl/POKEY.vhd:683:43  */
  assign n700_o = poly4_hist[3];
  /* rtl/lib/vhdl/POKEY.vhd:684:45  */
  assign n701_o = poly917_hist[3];
  /* rtl/lib/vhdl/POKEY.vhd:687:36  */
  assign n702_o = audc[7];
  /* rtl/lib/vhdl/POKEY.vhd:687:40  */
  assign n703_o = ~n702_o;
  /* rtl/lib/vhdl/POKEY.vhd:688:74  */
  assign n704_o = tone_gen_div_mux[3];
  /* rtl/lib/vhdl/POKEY.vhd:688:54  */
  assign n705_o = n699_o & n704_o;
  /* rtl/lib/vhdl/POKEY.vhd:690:67  */
  assign n706_o = tone_gen_div_mux[3];
  /* rtl/lib/vhdl/POKEY.vhd:687:25  */
  assign n707_o = n703_o ? n705_o : n706_o;
  /* rtl/lib/vhdl/POKEY.vhd:694:36  */
  assign n708_o = audc[6];
  /* rtl/lib/vhdl/POKEY.vhd:694:25  */
  assign n709_o = n708_o ? n700_o : n701_o;
  /* rtl/lib/vhdl/POKEY.vhd:722:52  */
  assign n712_o = tone_gen_final[0];
  /* rtl/lib/vhdl/POKEY.vhd:722:70  */
  assign n713_o = hp_capture[0];
  /* rtl/lib/vhdl/POKEY.vhd:722:56  */
  assign n714_o = n712_o ^ n713_o;
  /* rtl/lib/vhdl/POKEY.vhd:723:52  */
  assign n716_o = tone_gen_final[1];
  /* rtl/lib/vhdl/POKEY.vhd:723:70  */
  assign n717_o = hp_capture[1];
  /* rtl/lib/vhdl/POKEY.vhd:723:56  */
  assign n718_o = n716_o ^ n717_o;
  assign n719_o = tone_gen_final[3:2];
  /* rtl/lib/vhdl/POKEY.vhd:735:35  */
  assign n723_o = audctl[2];
  /* rtl/lib/vhdl/POKEY.vhd:735:39  */
  assign n724_o = ~n723_o;
  /* rtl/lib/vhdl/POKEY.vhd:738:44  */
  assign n726_o = tone_gen_div[2];
  /* rtl/lib/vhdl/POKEY.vhd:739:64  */
  assign n727_o = tone_gen_final[0];
  assign n728_o = hp_capture[0];
  /* rtl/lib/vhdl/POKEY.vhd:738:25  */
  assign n729_o = n726_o ? n727_o : n728_o;
  /* rtl/lib/vhdl/POKEY.vhd:735:25  */
  assign n730_o = n724_o ? 1'b1 : n729_o;
  /* rtl/lib/vhdl/POKEY.vhd:742:35  */
  assign n731_o = audctl[1];
  /* rtl/lib/vhdl/POKEY.vhd:742:39  */
  assign n732_o = ~n731_o;
  /* rtl/lib/vhdl/POKEY.vhd:745:44  */
  assign n734_o = tone_gen_div[3];
  /* rtl/lib/vhdl/POKEY.vhd:746:64  */
  assign n735_o = tone_gen_final[1];
  assign n736_o = hp_capture[1];
  /* rtl/lib/vhdl/POKEY.vhd:745:25  */
  assign n737_o = n734_o ? n735_o : n736_o;
  /* rtl/lib/vhdl/POKEY.vhd:742:25  */
  assign n738_o = n732_o ? 1'b1 : n737_o;
  /* rtl/lib/vhdl/POKEY.vhd:751:48  */
  assign n739_o = audio_clock[0];
  /* rtl/lib/vhdl/POKEY.vhd:752:52  */
  assign n740_o = audc[29];
  /* rtl/lib/vhdl/POKEY.vhd:753:88  */
  assign n741_o = tone_gen_final[0];
  /* rtl/lib/vhdl/POKEY.vhd:753:70  */
  assign n742_o = ~n741_o;
  /* rtl/lib/vhdl/POKEY.vhd:755:82  */
  assign n743_o = audio_sample[0];
  /* rtl/lib/vhdl/POKEY.vhd:752:41  */
  assign n744_o = n740_o ? n742_o : n743_o;
  assign n745_o = tone_gen_final[0];
  /* rtl/lib/vhdl/POKEY.vhd:751:33  */
  assign n746_o = n739_o ? n744_o : n745_o;
  /* rtl/lib/vhdl/POKEY.vhd:751:48  */
  assign n747_o = audio_clock[1];
  /* rtl/lib/vhdl/POKEY.vhd:752:52  */
  assign n748_o = audc[21];
  /* rtl/lib/vhdl/POKEY.vhd:753:88  */
  assign n749_o = tone_gen_final[1];
  /* rtl/lib/vhdl/POKEY.vhd:753:70  */
  assign n750_o = ~n749_o;
  /* rtl/lib/vhdl/POKEY.vhd:755:82  */
  assign n751_o = audio_sample[1];
  /* rtl/lib/vhdl/POKEY.vhd:752:41  */
  assign n752_o = n748_o ? n750_o : n751_o;
  assign n753_o = tone_gen_final[1];
  /* rtl/lib/vhdl/POKEY.vhd:751:33  */
  assign n754_o = n747_o ? n752_o : n753_o;
  /* rtl/lib/vhdl/POKEY.vhd:751:48  */
  assign n755_o = audio_clock[2];
  /* rtl/lib/vhdl/POKEY.vhd:752:52  */
  assign n756_o = audc[13];
  /* rtl/lib/vhdl/POKEY.vhd:753:88  */
  assign n757_o = tone_gen_final[2];
  /* rtl/lib/vhdl/POKEY.vhd:753:70  */
  assign n758_o = ~n757_o;
  /* rtl/lib/vhdl/POKEY.vhd:755:82  */
  assign n759_o = audio_sample[2];
  /* rtl/lib/vhdl/POKEY.vhd:752:41  */
  assign n760_o = n756_o ? n758_o : n759_o;
  assign n761_o = tone_gen_final[2];
  /* rtl/lib/vhdl/POKEY.vhd:751:33  */
  assign n762_o = n755_o ? n760_o : n761_o;
  /* rtl/lib/vhdl/POKEY.vhd:751:48  */
  assign n763_o = audio_clock[3];
  /* rtl/lib/vhdl/POKEY.vhd:752:52  */
  assign n764_o = audc[5];
  /* rtl/lib/vhdl/POKEY.vhd:753:88  */
  assign n765_o = tone_gen_final[3];
  /* rtl/lib/vhdl/POKEY.vhd:753:70  */
  assign n766_o = ~n765_o;
  /* rtl/lib/vhdl/POKEY.vhd:755:82  */
  assign n767_o = audio_sample[3];
  /* rtl/lib/vhdl/POKEY.vhd:752:41  */
  assign n768_o = n764_o ? n766_o : n767_o;
  assign n769_o = tone_gen_final[3];
  /* rtl/lib/vhdl/POKEY.vhd:751:33  */
  assign n770_o = n763_o ? n768_o : n769_o;
  assign n771_o = {n770_o, n762_o, n754_o, n746_o};
  assign n773_o = {n738_o, n730_o};
  /* rtl/lib/vhdl/POKEY.vhd:770:44  */
  assign n783_o = audc[28];
  /* rtl/lib/vhdl/POKEY.vhd:771:58  */
  assign n784_o = audc[27:24];
  /* rtl/lib/vhdl/POKEY.vhd:775:59  */
  assign n785_o = channel_output[0];
  /* rtl/lib/vhdl/POKEY.vhd:776:66  */
  assign n786_o = audc[27:24];
  /* rtl/lib/vhdl/POKEY.vhd:775:41  */
  assign n788_o = n785_o ? n786_o : 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:770:33  */
  assign n789_o = n783_o ? n784_o : n788_o;
  /* rtl/lib/vhdl/POKEY.vhd:770:44  */
  assign n790_o = audc[20];
  /* rtl/lib/vhdl/POKEY.vhd:771:58  */
  assign n791_o = audc[19:16];
  /* rtl/lib/vhdl/POKEY.vhd:775:59  */
  assign n792_o = channel_output[1];
  /* rtl/lib/vhdl/POKEY.vhd:776:66  */
  assign n793_o = audc[19:16];
  /* rtl/lib/vhdl/POKEY.vhd:775:41  */
  assign n795_o = n792_o ? n793_o : 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:770:33  */
  assign n796_o = n790_o ? n791_o : n795_o;
  /* rtl/lib/vhdl/POKEY.vhd:770:44  */
  assign n797_o = audc[12];
  /* rtl/lib/vhdl/POKEY.vhd:771:58  */
  assign n798_o = audc[11:8];
  /* rtl/lib/vhdl/POKEY.vhd:775:59  */
  assign n799_o = channel_output[2];
  /* rtl/lib/vhdl/POKEY.vhd:776:66  */
  assign n800_o = audc[11:8];
  /* rtl/lib/vhdl/POKEY.vhd:775:41  */
  assign n802_o = n799_o ? n800_o : 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:770:33  */
  assign n803_o = n797_o ? n798_o : n802_o;
  /* rtl/lib/vhdl/POKEY.vhd:770:44  */
  assign n804_o = audc[4];
  /* rtl/lib/vhdl/POKEY.vhd:771:58  */
  assign n805_o = audc[3:0];
  /* rtl/lib/vhdl/POKEY.vhd:775:59  */
  assign n806_o = channel_output[3];
  /* rtl/lib/vhdl/POKEY.vhd:776:66  */
  assign n807_o = audc[3:0];
  /* rtl/lib/vhdl/POKEY.vhd:775:41  */
  assign n809_o = n806_o ? n807_o : 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:770:33  */
  assign n810_o = n804_o ? n805_o : n809_o;
  assign n811_o = {n789_o, n796_o, n803_o, n810_o};
  /* rtl/lib/vhdl/POKEY.vhd:785:58  */
  assign n812_o = n811_o[15:12];
  /* rtl/lib/vhdl/POKEY.vhd:785:35  */
  assign n815_o = 4'b1111 - n812_o;
  /* rtl/lib/vhdl/POKEY.vhd:785:65  */
  assign n819_o = {24'b0, n945_data};  //  uext
  assign n820_o = {n789_o, n796_o, n803_o, n810_o};
  /* rtl/lib/vhdl/POKEY.vhd:785:94  */
  assign n821_o = n820_o[11:8];
  /* rtl/lib/vhdl/POKEY.vhd:785:71  */
  assign n824_o = 4'b1111 - n821_o;
  /* rtl/lib/vhdl/POKEY.vhd:785:65  */
  assign n828_o = {24'b0, n947_data};  //  uext
  /* rtl/lib/vhdl/POKEY.vhd:785:65  */
  assign n829_o = n819_o + n828_o;
  assign n830_o = {n789_o, n796_o, n803_o, n810_o};
  /* rtl/lib/vhdl/POKEY.vhd:786:58  */
  assign n831_o = n830_o[7:4];
  /* rtl/lib/vhdl/POKEY.vhd:786:35  */
  assign n834_o = 4'b1111 - n831_o;
  /* rtl/lib/vhdl/POKEY.vhd:786:29  */
  assign n838_o = {24'b0, n949_data};  //  uext
  /* rtl/lib/vhdl/POKEY.vhd:786:29  */
  assign n839_o = n829_o + n838_o;
  assign n840_o = {n789_o, n796_o, n803_o, n810_o};
  /* rtl/lib/vhdl/POKEY.vhd:786:94  */
  assign n841_o = n840_o[3:0];
  /* rtl/lib/vhdl/POKEY.vhd:786:71  */
  assign n844_o = 4'b1111 - n841_o;
  /* rtl/lib/vhdl/POKEY.vhd:786:65  */
  assign n848_o = {24'b0, n951_data};  //  uext
  /* rtl/lib/vhdl/POKEY.vhd:786:65  */
  assign n849_o = n839_o + n848_o;
  /* rtl/lib/vhdl/POKEY.vhd:785:25  */
  assign n850_o = n849_o[9:0];  // trunc
  /* rtl/lib/vhdl/POKEY.vhd:800:56  */
  assign n851_o = {22'b0, n850_o};  //  uext
  /* rtl/lib/vhdl/POKEY.vhd:800:56  */
  assign n853_o = $signed(n851_o) > $signed(32'b00000000000000000000000110000010);
  /* rtl/lib/vhdl/POKEY.vhd:800:49  */
  assign n855_o = n853_o & 1'b1;
  /* rtl/lib/vhdl/POKEY.vhd:800:25  */
  assign n857_o = n855_o ? 10'b0110000010 : n850_o;
  /* rtl/lib/vhdl/POKEY.vhd:807:73  */
  assign n858_o = {22'b0, n857_o};  //  uext
  /* rtl/lib/vhdl/POKEY.vhd:807:73  */
  assign n860_o = n858_o * 32'b00000000000000000000000000111100; // smul
  /* rtl/lib/vhdl/POKEY.vhd:807:79  */
  assign n862_o = n860_o / 32'b00000000000000000000001100111000; // sdiv
  /* rtl/lib/vhdl/POKEY.vhd:807:69  */
  assign n863_o = n862_o[30:0];  // trunc
  /* rtl/lib/vhdl/POKEY.vhd:807:57  */
  assign n864_o = n863_o[5:0];  // trunc
  /* rtl/lib/vhdl/POKEY.vhd:818:61  */
  assign n865_o = n864_o[5];
  /* rtl/lib/vhdl/POKEY.vhd:818:54  */
  assign n866_o = ~n865_o;
  /* rtl/lib/vhdl/POKEY.vhd:818:78  */
  assign n867_o = n864_o[4:0];
  /* rtl/lib/vhdl/POKEY.vhd:818:73  */
  assign n868_o = {n866_o, n867_o};
  /* rtl/lib/vhdl/POKEY.vhd:810:25  */
  assign n870_o = reset ? 6'b100000 : n868_o;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  assign n881_o = ENA ? n45_o : cnt_64k;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  always @(posedge CLK)
    n882_q <= n881_o;
  initial
    n882_q = 5'b00000;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  assign n883_o = ENA ? n48_o : ena_64k;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  always @(posedge CLK)
    n884_q <= n883_o;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  assign n885_o = ENA ? n56_o : cnt_15k;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  always @(posedge CLK)
    n886_q <= n885_o;
  initial
    n886_q = 7'b0000000;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  assign n887_o = ENA ? n59_o : ena_15k;
  /* rtl/lib/vhdl/POKEY.vhd:269:17  */
  always @(posedge CLK)
    n888_q <= n887_o;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  assign n889_o = ENA ? n116_o : poly4;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  always @(posedge CLK)
    n890_q <= n889_o;
  initial
    n890_q = 4'b0001;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  assign n891_o = ENA ? n118_o : poly5;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  always @(posedge CLK)
    n892_q <= n891_o;
  initial
    n892_q = 5'b00001;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  assign n893_o = ENA ? n120_o : poly9;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  always @(posedge CLK)
    n894_q <= n893_o;
  initial
    n894_q = 9'b011111111;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  assign n895_o = ENA ? n123_o : poly17;
  /* rtl/lib/vhdl/POKEY.vhd:328:17  */
  always @(posedge CLK)
    n896_q <= n895_o;
  initial
    n896_q = 17'b11111111101111111;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  assign n897_o = we ? n210_o : audf;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  always @(posedge CLK)
    n898_q <= n897_o;
  initial
    n898_q = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  assign n899_o = we ? n212_o : audc;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  always @(posedge CLK)
    n900_q <= n899_o;
  initial
    n900_q = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  assign n901_o = we ? n201_o : audctl;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  always @(posedge CLK)
    n902_q <= n901_o;
  initial
    n902_q = 8'b00000000;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  always @(posedge CLK)
    n907_q <= n218_o;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  assign n912_o = we ? n209_o : skctls;
  /* rtl/lib/vhdl/POKEY.vhd:371:17  */
  always @(posedge CLK)
    n913_q <= n912_o;
  /* rtl/lib/vhdl/POKEY.vhd:482:17  */
  always @(posedge CLK)
    n914_q <= n318_o;
  /* rtl/lib/vhdl/POKEY.vhd:472:17  */
  always @(posedge CLK)
    n915_q <= n306_o;
  /* rtl/lib/vhdl/POKEY.vhd:496:17  */
  always @(posedge CLK)
    n916_q <= n371_o;
  /* rtl/lib/vhdl/POKEY.vhd:263:17  */
  always @(posedge CLK)
    n917_q <= PIN;
  /* rtl/lib/vhdl/POKEY.vhd:263:17  */
  assign n918_o = {n389_o, n389_o, n384_o, n384_o};
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n919_o = ENA ? n608_o : tone_gen_div;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  always @(posedge CLK)
    n920_q <= n919_o;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n921_o = ENA ? n610_o : tone_gen_cnt;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  always @(posedge CLK)
    n922_q <= n921_o;
  initial
    n922_q = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n923_o = {n643_o, n635_o};
  assign n924_o = {n429_o, n421_o, n413_o, n405_o};
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n925_o = ENA ? n612_o : tone_gen_zero_t;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  always @(posedge CLK)
    n926_q <= n925_o;
  initial
    n926_q = 32'b00000000000000000000000000000000;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n927_o = ENA ? n614_o : chan_done_load;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  always @(posedge CLK)
    n928_q <= n927_o;
  initial
    n928_q = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:568:17  */
  assign n929_o = {n707_o, n696_o, n685_o, n674_o};
  assign n930_o = {n709_o, n698_o, n687_o, n676_o};
  /* rtl/lib/vhdl/POKEY.vhd:728:17  */
  assign n931_o = ENA ? n771_o : tone_gen_final;
  /* rtl/lib/vhdl/POKEY.vhd:728:17  */
  always @(posedge CLK)
    n932_q <= n931_o;
  initial
    n932_q = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:728:17  */
  assign n933_o = ENA ? n773_o : hp_capture;
  /* rtl/lib/vhdl/POKEY.vhd:728:17  */
  always @(posedge CLK)
    n934_q <= n933_o;
  initial
    n934_q = 2'b00;
  /* rtl/lib/vhdl/POKEY.vhd:728:17  */
  assign n935_o = {n719_o, n718_o, n714_o};
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  assign n936_o = ENA ? n649_o : poly4_hist;
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  always @(posedge CLK)
    n937_q <= n936_o;
  initial
    n937_q = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  assign n938_o = ENA ? n652_o : poly5_hist;
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  always @(posedge CLK)
    n939_q <= n938_o;
  initial
    n939_q = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  assign n940_o = ENA ? n654_o : poly917_hist;
  /* rtl/lib/vhdl/POKEY.vhd:647:17  */
  always @(posedge CLK)
    n941_q <= n940_o;
  initial
    n941_q = 4'b0000;
  /* rtl/lib/vhdl/POKEY.vhd:767:17  */
  assign n942_o = ENA ? n870_o : n943_q;
  /* rtl/lib/vhdl/POKEY.vhd:767:17  */
  always @(posedge CLK)
    n943_q <= n942_o;
  reg [7:0] n944[15:0] ; // memory
  initial begin
    n944[15] = 8'b00000000;
    n944[14] = 8'b00001100;
    n944[13] = 8'b00011010;
    n944[12] = 8'b00100110;
    n944[11] = 8'b00111000;
    n944[10] = 8'b01000100;
    n944[9] = 8'b01010010;
    n944[8] = 8'b01011110;
    n944[7] = 8'b01110000;
    n944[6] = 8'b01111100;
    n944[5] = 8'b10001010;
    n944[4] = 8'b10010110;
    n944[3] = 8'b10101000;
    n944[2] = 8'b10110100;
    n944[1] = 8'b11000010;
    n944[0] = 8'b11001110;
    end
  assign n945_data = n944[n815_o];
  /* rtl/lib/vhdl/POKEY.vhd:785:35  */
  /* rtl/lib/vhdl/POKEY.vhd:785:34  */
  reg [7:0] n946[15:0] ; // memory
  initial begin
    n946[15] = 8'b00000000;
    n946[14] = 8'b00001100;
    n946[13] = 8'b00011010;
    n946[12] = 8'b00100110;
    n946[11] = 8'b00111000;
    n946[10] = 8'b01000100;
    n946[9] = 8'b01010010;
    n946[8] = 8'b01011110;
    n946[7] = 8'b01110000;
    n946[6] = 8'b01111100;
    n946[5] = 8'b10001010;
    n946[4] = 8'b10010110;
    n946[3] = 8'b10101000;
    n946[2] = 8'b10110100;
    n946[1] = 8'b11000010;
    n946[0] = 8'b11001110;
    end
  assign n947_data = n946[n824_o];
  /* rtl/lib/vhdl/POKEY.vhd:785:71  */
  /* rtl/lib/vhdl/POKEY.vhd:785:70  */
  reg [7:0] n948[15:0] ; // memory
  initial begin
    n948[15] = 8'b00000000;
    n948[14] = 8'b00001100;
    n948[13] = 8'b00011010;
    n948[12] = 8'b00100110;
    n948[11] = 8'b00111000;
    n948[10] = 8'b01000100;
    n948[9] = 8'b01010010;
    n948[8] = 8'b01011110;
    n948[7] = 8'b01110000;
    n948[6] = 8'b01111100;
    n948[5] = 8'b10001010;
    n948[4] = 8'b10010110;
    n948[3] = 8'b10101000;
    n948[2] = 8'b10110100;
    n948[1] = 8'b11000010;
    n948[0] = 8'b11001110;
    end
  assign n949_data = n948[n834_o];
  /* rtl/lib/vhdl/POKEY.vhd:786:35  */
  /* rtl/lib/vhdl/POKEY.vhd:786:34  */
  reg [7:0] n950[15:0] ; // memory
  initial begin
    n950[15] = 8'b00000000;
    n950[14] = 8'b00001100;
    n950[13] = 8'b00011010;
    n950[12] = 8'b00100110;
    n950[11] = 8'b00111000;
    n950[10] = 8'b01000100;
    n950[9] = 8'b01010010;
    n950[8] = 8'b01011110;
    n950[7] = 8'b01110000;
    n950[6] = 8'b01111100;
    n950[5] = 8'b10001010;
    n950[4] = 8'b10010110;
    n950[3] = 8'b10101000;
    n950[2] = 8'b10110100;
    n950[1] = 8'b11000010;
    n950[0] = 8'b11001110;
    end
  assign n951_data = n950[n844_o];
  /* rtl/lib/vhdl/POKEY.vhd:786:71  */
endmodule

