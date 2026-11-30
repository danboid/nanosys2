// Generated from rtl/lib/vhdl/T65/T65.vhd by tools/vhdl2v.sh (GHDL 4.1 synthesis), for the open-source
// Yosys flow. The original VHDL, with its full header, is next to it in rtl/lib/vhdl.
//
// Copyright (c) 2002...2015
//               Daniel Wallner (jesus <at> opencores <dot> org)
//               Mike Johnson   (mikej <at> fpgaarcade <dot> com)
//               Wolfgang Scherr (WoS <at> pin4 <dot> at>
//               Morten Leikvoll ()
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
// THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS "AS IS"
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

module t65_alu
  (input  [1:0] mode,
   input  bcd_en,
   input  [4:0] op,
   input  [7:0] busa,
   input  [7:0] busb,
   input  [7:0] p_in,
   output [7:0] p_out,
   output [7:0] q);
  wire adc_z;
  wire adc_c;
  wire adc_v;
  wire adc_n;
  wire [7:0] adc_q;
  wire sbc_z;
  wire sbc_c;
  wire sbc_v;
  wire sbc_n;
  wire [7:0] sbc_q;
  wire [7:0] sbx_q;
  wire [3:0] n3160_o;
  wire n3161_o;
  wire [4:0] n3162_o;
  wire [6:0] n3163_o;
  wire [3:0] n3164_o;
  wire [4:0] n3166_o;
  wire [6:0] n3167_o;
  wire [6:0] n3168_o;
  wire [3:0] n3169_o;
  wire n3170_o;
  wire [4:0] n3171_o;
  wire [6:0] n3172_o;
  wire [3:0] n3173_o;
  wire [4:0] n3175_o;
  wire [6:0] n3176_o;
  wire [6:0] n3177_o;
  wire [3:0] n3178_o;
  wire n3180_o;
  wire [3:0] n3181_o;
  wire n3183_o;
  wire n3184_o;
  wire n3187_o;
  wire [4:0] n3188_o;
  wire n3190_o;
  wire n3191_o;
  wire n3192_o;
  wire n3193_o;
  wire [5:0] n3194_o;
  wire [5:0] n3196_o;
  wire [5:0] n3197_o;
  wire [5:0] n3198_o;
  wire n3199_o;
  wire [6:0] n3200_o;
  wire n3201_o;
  wire [6:0] n3202_o;
  wire n3203_o;
  wire n3204_o;
  wire [3:0] n3205_o;
  wire [4:0] n3206_o;
  wire [6:0] n3207_o;
  wire [3:0] n3208_o;
  wire [4:0] n3210_o;
  wire [6:0] n3211_o;
  wire [6:0] n3212_o;
  wire n3213_o;
  wire n3214_o;
  wire n3215_o;
  wire n3216_o;
  wire n3217_o;
  wire n3218_o;
  wire n3219_o;
  wire n3220_o;
  wire n3221_o;
  wire [4:0] n3222_o;
  wire n3224_o;
  wire n3225_o;
  wire n3226_o;
  wire n3227_o;
  wire [5:0] n3228_o;
  wire [5:0] n3230_o;
  wire [5:0] n3231_o;
  wire [5:0] n3232_o;
  wire n3233_o;
  wire [6:0] n3234_o;
  wire n3235_o;
  wire [6:0] n3236_o;
  wire n3237_o;
  wire n3238_o;
  wire [6:0] n3239_o;
  wire [3:0] n3240_o;
  wire [6:0] n3241_o;
  wire [3:0] n3242_o;
  wire [7:0] n3243_o;
  wire n3254_o;
  wire n3256_o;
  wire n3257_o;
  wire n3259_o;
  wire n3260_o;
  wire n3262_o;
  wire n3263_o;
  wire n3265_o;
  wire n3266_o;
  wire n3268_o;
  wire n3269_o;
  wire n3271_o;
  wire n3272_o;
  wire n3275_o;
  wire n3277_o;
  wire n3278_o;
  wire n3279_o;
  wire [3:0] n3280_o;
  wire [4:0] n3281_o;
  wire [6:0] n3282_o;
  wire [3:0] n3283_o;
  wire [4:0] n3285_o;
  wire [5:0] n3286_o;
  wire [6:0] n3287_o;
  wire [6:0] n3288_o;
  wire [3:0] n3289_o;
  wire [4:0] n3291_o;
  wire [5:0] n3292_o;
  wire [3:0] n3293_o;
  wire n3294_o;
  wire [4:0] n3295_o;
  wire [5:0] n3296_o;
  wire [5:0] n3297_o;
  wire [3:0] n3298_o;
  wire n3300_o;
  wire [3:0] n3301_o;
  wire n3303_o;
  wire n3304_o;
  wire n3307_o;
  wire n3308_o;
  wire n3309_o;
  wire n3310_o;
  wire n3311_o;
  wire n3312_o;
  wire n3313_o;
  wire n3314_o;
  wire n3315_o;
  wire n3316_o;
  wire n3317_o;
  wire [3:0] n3318_o;
  wire [3:0] n3319_o;
  wire [7:0] n3320_o;
  wire n3321_o;
  wire n3322_o;
  wire n3323_o;
  wire [4:0] n3324_o;
  wire [4:0] n3326_o;
  wire [4:0] n3327_o;
  wire [4:0] n3328_o;
  wire [3:0] n3329_o;
  wire [4:0] n3331_o;
  wire [5:0] n3332_o;
  wire [3:0] n3333_o;
  wire n3334_o;
  wire n3335_o;
  wire [6:0] n3336_o;
  wire n3337_o;
  wire [4:0] n3338_o;
  wire [5:0] n3339_o;
  wire [5:0] n3340_o;
  wire n3341_o;
  wire [4:0] n3342_o;
  wire [4:0] n3344_o;
  wire [4:0] n3345_o;
  wire [4:0] n3346_o;
  wire n3347_o;
  wire [4:0] n3348_o;
  wire [4:0] n3349_o;
  wire n3350_o;
  wire n3351_o;
  wire [5:0] n3352_o;
  wire [5:0] n3353_o;
  wire [3:0] n3354_o;
  wire [6:0] n3355_o;
  wire [3:0] n3356_o;
  wire [7:0] n3357_o;
  wire [7:0] n3364_o;
  wire n3366_o;
  wire [7:0] n3367_o;
  wire n3369_o;
  wire [7:0] n3370_o;
  wire n3372_o;
  wire n3374_o;
  wire n3376_o;
  wire n3378_o;
  wire n3380_o;
  wire [6:0] n3381_o;
  wire [7:0] n3383_o;
  wire n3384_o;
  wire n3386_o;
  wire [6:0] n3387_o;
  wire n3388_o;
  wire [7:0] n3389_o;
  wire n3390_o;
  wire n3392_o;
  wire [6:0] n3393_o;
  wire [7:0] n3395_o;
  wire n3396_o;
  wire n3398_o;
  wire n3399_o;
  wire [6:0] n3400_o;
  wire [7:0] n3401_o;
  wire n3402_o;
  wire n3404_o;
  wire n3405_o;
  wire [6:0] n3406_o;
  wire [6:0] n3407_o;
  wire [6:0] n3408_o;
  wire [7:0] n3409_o;
  wire n3410_o;
  wire n3411_o;
  wire n3412_o;
  wire n3413_o;
  wire n3414_o;
  wire [3:0] n3415_o;
  wire [3:0] n3416_o;
  wire [3:0] n3417_o;
  wire n3419_o;
  wire [3:0] n3420_o;
  wire [3:0] n3422_o;
  wire [3:0] n3423_o;
  wire [3:0] n3424_o;
  wire [3:0] n3425_o;
  wire [3:0] n3426_o;
  wire [3:0] n3427_o;
  wire n3429_o;
  wire [3:0] n3430_o;
  wire [3:0] n3432_o;
  wire n3435_o;
  wire [3:0] n3436_o;
  wire [3:0] n3437_o;
  wire n3438_o;
  wire n3439_o;
  wire [7:0] n3440_o;
  wire [7:0] n3441_o;
  wire n3443_o;
  wire n3444_o;
  wire n3446_o;
  wire [7:0] n3448_o;
  wire n3450_o;
  wire [7:0] n3452_o;
  wire n3454_o;
  wire [14:0] n3455_o;
  wire n3456_o;
  reg n3457_o;
  wire n3458_o;
  reg n3459_o;
  wire n3461_o;
  reg [7:0] n3463_o;
  reg [7:0] n3464_o;
  wire n3466_o;
  wire n3468_o;
  wire n3470_o;
  wire n3471_o;
  wire n3473_o;
  wire n3474_o;
  wire n3476_o;
  wire n3477_o;
  wire [7:0] n3478_o;
  wire n3480_o;
  wire n3483_o;
  wire n3485_o;
  wire n3486_o;
  wire n3487_o;
  wire n3489_o;
  wire n3492_o;
  wire n3494_o;
  wire n3495_o;
  wire n3497_o;
  wire n3500_o;
  wire [4:0] n3501_o;
  reg n3502_o;
  wire n3503_o;
  reg n3504_o;
  reg n3505_o;
  wire [3:0] n3506_o;
  wire n3508_o;
  wire [7:0] n3509_o;
  wire [7:0] n3511_o;
  assign p_out = n3511_o;
  assign q = n3509_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:73:15  */
  assign adc_z = n3187_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:74:15  */
  assign adc_c = n3238_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:75:15  */
  assign adc_v = n3221_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:76:15  */
  assign adc_n = n3213_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:77:15  */
  assign adc_q = n3243_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:78:15  */
  assign sbc_z = n3307_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:79:15  */
  assign sbc_c = n3309_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:80:15  */
  assign sbc_v = n3316_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:81:15  */
  assign sbc_n = n3317_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:82:15  */
  assign sbc_q = n3357_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:83:15  */
  assign sbx_q = n3320_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:31  */
  assign n3160_o = busa[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:50  */
  assign n3161_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:44  */
  assign n3162_o = {n3160_o, n3161_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:11  */
  assign n3163_o = {2'b0, n3162_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:86  */
  assign n3164_o = busb[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:99  */
  assign n3166_o = {n3164_o, 1'b1};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:66  */
  assign n3167_o = {2'b0, n3166_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:92:64  */
  assign n3168_o = n3163_o + n3167_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:31  */
  assign n3169_o = busa[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:48  */
  assign n3170_o = n3168_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:44  */
  assign n3171_o = {n3169_o, n3170_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:11  */
  assign n3172_o = {2'b0, n3171_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:79  */
  assign n3173_o = busb[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:92  */
  assign n3175_o = {n3173_o, 1'b1};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:59  */
  assign n3176_o = {2'b0, n3175_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:93:57  */
  assign n3177_o = n3172_o + n3176_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:10  */
  assign n3178_o = n3168_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:23  */
  assign n3180_o = n3178_o == 4'b0000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:33  */
  assign n3181_o = n3177_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:46  */
  assign n3183_o = n3181_o == 4'b0000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:27  */
  assign n3184_o = n3183_o & n3180_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:100:5  */
  assign n3187_o = n3184_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:10  */
  assign n3188_o = n3168_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:23  */
  assign n3190_o = $unsigned(n3188_o) > $unsigned(5'b01001);
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:35  */
  assign n3191_o = p_in[3];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:27  */
  assign n3192_o = n3191_o & n3190_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:50  */
  assign n3193_o = bcd_en & n3192_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:107:27  */
  assign n3194_o = n3168_o[6:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:107:40  */
  assign n3196_o = n3194_o + 6'b000110;
  assign n3197_o = n3168_o[6:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:106:5  */
  assign n3198_o = n3193_o ? n3196_o : n3197_o;
  assign n3199_o = n3168_o[0];
  assign n3200_o = {n3198_o, n3199_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:110:12  */
  assign n3201_o = n3200_o[6];
  assign n3202_o = {n3198_o, n3199_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:110:21  */
  assign n3203_o = n3202_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:110:16  */
  assign n3204_o = n3201_o | n3203_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:31  */
  assign n3205_o = busa[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:44  */
  assign n3206_o = {n3205_o, n3204_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:11  */
  assign n3207_o = {2'b0, n3206_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:75  */
  assign n3208_o = busb[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:88  */
  assign n3210_o = {n3208_o, 1'b1};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:55  */
  assign n3211_o = {2'b0, n3210_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:111:53  */
  assign n3212_o = n3207_o + n3211_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:113:16  */
  assign n3213_o = n3212_o[4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:17  */
  assign n3214_o = n3212_o[4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:29  */
  assign n3215_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:21  */
  assign n3216_o = n3214_o ^ n3215_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:47  */
  assign n3217_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:59  */
  assign n3218_o = busb[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:51  */
  assign n3219_o = n3217_o ^ n3218_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:38  */
  assign n3220_o = ~n3219_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:114:34  */
  assign n3221_o = n3216_o & n3220_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:10  */
  assign n3222_o = n3212_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:23  */
  assign n3224_o = $unsigned(n3222_o) > $unsigned(5'b01001);
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:35  */
  assign n3225_o = p_in[3];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:27  */
  assign n3226_o = n3225_o & n3224_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:50  */
  assign n3227_o = bcd_en & n3226_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:121:27  */
  assign n3228_o = n3212_o[6:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:121:40  */
  assign n3230_o = n3228_o + 6'b000110;
  assign n3231_o = n3212_o[6:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:120:5  */
  assign n3232_o = n3227_o ? n3230_o : n3231_o;
  assign n3233_o = n3212_o[0];
  assign n3234_o = {n3232_o, n3233_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:124:16  */
  assign n3235_o = n3234_o[6];
  assign n3236_o = {n3232_o, n3233_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:124:25  */
  assign n3237_o = n3236_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:124:20  */
  assign n3238_o = n3235_o | n3237_o;
  assign n3239_o = {n3232_o, n3233_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:126:33  */
  assign n3240_o = n3239_o[4:1];
  assign n3241_o = {n3198_o, n3199_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:126:50  */
  assign n3242_o = n3241_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:126:46  */
  assign n3243_o = {n3240_o, n3242_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:136:12  */
  assign n3254_o = op == 5'b00001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:137:12  */
  assign n3256_o = op == 5'b00011;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:136:24  */
  assign n3257_o = n3254_o | n3256_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:138:12  */
  assign n3259_o = op == 5'b00101;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:137:24  */
  assign n3260_o = n3257_o | n3259_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:139:12  */
  assign n3262_o = op == 5'b00111;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:138:24  */
  assign n3263_o = n3260_o | n3262_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:140:12  */
  assign n3265_o = op == 5'b01001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:139:24  */
  assign n3266_o = n3263_o | n3265_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:141:12  */
  assign n3268_o = op == 5'b01011;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:140:24  */
  assign n3269_o = n3266_o | n3268_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:143:12  */
  assign n3271_o = op == 5'b01110;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:141:24  */
  assign n3272_o = n3269_o | n3271_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:136:5  */
  assign n3275_o = n3272_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:148:14  */
  assign n3277_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:148:26  */
  assign n3278_o = ~n3275_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:148:23  */
  assign n3279_o = n3277_o | n3278_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:31  */
  assign n3280_o = busa[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:44  */
  assign n3281_o = {n3280_o, n3279_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:11  */
  assign n3282_o = {2'b0, n3281_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:75  */
  assign n3283_o = busb[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:88  */
  assign n3285_o = {n3283_o, 1'b1};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:55  */
  assign n3286_o = {1'b0, n3285_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:53  */
  assign n3287_o = {1'b0, n3286_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:149:53  */
  assign n3288_o = n3282_o - n3287_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:31  */
  assign n3289_o = busa[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:44  */
  assign n3291_o = {n3289_o, 1'b0};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:11  */
  assign n3292_o = {1'b0, n3291_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:77  */
  assign n3293_o = busb[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:94  */
  assign n3294_o = n3288_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:90  */
  assign n3295_o = {n3293_o, n3294_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:57  */
  assign n3296_o = {1'b0, n3295_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:150:55  */
  assign n3297_o = n3292_o - n3296_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:10  */
  assign n3298_o = n3288_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:23  */
  assign n3300_o = n3298_o == 4'b0000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:33  */
  assign n3301_o = n3297_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:46  */
  assign n3303_o = n3301_o == 4'b0000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:27  */
  assign n3304_o = n3303_o & n3300_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:157:5  */
  assign n3307_o = n3304_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:163:20  */
  assign n3308_o = n3297_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:163:14  */
  assign n3309_o = ~n3308_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:17  */
  assign n3310_o = n3297_o[4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:29  */
  assign n3311_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:21  */
  assign n3312_o = n3310_o ^ n3311_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:43  */
  assign n3313_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:55  */
  assign n3314_o = busb[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:47  */
  assign n3315_o = n3313_o ^ n3314_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:164:34  */
  assign n3316_o = n3312_o & n3315_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:165:16  */
  assign n3317_o = n3297_o[4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:167:33  */
  assign n3318_o = n3297_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:167:50  */
  assign n3319_o = n3288_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:167:46  */
  assign n3320_o = {n3318_o, n3319_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:169:12  */
  assign n3321_o = p_in[3];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:169:27  */
  assign n3322_o = bcd_en & n3321_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:170:12  */
  assign n3323_o = n3288_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:171:29  */
  assign n3324_o = n3288_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:171:42  */
  assign n3326_o = n3324_o - 5'b00110;
  assign n3327_o = n3288_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:170:7  */
  assign n3328_o = n3323_o ? n3326_o : n3327_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:33  */
  assign n3329_o = busa[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:46  */
  assign n3331_o = {n3329_o, 1'b0};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:13  */
  assign n3332_o = {1'b0, n3331_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:79  */
  assign n3333_o = busb[7:4];
  assign n3334_o = n3288_o[0];
  assign n3335_o = n3288_o[6];
  assign n3336_o = {n3335_o, n3328_o, n3334_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:96  */
  assign n3337_o = n3336_o[6];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:92  */
  assign n3338_o = {n3333_o, n3337_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:59  */
  assign n3339_o = {1'b0, n3338_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:173:57  */
  assign n3340_o = n3332_o - n3339_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:174:12  */
  assign n3341_o = n3340_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:175:29  */
  assign n3342_o = n3340_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:175:42  */
  assign n3344_o = n3342_o - 5'b00110;
  assign n3345_o = n3340_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:174:7  */
  assign n3346_o = n3341_o ? n3344_o : n3345_o;
  assign n3347_o = n3340_o[0];
  assign n3348_o = n3288_o[5:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:169:5  */
  assign n3349_o = n3322_o ? n3328_o : n3348_o;
  assign n3350_o = n3288_o[6];
  assign n3351_o = n3288_o[0];
  assign n3352_o = {n3346_o, n3347_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:169:5  */
  assign n3353_o = n3322_o ? n3352_o : n3297_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:179:33  */
  assign n3354_o = n3353_o[4:1];
  assign n3355_o = {n3350_o, n3349_o, n3351_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:179:50  */
  assign n3356_o = n3355_o[4:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:179:46  */
  assign n3357_o = {n3354_o, n3356_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:196:21  */
  assign n3364_o = busa | busb;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:195:7  */
  assign n3366_o = op == 5'b00000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:198:21  */
  assign n3367_o = busa & busb;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:197:7  */
  assign n3369_o = op == 5'b00001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:200:21  */
  assign n3370_o = busa ^ busb;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:199:7  */
  assign n3372_o = op == 5'b00010;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:201:7  */
  assign n3374_o = op == 5'b00011;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:205:7  */
  assign n3376_o = op == 5'b00110;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:207:7  */
  assign n3378_o = op == 5'b10001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:210:7  */
  assign n3380_o = op == 5'b00111;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:215:20  */
  assign n3381_o = busa[6:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:215:33  */
  assign n3383_o = {n3381_o, 1'b0};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:216:30  */
  assign n3384_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:214:7  */
  assign n3386_o = op == 5'b01000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:218:20  */
  assign n3387_o = busa[6:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:218:39  */
  assign n3388_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:218:33  */
  assign n3389_o = {n3387_o, n3388_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:219:30  */
  assign n3390_o = busa[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:217:7  */
  assign n3392_o = op == 5'b01001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:221:26  */
  assign n3393_o = busa[7:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:221:20  */
  assign n3395_o = {1'b0, n3393_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:222:30  */
  assign n3396_o = busa[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:220:7  */
  assign n3398_o = op == 5'b01010;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:224:20  */
  assign n3399_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:224:35  */
  assign n3400_o = busa[7:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:224:29  */
  assign n3401_o = {n3399_o, n3400_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:225:30  */
  assign n3402_o = busa[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:223:7  */
  assign n3404_o = op == 5'b01011;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:227:20  */
  assign n3405_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:227:36  */
  assign n3406_o = busa[7:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:227:57  */
  assign n3407_o = busb[7:1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:227:49  */
  assign n3408_o = n3406_o & n3407_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:227:29  */
  assign n3409_o = {n3405_o, n3408_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:228:29  */
  assign n3410_o = n3409_o[5];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:228:40  */
  assign n3411_o = n3409_o[6];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:228:33  */
  assign n3412_o = n3410_o ^ n3411_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:230:16  */
  assign n3413_o = p_in[3];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:230:29  */
  assign n3414_o = bcd_en & n3413_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:231:19  */
  assign n3415_o = busa[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:231:40  */
  assign n3416_o = busb[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:231:32  */
  assign n3417_o = n3415_o & n3416_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:231:54  */
  assign n3419_o = $unsigned(n3417_o) > $unsigned(4'b0100);
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:232:62  */
  assign n3420_o = n3409_o[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:232:76  */
  assign n3422_o = n3420_o + 4'b0110;
  assign n3423_o = n3409_o[3:0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:231:11  */
  assign n3424_o = n3419_o ? n3422_o : n3423_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:19  */
  assign n3425_o = busa[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:40  */
  assign n3426_o = busb[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:32  */
  assign n3427_o = n3425_o & n3426_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:54  */
  assign n3429_o = $unsigned(n3427_o) > $unsigned(4'b0100);
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:235:62  */
  assign n3430_o = n3409_o[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:235:76  */
  assign n3432_o = n3430_o + 4'b0110;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:11  */
  assign n3435_o = n3429_o ? 1'b1 : 1'b0;
  assign n3436_o = n3409_o[7:4];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:234:11  */
  assign n3437_o = n3429_o ? n3432_o : n3436_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:241:31  */
  assign n3438_o = n3409_o[6];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:230:9  */
  assign n3439_o = n3414_o ? n3435_o : n3438_o;
  assign n3440_o = {n3437_o, n3424_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:230:9  */
  assign n3441_o = n3414_o ? n3440_o : n3409_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:226:7  */
  assign n3443_o = op == 5'b01111;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:244:30  */
  assign n3444_o = busb[6];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:243:7  */
  assign n3446_o = op == 5'b01100;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:246:48  */
  assign n3448_o = busa - 8'b00000001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:245:7  */
  assign n3450_o = op == 5'b01101;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:248:48  */
  assign n3452_o = busa + 8'b00000001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:247:7  */
  assign n3454_o = op == 5'b01110;
  assign n3455_o = {n3454_o, n3450_o, n3446_o, n3443_o, n3404_o, n3398_o, n3392_o, n3386_o, n3380_o, n3378_o, n3376_o, n3374_o, n3372_o, n3369_o, n3366_o};
  assign n3456_o = p_in[0];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:194:5  */
  always @*
    case (n3455_o)
      15'b100000000000000: n3457_o = n3456_o;
      15'b010000000000000: n3457_o = n3456_o;
      15'b001000000000000: n3457_o = n3456_o;
      15'b000100000000000: n3457_o = n3439_o;
      15'b000010000000000: n3457_o = n3402_o;
      15'b000001000000000: n3457_o = n3396_o;
      15'b000000100000000: n3457_o = n3390_o;
      15'b000000010000000: n3457_o = n3384_o;
      15'b000000001000000: n3457_o = sbc_c;
      15'b000000000100000: n3457_o = sbc_c;
      15'b000000000010000: n3457_o = sbc_c;
      15'b000000000001000: n3457_o = adc_c;
      15'b000000000000100: n3457_o = n3456_o;
      15'b000000000000010: n3457_o = n3456_o;
      15'b000000000000001: n3457_o = n3456_o;
      default: n3457_o = n3456_o;
    endcase
  assign n3458_o = p_in[6];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:194:5  */
  always @*
    case (n3455_o)
      15'b100000000000000: n3459_o = n3458_o;
      15'b010000000000000: n3459_o = n3458_o;
      15'b001000000000000: n3459_o = n3444_o;
      15'b000100000000000: n3459_o = n3412_o;
      15'b000010000000000: n3459_o = n3458_o;
      15'b000001000000000: n3459_o = n3458_o;
      15'b000000100000000: n3459_o = n3458_o;
      15'b000000010000000: n3459_o = n3458_o;
      15'b000000001000000: n3459_o = sbc_v;
      15'b000000000100000: n3459_o = n3458_o;
      15'b000000000010000: n3459_o = n3458_o;
      15'b000000000001000: n3459_o = adc_v;
      15'b000000000000100: n3459_o = n3458_o;
      15'b000000000000010: n3459_o = n3458_o;
      15'b000000000000001: n3459_o = n3458_o;
      default: n3459_o = n3458_o;
    endcase
  assign n3461_o = p_in[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:194:5  */
  always @*
    case (n3455_o)
      15'b100000000000000: n3463_o = n3452_o;
      15'b010000000000000: n3463_o = n3448_o;
      15'b001000000000000: n3463_o = busa;
      15'b000100000000000: n3463_o = n3409_o;
      15'b000010000000000: n3463_o = n3401_o;
      15'b000001000000000: n3463_o = n3395_o;
      15'b000000100000000: n3463_o = n3389_o;
      15'b000000010000000: n3463_o = n3383_o;
      15'b000000001000000: n3463_o = sbc_q;
      15'b000000000100000: n3463_o = sbx_q;
      15'b000000000010000: n3463_o = busa;
      15'b000000000001000: n3463_o = adc_q;
      15'b000000000000100: n3463_o = n3370_o;
      15'b000000000000010: n3463_o = n3367_o;
      15'b000000000000001: n3463_o = n3364_o;
      default: n3463_o = busa;
    endcase
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:194:5  */
  always @*
    case (n3455_o)
      15'b100000000000000: n3464_o = busa;
      15'b010000000000000: n3464_o = busa;
      15'b001000000000000: n3464_o = busa;
      15'b000100000000000: n3464_o = n3441_o;
      15'b000010000000000: n3464_o = busa;
      15'b000001000000000: n3464_o = busa;
      15'b000000100000000: n3464_o = busa;
      15'b000000010000000: n3464_o = busa;
      15'b000000001000000: n3464_o = busa;
      15'b000000000100000: n3464_o = busa;
      15'b000000000010000: n3464_o = busa;
      15'b000000000001000: n3464_o = busa;
      15'b000000000000100: n3464_o = busa;
      15'b000000000000010: n3464_o = busa;
      15'b000000000000001: n3464_o = busa;
      default: n3464_o = busa;
    endcase
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:255:7  */
  assign n3466_o = op == 5'b00011;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:258:7  */
  assign n3468_o = op == 5'b00110;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:258:22  */
  assign n3470_o = op == 5'b00111;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:258:22  */
  assign n3471_o = n3468_o | n3470_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:258:33  */
  assign n3473_o = op == 5'b10001;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:258:33  */
  assign n3474_o = n3471_o | n3473_o;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:261:7  */
  assign n3476_o = op == 5'b00100;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:263:30  */
  assign n3477_o = busb[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:264:18  */
  assign n3478_o = busa & busb;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:264:28  */
  assign n3480_o = n3478_o == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:264:9  */
  assign n3483_o = n3480_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:262:7  */
  assign n3485_o = op == 5'b01100;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:270:29  */
  assign n3486_o = n3463_o[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:271:29  */
  assign n3487_o = n3463_o[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:272:16  */
  assign n3489_o = n3463_o == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:272:9  */
  assign n3492_o = n3489_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:269:7  */
  assign n3494_o = op == 5'b10000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:278:29  */
  assign n3495_o = n3463_o[7];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:279:16  */
  assign n3497_o = n3463_o == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:279:9  */
  assign n3500_o = n3497_o ? 1'b1 : 1'b0;
  assign n3501_o = {n3494_o, n3485_o, n3476_o, n3474_o, n3466_o};
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:254:5  */
  always @*
    case (n3501_o)
      5'b10000: n3502_o = n3487_o;
      5'b01000: n3502_o = n3457_o;
      5'b00100: n3502_o = n3457_o;
      5'b00010: n3502_o = n3457_o;
      5'b00001: n3502_o = n3457_o;
      default: n3502_o = n3457_o;
    endcase
  assign n3503_o = p_in[1];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:254:5  */
  always @*
    case (n3501_o)
      5'b10000: n3504_o = n3492_o;
      5'b01000: n3504_o = n3483_o;
      5'b00100: n3504_o = n3503_o;
      5'b00010: n3504_o = sbc_z;
      5'b00001: n3504_o = adc_z;
      default: n3504_o = n3500_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:254:5  */
  always @*
    case (n3501_o)
      5'b10000: n3505_o = n3486_o;
      5'b01000: n3505_o = n3477_o;
      5'b00100: n3505_o = n3461_o;
      5'b00010: n3505_o = sbc_n;
      5'b00001: n3505_o = adc_n;
      default: n3505_o = n3495_o;
    endcase
  assign n3506_o = p_in[5:2];
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:286:10  */
  assign n3508_o = op == 5'b01111;
  /* rtl/lib/vhdl/T65/T65_ALU.vhd:286:5  */
  assign n3509_o = n3508_o ? n3464_o : n3463_o;
  assign n3511_o = {n3505_o, n3459_o, n3506_o, n3504_o, n3502_o};
endmodule

module t65_mcode
  (input  [1:0] mode,
   input  [7:0] ir,
   input  [2:0] mcycle,
   input  [7:0] p,
   output [2:0] lcycle,
   output [4:0] alu_op,
   output [3:0] set_busa_to,
   output [1:0] set_addr_to,
   output [3:0] write_data,
   output [1:0] jump,
   output [1:0] baadd,
   output breakatna,
   output adadd,
   output addy,
   output pcadd,
   output inc_s,
   output dec_s,
   output lda,
   output ldp,
   output ldx,
   output ldy,
   output lds,
   output lddi,
   output ldalu,
   output ldad,
   output ldbal,
   output ldbah,
   output savep,
   output write);
  wire branch;
  wire alumore;
  wire [2:0] n1013_o;
  wire n1014_o;
  wire n1015_o;
  wire n1017_o;
  wire n1018_o;
  wire n1020_o;
  wire n1021_o;
  wire n1022_o;
  wire n1024_o;
  wire n1025_o;
  wire n1027_o;
  wire n1028_o;
  wire n1029_o;
  wire n1031_o;
  wire n1032_o;
  wire n1034_o;
  wire n1035_o;
  wire n1036_o;
  wire n1038_o;
  wire n1039_o;
  wire [6:0] n1040_o;
  reg n1041_o;
  wire [2:0] n1044_o;
  wire [1:0] n1045_o;
  wire [2:0] n1046_o;
  wire n1048_o;
  wire [3:0] n1051_o;
  wire n1053_o;
  wire [2:0] n1054_o;
  wire n1056_o;
  wire [3:0] n1059_o;
  wire n1061_o;
  wire [2:0] n1062_o;
  wire n1064_o;
  wire [3:0] n1067_o;
  wire n1070_o;
  wire [2:0] n1071_o;
  wire n1073_o;
  wire [2:0] n1074_o;
  wire n1076_o;
  wire n1077_o;
  wire [2:0] n1078_o;
  wire n1080_o;
  wire n1081_o;
  wire [3:0] n1084_o;
  wire n1086_o;
  wire [2:0] n1087_o;
  reg [3:0] n1091_o;
  reg [3:0] n1093_o;
  reg n1095_o;
  wire n1097_o;
  wire [1:0] n1098_o;
  wire n1099_o;
  wire n1101_o;
  wire n1102_o;
  wire n1104_o;
  wire n1105_o;
  wire n1108_o;
  wire n1110_o;
  wire n1112_o;
  wire n1114_o;
  wire [2:0] n1115_o;
  wire n1117_o;
  wire [3:0] n1120_o;
  wire n1123_o;
  wire [2:0] n1124_o;
  reg [3:0] n1126_o;
  reg n1131_o;
  reg n1135_o;
  reg n1137_o;
  reg n1139_o;
  wire n1141_o;
  wire [1:0] n1142_o;
  wire n1143_o;
  wire n1144_o;
  wire n1147_o;
  wire n1149_o;
  reg [3:0] n1152_o;
  reg n1154_o;
  wire n1156_o;
  wire [1:0] n1157_o;
  wire n1158_o;
  wire n1159_o;
  wire n1162_o;
  wire n1164_o;
  reg [3:0] n1167_o;
  reg n1169_o;
  wire n1171_o;
  wire [3:0] n1172_o;
  reg [3:0] n1174_o;
  reg [3:0] n1177_o;
  reg n1180_o;
  reg n1183_o;
  reg n1186_o;
  reg n1189_o;
  wire [1:0] n1191_o;
  wire n1193_o;
  wire n1194_o;
  wire n1195_o;
  wire n1197_o;
  wire n1198_o;
  wire n1199_o;
  wire n1200_o;
  wire n1201_o;
  wire n1203_o;
  wire [3:0] n1206_o;
  wire [3:0] n1207_o;
  wire [4:0] n1208_o;
  wire n1210_o;
  wire n1212_o;
  wire n1214_o;
  wire n1216_o;
  wire n1218_o;
  wire n1220_o;
  wire [5:0] n1221_o;
  reg [1:0] n1228_o;
  reg [3:0] n1232_o;
  reg [1:0] n1235_o;
  reg n1240_o;
  reg n1243_o;
  reg n1248_o;
  wire n1250_o;
  wire n1252_o;
  wire n1254_o;
  wire n1256_o;
  wire n1258_o;
  wire n1260_o;
  wire [4:0] n1261_o;
  reg [1:0] n1266_o;
  reg [3:0] n1269_o;
  reg [1:0] n1273_o;
  reg n1277_o;
  reg n1280_o;
  reg n1284_o;
  wire n1286_o;
  wire n1288_o;
  wire n1290_o;
  wire n1292_o;
  wire n1294_o;
  wire n1296_o;
  wire [4:0] n1297_o;
  reg [3:0] n1299_o;
  reg [1:0] n1305_o;
  reg [1:0] n1308_o;
  reg n1313_o;
  reg n1316_o;
  reg n1319_o;
  wire n1321_o;
  wire n1323_o;
  wire n1325_o;
  wire n1327_o;
  wire n1329_o;
  wire n1331_o;
  wire [4:0] n1332_o;
  reg [1:0] n1337_o;
  reg [1:0] n1341_o;
  reg n1345_o;
  reg n1348_o;
  wire n1350_o;
  wire n1352_o;
  wire n1353_o;
  wire n1354_o;
  wire [2:0] n1357_o;
  wire n1360_o;
  wire n1361_o;
  wire n1362_o;
  wire n1363_o;
  wire [3:0] n1364_o;
  wire n1366_o;
  wire n1368_o;
  wire n1370_o;
  wire [3:0] n1372_o;
  wire n1375_o;
  wire n1377_o;
  wire n1379_o;
  wire [3:0] n1381_o;
  wire n1384_o;
  wire n1386_o;
  wire [3:0] n1387_o;
  reg [3:0] n1390_o;
  reg n1392_o;
  wire [1:0] n1396_o;
  wire [3:0] n1397_o;
  wire n1399_o;
  wire n1401_o;
  wire n1403_o;
  wire [1:0] n1404_o;
  reg [1:0] n1406_o;
  reg [3:0] n1407_o;
  reg n1410_o;
  reg n1412_o;
  wire n1414_o;
  wire n1416_o;
  wire n1417_o;
  wire n1419_o;
  wire n1420_o;
  wire n1422_o;
  wire n1423_o;
  wire n1425_o;
  wire n1426_o;
  wire n1427_o;
  wire [2:0] n1430_o;
  wire [3:0] n1432_o;
  wire n1434_o;
  wire n1436_o;
  wire n1438_o;
  wire n1440_o;
  wire n1442_o;
  wire n1444_o;
  wire n1446_o;
  wire n1448_o;
  wire [3:0] n1449_o;
  reg n1451_o;
  reg n1454_o;
  reg n1455_o;
  reg n1456_o;
  wire n1458_o;
  wire n1459_o;
  wire n1460_o;
  wire n1461_o;
  wire n1464_o;
  wire n1466_o;
  wire n1468_o;
  wire n1469_o;
  wire n1470_o;
  wire n1471_o;
  wire [1:0] n1474_o;
  wire n1476_o;
  wire n1478_o;
  wire n1480_o;
  wire n1482_o;
  wire [3:0] n1483_o;
  reg [3:0] n1485_o;
  reg [1:0] n1488_o;
  reg n1491_o;
  reg n1493_o;
  reg n1495_o;
  wire n1497_o;
  wire n1499_o;
  wire n1500_o;
  wire n1502_o;
  wire n1503_o;
  wire n1505_o;
  wire n1506_o;
  wire n1508_o;
  wire n1510_o;
  wire [1:0] n1511_o;
  reg [1:0] n1514_o;
  wire n1516_o;
  wire n1518_o;
  wire n1519_o;
  wire n1521_o;
  wire n1522_o;
  wire n1524_o;
  wire n1526_o;
  wire [1:0] n1527_o;
  reg [3:0] n1529_o;
  wire n1531_o;
  wire n1533_o;
  wire n1535_o;
  wire [1:0] n1536_o;
  reg [3:0] n1538_o;
  wire n1540_o;
  wire n1542_o;
  wire n1544_o;
  wire n1546_o;
  wire n1548_o;
  wire [1:0] n1549_o;
  reg [3:0] n1551_o;
  wire n1553_o;
  wire n1555_o;
  wire n1556_o;
  wire n1563_o;
  wire n1565_o;
  wire n1566_o;
  wire n1568_o;
  wire n1569_o;
  wire n1571_o;
  wire n1572_o;
  wire n1579_o;
  wire n1581_o;
  wire n1582_o;
  wire n1584_o;
  wire n1586_o;
  wire [1:0] n1587_o;
  reg [3:0] n1589_o;
  wire n1591_o;
  wire n1593_o;
  wire n1594_o;
  wire n1596_o;
  wire n1598_o;
  wire n1600_o;
  wire [1:0] n1601_o;
  reg [3:0] n1603_o;
  wire n1605_o;
  wire n1607_o;
  wire n1609_o;
  wire [1:0] n1610_o;
  reg [1:0] n1613_o;
  wire n1615_o;
  wire [15:0] n1618_o;
  reg [2:0] n1624_o;
  reg [3:0] n1626_o;
  reg [1:0] n1628_o;
  reg [3:0] n1629_o;
  reg [1:0] n1631_o;
  reg n1633_o;
  reg n1635_o;
  reg n1638_o;
  reg n1640_o;
  reg n1643_o;
  reg n1645_o;
  reg n1647_o;
  reg n1649_o;
  reg n1651_o;
  reg n1653_o;
  wire n1655_o;
  wire n1657_o;
  wire n1658_o;
  wire n1660_o;
  wire n1661_o;
  wire n1663_o;
  wire n1664_o;
  wire n1666_o;
  wire n1667_o;
  wire [1:0] n1668_o;
  wire n1670_o;
  wire n1672_o;
  wire n1673_o;
  wire n1674_o;
  wire [2:0] n1677_o;
  wire [2:0] n1679_o;
  wire n1682_o;
  wire n1684_o;
  wire n1686_o;
  wire n1688_o;
  wire [2:0] n1689_o;
  wire n1691_o;
  wire n1694_o;
  wire n1696_o;
  wire n1698_o;
  wire n1699_o;
  wire n1700_o;
  wire [1:0] n1701_o;
  wire n1703_o;
  wire n1704_o;
  wire [1:0] n1707_o;
  wire n1710_o;
  wire n1713_o;
  wire n1715_o;
  wire n1717_o;
  wire n1719_o;
  wire [6:0] n1720_o;
  reg [3:0] n1722_o;
  reg [1:0] n1729_o;
  reg [1:0] n1732_o;
  reg [1:0] n1735_o;
  reg n1738_o;
  reg n1740_o;
  reg n1743_o;
  reg n1746_o;
  reg n1749_o;
  reg n1752_o;
  reg n1755_o;
  reg n1758_o;
  reg n1761_o;
  wire n1763_o;
  wire n1765_o;
  wire n1766_o;
  wire [2:0] n1767_o;
  wire n1769_o;
  wire n1771_o;
  wire n1773_o;
  reg [1:0] n1776_o;
  wire n1778_o;
  wire n1780_o;
  wire [2:0] n1781_o;
  wire n1783_o;
  wire n1785_o;
  wire n1786_o;
  wire n1788_o;
  wire n1789_o;
  wire n1791_o;
  wire n1792_o;
  wire n1794_o;
  wire n1796_o;
  wire n1798_o;
  wire [3:0] n1799_o;
  reg [3:0] n1804_o;
  reg n1809_o;
  reg n1811_o;
  wire n1813_o;
  reg [1:0] n1816_o;
  wire [3:0] n1817_o;
  wire [1:0] n1819_o;
  wire n1820_o;
  wire n1821_o;
  wire n1823_o;
  wire n1825_o;
  wire n1827_o;
  wire [3:0] n1828_o;
  wire n1830_o;
  wire [3:0] n1831_o;
  wire n1833_o;
  wire n1834_o;
  wire [3:0] n1835_o;
  wire n1837_o;
  wire n1838_o;
  wire [1:0] n1841_o;
  wire [1:0] n1843_o;
  wire n1845_o;
  wire n1847_o;
  wire [1:0] n1848_o;
  reg [1:0] n1850_o;
  reg n1851_o;
  wire n1853_o;
  wire n1855_o;
  wire n1856_o;
  wire [2:0] n1857_o;
  wire n1859_o;
  wire n1862_o;
  wire n1864_o;
  wire [2:0] n1865_o;
  wire n1867_o;
  wire n1870_o;
  wire n1872_o;
  wire n1874_o;
  wire [2:0] n1875_o;
  reg [1:0] n1878_o;
  reg [1:0] n1881_o;
  reg n1884_o;
  reg n1886_o;
  reg n1888_o;
  wire n1890_o;
  wire [1:0] n1891_o;
  wire n1893_o;
  wire n1894_o;
  wire n1895_o;
  wire n1897_o;
  wire n1898_o;
  wire n1899_o;
  wire n1900_o;
  wire n1901_o;
  wire n1903_o;
  wire n1904_o;
  wire n1905_o;
  wire n1907_o;
  wire n1909_o;
  wire n1911_o;
  wire n1914_o;
  wire n1916_o;
  wire n1918_o;
  wire n1920_o;
  wire n1921_o;
  wire n1922_o;
  wire [3:0] n1924_o;
  wire n1927_o;
  wire n1930_o;
  wire n1932_o;
  wire [3:0] n1933_o;
  reg [3:0] n1934_o;
  reg [1:0] n1939_o;
  reg [1:0] n1942_o;
  reg n1945_o;
  reg n1948_o;
  reg n1951_o;
  reg n1954_o;
  reg n1957_o;
  reg n1959_o;
  wire [1:0] n1960_o;
  wire n1962_o;
  wire n1964_o;
  wire n1966_o;
  wire [2:0] n1967_o;
  wire n1969_o;
  wire n1972_o;
  wire n1974_o;
  wire n1976_o;
  wire [2:0] n1977_o;
  reg [1:0] n1980_o;
  reg [1:0] n1983_o;
  reg n1986_o;
  reg n1988_o;
  wire [2:0] n1991_o;
  wire [3:0] n1992_o;
  wire [1:0] n1993_o;
  wire [1:0] n1994_o;
  wire n1995_o;
  wire n1997_o;
  wire n1999_o;
  wire n2000_o;
  wire n2002_o;
  wire n2003_o;
  wire n2005_o;
  wire n2007_o;
  wire n2009_o;
  wire n2010_o;
  wire n2012_o;
  wire n2013_o;
  wire [1:0] n2014_o;
  wire n2016_o;
  wire [4:0] n2017_o;
  wire n2019_o;
  wire n2020_o;
  wire n2021_o;
  wire n2022_o;
  wire n2024_o;
  wire n2026_o;
  wire [1:0] n2027_o;
  reg [1:0] n2031_o;
  reg n2034_o;
  wire n2036_o;
  wire n2038_o;
  wire [1:0] n2041_o;
  wire n2043_o;
  wire [1:0] n2046_o;
  wire n2048_o;
  wire n2050_o;
  wire [1:0] n2053_o;
  wire [1:0] n2056_o;
  wire [1:0] n2059_o;
  wire n2061_o;
  wire n2063_o;
  wire [3:0] n2064_o;
  reg [1:0] n2066_o;
  reg [1:0] n2070_o;
  reg [1:0] n2072_o;
  reg n2076_o;
  reg n2079_o;
  reg n2082_o;
  wire [2:0] n2085_o;
  wire [1:0] n2087_o;
  wire [1:0] n2088_o;
  wire [1:0] n2090_o;
  wire n2091_o;
  wire n2093_o;
  wire n2095_o;
  wire [2:0] n2096_o;
  wire n2098_o;
  wire n2101_o;
  wire n2103_o;
  wire n2105_o;
  wire [2:0] n2106_o;
  wire n2108_o;
  wire n2111_o;
  wire n2113_o;
  wire n2115_o;
  wire [3:0] n2116_o;
  reg [1:0] n2119_o;
  reg [1:0] n2123_o;
  reg n2126_o;
  reg n2129_o;
  reg n2131_o;
  reg n2133_o;
  wire [2:0] n2135_o;
  wire [1:0] n2136_o;
  wire [1:0] n2137_o;
  wire [1:0] n2139_o;
  wire n2141_o;
  wire n2142_o;
  wire n2143_o;
  wire n2145_o;
  wire n2147_o;
  wire n2149_o;
  wire [1:0] n2150_o;
  wire n2152_o;
  wire n2153_o;
  wire n2154_o;
  wire n2156_o;
  wire n2157_o;
  wire n2158_o;
  wire n2159_o;
  wire n2160_o;
  wire n2162_o;
  wire n2163_o;
  wire n2164_o;
  wire n2166_o;
  wire n2168_o;
  wire n2170_o;
  wire n2172_o;
  wire n2175_o;
  wire n2177_o;
  wire n2179_o;
  wire n2181_o;
  wire n2182_o;
  wire n2183_o;
  wire [3:0] n2185_o;
  wire n2188_o;
  wire n2190_o;
  wire [4:0] n2191_o;
  reg [3:0] n2192_o;
  reg [1:0] n2197_o;
  reg [1:0] n2201_o;
  reg n2204_o;
  reg n2207_o;
  reg n2210_o;
  reg n2213_o;
  reg n2216_o;
  reg n2219_o;
  reg n2221_o;
  wire [1:0] n2222_o;
  wire n2224_o;
  wire n2226_o;
  wire n2228_o;
  wire n2230_o;
  wire [2:0] n2231_o;
  wire n2233_o;
  wire n2236_o;
  wire n2238_o;
  wire n2240_o;
  wire [3:0] n2241_o;
  reg [1:0] n2244_o;
  reg [1:0] n2248_o;
  reg n2251_o;
  reg n2254_o;
  reg n2256_o;
  wire [2:0] n2259_o;
  wire [3:0] n2260_o;
  wire [1:0] n2261_o;
  wire [1:0] n2262_o;
  wire n2263_o;
  wire n2265_o;
  wire n2267_o;
  wire n2268_o;
  wire n2269_o;
  wire n2271_o;
  wire n2272_o;
  wire n2274_o;
  wire n2276_o;
  wire n2278_o;
  wire n2279_o;
  wire n2281_o;
  wire n2282_o;
  wire [2:0] n2285_o;
  wire n2287_o;
  wire n2289_o;
  wire n2291_o;
  wire [2:0] n2292_o;
  reg [1:0] n2296_o;
  reg n2299_o;
  reg n2302_o;
  wire n2304_o;
  wire [1:0] n2305_o;
  wire n2307_o;
  wire n2309_o;
  wire n2310_o;
  wire n2311_o;
  wire [2:0] n2314_o;
  wire [2:0] n2316_o;
  wire n2319_o;
  wire n2321_o;
  wire n2323_o;
  wire n2325_o;
  wire [2:0] n2326_o;
  wire n2328_o;
  wire n2329_o;
  wire n2330_o;
  wire n2332_o;
  wire n2333_o;
  wire n2336_o;
  wire n2338_o;
  wire n2341_o;
  wire n2343_o;
  wire n2345_o;
  wire n2346_o;
  wire n2347_o;
  wire [1:0] n2348_o;
  wire n2350_o;
  wire n2351_o;
  wire [1:0] n2354_o;
  wire n2357_o;
  wire n2360_o;
  wire n2362_o;
  wire n2364_o;
  wire n2366_o;
  wire [6:0] n2367_o;
  reg [3:0] n2370_o;
  reg [1:0] n2377_o;
  reg [1:0] n2380_o;
  reg [1:0] n2385_o;
  reg n2387_o;
  reg n2389_o;
  reg n2392_o;
  reg n2395_o;
  reg n2398_o;
  reg n2401_o;
  reg n2404_o;
  reg n2407_o;
  reg n2410_o;
  wire n2412_o;
  wire n2414_o;
  wire n2415_o;
  wire [1:0] n2416_o;
  wire n2418_o;
  wire n2419_o;
  wire n2420_o;
  wire n2422_o;
  wire n2423_o;
  wire n2424_o;
  wire n2425_o;
  wire n2426_o;
  wire n2428_o;
  wire n2429_o;
  wire n2430_o;
  wire n2432_o;
  wire n2434_o;
  wire n2436_o;
  wire n2438_o;
  wire n2441_o;
  wire n2443_o;
  wire n2445_o;
  wire n2446_o;
  wire n2447_o;
  wire n2450_o;
  wire n2452_o;
  wire n2454_o;
  wire n2455_o;
  wire n2456_o;
  wire [3:0] n2458_o;
  wire n2461_o;
  wire n2463_o;
  wire [4:0] n2464_o;
  reg [3:0] n2465_o;
  reg [1:0] n2471_o;
  reg [1:0] n2474_o;
  reg n2477_o;
  reg n2480_o;
  reg n2483_o;
  reg n2486_o;
  reg n2489_o;
  reg n2492_o;
  reg n2494_o;
  wire [1:0] n2495_o;
  wire n2497_o;
  wire n2498_o;
  wire n2499_o;
  wire n2501_o;
  wire n2503_o;
  wire n2505_o;
  wire [2:0] n2506_o;
  wire n2508_o;
  wire n2511_o;
  wire [2:0] n2512_o;
  wire n2514_o;
  wire n2517_o;
  wire n2519_o;
  wire n2521_o;
  wire [3:0] n2522_o;
  reg [1:0] n2526_o;
  reg [1:0] n2529_o;
  reg n2532_o;
  reg n2534_o;
  reg n2537_o;
  reg n2539_o;
  wire [2:0] n2542_o;
  wire [3:0] n2543_o;
  wire [1:0] n2544_o;
  wire [1:0] n2545_o;
  wire n2546_o;
  wire n2548_o;
  wire n2549_o;
  wire n2551_o;
  wire n2553_o;
  wire n2554_o;
  wire n2556_o;
  wire n2557_o;
  wire n2559_o;
  wire n2561_o;
  wire n2563_o;
  wire n2564_o;
  wire n2566_o;
  wire n2567_o;
  wire n2569_o;
  wire n2570_o;
  wire [1:0] n2571_o;
  wire n2573_o;
  wire n2575_o;
  wire n2576_o;
  wire n2577_o;
  wire [2:0] n2580_o;
  wire [2:0] n2582_o;
  wire n2585_o;
  wire n2587_o;
  wire n2589_o;
  wire [2:0] n2590_o;
  wire n2592_o;
  wire n2593_o;
  wire n2594_o;
  wire n2596_o;
  wire n2597_o;
  wire n2600_o;
  wire n2602_o;
  wire n2605_o;
  wire n2607_o;
  wire n2609_o;
  wire n2610_o;
  wire n2611_o;
  wire [1:0] n2612_o;
  wire n2614_o;
  wire n2615_o;
  wire [1:0] n2618_o;
  wire n2621_o;
  wire n2624_o;
  wire n2626_o;
  wire n2628_o;
  wire n2630_o;
  wire [5:0] n2631_o;
  reg [3:0] n2634_o;
  reg [1:0] n2639_o;
  reg [1:0] n2643_o;
  reg [1:0] n2647_o;
  reg n2649_o;
  reg n2651_o;
  reg n2654_o;
  reg n2657_o;
  reg n2660_o;
  reg n2663_o;
  reg n2666_o;
  reg n2669_o;
  wire n2671_o;
  wire n2673_o;
  wire n2674_o;
  wire [1:0] n2675_o;
  wire n2677_o;
  wire n2678_o;
  wire n2679_o;
  wire n2681_o;
  wire n2682_o;
  wire n2683_o;
  wire n2684_o;
  wire n2685_o;
  wire n2687_o;
  wire n2688_o;
  wire n2689_o;
  wire n2691_o;
  wire n2693_o;
  wire n2695_o;
  wire n2697_o;
  wire n2699_o;
  wire n2702_o;
  wire n2704_o;
  wire n2706_o;
  wire n2708_o;
  wire n2709_o;
  wire n2710_o;
  wire [3:0] n2712_o;
  wire n2715_o;
  wire n2717_o;
  wire [5:0] n2718_o;
  reg [3:0] n2720_o;
  reg [1:0] n2726_o;
  reg [1:0] n2730_o;
  reg [1:0] n2734_o;
  reg n2737_o;
  reg n2740_o;
  reg n2743_o;
  reg n2746_o;
  reg n2749_o;
  reg n2752_o;
  reg n2754_o;
  wire [1:0] n2755_o;
  wire n2757_o;
  wire n2759_o;
  wire n2760_o;
  wire n2761_o;
  wire n2762_o;
  wire [1:0] n2763_o;
  wire n2765_o;
  wire n2766_o;
  wire n2768_o;
  wire n2769_o;
  wire n2771_o;
  wire n2773_o;
  wire [1:0] n2774_o;
  wire n2776_o;
  wire [3:0] n2777_o;
  wire n2779_o;
  wire n2780_o;
  wire [3:0] n2783_o;
  wire n2785_o;
  wire [2:0] n2786_o;
  wire n2788_o;
  wire n2791_o;
  wire n2794_o;
  wire n2796_o;
  wire n2798_o;
  wire [4:0] n2799_o;
  reg [3:0] n2800_o;
  reg [1:0] n2804_o;
  reg [1:0] n2808_o;
  reg [1:0] n2812_o;
  reg n2814_o;
  reg n2817_o;
  reg n2820_o;
  reg n2822_o;
  wire [2:0] n2825_o;
  wire [3:0] n2826_o;
  wire [1:0] n2827_o;
  wire [1:0] n2828_o;
  wire [1:0] n2829_o;
  wire n2831_o;
  wire n2832_o;
  wire n2834_o;
  wire n2836_o;
  wire n2837_o;
  wire n2838_o;
  wire n2840_o;
  wire n2841_o;
  wire n2843_o;
  wire n2845_o;
  wire n2847_o;
  wire n2848_o;
  wire n2850_o;
  wire n2851_o;
  wire n2853_o;
  wire n2854_o;
  wire [13:0] n2855_o;
  reg [2:0] n2858_o;
  reg [3:0] n2860_o;
  reg [1:0] n2862_o;
  reg [3:0] n2864_o;
  reg [1:0] n2866_o;
  reg [1:0] n2869_o;
  reg n2872_o;
  reg n2875_o;
  reg n2878_o;
  reg n2881_o;
  reg n2884_o;
  reg n2887_o;
  reg n2889_o;
  reg n2891_o;
  reg n2893_o;
  reg n2894_o;
  reg n2895_o;
  reg n2897_o;
  reg n2900_o;
  reg n2903_o;
  reg n2906_o;
  reg n2909_o;
  reg n2912_o;
  reg n2915_o;
  reg n2918_o;
  wire [1:0] n2923_o;
  wire [2:0] n2924_o;
  wire [2:0] n2925_o;
  wire n2927_o;
  wire n2929_o;
  wire n2930_o;
  wire n2932_o;
  wire n2934_o;
  wire [2:0] n2935_o;
  reg [4:0] n2940_o;
  wire n2942_o;
  wire n2944_o;
  wire n2945_o;
  wire n2947_o;
  wire n2948_o;
  wire [2:0] n2949_o;
  wire n2951_o;
  wire n2953_o;
  wire n2954_o;
  wire n2956_o;
  wire [1:0] n2957_o;
  reg [4:0] n2961_o;
  wire n2963_o;
  wire [2:0] n2964_o;
  wire n2966_o;
  reg [4:0] n2969_o;
  wire n2971_o;
  wire [2:0] n2972_o;
  wire n2974_o;
  reg [4:0] n2977_o;
  wire [2:0] n2978_o;
  reg [4:0] n2979_o;
  wire n2981_o;
  wire [2:0] n2982_o;
  wire [30:0] n2983_o;
  wire n2985_o;
  wire n2987_o;
  wire n2989_o;
  wire n2991_o;
  wire n2993_o;
  wire n2995_o;
  wire n2997_o;
  wire [6:0] n2998_o;
  reg [4:0] n3007_o;
  wire n3009_o;
  wire [2:0] n3010_o;
  wire [30:0] n3011_o;
  wire [2:0] n3012_o;
  wire n3014_o;
  wire n3016_o;
  wire n3017_o;
  wire [4:0] n3020_o;
  wire n3023_o;
  wire [2:0] n3024_o;
  wire n3026_o;
  wire n3028_o;
  wire n3029_o;
  wire [4:0] n3032_o;
  wire n3035_o;
  wire n3037_o;
  wire n3039_o;
  wire [2:0] n3040_o;
  wire n3042_o;
  wire [4:0] n3045_o;
  wire n3048_o;
  wire n3050_o;
  wire n3052_o;
  wire [6:0] n3053_o;
  reg [4:0] n3059_o;
  wire n3061_o;
  wire [2:0] n3062_o;
  wire [30:0] n3063_o;
  wire n3065_o;
  wire [4:0] n3068_o;
  wire n3070_o;
  wire n3072_o;
  wire n3074_o;
  wire n3076_o;
  wire n3078_o;
  wire n3079_o;
  wire n3081_o;
  wire [2:0] n3082_o;
  wire [30:0] n3083_o;
  wire n3085_o;
  wire n3087_o;
  wire n3089_o;
  wire n3091_o;
  wire n3093_o;
  wire n3095_o;
  wire n3097_o;
  wire [6:0] n3098_o;
  reg [4:0] n3107_o;
  wire [2:0] n3108_o;
  wire [30:0] n3109_o;
  wire n3111_o;
  wire n3113_o;
  wire n3115_o;
  wire n3117_o;
  wire n3119_o;
  wire n3121_o;
  wire [2:0] n3122_o;
  wire n3124_o;
  wire [4:0] n3127_o;
  wire n3130_o;
  wire [6:0] n3131_o;
  reg [4:0] n3139_o;
  wire [4:0] n3140_o;
  wire [4:0] n3142_o;
  wire [4:0] n3144_o;
  wire [4:0] n3146_o;
  wire [4:0] n3148_o;
  reg [4:0] n3149_o;
  wire [2:0] n3150_o;
  reg [4:0] n3151_o;
  assign lcycle = n2858_o;
  assign alu_op = n3151_o;
  assign set_busa_to = n2860_o;
  assign set_addr_to = n2862_o;
  assign write_data = n2864_o;
  assign jump = n2866_o;
  assign baadd = n2869_o;
  assign breakatna = n2872_o;
  assign adadd = n2875_o;
  assign addy = n2878_o;
  assign pcadd = n2881_o;
  assign inc_s = n2884_o;
  assign dec_s = n2887_o;
  assign lda = n2889_o;
  assign ldp = n2891_o;
  assign ldx = n2893_o;
  assign ldy = n2894_o;
  assign lds = n2895_o;
  assign lddi = n2897_o;
  assign ldalu = n2900_o;
  assign ldad = n2903_o;
  assign ldbal = n2906_o;
  assign ldbah = n2909_o;
  assign savep = n2912_o;
  assign write = n2915_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:94:10  */
  assign branch = n1041_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:95:10  */
  assign alumore = n2918_o; // (signal)
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:99:10  */
  assign n1013_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:100:20  */
  assign n1014_o = p[7];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:100:15  */
  assign n1015_o = ~n1014_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:100:29  */
  assign n1017_o = n1013_o == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:101:20  */
  assign n1018_o = p[7];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:101:29  */
  assign n1020_o = n1013_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:102:20  */
  assign n1021_o = p[6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:102:15  */
  assign n1022_o = ~n1021_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:102:29  */
  assign n1024_o = n1013_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:103:20  */
  assign n1025_o = p[6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:103:29  */
  assign n1027_o = n1013_o == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:104:20  */
  assign n1028_o = p[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:104:15  */
  assign n1029_o = ~n1028_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:104:29  */
  assign n1031_o = n1013_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:105:20  */
  assign n1032_o = p[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:105:29  */
  assign n1034_o = n1013_o == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:106:20  */
  assign n1035_o = p[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:106:15  */
  assign n1036_o = ~n1035_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:106:29  */
  assign n1038_o = n1013_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:107:20  */
  assign n1039_o = p[1];
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n1040_o = {n1038_o, n1034_o, n1031_o, n1027_o, n1024_o, n1020_o, n1017_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:99:3  */
  always @*
    case (n1040_o)
      7'b1000000: n1041_o = n1036_o;
      7'b0100000: n1041_o = n1032_o;
      7'b0010000: n1041_o = n1029_o;
      7'b0001000: n1041_o = n1025_o;
      7'b0000100: n1041_o = n1022_o;
      7'b0000010: n1041_o = n1018_o;
      7'b0000001: n1041_o = n1015_o;
      default: n1041_o = n1039_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:12  */
  assign n1044_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:139:16  */
  assign n1045_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:142:18  */
  assign n1046_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:142:30  */
  assign n1048_o = n1046_o == 3'b111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:142:13  */
  assign n1051_o = n1048_o ? 4'b1011 : 4'b0011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:140:11  */
  assign n1053_o = n1045_o == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:149:18  */
  assign n1054_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:149:30  */
  assign n1056_o = n1054_o == 3'b111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:149:13  */
  assign n1059_o = n1056_o ? 4'b1010 : 4'b0010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:147:11  */
  assign n1061_o = n1045_o == 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:155:18  */
  assign n1062_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:155:30  */
  assign n1064_o = n1062_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:155:13  */
  assign n1067_o = n1064_o ? 4'b1001 : 4'b0001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:155:13  */
  assign n1070_o = n1064_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:18  */
  assign n1071_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:30  */
  assign n1073_o = n1071_o == 3'b111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:42  */
  assign n1074_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:54  */
  assign n1076_o = n1074_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:37  */
  assign n1077_o = n1073_o | n1076_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:66  */
  assign n1078_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:78  */
  assign n1080_o = n1078_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:61  */
  assign n1081_o = n1077_o | n1080_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:161:13  */
  assign n1084_o = n1081_o ? 4'b1001 : 4'b1000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:154:11  */
  assign n1086_o = n1045_o == 2'b11;
  assign n1087_o = {n1086_o, n1061_o, n1053_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:139:9  */
  always @*
    case (n1087_o)
      3'b100: n1091_o = n1067_o;
      3'b010: n1091_o = 4'b0010;
      3'b001: n1091_o = 4'b0011;
      default: n1091_o = 4'b0001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:139:9  */
  always @*
    case (n1087_o)
      3'b100: n1093_o = n1084_o;
      3'b010: n1093_o = n1059_o;
      3'b001: n1093_o = n1051_o;
      default: n1093_o = 4'b0001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:139:9  */
  always @*
    case (n1087_o)
      3'b100: n1095_o = n1070_o;
      3'b010: n1095_o = 1'b0;
      3'b001: n1095_o = 1'b0;
      default: n1095_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:138:7  */
  assign n1097_o = n1044_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:16  */
  assign n1098_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:18  */
  assign n1099_o = ir[4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:22  */
  assign n1101_o = n1099_o != 1'b1;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:34  */
  assign n1102_o = ir[2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:38  */
  assign n1104_o = n1102_o != 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:29  */
  assign n1105_o = n1101_o | n1104_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:173:13  */
  assign n1108_o = n1105_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:172:11  */
  assign n1110_o = n1098_o == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:176:11  */
  assign n1112_o = n1098_o == 2'b01;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:178:11  */
  assign n1114_o = n1098_o == 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:183:18  */
  assign n1115_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:183:30  */
  assign n1117_o = n1115_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:183:13  */
  assign n1120_o = n1117_o ? 4'b0100 : 4'b0000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:183:13  */
  assign n1123_o = n1117_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n1124_o = {n1114_o, n1112_o, n1110_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:9  */
  always @*
    case (n1124_o)
      3'b100: n1126_o = 4'b0000;
      3'b010: n1126_o = 4'b0000;
      3'b001: n1126_o = 4'b0000;
      default: n1126_o = n1120_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:9  */
  always @*
    case (n1124_o)
      3'b100: n1131_o = 1'b0;
      3'b010: n1131_o = 1'b1;
      3'b001: n1131_o = 1'b0;
      default: n1131_o = 1'b1;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:9  */
  always @*
    case (n1124_o)
      3'b100: n1135_o = 1'b1;
      3'b010: n1135_o = 1'b0;
      3'b001: n1135_o = 1'b0;
      default: n1135_o = 1'b1;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:9  */
  always @*
    case (n1124_o)
      3'b100: n1137_o = 1'b0;
      3'b010: n1137_o = 1'b0;
      3'b001: n1137_o = n1108_o;
      default: n1137_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:171:9  */
  always @*
    case (n1124_o)
      3'b100: n1139_o = 1'b0;
      3'b010: n1139_o = 1'b0;
      3'b001: n1139_o = 1'b0;
      default: n1139_o = n1123_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:169:7  */
  assign n1141_o = n1044_o == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:189:16  */
  assign n1142_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:191:18  */
  assign n1143_o = ir[4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:191:22  */
  assign n1144_o = ~n1143_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:191:13  */
  assign n1147_o = n1144_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:190:11  */
  assign n1149_o = n1142_o == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:189:9  */
  always @*
    case (n1149_o)
      1'b1: n1152_o = 4'b0011;
      default: n1152_o = 4'b0001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:189:9  */
  always @*
    case (n1149_o)
      1'b1: n1154_o = n1147_o;
      default: n1154_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:188:7  */
  assign n1156_o = n1044_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:199:16  */
  assign n1157_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:201:16  */
  assign n1158_o = ir[4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:201:20  */
  assign n1159_o = ~n1158_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:201:11  */
  assign n1162_o = n1159_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:200:9  */
  assign n1164_o = n1157_o == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:199:9  */
  always @*
    case (n1164_o)
      1'b1: n1167_o = 4'b0010;
      default: n1167_o = 4'b0001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:199:9  */
  always @*
    case (n1164_o)
      1'b1: n1169_o = n1162_o;
      default: n1169_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:198:7  */
  assign n1171_o = n1044_o == 3'b111;
  assign n1172_o = {n1171_o, n1156_o, n1141_o, n1097_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1174_o = n1167_o;
      4'b0100: n1174_o = n1152_o;
      4'b0010: n1174_o = n1126_o;
      4'b0001: n1174_o = n1091_o;
      default: n1174_o = 4'b0001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1177_o = 4'b0000;
      4'b0100: n1177_o = 4'b0000;
      4'b0010: n1177_o = 4'b0000;
      4'b0001: n1177_o = n1093_o;
      default: n1177_o = 4'b0000;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1180_o = 1'b0;
      4'b0100: n1180_o = 1'b0;
      4'b0010: n1180_o = n1131_o;
      4'b0001: n1180_o = 1'b0;
      default: n1180_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1183_o = n1169_o;
      4'b0100: n1183_o = 1'b0;
      4'b0010: n1183_o = n1135_o;
      4'b0001: n1183_o = 1'b0;
      default: n1183_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1186_o = 1'b0;
      4'b0100: n1186_o = n1154_o;
      4'b0010: n1186_o = n1137_o;
      4'b0001: n1186_o = 1'b0;
      default: n1186_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:137:5  */
  always @*
    case (n1172_o)
      4'b1000: n1189_o = 1'b0;
      4'b0100: n1189_o = 1'b0;
      4'b0010: n1189_o = n1139_o;
      4'b0001: n1189_o = n1095_o;
      default: n1189_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:10  */
  assign n1191_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:23  */
  assign n1193_o = n1191_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:37  */
  assign n1194_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:31  */
  assign n1195_o = n1194_o & n1193_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:56  */
  assign n1197_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:67  */
  assign n1198_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:70  */
  assign n1199_o = ~n1198_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:62  */
  assign n1200_o = n1197_o | n1199_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:47  */
  assign n1201_o = n1200_o & n1195_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:212:12  */
  assign n1203_o = ir == 8'b11101011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:212:7  */
  assign n1206_o = n1203_o ? 4'b0001 : 4'b0000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:211:5  */
  assign n1207_o = n1201_o ? n1206_o : n1174_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:12  */
  assign n1208_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:232:15  */
  assign n1210_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:236:15  */
  assign n1212_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:241:15  */
  assign n1214_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:246:15  */
  assign n1216_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:249:15  */
  assign n1218_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:252:15  */
  assign n1220_o = mcycle == 3'b110;
  assign n1221_o = {n1220_o, n1218_o, n1216_o, n1214_o, n1212_o, n1210_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1228_o = 2'b10;
      6'b010000: n1228_o = 2'b11;
      6'b001000: n1228_o = 2'b11;
      6'b000100: n1228_o = 2'b00;
      6'b000010: n1228_o = 2'b00;
      6'b000001: n1228_o = 2'b00;
      default: n1228_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1232_o = n1177_o;
      6'b010000: n1232_o = n1177_o;
      6'b001000: n1232_o = n1177_o;
      6'b000100: n1232_o = 4'b0101;
      6'b000010: n1232_o = 4'b0110;
      6'b000001: n1232_o = 4'b0111;
      default: n1232_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1235_o = 2'b10;
      6'b010000: n1235_o = 2'b00;
      6'b001000: n1235_o = 2'b00;
      6'b000100: n1235_o = 2'b00;
      6'b000010: n1235_o = 2'b00;
      6'b000001: n1235_o = 2'b00;
      default: n1235_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1240_o = 1'b0;
      6'b010000: n1240_o = 1'b0;
      6'b001000: n1240_o = 1'b1;
      6'b000100: n1240_o = 1'b1;
      6'b000010: n1240_o = 1'b1;
      6'b000001: n1240_o = 1'b0;
      default: n1240_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1243_o = 1'b0;
      6'b010000: n1243_o = 1'b1;
      6'b001000: n1243_o = 1'b0;
      6'b000100: n1243_o = 1'b0;
      6'b000010: n1243_o = 1'b0;
      6'b000001: n1243_o = 1'b0;
      default: n1243_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:231:13  */
  always @*
    case (n1221_o)
      6'b100000: n1248_o = 1'b0;
      6'b010000: n1248_o = 1'b0;
      6'b001000: n1248_o = 1'b0;
      6'b000100: n1248_o = 1'b1;
      6'b000010: n1248_o = 1'b1;
      6'b000001: n1248_o = 1'b1;
      default: n1248_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:228:11  */
  assign n1250_o = ir == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:259:15  */
  assign n1252_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:263:15  */
  assign n1254_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:267:15  */
  assign n1256_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:272:15  */
  assign n1258_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:274:15  */
  assign n1260_o = mcycle == 3'b101;
  assign n1261_o = {n1260_o, n1258_o, n1256_o, n1254_o, n1252_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1266_o = 2'b10;
      5'b01000: n1266_o = 2'b10;
      5'b00100: n1266_o = 2'b00;
      5'b00010: n1266_o = 2'b00;
      5'b00001: n1266_o = 2'b00;
      default: n1266_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1269_o = n1177_o;
      5'b01000: n1269_o = n1177_o;
      5'b00100: n1269_o = 4'b0110;
      5'b00010: n1269_o = 4'b0111;
      5'b00001: n1269_o = n1177_o;
      default: n1269_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1273_o = 2'b10;
      5'b01000: n1273_o = 2'b00;
      5'b00100: n1273_o = 2'b00;
      5'b00010: n1273_o = 2'b00;
      5'b00001: n1273_o = 2'b01;
      default: n1273_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1277_o = 1'b0;
      5'b01000: n1277_o = 1'b1;
      5'b00100: n1277_o = 1'b1;
      5'b00010: n1277_o = 1'b0;
      5'b00001: n1277_o = 1'b0;
      default: n1277_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1280_o = 1'b0;
      5'b01000: n1280_o = 1'b0;
      5'b00100: n1280_o = 1'b0;
      5'b00010: n1280_o = 1'b0;
      5'b00001: n1280_o = 1'b1;
      default: n1280_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:258:13  */
  always @*
    case (n1261_o)
      5'b10000: n1284_o = 1'b0;
      5'b01000: n1284_o = 1'b0;
      5'b00100: n1284_o = 1'b1;
      5'b00010: n1284_o = 1'b1;
      5'b00001: n1284_o = 1'b0;
      default: n1284_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:256:11  */
  assign n1286_o = ir == 8'b00100000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:281:15  */
  assign n1288_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:283:15  */
  assign n1290_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:286:15  */
  assign n1292_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:290:15  */
  assign n1294_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:295:15  */
  assign n1296_o = mcycle == 3'b101;
  assign n1297_o = {n1296_o, n1294_o, n1292_o, n1290_o, n1288_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1299_o = n1207_o;
      5'b01000: n1299_o = n1207_o;
      5'b00100: n1299_o = 4'b0000;
      5'b00010: n1299_o = n1207_o;
      5'b00001: n1299_o = n1207_o;
      default: n1299_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1305_o = 2'b10;
      5'b01000: n1305_o = 2'b00;
      5'b00100: n1305_o = 2'b00;
      5'b00010: n1305_o = 2'b00;
      5'b00001: n1305_o = 2'b00;
      default: n1305_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1308_o = 2'b10;
      5'b01000: n1308_o = 2'b00;
      5'b00100: n1308_o = 2'b00;
      5'b00010: n1308_o = 2'b00;
      5'b00001: n1308_o = 2'b00;
      default: n1308_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1313_o = 1'b0;
      5'b01000: n1313_o = 1'b1;
      5'b00100: n1313_o = 1'b1;
      5'b00010: n1313_o = 1'b1;
      5'b00001: n1313_o = 1'b0;
      default: n1313_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1316_o = 1'b0;
      5'b01000: n1316_o = 1'b1;
      5'b00100: n1316_o = 1'b0;
      5'b00010: n1316_o = 1'b0;
      5'b00001: n1316_o = 1'b0;
      default: n1316_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:280:15  */
  always @*
    case (n1297_o)
      5'b10000: n1319_o = 1'b0;
      5'b01000: n1319_o = 1'b1;
      5'b00100: n1319_o = 1'b0;
      5'b00010: n1319_o = 1'b0;
      5'b00001: n1319_o = 1'b0;
      default: n1319_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:278:13  */
  assign n1321_o = ir == 8'b01000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:302:15  */
  assign n1323_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:304:15  */
  assign n1325_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:307:15  */
  assign n1327_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:311:15  */
  assign n1329_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:313:15  */
  assign n1331_o = mcycle == 3'b101;
  assign n1332_o = {n1331_o, n1329_o, n1327_o, n1325_o, n1323_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:301:13  */
  always @*
    case (n1332_o)
      5'b10000: n1337_o = 2'b10;
      5'b01000: n1337_o = 2'b10;
      5'b00100: n1337_o = 2'b00;
      5'b00010: n1337_o = 2'b00;
      5'b00001: n1337_o = 2'b00;
      default: n1337_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:301:13  */
  always @*
    case (n1332_o)
      5'b10000: n1341_o = 2'b01;
      5'b01000: n1341_o = 2'b10;
      5'b00100: n1341_o = 2'b00;
      5'b00010: n1341_o = 2'b00;
      5'b00001: n1341_o = 2'b00;
      default: n1341_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:301:13  */
  always @*
    case (n1332_o)
      5'b10000: n1345_o = 1'b0;
      5'b01000: n1345_o = 1'b0;
      5'b00100: n1345_o = 1'b1;
      5'b00010: n1345_o = 1'b1;
      5'b00001: n1345_o = 1'b0;
      default: n1345_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:301:13  */
  always @*
    case (n1332_o)
      5'b10000: n1348_o = 1'b0;
      5'b01000: n1348_o = 1'b0;
      5'b00100: n1348_o = 1'b1;
      5'b00010: n1348_o = 1'b0;
      5'b00001: n1348_o = 1'b0;
      default: n1348_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:299:11  */
  assign n1350_o = ir == 8'b01100000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:319:23  */
  assign n1352_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:319:36  */
  assign n1353_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:319:30  */
  assign n1354_o = n1353_o & n1352_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:319:15  */
  assign n1357_o = n1354_o ? 3'b001 : 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:24  */
  assign n1360_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:36  */
  assign n1361_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:39  */
  assign n1362_o = ~n1361_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:31  */
  assign n1363_o = n1360_o | n1362_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:326:26  */
  assign n1364_o = ir[7:4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:327:19  */
  assign n1366_o = n1364_o == 4'b0000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:329:19  */
  assign n1368_o = n1364_o == 4'b0100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:332:29  */
  assign n1370_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:332:21  */
  assign n1372_o = n1370_o ? 4'b0011 : n1177_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:332:21  */
  assign n1375_o = n1370_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:331:19  */
  assign n1377_o = n1364_o == 4'b0101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:338:29  */
  assign n1379_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:338:21  */
  assign n1381_o = n1379_o ? 4'b0010 : n1177_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:338:21  */
  assign n1384_o = n1379_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:337:19  */
  assign n1386_o = n1364_o == 4'b1101;
  assign n1387_o = {n1386_o, n1377_o, n1368_o, n1366_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:326:19  */
  always @*
    case (n1387_o)
      4'b1000: n1390_o = n1381_o;
      4'b0100: n1390_o = n1372_o;
      4'b0010: n1390_o = 4'b0001;
      4'b0001: n1390_o = 4'b0101;
      default: n1390_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:326:19  */
  always @*
    case (n1387_o)
      4'b1000: n1392_o = n1384_o;
      4'b0100: n1392_o = n1375_o;
      4'b0010: n1392_o = 1'b1;
      4'b0001: n1392_o = 1'b1;
      default: n1392_o = 1'b1;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:17  */
  assign n1396_o = n1363_o ? 2'b00 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:17  */
  assign n1397_o = n1363_o ? n1390_o : n1177_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:324:17  */
  assign n1399_o = n1363_o ? n1392_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:323:15  */
  assign n1401_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:347:15  */
  assign n1403_o = mcycle == 3'b010;
  assign n1404_o = {n1403_o, n1401_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:322:15  */
  always @*
    case (n1404_o)
      2'b10: n1406_o = 2'b10;
      2'b01: n1406_o = n1396_o;
      default: n1406_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:322:15  */
  always @*
    case (n1404_o)
      2'b10: n1407_o = n1177_o;
      2'b01: n1407_o = n1397_o;
      default: n1407_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:322:15  */
  always @*
    case (n1404_o)
      2'b10: n1410_o = 1'b1;
      2'b01: n1410_o = 1'b0;
      default: n1410_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:322:15  */
  always @*
    case (n1404_o)
      2'b10: n1412_o = 1'b0;
      2'b01: n1412_o = n1399_o;
      default: n1412_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:13  */
  assign n1414_o = ir == 8'b00001000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:24  */
  assign n1416_o = ir == 8'b01001000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:24  */
  assign n1417_o = n1414_o | n1416_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:32  */
  assign n1419_o = ir == 8'b01011010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:32  */
  assign n1420_o = n1417_o | n1419_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:40  */
  assign n1422_o = ir == 8'b11011010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:317:40  */
  assign n1423_o = n1420_o | n1422_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:353:21  */
  assign n1425_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:353:34  */
  assign n1426_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:353:28  */
  assign n1427_o = n1426_o & n1425_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:353:13  */
  assign n1430_o = n1427_o ? 3'b001 : 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:356:20  */
  assign n1432_o = ir[7:4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:357:15  */
  assign n1434_o = n1432_o == 4'b0010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:359:15  */
  assign n1436_o = n1432_o == 4'b0110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:362:25  */
  assign n1438_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:362:17  */
  assign n1440_o = n1438_o ? 1'b1 : n1186_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:361:15  */
  assign n1442_o = n1432_o == 4'b0111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:366:25  */
  assign n1444_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:366:17  */
  assign n1446_o = n1444_o ? 1'b1 : n1183_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:365:15  */
  assign n1448_o = n1432_o == 4'b1111;
  assign n1449_o = {n1448_o, n1442_o, n1436_o, n1434_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:356:13  */
  always @*
    case (n1449_o)
      4'b1000: n1451_o = n1180_o;
      4'b0100: n1451_o = n1180_o;
      4'b0010: n1451_o = 1'b1;
      4'b0001: n1451_o = n1180_o;
      default: n1451_o = n1180_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:356:13  */
  always @*
    case (n1449_o)
      4'b1000: n1454_o = 1'b0;
      4'b0100: n1454_o = 1'b0;
      4'b0010: n1454_o = 1'b0;
      4'b0001: n1454_o = 1'b1;
      default: n1454_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:356:13  */
  always @*
    case (n1449_o)
      4'b1000: n1455_o = n1446_o;
      4'b0100: n1455_o = n1183_o;
      4'b0010: n1455_o = n1183_o;
      4'b0001: n1455_o = n1183_o;
      default: n1455_o = n1183_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:356:13  */
  always @*
    case (n1449_o)
      4'b1000: n1456_o = n1186_o;
      4'b0100: n1456_o = n1440_o;
      4'b0010: n1456_o = n1186_o;
      4'b0001: n1456_o = n1186_o;
      default: n1456_o = n1186_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:373:25  */
  assign n1458_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:373:38  */
  assign n1459_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:373:42  */
  assign n1460_o = ~n1459_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:373:33  */
  assign n1461_o = n1458_o | n1460_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:373:17  */
  assign n1464_o = n1461_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:372:15  */
  assign n1466_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:25  */
  assign n1468_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:38  */
  assign n1469_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:42  */
  assign n1470_o = ~n1469_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:33  */
  assign n1471_o = n1468_o | n1470_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:17  */
  assign n1474_o = n1471_o ? 2'b00 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:377:17  */
  assign n1476_o = n1471_o ? 1'b0 : n1454_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:376:15  */
  assign n1478_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:381:15  */
  assign n1480_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:385:15  */
  assign n1482_o = mcycle == 3'b011;
  assign n1483_o = {n1482_o, n1480_o, n1478_o, n1466_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:371:13  */
  always @*
    case (n1483_o)
      4'b1000: n1485_o = 4'b0000;
      4'b0100: n1485_o = n1207_o;
      4'b0010: n1485_o = n1207_o;
      4'b0001: n1485_o = n1207_o;
      default: n1485_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:371:13  */
  always @*
    case (n1483_o)
      4'b1000: n1488_o = 2'b10;
      4'b0100: n1488_o = 2'b00;
      4'b0010: n1488_o = n1474_o;
      4'b0001: n1488_o = 2'b10;
      default: n1488_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:371:13  */
  always @*
    case (n1483_o)
      4'b1000: n1491_o = 1'b0;
      4'b0100: n1491_o = 1'b1;
      4'b0010: n1491_o = 1'b0;
      4'b0001: n1491_o = 1'b0;
      default: n1491_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:371:13  */
  always @*
    case (n1483_o)
      4'b1000: n1493_o = n1454_o;
      4'b0100: n1493_o = 1'b0;
      4'b0010: n1493_o = n1476_o;
      4'b0001: n1493_o = n1454_o;
      default: n1493_o = n1454_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:371:13  */
  always @*
    case (n1483_o)
      4'b1000: n1495_o = 1'b0;
      4'b0100: n1495_o = 1'b0;
      4'b0010: n1495_o = 1'b0;
      4'b0001: n1495_o = n1464_o;
      default: n1495_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:11  */
  assign n1497_o = ir == 8'b00101000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:23  */
  assign n1499_o = ir == 8'b01101000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:23  */
  assign n1500_o = n1497_o | n1499_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:31  */
  assign n1502_o = ir == 8'b01111010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:31  */
  assign n1503_o = n1500_o | n1502_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:39  */
  assign n1505_o = ir == 8'b11111010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:351:39  */
  assign n1506_o = n1503_o | n1505_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:392:15  */
  assign n1508_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:393:15  */
  assign n1510_o = mcycle == 3'b001;
  assign n1511_o = {n1510_o, n1508_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:391:13  */
  always @*
    case (n1511_o)
      2'b10: n1514_o = 2'b01;
      2'b01: n1514_o = 2'b00;
      default: n1514_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:389:11  */
  assign n1516_o = ir == 8'b10100000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:389:22  */
  assign n1518_o = ir == 8'b11000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:389:22  */
  assign n1519_o = n1516_o | n1518_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:389:30  */
  assign n1521_o = ir == 8'b11100000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:389:30  */
  assign n1522_o = n1519_o | n1521_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:400:15  */
  assign n1524_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:401:15  */
  assign n1526_o = mcycle == 3'b001;
  assign n1527_o = {n1526_o, n1524_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:399:13  */
  always @*
    case (n1527_o)
      2'b10: n1529_o = 4'b0011;
      2'b01: n1529_o = n1207_o;
      default: n1529_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:397:11  */
  assign n1531_o = ir == 8'b10001000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:408:15  */
  assign n1533_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:409:15  */
  assign n1535_o = mcycle == 3'b001;
  assign n1536_o = {n1535_o, n1533_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:407:13  */
  always @*
    case (n1536_o)
      2'b10: n1538_o = 4'b0010;
      2'b01: n1538_o = n1207_o;
      default: n1538_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:405:11  */
  assign n1540_o = ir == 8'b11001010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:414:21  */
  assign n1542_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:414:13  */
  assign n1544_o = n1542_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:420:15  */
  assign n1546_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:421:15  */
  assign n1548_o = mcycle == 3'b001;
  assign n1549_o = {n1548_o, n1546_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:419:13  */
  always @*
    case (n1549_o)
      2'b10: n1551_o = 4'b0100;
      2'b01: n1551_o = n1207_o;
      default: n1551_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:413:11  */
  assign n1553_o = ir == 8'b00011010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:413:22  */
  assign n1555_o = ir == 8'b00111010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:413:22  */
  assign n1556_o = n1553_o | n1555_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:11  */
  assign n1563_o = ir == 8'b00001010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:22  */
  assign n1565_o = ir == 8'b00101010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:22  */
  assign n1566_o = n1563_o | n1565_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:30  */
  assign n1568_o = ir == 8'b01001010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:30  */
  assign n1569_o = n1566_o | n1568_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:38  */
  assign n1571_o = ir == 8'b01101010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:425:38  */
  assign n1572_o = n1569_o | n1571_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:433:11  */
  assign n1579_o = ir == 8'b10001010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:433:22  */
  assign n1581_o = ir == 8'b10011000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:433:22  */
  assign n1582_o = n1579_o | n1581_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:442:15  */
  assign n1584_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:443:15  */
  assign n1586_o = mcycle == 3'b001;
  assign n1587_o = {n1586_o, n1584_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:441:13  */
  always @*
    case (n1587_o)
      2'b10: n1589_o = 4'b0001;
      2'b01: n1589_o = n1207_o;
      default: n1589_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:440:11  */
  assign n1591_o = ir == 8'b10101010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:440:22  */
  assign n1593_o = ir == 8'b10101000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:440:22  */
  assign n1594_o = n1591_o | n1593_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:447:11  */
  assign n1596_o = ir == 8'b10011010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:452:15  */
  assign n1598_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:453:15  */
  assign n1600_o = mcycle == 3'b001;
  assign n1601_o = {n1600_o, n1598_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:451:13  */
  always @*
    case (n1601_o)
      2'b10: n1603_o = 4'b0100;
      2'b01: n1603_o = n1207_o;
      default: n1603_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:449:11  */
  assign n1605_o = ir == 8'b10111010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:459:15  */
  assign n1607_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:460:15  */
  assign n1609_o = mcycle == 3'b001;
  assign n1610_o = {n1609_o, n1607_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:458:13  */
  always @*
    case (n1610_o)
      2'b10: n1613_o = 2'b01;
      2'b01: n1613_o = 2'b00;
      default: n1613_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:457:11  */
  assign n1615_o = ir == 8'b10000000;
  assign n1618_o = {n1615_o, n1605_o, n1596_o, n1594_o, n1582_o, n1572_o, n1556_o, n1540_o, n1531_o, n1522_o, n1506_o, n1423_o, n1350_o, n1321_o, n1286_o, n1250_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1624_o = 3'b001;
      16'b0100000000000000: n1624_o = 3'b001;
      16'b0010000000000000: n1624_o = 3'b001;
      16'b0001000000000000: n1624_o = 3'b001;
      16'b0000100000000000: n1624_o = 3'b001;
      16'b0000010000000000: n1624_o = 3'b001;
      16'b0000001000000000: n1624_o = 3'b001;
      16'b0000000100000000: n1624_o = 3'b001;
      16'b0000000010000000: n1624_o = 3'b001;
      16'b0000000001000000: n1624_o = 3'b001;
      16'b0000000000100000: n1624_o = n1430_o;
      16'b0000000000010000: n1624_o = n1357_o;
      16'b0000000000001000: n1624_o = 3'b101;
      16'b0000000000000100: n1624_o = 3'b101;
      16'b0000000000000010: n1624_o = 3'b101;
      16'b0000000000000001: n1624_o = 3'b110;
      default: n1624_o = 3'b001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1626_o = n1207_o;
      16'b0100000000000000: n1626_o = n1603_o;
      16'b0010000000000000: n1626_o = n1207_o;
      16'b0001000000000000: n1626_o = n1589_o;
      16'b0000100000000000: n1626_o = n1207_o;
      16'b0000010000000000: n1626_o = 4'b0001;
      16'b0000001000000000: n1626_o = n1551_o;
      16'b0000000100000000: n1626_o = n1538_o;
      16'b0000000010000000: n1626_o = n1529_o;
      16'b0000000001000000: n1626_o = n1207_o;
      16'b0000000000100000: n1626_o = n1485_o;
      16'b0000000000010000: n1626_o = n1207_o;
      16'b0000000000001000: n1626_o = n1207_o;
      16'b0000000000000100: n1626_o = n1299_o;
      16'b0000000000000010: n1626_o = n1207_o;
      16'b0000000000000001: n1626_o = n1207_o;
      default: n1626_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1628_o = 2'b10;
      16'b0100000000000000: n1628_o = 2'b10;
      16'b0010000000000000: n1628_o = 2'b10;
      16'b0001000000000000: n1628_o = 2'b10;
      16'b0000100000000000: n1628_o = 2'b10;
      16'b0000010000000000: n1628_o = 2'b10;
      16'b0000001000000000: n1628_o = 2'b10;
      16'b0000000100000000: n1628_o = 2'b10;
      16'b0000000010000000: n1628_o = 2'b10;
      16'b0000000001000000: n1628_o = 2'b10;
      16'b0000000000100000: n1628_o = n1488_o;
      16'b0000000000010000: n1628_o = n1406_o;
      16'b0000000000001000: n1628_o = n1337_o;
      16'b0000000000000100: n1628_o = n1305_o;
      16'b0000000000000010: n1628_o = n1266_o;
      16'b0000000000000001: n1628_o = n1228_o;
      default: n1628_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1629_o = n1177_o;
      16'b0100000000000000: n1629_o = n1177_o;
      16'b0010000000000000: n1629_o = n1177_o;
      16'b0001000000000000: n1629_o = n1177_o;
      16'b0000100000000000: n1629_o = n1177_o;
      16'b0000010000000000: n1629_o = n1177_o;
      16'b0000001000000000: n1629_o = n1177_o;
      16'b0000000100000000: n1629_o = n1177_o;
      16'b0000000010000000: n1629_o = n1177_o;
      16'b0000000001000000: n1629_o = n1177_o;
      16'b0000000000100000: n1629_o = n1177_o;
      16'b0000000000010000: n1629_o = n1407_o;
      16'b0000000000001000: n1629_o = n1177_o;
      16'b0000000000000100: n1629_o = n1177_o;
      16'b0000000000000010: n1629_o = n1269_o;
      16'b0000000000000001: n1629_o = n1232_o;
      default: n1629_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1631_o = n1613_o;
      16'b0100000000000000: n1631_o = 2'b00;
      16'b0010000000000000: n1631_o = 2'b00;
      16'b0001000000000000: n1631_o = 2'b00;
      16'b0000100000000000: n1631_o = 2'b00;
      16'b0000010000000000: n1631_o = 2'b00;
      16'b0000001000000000: n1631_o = 2'b00;
      16'b0000000100000000: n1631_o = 2'b00;
      16'b0000000010000000: n1631_o = 2'b00;
      16'b0000000001000000: n1631_o = n1514_o;
      16'b0000000000100000: n1631_o = 2'b00;
      16'b0000000000010000: n1631_o = 2'b00;
      16'b0000000000001000: n1631_o = n1341_o;
      16'b0000000000000100: n1631_o = n1308_o;
      16'b0000000000000010: n1631_o = n1273_o;
      16'b0000000000000001: n1631_o = n1235_o;
      default: n1631_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1633_o = 1'b0;
      16'b0100000000000000: n1633_o = 1'b0;
      16'b0010000000000000: n1633_o = 1'b0;
      16'b0001000000000000: n1633_o = 1'b0;
      16'b0000100000000000: n1633_o = 1'b0;
      16'b0000010000000000: n1633_o = 1'b0;
      16'b0000001000000000: n1633_o = 1'b0;
      16'b0000000100000000: n1633_o = 1'b0;
      16'b0000000010000000: n1633_o = 1'b0;
      16'b0000000001000000: n1633_o = 1'b0;
      16'b0000000000100000: n1633_o = n1491_o;
      16'b0000000000010000: n1633_o = 1'b0;
      16'b0000000000001000: n1633_o = n1345_o;
      16'b0000000000000100: n1633_o = n1313_o;
      16'b0000000000000010: n1633_o = 1'b0;
      16'b0000000000000001: n1633_o = 1'b0;
      default: n1633_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1635_o = 1'b0;
      16'b0100000000000000: n1635_o = 1'b0;
      16'b0010000000000000: n1635_o = 1'b0;
      16'b0001000000000000: n1635_o = 1'b0;
      16'b0000100000000000: n1635_o = 1'b0;
      16'b0000010000000000: n1635_o = 1'b0;
      16'b0000001000000000: n1635_o = 1'b0;
      16'b0000000100000000: n1635_o = 1'b0;
      16'b0000000010000000: n1635_o = 1'b0;
      16'b0000000001000000: n1635_o = 1'b0;
      16'b0000000000100000: n1635_o = 1'b0;
      16'b0000000000010000: n1635_o = n1410_o;
      16'b0000000000001000: n1635_o = 1'b0;
      16'b0000000000000100: n1635_o = 1'b0;
      16'b0000000000000010: n1635_o = n1277_o;
      16'b0000000000000001: n1635_o = n1240_o;
      default: n1635_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1638_o = n1180_o;
      16'b0100000000000000: n1638_o = n1180_o;
      16'b0010000000000000: n1638_o = n1180_o;
      16'b0001000000000000: n1638_o = n1180_o;
      16'b0000100000000000: n1638_o = 1'b1;
      16'b0000010000000000: n1638_o = 1'b1;
      16'b0000001000000000: n1638_o = n1544_o;
      16'b0000000100000000: n1638_o = n1180_o;
      16'b0000000010000000: n1638_o = n1180_o;
      16'b0000000001000000: n1638_o = n1180_o;
      16'b0000000000100000: n1638_o = n1451_o;
      16'b0000000000010000: n1638_o = n1180_o;
      16'b0000000000001000: n1638_o = n1180_o;
      16'b0000000000000100: n1638_o = n1180_o;
      16'b0000000000000010: n1638_o = n1180_o;
      16'b0000000000000001: n1638_o = n1180_o;
      default: n1638_o = n1180_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1640_o = 1'b0;
      16'b0100000000000000: n1640_o = 1'b0;
      16'b0010000000000000: n1640_o = 1'b0;
      16'b0001000000000000: n1640_o = 1'b0;
      16'b0000100000000000: n1640_o = 1'b0;
      16'b0000010000000000: n1640_o = 1'b0;
      16'b0000001000000000: n1640_o = 1'b0;
      16'b0000000100000000: n1640_o = 1'b0;
      16'b0000000010000000: n1640_o = 1'b0;
      16'b0000000001000000: n1640_o = 1'b0;
      16'b0000000000100000: n1640_o = n1493_o;
      16'b0000000000010000: n1640_o = 1'b0;
      16'b0000000000001000: n1640_o = 1'b0;
      16'b0000000000000100: n1640_o = n1316_o;
      16'b0000000000000010: n1640_o = 1'b0;
      16'b0000000000000001: n1640_o = 1'b0;
      default: n1640_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1643_o = n1183_o;
      16'b0100000000000000: n1643_o = 1'b1;
      16'b0010000000000000: n1643_o = n1183_o;
      16'b0001000000000000: n1643_o = n1183_o;
      16'b0000100000000000: n1643_o = n1183_o;
      16'b0000010000000000: n1643_o = n1183_o;
      16'b0000001000000000: n1643_o = n1183_o;
      16'b0000000100000000: n1643_o = 1'b1;
      16'b0000000010000000: n1643_o = n1183_o;
      16'b0000000001000000: n1643_o = n1183_o;
      16'b0000000000100000: n1643_o = n1455_o;
      16'b0000000000010000: n1643_o = n1183_o;
      16'b0000000000001000: n1643_o = n1183_o;
      16'b0000000000000100: n1643_o = n1183_o;
      16'b0000000000000010: n1643_o = n1183_o;
      16'b0000000000000001: n1643_o = n1183_o;
      default: n1643_o = n1183_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1645_o = n1186_o;
      16'b0100000000000000: n1645_o = n1186_o;
      16'b0010000000000000: n1645_o = n1186_o;
      16'b0001000000000000: n1645_o = n1186_o;
      16'b0000100000000000: n1645_o = n1186_o;
      16'b0000010000000000: n1645_o = n1186_o;
      16'b0000001000000000: n1645_o = n1186_o;
      16'b0000000100000000: n1645_o = n1186_o;
      16'b0000000010000000: n1645_o = 1'b1;
      16'b0000000001000000: n1645_o = n1186_o;
      16'b0000000000100000: n1645_o = n1456_o;
      16'b0000000000010000: n1645_o = n1186_o;
      16'b0000000000001000: n1645_o = n1186_o;
      16'b0000000000000100: n1645_o = n1186_o;
      16'b0000000000000010: n1645_o = n1186_o;
      16'b0000000000000001: n1645_o = n1186_o;
      default: n1645_o = n1186_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1647_o = n1189_o;
      16'b0100000000000000: n1647_o = n1189_o;
      16'b0010000000000000: n1647_o = 1'b1;
      16'b0001000000000000: n1647_o = n1189_o;
      16'b0000100000000000: n1647_o = n1189_o;
      16'b0000010000000000: n1647_o = n1189_o;
      16'b0000001000000000: n1647_o = n1189_o;
      16'b0000000100000000: n1647_o = n1189_o;
      16'b0000000010000000: n1647_o = n1189_o;
      16'b0000000001000000: n1647_o = n1189_o;
      16'b0000000000100000: n1647_o = n1189_o;
      16'b0000000000010000: n1647_o = n1189_o;
      16'b0000000000001000: n1647_o = n1189_o;
      16'b0000000000000100: n1647_o = n1189_o;
      16'b0000000000000010: n1647_o = n1189_o;
      16'b0000000000000001: n1647_o = n1189_o;
      default: n1647_o = n1189_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1649_o = 1'b0;
      16'b0100000000000000: n1649_o = 1'b0;
      16'b0010000000000000: n1649_o = 1'b0;
      16'b0001000000000000: n1649_o = 1'b0;
      16'b0000100000000000: n1649_o = 1'b0;
      16'b0000010000000000: n1649_o = 1'b0;
      16'b0000001000000000: n1649_o = 1'b0;
      16'b0000000100000000: n1649_o = 1'b0;
      16'b0000000010000000: n1649_o = 1'b0;
      16'b0000000001000000: n1649_o = 1'b0;
      16'b0000000000100000: n1649_o = 1'b0;
      16'b0000000000010000: n1649_o = 1'b0;
      16'b0000000000001000: n1649_o = n1348_o;
      16'b0000000000000100: n1649_o = n1319_o;
      16'b0000000000000010: n1649_o = n1280_o;
      16'b0000000000000001: n1649_o = n1243_o;
      default: n1649_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1651_o = 1'b0;
      16'b0100000000000000: n1651_o = 1'b0;
      16'b0010000000000000: n1651_o = 1'b0;
      16'b0001000000000000: n1651_o = 1'b0;
      16'b0000100000000000: n1651_o = 1'b0;
      16'b0000010000000000: n1651_o = 1'b0;
      16'b0000001000000000: n1651_o = 1'b0;
      16'b0000000100000000: n1651_o = 1'b0;
      16'b0000000010000000: n1651_o = 1'b0;
      16'b0000000001000000: n1651_o = 1'b0;
      16'b0000000000100000: n1651_o = n1495_o;
      16'b0000000000010000: n1651_o = 1'b0;
      16'b0000000000001000: n1651_o = 1'b0;
      16'b0000000000000100: n1651_o = 1'b0;
      16'b0000000000000010: n1651_o = 1'b0;
      16'b0000000000000001: n1651_o = 1'b0;
      default: n1651_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:227:9  */
  always @*
    case (n1618_o)
      16'b1000000000000000: n1653_o = 1'b0;
      16'b0100000000000000: n1653_o = 1'b0;
      16'b0010000000000000: n1653_o = 1'b0;
      16'b0001000000000000: n1653_o = 1'b0;
      16'b0000100000000000: n1653_o = 1'b0;
      16'b0000010000000000: n1653_o = 1'b0;
      16'b0000001000000000: n1653_o = 1'b0;
      16'b0000000100000000: n1653_o = 1'b0;
      16'b0000000010000000: n1653_o = 1'b0;
      16'b0000000001000000: n1653_o = 1'b0;
      16'b0000000000100000: n1653_o = 1'b0;
      16'b0000000000010000: n1653_o = n1412_o;
      16'b0000000000001000: n1653_o = 1'b0;
      16'b0000000000000100: n1653_o = 1'b0;
      16'b0000000000000010: n1653_o = n1284_o;
      16'b0000000000000001: n1653_o = n1248_o;
      default: n1653_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:7  */
  assign n1655_o = n1208_o == 5'b00000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:20  */
  assign n1657_o = n1208_o == 5'b01000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:20  */
  assign n1658_o = n1655_o | n1657_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:30  */
  assign n1660_o = n1208_o == 5'b01010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:30  */
  assign n1661_o = n1658_o | n1660_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:40  */
  assign n1663_o = n1208_o == 5'b11000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:40  */
  assign n1664_o = n1661_o | n1663_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:50  */
  assign n1666_o = n1208_o == 5'b11010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:225:50  */
  assign n1667_o = n1664_o | n1666_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:476:14  */
  assign n1668_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:476:27  */
  assign n1670_o = n1668_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:478:18  */
  assign n1672_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:478:30  */
  assign n1673_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:478:24  */
  assign n1674_o = n1673_o & n1672_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:478:11  */
  assign n1677_o = n1674_o ? 3'b111 : 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:476:9  */
  assign n1679_o = n1670_o ? n1677_o : 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:476:9  */
  assign n1682_o = n1670_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:483:11  */
  assign n1684_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:487:11  */
  assign n1686_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:490:11  */
  assign n1688_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:496:18  */
  assign n1689_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:496:31  */
  assign n1691_o = n1689_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:496:13  */
  assign n1694_o = n1691_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:494:11  */
  assign n1696_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:20  */
  assign n1698_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:32  */
  assign n1699_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:26  */
  assign n1700_o = n1699_o & n1698_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:46  */
  assign n1701_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:58  */
  assign n1703_o = n1701_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:40  */
  assign n1704_o = n1703_o & n1700_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:13  */
  assign n1707_o = n1704_o ? 2'b11 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:13  */
  assign n1710_o = n1704_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:501:13  */
  assign n1713_o = n1704_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:500:11  */
  assign n1715_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:506:11  */
  assign n1717_o = mcycle == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:511:11  */
  assign n1719_o = mcycle == 3'b111;
  assign n1720_o = {n1719_o, n1717_o, n1715_o, n1696_o, n1688_o, n1686_o, n1684_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1722_o = 4'b0001;
      7'b0100000: n1722_o = n1207_o;
      7'b0010000: n1722_o = n1207_o;
      7'b0001000: n1722_o = n1207_o;
      7'b0000100: n1722_o = n1207_o;
      7'b0000010: n1722_o = n1207_o;
      7'b0000001: n1722_o = n1207_o;
      default: n1722_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1729_o = 2'b10;
      7'b0100000: n1729_o = 2'b11;
      7'b0010000: n1729_o = n1707_o;
      7'b0001000: n1729_o = 2'b11;
      7'b0000100: n1729_o = 2'b01;
      7'b0000010: n1729_o = 2'b01;
      7'b0000001: n1729_o = 2'b01;
      default: n1729_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1732_o = 2'b00;
      7'b0100000: n1732_o = 2'b00;
      7'b0010000: n1732_o = 2'b00;
      7'b0001000: n1732_o = 2'b00;
      7'b0000100: n1732_o = 2'b00;
      7'b0000010: n1732_o = 2'b00;
      7'b0000001: n1732_o = 2'b01;
      default: n1732_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1735_o = 2'b00;
      7'b0100000: n1735_o = 2'b00;
      7'b0010000: n1735_o = 2'b00;
      7'b0001000: n1735_o = 2'b00;
      7'b0000100: n1735_o = 2'b01;
      7'b0000010: n1735_o = 2'b00;
      7'b0000001: n1735_o = 2'b00;
      default: n1735_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1738_o = 1'b0;
      7'b0100000: n1738_o = 1'b0;
      7'b0010000: n1738_o = 1'b0;
      7'b0001000: n1738_o = 1'b0;
      7'b0000100: n1738_o = 1'b0;
      7'b0000010: n1738_o = 1'b1;
      7'b0000001: n1738_o = 1'b0;
      default: n1738_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1740_o = 1'b0;
      7'b0100000: n1740_o = 1'b0;
      7'b0010000: n1740_o = n1710_o;
      7'b0001000: n1740_o = 1'b0;
      7'b0000100: n1740_o = 1'b0;
      7'b0000010: n1740_o = 1'b0;
      7'b0000001: n1740_o = 1'b0;
      default: n1740_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1743_o = 1'b0;
      7'b0100000: n1743_o = 1'b1;
      7'b0010000: n1743_o = 1'b0;
      7'b0001000: n1743_o = 1'b0;
      7'b0000100: n1743_o = 1'b0;
      7'b0000010: n1743_o = 1'b0;
      7'b0000001: n1743_o = 1'b0;
      default: n1743_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1746_o = 1'b0;
      7'b0100000: n1746_o = 1'b0;
      7'b0010000: n1746_o = 1'b0;
      7'b0001000: n1746_o = 1'b0;
      7'b0000100: n1746_o = 1'b0;
      7'b0000010: n1746_o = 1'b0;
      7'b0000001: n1746_o = 1'b1;
      default: n1746_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1749_o = 1'b0;
      7'b0100000: n1749_o = 1'b0;
      7'b0010000: n1749_o = 1'b0;
      7'b0001000: n1749_o = 1'b0;
      7'b0000100: n1749_o = 1'b1;
      7'b0000010: n1749_o = 1'b0;
      7'b0000001: n1749_o = 1'b0;
      default: n1749_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1752_o = 1'b0;
      7'b0100000: n1752_o = 1'b0;
      7'b0010000: n1752_o = 1'b0;
      7'b0001000: n1752_o = 1'b1;
      7'b0000100: n1752_o = 1'b0;
      7'b0000010: n1752_o = 1'b0;
      7'b0000001: n1752_o = 1'b0;
      default: n1752_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1755_o = 1'b0;
      7'b0100000: n1755_o = 1'b1;
      7'b0010000: n1755_o = 1'b0;
      7'b0001000: n1755_o = 1'b0;
      7'b0000100: n1755_o = 1'b0;
      7'b0000010: n1755_o = 1'b0;
      7'b0000001: n1755_o = 1'b0;
      default: n1755_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1758_o = 1'b0;
      7'b0100000: n1758_o = 1'b1;
      7'b0010000: n1758_o = n1713_o;
      7'b0001000: n1758_o = n1694_o;
      7'b0000100: n1758_o = 1'b0;
      7'b0000010: n1758_o = 1'b0;
      7'b0000001: n1758_o = 1'b0;
      default: n1758_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:482:9  */
  always @*
    case (n1720_o)
      7'b1000000: n1761_o = 1'b1;
      7'b0100000: n1761_o = 1'b0;
      7'b0010000: n1761_o = 1'b0;
      7'b0001000: n1761_o = 1'b0;
      7'b0000100: n1761_o = 1'b0;
      7'b0000010: n1761_o = 1'b0;
      7'b0000001: n1761_o = 1'b0;
      default: n1761_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:473:7  */
  assign n1763_o = n1208_o == 5'b00001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:473:20  */
  assign n1765_o = n1208_o == 5'b00011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:473:20  */
  assign n1766_o = n1763_o | n1765_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:520:14  */
  assign n1767_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:520:26  */
  assign n1769_o = n1767_o != 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:520:9  */
  assign n1771_o = n1769_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:524:11  */
  assign n1773_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:523:9  */
  always @*
    case (n1773_o)
      1'b1: n1776_o = 2'b01;
      default: n1776_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:518:7  */
  assign n1778_o = n1208_o == 5'b01001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:531:16  */
  assign n1780_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:533:18  */
  assign n1781_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:13  */
  assign n1783_o = n1781_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:23  */
  assign n1785_o = n1781_o == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:23  */
  assign n1786_o = n1783_o | n1785_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:29  */
  assign n1788_o = n1781_o == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:29  */
  assign n1789_o = n1786_o | n1788_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:35  */
  assign n1791_o = n1781_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:534:35  */
  assign n1792_o = n1789_o | n1791_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:537:13  */
  assign n1794_o = n1781_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:540:13  */
  assign n1796_o = n1781_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:543:13  */
  assign n1798_o = n1781_o == 3'b101;
  assign n1799_o = {n1798_o, n1796_o, n1794_o, n1792_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:533:11  */
  always @*
    case (n1799_o)
      4'b1000: n1804_o = 4'b0111;
      4'b0100: n1804_o = 4'b1001;
      4'b0010: n1804_o = 4'b1000;
      4'b0001: n1804_o = 4'b0110;
      default: n1804_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:533:11  */
  always @*
    case (n1799_o)
      4'b1000: n1809_o = 1'b1;
      4'b0100: n1809_o = n1180_o;
      4'b0010: n1809_o = 1'b1;
      4'b0001: n1809_o = 1'b1;
      default: n1809_o = 1'b1;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:533:11  */
  always @*
    case (n1799_o)
      4'b1000: n1811_o = n1183_o;
      4'b0100: n1811_o = 1'b1;
      4'b0010: n1811_o = n1183_o;
      4'b0001: n1811_o = n1183_o;
      default: n1811_o = n1183_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:550:13  */
  assign n1813_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:549:11  */
  always @*
    case (n1813_o)
      1'b1: n1816_o = 2'b01;
      default: n1816_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:531:9  */
  assign n1817_o = n1780_o ? n1804_o : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:531:9  */
  assign n1819_o = n1780_o ? n1816_o : 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:531:9  */
  assign n1820_o = n1780_o ? n1809_o : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:531:9  */
  assign n1821_o = n1780_o ? n1811_o : n1183_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:530:7  */
  assign n1823_o = n1208_o == 5'b01011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:561:11  */
  assign n1825_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:563:19  */
  assign n1827_o = ir == 8'b10100010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:21  */
  assign n1828_o = ir[7:4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:33  */
  assign n1830_o = n1828_o == 4'b1000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:46  */
  assign n1831_o = ir[7:4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:58  */
  assign n1833_o = n1831_o == 4'b1100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:41  */
  assign n1834_o = n1830_o | n1833_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:71  */
  assign n1835_o = ir[7:4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:83  */
  assign n1837_o = n1835_o == 4'b1110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:66  */
  assign n1838_o = n1834_o | n1837_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:567:13  */
  assign n1841_o = n1838_o ? 2'b01 : 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:563:13  */
  assign n1843_o = n1827_o ? 2'b01 : n1841_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:563:13  */
  assign n1845_o = n1827_o ? 1'b1 : n1183_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:562:11  */
  assign n1847_o = mcycle == 3'b001;
  assign n1848_o = {n1847_o, n1825_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:560:9  */
  always @*
    case (n1848_o)
      2'b10: n1850_o = n1843_o;
      2'b01: n1850_o = 2'b00;
      default: n1850_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:560:9  */
  always @*
    case (n1848_o)
      2'b10: n1851_o = n1845_o;
      2'b01: n1851_o = n1183_o;
      default: n1851_o = n1183_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:558:7  */
  assign n1853_o = n1208_o == 5'b00010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:558:20  */
  assign n1855_o = n1208_o == 5'b10010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:558:20  */
  assign n1856_o = n1853_o | n1855_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:582:18  */
  assign n1857_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:582:31  */
  assign n1859_o = n1857_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:582:13  */
  assign n1862_o = n1859_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:581:11  */
  assign n1864_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:588:18  */
  assign n1865_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:588:31  */
  assign n1867_o = n1865_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:588:13  */
  assign n1870_o = n1867_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:585:11  */
  assign n1872_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:592:11  */
  assign n1874_o = mcycle == 3'b010;
  assign n1875_o = {n1874_o, n1872_o, n1864_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:580:9  */
  always @*
    case (n1875_o)
      3'b100: n1878_o = 2'b10;
      3'b010: n1878_o = 2'b01;
      3'b001: n1878_o = 2'b10;
      default: n1878_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:580:9  */
  always @*
    case (n1875_o)
      3'b100: n1881_o = 2'b00;
      3'b010: n1881_o = 2'b01;
      3'b001: n1881_o = 2'b00;
      default: n1881_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:580:9  */
  always @*
    case (n1875_o)
      3'b100: n1884_o = 1'b0;
      3'b010: n1884_o = 1'b1;
      3'b001: n1884_o = 1'b0;
      default: n1884_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:580:9  */
  always @*
    case (n1875_o)
      3'b100: n1886_o = 1'b0;
      3'b010: n1886_o = 1'b0;
      3'b001: n1886_o = n1862_o;
      default: n1886_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:580:9  */
  always @*
    case (n1875_o)
      3'b100: n1888_o = 1'b0;
      3'b010: n1888_o = n1870_o;
      3'b001: n1888_o = 1'b0;
      default: n1888_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:577:7  */
  assign n1890_o = n1208_o == 5'b00100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:14  */
  assign n1891_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:27  */
  assign n1893_o = n1891_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:41  */
  assign n1894_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:35  */
  assign n1895_o = n1894_o & n1893_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:60  */
  assign n1897_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:71  */
  assign n1898_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:74  */
  assign n1899_o = ~n1898_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:66  */
  assign n1900_o = n1897_o | n1899_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:51  */
  assign n1901_o = n1900_o & n1895_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:604:18  */
  assign n1903_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:604:30  */
  assign n1904_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:604:24  */
  assign n1905_o = n1904_o & n1903_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:604:11  */
  assign n1907_o = n1905_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:608:13  */
  assign n1909_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:614:22  */
  assign n1911_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:614:15  */
  assign n1914_o = n1911_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:612:13  */
  assign n1916_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:618:13  */
  assign n1918_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:22  */
  assign n1920_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:34  */
  assign n1921_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:28  */
  assign n1922_o = n1921_o & n1920_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:15  */
  assign n1924_o = n1922_o ? 4'b0001 : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:15  */
  assign n1927_o = n1922_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:624:15  */
  assign n1930_o = n1922_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:623:13  */
  assign n1932_o = mcycle == 3'b100;
  assign n1933_o = {n1932_o, n1918_o, n1916_o, n1909_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1934_o = n1924_o;
      4'b0100: n1934_o = n1207_o;
      4'b0010: n1934_o = n1207_o;
      4'b0001: n1934_o = n1207_o;
      default: n1934_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1939_o = 2'b10;
      4'b0100: n1939_o = 2'b01;
      4'b0010: n1939_o = 2'b01;
      4'b0001: n1939_o = 2'b01;
      default: n1939_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1942_o = 2'b00;
      4'b0100: n1942_o = 2'b00;
      4'b0010: n1942_o = 2'b00;
      4'b0001: n1942_o = 2'b01;
      default: n1942_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1945_o = n1927_o;
      4'b0100: n1945_o = 1'b0;
      4'b0010: n1945_o = 1'b1;
      4'b0001: n1945_o = 1'b0;
      default: n1945_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1948_o = 1'b0;
      4'b0100: n1948_o = 1'b1;
      4'b0010: n1948_o = 1'b0;
      4'b0001: n1948_o = 1'b0;
      default: n1948_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1951_o = 1'b0;
      4'b0100: n1951_o = 1'b0;
      4'b0010: n1951_o = 1'b0;
      4'b0001: n1951_o = 1'b1;
      default: n1951_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1954_o = 1'b0;
      4'b0100: n1954_o = 1'b1;
      4'b0010: n1954_o = 1'b0;
      4'b0001: n1954_o = 1'b0;
      default: n1954_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1957_o = 1'b0;
      4'b0100: n1957_o = 1'b1;
      4'b0010: n1957_o = n1914_o;
      4'b0001: n1957_o = 1'b0;
      default: n1957_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:607:11  */
  always @*
    case (n1933_o)
      4'b1000: n1959_o = n1930_o;
      4'b0100: n1959_o = 1'b0;
      4'b0010: n1959_o = 1'b0;
      4'b0001: n1959_o = 1'b0;
      default: n1959_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:633:16  */
  assign n1960_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:633:29  */
  assign n1962_o = n1960_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:633:11  */
  assign n1964_o = n1962_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:637:13  */
  assign n1966_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:641:20  */
  assign n1967_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:641:33  */
  assign n1969_o = n1967_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:641:15  */
  assign n1972_o = n1969_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:638:13  */
  assign n1974_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:645:13  */
  assign n1976_o = mcycle == 3'b010;
  assign n1977_o = {n1976_o, n1974_o, n1966_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:636:11  */
  always @*
    case (n1977_o)
      3'b100: n1980_o = 2'b10;
      3'b010: n1980_o = 2'b01;
      3'b001: n1980_o = 2'b10;
      default: n1980_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:636:11  */
  always @*
    case (n1977_o)
      3'b100: n1983_o = 2'b00;
      3'b010: n1983_o = 2'b01;
      3'b001: n1983_o = 2'b00;
      default: n1983_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:636:11  */
  always @*
    case (n1977_o)
      3'b100: n1986_o = 1'b0;
      3'b010: n1986_o = 1'b1;
      3'b001: n1986_o = 1'b0;
      default: n1986_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:636:11  */
  always @*
    case (n1977_o)
      3'b100: n1988_o = 1'b0;
      3'b010: n1988_o = n1972_o;
      3'b001: n1988_o = 1'b0;
      default: n1988_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1991_o = n1901_o ? 3'b100 : 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1992_o = n1901_o ? n1934_o : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1993_o = n1901_o ? n1939_o : n1980_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1994_o = n1901_o ? n1942_o : n1983_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1995_o = n1901_o ? n1907_o : n1964_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1997_o = n1901_o ? n1945_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n1999_o = n1901_o ? n1948_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n2000_o = n1901_o ? n1951_o : n1986_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n2002_o = n1901_o ? n1954_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n2003_o = n1901_o ? n1957_o : n1988_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:601:9  */
  assign n2005_o = n1901_o ? n1959_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:599:7  */
  assign n2007_o = n1208_o == 5'b00101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:599:20  */
  assign n2009_o = n1208_o == 5'b00110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:599:20  */
  assign n2010_o = n2007_o | n2009_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:599:30  */
  assign n2012_o = n1208_o == 5'b00111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:599:30  */
  assign n2013_o = n2010_o | n2012_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:14  */
  assign n2014_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:27  */
  assign n2016_o = n2014_o == 2'b01;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:40  */
  assign n2017_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:53  */
  assign n2019_o = n2017_o == 5'b01100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:34  */
  assign n2020_o = n2019_o & n2016_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:16  */
  assign n2021_o = ir[5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:20  */
  assign n2022_o = ~n2021_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:657:15  */
  assign n2024_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:660:15  */
  assign n2026_o = mcycle == 3'b010;
  assign n2027_o = {n2026_o, n2024_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:656:13  */
  always @*
    case (n2027_o)
      2'b10: n2031_o = 2'b10;
      2'b01: n2031_o = 2'b01;
      default: n2031_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:656:13  */
  always @*
    case (n2027_o)
      2'b10: n2034_o = 1'b0;
      2'b01: n2034_o = 1'b1;
      default: n2034_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:667:15  */
  assign n2036_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:673:25  */
  assign n2038_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:673:17  */
  assign n2041_o = n2038_o ? 2'b10 : 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:676:25  */
  assign n2043_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:676:17  */
  assign n2046_o = n2043_o ? 2'b11 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:671:15  */
  assign n2048_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:681:25  */
  assign n2050_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:681:17  */
  assign n2053_o = n2050_o ? 2'b11 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:681:17  */
  assign n2056_o = n2050_o ? 2'b00 : 2'b01;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:681:17  */
  assign n2059_o = n2050_o ? 2'b01 : 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:679:15  */
  assign n2061_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:687:15  */
  assign n2063_o = mcycle == 3'b100;
  assign n2064_o = {n2063_o, n2061_o, n2048_o, n2036_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2066_o = 2'b10;
      4'b0100: n2066_o = n2053_o;
      4'b0010: n2066_o = n2046_o;
      4'b0001: n2066_o = 2'b10;
      default: n2066_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2070_o = 2'b10;
      4'b0100: n2070_o = n2056_o;
      4'b0010: n2070_o = n2041_o;
      4'b0001: n2070_o = 2'b01;
      default: n2070_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2072_o = 2'b00;
      4'b0100: n2072_o = n2059_o;
      4'b0010: n2072_o = 2'b00;
      4'b0001: n2072_o = 2'b00;
      default: n2072_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2076_o = 1'b0;
      4'b0100: n2076_o = 1'b1;
      4'b0010: n2076_o = 1'b0;
      4'b0001: n2076_o = 1'b1;
      default: n2076_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2079_o = 1'b0;
      4'b0100: n2079_o = 1'b0;
      4'b0010: n2079_o = 1'b0;
      4'b0001: n2079_o = 1'b1;
      default: n2079_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:666:13  */
  always @*
    case (n2064_o)
      4'b1000: n2082_o = 1'b0;
      4'b0100: n2082_o = 1'b0;
      4'b0010: n2082_o = 1'b1;
      4'b0001: n2082_o = 1'b0;
      default: n2082_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2085_o = n2022_o ? 3'b010 : 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2087_o = n2022_o ? 2'b10 : n2066_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2088_o = n2022_o ? n2031_o : n2070_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2090_o = n2022_o ? 2'b00 : n2072_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2091_o = n2022_o ? n2034_o : n2076_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2093_o = n2022_o ? 1'b0 : n2079_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:654:11  */
  assign n2095_o = n2022_o ? 1'b0 : n2082_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:696:20  */
  assign n2096_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:696:33  */
  assign n2098_o = n2096_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:696:15  */
  assign n2101_o = n2098_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:695:13  */
  assign n2103_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:699:13  */
  assign n2105_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:705:20  */
  assign n2106_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:705:33  */
  assign n2108_o = n2106_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:705:15  */
  assign n2111_o = n2108_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:702:13  */
  assign n2113_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:709:13  */
  assign n2115_o = mcycle == 3'b011;
  assign n2116_o = {n2115_o, n2113_o, n2105_o, n2103_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2119_o = 2'b10;
      4'b0100: n2119_o = 2'b11;
      4'b0010: n2119_o = 2'b10;
      4'b0001: n2119_o = 2'b10;
      default: n2119_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2123_o = 2'b00;
      4'b0100: n2123_o = 2'b01;
      4'b0010: n2123_o = 2'b01;
      4'b0001: n2123_o = 2'b00;
      default: n2123_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2126_o = 1'b0;
      4'b0100: n2126_o = 1'b0;
      4'b0010: n2126_o = 1'b1;
      4'b0001: n2126_o = 1'b0;
      default: n2126_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2129_o = 1'b0;
      4'b0100: n2129_o = 1'b1;
      4'b0010: n2129_o = 1'b0;
      4'b0001: n2129_o = 1'b0;
      default: n2129_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2131_o = 1'b0;
      4'b0100: n2131_o = 1'b0;
      4'b0010: n2131_o = 1'b0;
      4'b0001: n2131_o = n2101_o;
      default: n2131_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:694:11  */
  always @*
    case (n2116_o)
      4'b1000: n2133_o = 1'b0;
      4'b0100: n2133_o = n2111_o;
      4'b0010: n2133_o = 1'b0;
      4'b0001: n2133_o = 1'b0;
      default: n2133_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2135_o = n2020_o ? n2085_o : 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2136_o = n2020_o ? n2087_o : n2119_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2137_o = n2020_o ? n2088_o : n2123_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2139_o = n2020_o ? n2090_o : 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2141_o = n2020_o ? n2091_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2142_o = n2020_o ? n2093_o : n2126_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2143_o = n2020_o ? n2095_o : n2129_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2145_o = n2020_o ? 1'b0 : n2131_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:653:9  */
  assign n2147_o = n2020_o ? 1'b0 : n2133_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:651:7  */
  assign n2149_o = n1208_o == 5'b01100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:14  */
  assign n2150_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:27  */
  assign n2152_o = n2150_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:41  */
  assign n2153_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:35  */
  assign n2154_o = n2153_o & n2152_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:60  */
  assign n2156_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:71  */
  assign n2157_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:74  */
  assign n2158_o = ~n2157_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:66  */
  assign n2159_o = n2156_o | n2158_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:51  */
  assign n2160_o = n2159_o & n2154_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:722:18  */
  assign n2162_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:722:30  */
  assign n2163_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:722:24  */
  assign n2164_o = n2163_o & n2162_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:722:11  */
  assign n2166_o = n2164_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:726:13  */
  assign n2168_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:729:13  */
  assign n2170_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:735:22  */
  assign n2172_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:735:15  */
  assign n2175_o = n2172_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:733:13  */
  assign n2177_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:739:13  */
  assign n2179_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:745:22  */
  assign n2181_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:745:34  */
  assign n2182_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:745:28  */
  assign n2183_o = n2182_o & n2181_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:745:15  */
  assign n2185_o = n2183_o ? 4'b0001 : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:745:15  */
  assign n2188_o = n2183_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:744:13  */
  assign n2190_o = mcycle == 3'b101;
  assign n2191_o = {n2190_o, n2179_o, n2177_o, n2170_o, n2168_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2192_o = n2185_o;
      5'b01000: n2192_o = n1207_o;
      5'b00100: n2192_o = n1207_o;
      5'b00010: n2192_o = n1207_o;
      5'b00001: n2192_o = n1207_o;
      default: n2192_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2197_o = 2'b10;
      5'b01000: n2197_o = 2'b11;
      5'b00100: n2197_o = 2'b11;
      5'b00010: n2197_o = 2'b11;
      5'b00001: n2197_o = 2'b10;
      default: n2197_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2201_o = 2'b00;
      5'b01000: n2201_o = 2'b00;
      5'b00100: n2201_o = 2'b00;
      5'b00010: n2201_o = 2'b01;
      5'b00001: n2201_o = 2'b01;
      default: n2201_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2204_o = 1'b0;
      5'b01000: n2204_o = 1'b0;
      5'b00100: n2204_o = 1'b1;
      5'b00010: n2204_o = 1'b0;
      5'b00001: n2204_o = 1'b0;
      default: n2204_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2207_o = 1'b0;
      5'b01000: n2207_o = 1'b1;
      5'b00100: n2207_o = 1'b0;
      5'b00010: n2207_o = 1'b0;
      5'b00001: n2207_o = 1'b0;
      default: n2207_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2210_o = 1'b0;
      5'b01000: n2210_o = 1'b0;
      5'b00100: n2210_o = 1'b0;
      5'b00010: n2210_o = 1'b0;
      5'b00001: n2210_o = 1'b1;
      default: n2210_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2213_o = 1'b0;
      5'b01000: n2213_o = 1'b0;
      5'b00100: n2213_o = 1'b0;
      5'b00010: n2213_o = 1'b1;
      5'b00001: n2213_o = 1'b0;
      default: n2213_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2216_o = 1'b0;
      5'b01000: n2216_o = 1'b1;
      5'b00100: n2216_o = 1'b0;
      5'b00010: n2216_o = 1'b0;
      5'b00001: n2216_o = 1'b0;
      default: n2216_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2219_o = 1'b0;
      5'b01000: n2219_o = 1'b1;
      5'b00100: n2219_o = n2175_o;
      5'b00010: n2219_o = 1'b0;
      5'b00001: n2219_o = 1'b0;
      default: n2219_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:725:11  */
  always @*
    case (n2191_o)
      5'b10000: n2221_o = n2188_o;
      5'b01000: n2221_o = 1'b0;
      5'b00100: n2221_o = 1'b0;
      5'b00010: n2221_o = 1'b0;
      5'b00001: n2221_o = 1'b0;
      default: n2221_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:753:16  */
  assign n2222_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:753:29  */
  assign n2224_o = n2222_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:753:11  */
  assign n2226_o = n2224_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:757:13  */
  assign n2228_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:758:13  */
  assign n2230_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:764:20  */
  assign n2231_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:764:33  */
  assign n2233_o = n2231_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:764:15  */
  assign n2236_o = n2233_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:761:13  */
  assign n2238_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:768:13  */
  assign n2240_o = mcycle == 3'b011;
  assign n2241_o = {n2240_o, n2238_o, n2230_o, n2228_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:756:11  */
  always @*
    case (n2241_o)
      4'b1000: n2244_o = 2'b10;
      4'b0100: n2244_o = 2'b11;
      4'b0010: n2244_o = 2'b10;
      4'b0001: n2244_o = 2'b10;
      default: n2244_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:756:11  */
  always @*
    case (n2241_o)
      4'b1000: n2248_o = 2'b00;
      4'b0100: n2248_o = 2'b01;
      4'b0010: n2248_o = 2'b01;
      4'b0001: n2248_o = 2'b00;
      default: n2248_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:756:11  */
  always @*
    case (n2241_o)
      4'b1000: n2251_o = 1'b0;
      4'b0100: n2251_o = 1'b0;
      4'b0010: n2251_o = 1'b1;
      4'b0001: n2251_o = 1'b0;
      default: n2251_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:756:11  */
  always @*
    case (n2241_o)
      4'b1000: n2254_o = 1'b0;
      4'b0100: n2254_o = 1'b1;
      4'b0010: n2254_o = 1'b0;
      4'b0001: n2254_o = 1'b0;
      default: n2254_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:756:11  */
  always @*
    case (n2241_o)
      4'b1000: n2256_o = 1'b0;
      4'b0100: n2256_o = n2236_o;
      4'b0010: n2256_o = 1'b0;
      4'b0001: n2256_o = 1'b0;
      default: n2256_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2259_o = n2160_o ? 3'b101 : 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2260_o = n2160_o ? n2192_o : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2261_o = n2160_o ? n2197_o : n2244_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2262_o = n2160_o ? n2201_o : n2248_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2263_o = n2160_o ? n2166_o : n2226_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2265_o = n2160_o ? n2204_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2267_o = n2160_o ? n2207_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2268_o = n2160_o ? n2210_o : n2251_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2269_o = n2160_o ? n2213_o : n2254_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2271_o = n2160_o ? n2216_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2272_o = n2160_o ? n2219_o : n2256_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:719:9  */
  assign n2274_o = n2160_o ? n2221_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:717:7  */
  assign n2276_o = n1208_o == 5'b01101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:717:20  */
  assign n2278_o = n1208_o == 5'b01110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:717:20  */
  assign n2279_o = n2276_o | n2278_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:717:30  */
  assign n2281_o = n1208_o == 5'b01111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:717:30  */
  assign n2282_o = n2279_o | n2281_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:780:9  */
  assign n2285_o = branch ? 3'b011 : 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:794:11  */
  assign n2287_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:805:11  */
  assign n2289_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:814:11  */
  assign n2291_o = mcycle == 3'b011;
  assign n2292_o = {n2291_o, n2289_o, n2287_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:789:9  */
  always @*
    case (n2292_o)
      3'b100: n2296_o = 2'b00;
      3'b010: n2296_o = 2'b11;
      3'b001: n2296_o = 2'b01;
      default: n2296_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:789:9  */
  always @*
    case (n2292_o)
      3'b100: n2299_o = 1'b0;
      3'b010: n2299_o = 1'b1;
      3'b001: n2299_o = 1'b0;
      default: n2299_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:789:9  */
  always @*
    case (n2292_o)
      3'b100: n2302_o = 1'b0;
      3'b010: n2302_o = 1'b0;
      3'b001: n2302_o = 1'b1;
      default: n2302_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:774:7  */
  assign n2304_o = n1208_o == 5'b10000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:822:14  */
  assign n2305_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:822:27  */
  assign n2307_o = n2305_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:824:18  */
  assign n2309_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:824:30  */
  assign n2310_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:824:24  */
  assign n2311_o = n2310_o & n2309_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:824:11  */
  assign n2314_o = n2311_o ? 3'b111 : 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:822:9  */
  assign n2316_o = n2307_o ? n2314_o : 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:822:9  */
  assign n2319_o = n2307_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:829:11  */
  assign n2321_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:833:11  */
  assign n2323_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:837:11  */
  assign n2325_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:844:18  */
  assign n2326_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:844:31  */
  assign n2328_o = n2326_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:846:21  */
  assign n2329_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:846:24  */
  assign n2330_o = ~n2329_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:846:34  */
  assign n2332_o = ir == 8'b10110011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:846:29  */
  assign n2333_o = n2330_o | n2332_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:846:13  */
  assign n2336_o = n2333_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:844:13  */
  assign n2338_o = n2328_o ? 1'b0 : n2336_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:844:13  */
  assign n2341_o = n2328_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:842:11  */
  assign n2343_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:20  */
  assign n2345_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:32  */
  assign n2346_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:26  */
  assign n2347_o = n2346_o & n2345_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:46  */
  assign n2348_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:58  */
  assign n2350_o = n2348_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:40  */
  assign n2351_o = n2350_o & n2347_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:13  */
  assign n2354_o = n2351_o ? 2'b11 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:13  */
  assign n2357_o = n2351_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:851:13  */
  assign n2360_o = n2351_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:850:11  */
  assign n2362_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:856:11  */
  assign n2364_o = mcycle == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:861:11  */
  assign n2366_o = mcycle == 3'b111;
  assign n2367_o = {n2366_o, n2364_o, n2362_o, n2343_o, n2325_o, n2323_o, n2321_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2370_o = 4'b0001;
      7'b0100000: n2370_o = n1207_o;
      7'b0010000: n2370_o = n1207_o;
      7'b0001000: n2370_o = n1207_o;
      7'b0000100: n2370_o = 4'b0011;
      7'b0000010: n2370_o = n1207_o;
      7'b0000001: n2370_o = n1207_o;
      default: n2370_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2377_o = 2'b10;
      7'b0100000: n2377_o = 2'b11;
      7'b0010000: n2377_o = n2354_o;
      7'b0001000: n2377_o = 2'b11;
      7'b0000100: n2377_o = 2'b11;
      7'b0000010: n2377_o = 2'b01;
      7'b0000001: n2377_o = 2'b01;
      default: n2377_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2380_o = 2'b00;
      7'b0100000: n2380_o = 2'b00;
      7'b0010000: n2380_o = 2'b00;
      7'b0001000: n2380_o = 2'b00;
      7'b0000100: n2380_o = 2'b00;
      7'b0000010: n2380_o = 2'b00;
      7'b0000001: n2380_o = 2'b01;
      default: n2380_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2385_o = 2'b00;
      7'b0100000: n2385_o = 2'b00;
      7'b0010000: n2385_o = 2'b00;
      7'b0001000: n2385_o = 2'b11;
      7'b0000100: n2385_o = 2'b10;
      7'b0000010: n2385_o = 2'b01;
      7'b0000001: n2385_o = 2'b00;
      default: n2385_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2387_o = 1'b0;
      7'b0100000: n2387_o = 1'b0;
      7'b0010000: n2387_o = 1'b0;
      7'b0001000: n2387_o = n2338_o;
      7'b0000100: n2387_o = 1'b0;
      7'b0000010: n2387_o = 1'b0;
      7'b0000001: n2387_o = 1'b0;
      default: n2387_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2389_o = 1'b0;
      7'b0100000: n2389_o = 1'b0;
      7'b0010000: n2389_o = n2357_o;
      7'b0001000: n2389_o = 1'b0;
      7'b0000100: n2389_o = 1'b0;
      7'b0000010: n2389_o = 1'b0;
      7'b0000001: n2389_o = 1'b0;
      default: n2389_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2392_o = 1'b0;
      7'b0100000: n2392_o = 1'b1;
      7'b0010000: n2392_o = 1'b0;
      7'b0001000: n2392_o = 1'b0;
      7'b0000100: n2392_o = 1'b0;
      7'b0000010: n2392_o = 1'b0;
      7'b0000001: n2392_o = 1'b0;
      default: n2392_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2395_o = 1'b0;
      7'b0100000: n2395_o = 1'b0;
      7'b0010000: n2395_o = 1'b0;
      7'b0001000: n2395_o = 1'b0;
      7'b0000100: n2395_o = 1'b0;
      7'b0000010: n2395_o = 1'b0;
      7'b0000001: n2395_o = 1'b1;
      default: n2395_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2398_o = 1'b0;
      7'b0100000: n2398_o = 1'b0;
      7'b0010000: n2398_o = 1'b0;
      7'b0001000: n2398_o = 1'b0;
      7'b0000100: n2398_o = 1'b0;
      7'b0000010: n2398_o = 1'b1;
      7'b0000001: n2398_o = 1'b0;
      default: n2398_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2401_o = 1'b0;
      7'b0100000: n2401_o = 1'b0;
      7'b0010000: n2401_o = 1'b0;
      7'b0001000: n2401_o = 1'b0;
      7'b0000100: n2401_o = 1'b1;
      7'b0000010: n2401_o = 1'b0;
      7'b0000001: n2401_o = 1'b0;
      default: n2401_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2404_o = 1'b0;
      7'b0100000: n2404_o = 1'b1;
      7'b0010000: n2404_o = 1'b0;
      7'b0001000: n2404_o = 1'b0;
      7'b0000100: n2404_o = 1'b0;
      7'b0000010: n2404_o = 1'b0;
      7'b0000001: n2404_o = 1'b0;
      default: n2404_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2407_o = 1'b0;
      7'b0100000: n2407_o = 1'b1;
      7'b0010000: n2407_o = n2360_o;
      7'b0001000: n2407_o = n2341_o;
      7'b0000100: n2407_o = 1'b0;
      7'b0000010: n2407_o = 1'b0;
      7'b0000001: n2407_o = 1'b0;
      default: n2407_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:828:9  */
  always @*
    case (n2367_o)
      7'b1000000: n2410_o = 1'b1;
      7'b0100000: n2410_o = 1'b0;
      7'b0010000: n2410_o = 1'b0;
      7'b0001000: n2410_o = 1'b0;
      7'b0000100: n2410_o = 1'b0;
      7'b0000010: n2410_o = 1'b0;
      7'b0000001: n2410_o = 1'b0;
      default: n2410_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:820:7  */
  assign n2412_o = n1208_o == 5'b10001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:820:20  */
  assign n2414_o = n1208_o == 5'b10011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:820:20  */
  assign n2415_o = n2412_o | n2414_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:14  */
  assign n2416_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:27  */
  assign n2418_o = n2416_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:41  */
  assign n2419_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:35  */
  assign n2420_o = n2419_o & n2418_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:60  */
  assign n2422_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:71  */
  assign n2423_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:74  */
  assign n2424_o = ~n2423_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:66  */
  assign n2425_o = n2422_o | n2424_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:51  */
  assign n2426_o = n2425_o & n2420_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:875:18  */
  assign n2428_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:875:30  */
  assign n2429_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:875:24  */
  assign n2430_o = n2429_o & n2428_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:875:11  */
  assign n2432_o = n2430_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:880:13  */
  assign n2434_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:884:13  */
  assign n2436_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:889:22  */
  assign n2438_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:889:15  */
  assign n2441_o = n2438_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:887:13  */
  assign n2443_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:898:22  */
  assign n2445_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:898:34  */
  assign n2446_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:898:28  */
  assign n2447_o = n2446_o & n2445_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:898:15  */
  assign n2450_o = n2447_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:893:13  */
  assign n2452_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:902:22  */
  assign n2454_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:902:34  */
  assign n2455_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:902:28  */
  assign n2456_o = n2455_o & n2454_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:902:15  */
  assign n2458_o = n2456_o ? 4'b0001 : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:902:15  */
  assign n2461_o = n2456_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:901:13  */
  assign n2463_o = mcycle == 3'b101;
  assign n2464_o = {n2463_o, n2452_o, n2443_o, n2436_o, n2434_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2465_o = n2458_o;
      5'b01000: n2465_o = n1207_o;
      5'b00100: n2465_o = n1207_o;
      5'b00010: n2465_o = n1207_o;
      5'b00001: n2465_o = n1207_o;
      default: n2465_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2471_o = 2'b10;
      5'b01000: n2471_o = 2'b01;
      5'b00100: n2471_o = 2'b01;
      5'b00010: n2471_o = 2'b01;
      5'b00001: n2471_o = 2'b01;
      default: n2471_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2474_o = 2'b00;
      5'b01000: n2474_o = 2'b00;
      5'b00100: n2474_o = 2'b00;
      5'b00010: n2474_o = 2'b00;
      5'b00001: n2474_o = 2'b01;
      default: n2474_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2477_o = 1'b0;
      5'b01000: n2477_o = 1'b0;
      5'b00100: n2477_o = 1'b0;
      5'b00010: n2477_o = 1'b1;
      5'b00001: n2477_o = 1'b0;
      default: n2477_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2480_o = 1'b0;
      5'b01000: n2480_o = n2450_o;
      5'b00100: n2480_o = 1'b1;
      5'b00010: n2480_o = 1'b0;
      5'b00001: n2480_o = 1'b0;
      default: n2480_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2483_o = 1'b0;
      5'b01000: n2483_o = 1'b1;
      5'b00100: n2483_o = 1'b0;
      5'b00010: n2483_o = 1'b0;
      5'b00001: n2483_o = 1'b0;
      default: n2483_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2486_o = 1'b0;
      5'b01000: n2486_o = 1'b0;
      5'b00100: n2486_o = 1'b0;
      5'b00010: n2486_o = 1'b0;
      5'b00001: n2486_o = 1'b1;
      default: n2486_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2489_o = 1'b0;
      5'b01000: n2489_o = 1'b1;
      5'b00100: n2489_o = 1'b0;
      5'b00010: n2489_o = 1'b0;
      5'b00001: n2489_o = 1'b0;
      default: n2489_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2492_o = 1'b0;
      5'b01000: n2492_o = 1'b1;
      5'b00100: n2492_o = n2441_o;
      5'b00010: n2492_o = 1'b0;
      5'b00001: n2492_o = 1'b0;
      default: n2492_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:879:11  */
  always @*
    case (n2464_o)
      5'b10000: n2494_o = n2461_o;
      5'b01000: n2494_o = 1'b0;
      5'b00100: n2494_o = 1'b0;
      5'b00010: n2494_o = 1'b0;
      5'b00001: n2494_o = 1'b0;
      default: n2494_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:910:16  */
  assign n2495_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:910:29  */
  assign n2497_o = n2495_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:910:43  */
  assign n2498_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:910:37  */
  assign n2499_o = n2498_o & n2497_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:910:11  */
  assign n2501_o = n2499_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:914:13  */
  assign n2503_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:915:13  */
  assign n2505_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:922:21  */
  assign n2506_o = ir[3:1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:922:34  */
  assign n2508_o = n2506_o == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:922:15  */
  assign n2511_o = n2508_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:925:20  */
  assign n2512_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:925:33  */
  assign n2514_o = n2512_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:925:15  */
  assign n2517_o = n2514_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:919:13  */
  assign n2519_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:929:13  */
  assign n2521_o = mcycle == 3'b011;
  assign n2522_o = {n2521_o, n2519_o, n2505_o, n2503_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2526_o = 2'b10;
      4'b0100: n2526_o = 2'b01;
      4'b0010: n2526_o = 2'b01;
      4'b0001: n2526_o = 2'b10;
      default: n2526_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2529_o = 2'b00;
      4'b0100: n2529_o = 2'b00;
      4'b0010: n2529_o = 2'b01;
      4'b0001: n2529_o = 2'b00;
      default: n2529_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2532_o = 1'b0;
      4'b0100: n2532_o = 1'b1;
      4'b0010: n2532_o = 1'b0;
      4'b0001: n2532_o = 1'b0;
      default: n2532_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2534_o = 1'b0;
      4'b0100: n2534_o = n2511_o;
      4'b0010: n2534_o = 1'b0;
      4'b0001: n2534_o = 1'b0;
      default: n2534_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2537_o = 1'b0;
      4'b0100: n2537_o = 1'b0;
      4'b0010: n2537_o = 1'b1;
      4'b0001: n2537_o = 1'b0;
      default: n2537_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:913:11  */
  always @*
    case (n2522_o)
      4'b1000: n2539_o = 1'b0;
      4'b0100: n2539_o = n2517_o;
      4'b0010: n2539_o = 1'b0;
      4'b0001: n2539_o = 1'b0;
      default: n2539_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2542_o = n2426_o ? 3'b101 : 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2543_o = n2426_o ? n2465_o : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2544_o = n2426_o ? n2471_o : n2526_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2545_o = n2426_o ? n2474_o : n2529_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2546_o = n2426_o ? n2477_o : n2532_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2548_o = n2426_o ? 1'b0 : n2534_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2549_o = n2426_o ? n2432_o : n2501_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2551_o = n2426_o ? n2480_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2553_o = n2426_o ? n2483_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2554_o = n2426_o ? n2486_o : n2537_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2556_o = n2426_o ? n2489_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2557_o = n2426_o ? n2492_o : n2539_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:873:9  */
  assign n2559_o = n2426_o ? n2494_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:7  */
  assign n2561_o = n1208_o == 5'b10100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:20  */
  assign n2563_o = n1208_o == 5'b10101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:20  */
  assign n2564_o = n2561_o | n2563_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:30  */
  assign n2566_o = n1208_o == 5'b10110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:30  */
  assign n2567_o = n2564_o | n2566_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:40  */
  assign n2569_o = n1208_o == 5'b10111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:871:40  */
  assign n2570_o = n2567_o | n2569_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:939:14  */
  assign n2571_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:939:27  */
  assign n2573_o = n2571_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:941:18  */
  assign n2575_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:941:30  */
  assign n2576_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:941:24  */
  assign n2577_o = n2576_o & n2575_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:941:11  */
  assign n2580_o = n2577_o ? 3'b110 : 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:939:9  */
  assign n2582_o = n2573_o ? n2580_o : 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:939:9  */
  assign n2585_o = n2573_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:946:11  */
  assign n2587_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:949:11  */
  assign n2589_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:957:18  */
  assign n2590_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:957:31  */
  assign n2592_o = n2590_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:959:21  */
  assign n2593_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:959:24  */
  assign n2594_o = ~n2593_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:959:34  */
  assign n2596_o = ir == 8'b10111011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:959:29  */
  assign n2597_o = n2594_o | n2596_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:959:13  */
  assign n2600_o = n2597_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:957:13  */
  assign n2602_o = n2592_o ? 1'b0 : n2600_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:957:13  */
  assign n2605_o = n2592_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:955:11  */
  assign n2607_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:20  */
  assign n2609_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:32  */
  assign n2610_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:26  */
  assign n2611_o = n2610_o & n2609_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:46  */
  assign n2612_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:58  */
  assign n2614_o = n2612_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:40  */
  assign n2615_o = n2614_o & n2611_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:13  */
  assign n2618_o = n2615_o ? 2'b11 : 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:13  */
  assign n2621_o = n2615_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:964:13  */
  assign n2624_o = n2615_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:963:11  */
  assign n2626_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:969:11  */
  assign n2628_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:974:11  */
  assign n2630_o = mcycle == 3'b110;
  assign n2631_o = {n2630_o, n2628_o, n2626_o, n2607_o, n2589_o, n2587_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2634_o = 4'b0001;
      6'b010000: n2634_o = n1207_o;
      6'b001000: n2634_o = n1207_o;
      6'b000100: n2634_o = n1207_o;
      6'b000010: n2634_o = 4'b0011;
      6'b000001: n2634_o = n1207_o;
      default: n2634_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2639_o = 2'b10;
      6'b010000: n2639_o = 2'b11;
      6'b001000: n2639_o = n2618_o;
      6'b000100: n2639_o = 2'b11;
      6'b000010: n2639_o = 2'b11;
      6'b000001: n2639_o = 2'b10;
      default: n2639_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2643_o = 2'b00;
      6'b010000: n2643_o = 2'b00;
      6'b001000: n2643_o = 2'b00;
      6'b000100: n2643_o = 2'b00;
      6'b000010: n2643_o = 2'b01;
      6'b000001: n2643_o = 2'b01;
      default: n2643_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2647_o = 2'b00;
      6'b010000: n2647_o = 2'b00;
      6'b001000: n2647_o = 2'b00;
      6'b000100: n2647_o = 2'b11;
      6'b000010: n2647_o = 2'b10;
      6'b000001: n2647_o = 2'b00;
      default: n2647_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2649_o = 1'b0;
      6'b010000: n2649_o = 1'b0;
      6'b001000: n2649_o = 1'b0;
      6'b000100: n2649_o = n2602_o;
      6'b000010: n2649_o = 1'b0;
      6'b000001: n2649_o = 1'b0;
      default: n2649_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2651_o = 1'b0;
      6'b010000: n2651_o = 1'b0;
      6'b001000: n2651_o = n2621_o;
      6'b000100: n2651_o = 1'b0;
      6'b000010: n2651_o = 1'b0;
      6'b000001: n2651_o = 1'b0;
      default: n2651_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2654_o = 1'b0;
      6'b010000: n2654_o = 1'b1;
      6'b001000: n2654_o = 1'b0;
      6'b000100: n2654_o = 1'b0;
      6'b000010: n2654_o = 1'b0;
      6'b000001: n2654_o = 1'b0;
      default: n2654_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2657_o = 1'b0;
      6'b010000: n2657_o = 1'b0;
      6'b001000: n2657_o = 1'b0;
      6'b000100: n2657_o = 1'b0;
      6'b000010: n2657_o = 1'b0;
      6'b000001: n2657_o = 1'b1;
      default: n2657_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2660_o = 1'b0;
      6'b010000: n2660_o = 1'b0;
      6'b001000: n2660_o = 1'b0;
      6'b000100: n2660_o = 1'b0;
      6'b000010: n2660_o = 1'b1;
      6'b000001: n2660_o = 1'b0;
      default: n2660_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2663_o = 1'b0;
      6'b010000: n2663_o = 1'b1;
      6'b001000: n2663_o = 1'b0;
      6'b000100: n2663_o = 1'b0;
      6'b000010: n2663_o = 1'b0;
      6'b000001: n2663_o = 1'b0;
      default: n2663_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2666_o = 1'b0;
      6'b010000: n2666_o = 1'b1;
      6'b001000: n2666_o = n2624_o;
      6'b000100: n2666_o = n2605_o;
      6'b000010: n2666_o = 1'b0;
      6'b000001: n2666_o = 1'b0;
      default: n2666_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:945:9  */
  always @*
    case (n2631_o)
      6'b100000: n2669_o = 1'b1;
      6'b010000: n2669_o = 1'b0;
      6'b001000: n2669_o = 1'b0;
      6'b000100: n2669_o = 1'b0;
      6'b000010: n2669_o = 1'b0;
      6'b000001: n2669_o = 1'b0;
      default: n2669_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:936:7  */
  assign n2671_o = n1208_o == 5'b11001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:936:20  */
  assign n2673_o = n1208_o == 5'b11011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:936:20  */
  assign n2674_o = n2671_o | n2673_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:14  */
  assign n2675_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:27  */
  assign n2677_o = n2675_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:41  */
  assign n2678_o = ir[1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:35  */
  assign n2679_o = n2678_o & n2677_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:60  */
  assign n2681_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:71  */
  assign n2682_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:74  */
  assign n2683_o = ~n2682_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:66  */
  assign n2684_o = n2681_o | n2683_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:51  */
  assign n2685_o = n2684_o & n2679_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:989:18  */
  assign n2687_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:989:30  */
  assign n2688_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:989:24  */
  assign n2689_o = n2688_o & n2687_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:989:11  */
  assign n2691_o = n2689_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:993:13  */
  assign n2693_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:996:13  */
  assign n2695_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1002:13  */
  assign n2697_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1007:22  */
  assign n2699_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1007:15  */
  assign n2702_o = n2699_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1005:13  */
  assign n2704_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1011:13  */
  assign n2706_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1017:22  */
  assign n2708_o = mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1017:34  */
  assign n2709_o = ir[0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1017:28  */
  assign n2710_o = n2709_o & n2708_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1017:15  */
  assign n2712_o = n2710_o ? 4'b0001 : n1207_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1017:15  */
  assign n2715_o = n2710_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1016:13  */
  assign n2717_o = mcycle == 3'b110;
  assign n2718_o = {n2717_o, n2706_o, n2704_o, n2697_o, n2695_o, n2693_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2720_o = n2712_o;
      6'b010000: n2720_o = n1207_o;
      6'b001000: n2720_o = n1207_o;
      6'b000100: n2720_o = n1207_o;
      6'b000010: n2720_o = 4'b0010;
      6'b000001: n2720_o = n1207_o;
      default: n2720_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2726_o = 2'b10;
      6'b010000: n2726_o = 2'b11;
      6'b001000: n2726_o = 2'b11;
      6'b000100: n2726_o = 2'b11;
      6'b000010: n2726_o = 2'b11;
      6'b000001: n2726_o = 2'b10;
      default: n2726_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2730_o = 2'b00;
      6'b010000: n2730_o = 2'b00;
      6'b001000: n2730_o = 2'b00;
      6'b000100: n2730_o = 2'b00;
      6'b000010: n2730_o = 2'b01;
      6'b000001: n2730_o = 2'b01;
      default: n2730_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2734_o = 2'b00;
      6'b010000: n2734_o = 2'b00;
      6'b001000: n2734_o = 2'b00;
      6'b000100: n2734_o = 2'b11;
      6'b000010: n2734_o = 2'b10;
      6'b000001: n2734_o = 2'b00;
      default: n2734_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2737_o = 1'b0;
      6'b010000: n2737_o = 1'b0;
      6'b001000: n2737_o = 1'b1;
      6'b000100: n2737_o = 1'b0;
      6'b000010: n2737_o = 1'b0;
      6'b000001: n2737_o = 1'b0;
      default: n2737_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2740_o = 1'b0;
      6'b010000: n2740_o = 1'b1;
      6'b001000: n2740_o = 1'b0;
      6'b000100: n2740_o = 1'b0;
      6'b000010: n2740_o = 1'b0;
      6'b000001: n2740_o = 1'b0;
      default: n2740_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2743_o = 1'b0;
      6'b010000: n2743_o = 1'b0;
      6'b001000: n2743_o = 1'b0;
      6'b000100: n2743_o = 1'b0;
      6'b000010: n2743_o = 1'b0;
      6'b000001: n2743_o = 1'b1;
      default: n2743_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2746_o = 1'b0;
      6'b010000: n2746_o = 1'b0;
      6'b001000: n2746_o = 1'b0;
      6'b000100: n2746_o = 1'b0;
      6'b000010: n2746_o = 1'b1;
      6'b000001: n2746_o = 1'b0;
      default: n2746_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2749_o = 1'b0;
      6'b010000: n2749_o = 1'b1;
      6'b001000: n2749_o = 1'b0;
      6'b000100: n2749_o = 1'b0;
      6'b000010: n2749_o = 1'b0;
      6'b000001: n2749_o = 1'b0;
      default: n2749_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2752_o = 1'b0;
      6'b010000: n2752_o = 1'b1;
      6'b001000: n2752_o = n2702_o;
      6'b000100: n2752_o = 1'b0;
      6'b000010: n2752_o = 1'b0;
      6'b000001: n2752_o = 1'b0;
      default: n2752_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:992:11  */
  always @*
    case (n2718_o)
      6'b100000: n2754_o = n2715_o;
      6'b010000: n2754_o = 1'b0;
      6'b001000: n2754_o = 1'b0;
      6'b000100: n2754_o = 1'b0;
      6'b000010: n2754_o = 1'b0;
      6'b000001: n2754_o = 1'b0;
      default: n2754_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1025:16  */
  assign n2755_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1025:29  */
  assign n2757_o = n2755_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:20  */
  assign n2759_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:32  */
  assign n2760_o = ir[4];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:35  */
  assign n2761_o = ~n2760_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:27  */
  assign n2762_o = n2759_o | n2761_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:45  */
  assign n2763_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:57  */
  assign n2765_o = n2763_o != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1026:40  */
  assign n2766_o = n2762_o | n2765_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1025:11  */
  assign n2768_o = n2769_o ? 1'b1 : n1180_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1025:11  */
  assign n2769_o = n2766_o & n2757_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1031:13  */
  assign n2771_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1032:13  */
  assign n2773_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:20  */
  assign n2774_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:32  */
  assign n2776_o = n2774_o == 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:44  */
  assign n2777_o = ir[4:1];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:56  */
  assign n2779_o = n2777_o == 4'b1111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:38  */
  assign n2780_o = n2779_o & n2776_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1038:15  */
  assign n2783_o = n2780_o ? 4'b0011 : 4'b0010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1035:13  */
  assign n2785_o = mcycle == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1048:20  */
  assign n2786_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1048:33  */
  assign n2788_o = n2786_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1048:15  */
  assign n2791_o = n2788_o ? 1'b0 : 1'b1;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1048:15  */
  assign n2794_o = n2788_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1046:13  */
  assign n2796_o = mcycle == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1054:13  */
  assign n2798_o = mcycle == 3'b100;
  assign n2799_o = {n2798_o, n2796_o, n2785_o, n2773_o, n2771_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2800_o = n1207_o;
      5'b01000: n2800_o = n1207_o;
      5'b00100: n2800_o = n2783_o;
      5'b00010: n2800_o = n1207_o;
      5'b00001: n2800_o = n1207_o;
      default: n2800_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2804_o = 2'b10;
      5'b01000: n2804_o = 2'b11;
      5'b00100: n2804_o = 2'b11;
      5'b00010: n2804_o = 2'b10;
      5'b00001: n2804_o = 2'b10;
      default: n2804_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2808_o = 2'b00;
      5'b01000: n2808_o = 2'b00;
      5'b00100: n2808_o = 2'b01;
      5'b00010: n2808_o = 2'b01;
      5'b00001: n2808_o = 2'b00;
      default: n2808_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2812_o = 2'b00;
      5'b01000: n2812_o = 2'b11;
      5'b00100: n2812_o = 2'b10;
      5'b00010: n2812_o = 2'b00;
      5'b00001: n2812_o = 2'b00;
      default: n2812_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2814_o = 1'b0;
      5'b01000: n2814_o = n2791_o;
      5'b00100: n2814_o = 1'b0;
      5'b00010: n2814_o = 1'b0;
      5'b00001: n2814_o = 1'b0;
      default: n2814_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2817_o = 1'b0;
      5'b01000: n2817_o = 1'b0;
      5'b00100: n2817_o = 1'b0;
      5'b00010: n2817_o = 1'b1;
      5'b00001: n2817_o = 1'b0;
      default: n2817_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2820_o = 1'b0;
      5'b01000: n2820_o = 1'b0;
      5'b00100: n2820_o = 1'b1;
      5'b00010: n2820_o = 1'b0;
      5'b00001: n2820_o = 1'b0;
      default: n2820_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1030:11  */
  always @*
    case (n2799_o)
      5'b10000: n2822_o = 1'b0;
      5'b01000: n2822_o = n2794_o;
      5'b00100: n2822_o = 1'b0;
      5'b00010: n2822_o = 1'b0;
      5'b00001: n2822_o = 1'b0;
      default: n2822_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2825_o = n2685_o ? 3'b110 : 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2826_o = n2685_o ? n2720_o : n2800_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2827_o = n2685_o ? n2726_o : n2804_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2828_o = n2685_o ? n2730_o : n2808_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2829_o = n2685_o ? n2734_o : n2812_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2831_o = n2685_o ? 1'b0 : n2814_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2832_o = n2685_o ? n2691_o : n2768_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2834_o = n2685_o ? n2737_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2836_o = n2685_o ? n2740_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2837_o = n2685_o ? n2743_o : n2817_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2838_o = n2685_o ? n2746_o : n2820_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2840_o = n2685_o ? n2749_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2841_o = n2685_o ? n2752_o : n2822_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:986:9  */
  assign n2843_o = n2685_o ? n2754_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:7  */
  assign n2845_o = n1208_o == 5'b11100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:20  */
  assign n2847_o = n1208_o == 5'b11101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:20  */
  assign n2848_o = n2845_o | n2847_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:30  */
  assign n2850_o = n1208_o == 5'b11110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:30  */
  assign n2851_o = n2848_o | n2850_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:40  */
  assign n2853_o = n1208_o == 5'b11111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:984:40  */
  assign n2854_o = n2851_o | n2853_o;
  assign n2855_o = {n2854_o, n2674_o, n2570_o, n2415_o, n2304_o, n2282_o, n2149_o, n2013_o, n1890_o, n1856_o, n1823_o, n1778_o, n1766_o, n1667_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2858_o = n2825_o;
      14'b01000000000000: n2858_o = n2582_o;
      14'b00100000000000: n2858_o = n2542_o;
      14'b00010000000000: n2858_o = n2316_o;
      14'b00001000000000: n2858_o = n2285_o;
      14'b00000100000000: n2858_o = n2259_o;
      14'b00000010000000: n2858_o = n2135_o;
      14'b00000001000000: n2858_o = n1991_o;
      14'b00000000100000: n2858_o = 3'b010;
      14'b00000000010000: n2858_o = 3'b001;
      14'b00000000001000: n2858_o = 3'b001;
      14'b00000000000100: n2858_o = 3'b001;
      14'b00000000000010: n2858_o = n1679_o;
      14'b00000000000001: n2858_o = n1624_o;
      default: n2858_o = 3'b001;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2860_o = n2826_o;
      14'b01000000000000: n2860_o = n2634_o;
      14'b00100000000000: n2860_o = n2543_o;
      14'b00010000000000: n2860_o = n2370_o;
      14'b00001000000000: n2860_o = n1207_o;
      14'b00000100000000: n2860_o = n2260_o;
      14'b00000010000000: n2860_o = n1207_o;
      14'b00000001000000: n2860_o = n1992_o;
      14'b00000000100000: n2860_o = n1207_o;
      14'b00000000010000: n2860_o = n1207_o;
      14'b00000000001000: n2860_o = n1817_o;
      14'b00000000000100: n2860_o = n1207_o;
      14'b00000000000010: n2860_o = n1722_o;
      14'b00000000000001: n2860_o = n1626_o;
      default: n2860_o = n1207_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2862_o = n2827_o;
      14'b01000000000000: n2862_o = n2639_o;
      14'b00100000000000: n2862_o = n2544_o;
      14'b00010000000000: n2862_o = n2377_o;
      14'b00001000000000: n2862_o = 2'b10;
      14'b00000100000000: n2862_o = n2261_o;
      14'b00000010000000: n2862_o = n2136_o;
      14'b00000001000000: n2862_o = n1993_o;
      14'b00000000100000: n2862_o = n1878_o;
      14'b00000000010000: n2862_o = 2'b10;
      14'b00000000001000: n2862_o = 2'b10;
      14'b00000000000100: n2862_o = 2'b10;
      14'b00000000000010: n2862_o = n1729_o;
      14'b00000000000001: n2862_o = n1628_o;
      default: n2862_o = 2'b10;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2864_o = n1177_o;
      14'b01000000000000: n2864_o = n1177_o;
      14'b00100000000000: n2864_o = n1177_o;
      14'b00010000000000: n2864_o = n1177_o;
      14'b00001000000000: n2864_o = n1177_o;
      14'b00000100000000: n2864_o = n1177_o;
      14'b00000010000000: n2864_o = n1177_o;
      14'b00000001000000: n2864_o = n1177_o;
      14'b00000000100000: n2864_o = n1177_o;
      14'b00000000010000: n2864_o = n1177_o;
      14'b00000000001000: n2864_o = n1177_o;
      14'b00000000000100: n2864_o = n1177_o;
      14'b00000000000010: n2864_o = n1177_o;
      14'b00000000000001: n2864_o = n1629_o;
      default: n2864_o = n1177_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2866_o = n2828_o;
      14'b01000000000000: n2866_o = n2643_o;
      14'b00100000000000: n2866_o = n2545_o;
      14'b00010000000000: n2866_o = n2380_o;
      14'b00001000000000: n2866_o = n2296_o;
      14'b00000100000000: n2866_o = n2262_o;
      14'b00000010000000: n2866_o = n2137_o;
      14'b00000001000000: n2866_o = n1994_o;
      14'b00000000100000: n2866_o = n1881_o;
      14'b00000000010000: n2866_o = n1850_o;
      14'b00000000001000: n2866_o = n1819_o;
      14'b00000000000100: n2866_o = n1776_o;
      14'b00000000000010: n2866_o = n1732_o;
      14'b00000000000001: n2866_o = n1631_o;
      default: n2866_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2869_o = n2829_o;
      14'b01000000000000: n2869_o = n2647_o;
      14'b00100000000000: n2869_o = 2'b00;
      14'b00010000000000: n2869_o = n2385_o;
      14'b00001000000000: n2869_o = 2'b00;
      14'b00000100000000: n2869_o = 2'b00;
      14'b00000010000000: n2869_o = n2139_o;
      14'b00000001000000: n2869_o = 2'b00;
      14'b00000000100000: n2869_o = 2'b00;
      14'b00000000010000: n2869_o = 2'b00;
      14'b00000000001000: n2869_o = 2'b00;
      14'b00000000000100: n2869_o = 2'b00;
      14'b00000000000010: n2869_o = n1735_o;
      14'b00000000000001: n2869_o = 2'b00;
      default: n2869_o = 2'b00;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2872_o = n2831_o;
      14'b01000000000000: n2872_o = n2649_o;
      14'b00100000000000: n2872_o = 1'b0;
      14'b00010000000000: n2872_o = n2387_o;
      14'b00001000000000: n2872_o = 1'b0;
      14'b00000100000000: n2872_o = 1'b0;
      14'b00000010000000: n2872_o = 1'b0;
      14'b00000001000000: n2872_o = 1'b0;
      14'b00000000100000: n2872_o = 1'b0;
      14'b00000000010000: n2872_o = 1'b0;
      14'b00000000001000: n2872_o = 1'b0;
      14'b00000000000100: n2872_o = 1'b0;
      14'b00000000000010: n2872_o = 1'b0;
      14'b00000000000001: n2872_o = 1'b0;
      default: n2872_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2875_o = 1'b0;
      14'b01000000000000: n2875_o = 1'b0;
      14'b00100000000000: n2875_o = n2546_o;
      14'b00010000000000: n2875_o = 1'b0;
      14'b00001000000000: n2875_o = 1'b0;
      14'b00000100000000: n2875_o = 1'b0;
      14'b00000010000000: n2875_o = 1'b0;
      14'b00000001000000: n2875_o = 1'b0;
      14'b00000000100000: n2875_o = 1'b0;
      14'b00000000010000: n2875_o = 1'b0;
      14'b00000000001000: n2875_o = 1'b0;
      14'b00000000000100: n2875_o = 1'b0;
      14'b00000000000010: n2875_o = n1738_o;
      14'b00000000000001: n2875_o = 1'b0;
      default: n2875_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2878_o = 1'b0;
      14'b01000000000000: n2878_o = 1'b0;
      14'b00100000000000: n2878_o = n2548_o;
      14'b00010000000000: n2878_o = 1'b0;
      14'b00001000000000: n2878_o = 1'b0;
      14'b00000100000000: n2878_o = 1'b0;
      14'b00000010000000: n2878_o = 1'b0;
      14'b00000001000000: n2878_o = 1'b0;
      14'b00000000100000: n2878_o = 1'b0;
      14'b00000000010000: n2878_o = 1'b0;
      14'b00000000001000: n2878_o = 1'b0;
      14'b00000000000100: n2878_o = 1'b0;
      14'b00000000000010: n2878_o = 1'b0;
      14'b00000000000001: n2878_o = 1'b0;
      default: n2878_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2881_o = 1'b0;
      14'b01000000000000: n2881_o = 1'b0;
      14'b00100000000000: n2881_o = 1'b0;
      14'b00010000000000: n2881_o = 1'b0;
      14'b00001000000000: n2881_o = n2299_o;
      14'b00000100000000: n2881_o = 1'b0;
      14'b00000010000000: n2881_o = 1'b0;
      14'b00000001000000: n2881_o = 1'b0;
      14'b00000000100000: n2881_o = 1'b0;
      14'b00000000010000: n2881_o = 1'b0;
      14'b00000000001000: n2881_o = 1'b0;
      14'b00000000000100: n2881_o = 1'b0;
      14'b00000000000010: n2881_o = 1'b0;
      14'b00000000000001: n2881_o = 1'b0;
      default: n2881_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2884_o = 1'b0;
      14'b01000000000000: n2884_o = 1'b0;
      14'b00100000000000: n2884_o = 1'b0;
      14'b00010000000000: n2884_o = 1'b0;
      14'b00001000000000: n2884_o = 1'b0;
      14'b00000100000000: n2884_o = 1'b0;
      14'b00000010000000: n2884_o = 1'b0;
      14'b00000001000000: n2884_o = 1'b0;
      14'b00000000100000: n2884_o = 1'b0;
      14'b00000000010000: n2884_o = 1'b0;
      14'b00000000001000: n2884_o = 1'b0;
      14'b00000000000100: n2884_o = 1'b0;
      14'b00000000000010: n2884_o = 1'b0;
      14'b00000000000001: n2884_o = n1633_o;
      default: n2884_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2887_o = 1'b0;
      14'b01000000000000: n2887_o = 1'b0;
      14'b00100000000000: n2887_o = 1'b0;
      14'b00010000000000: n2887_o = 1'b0;
      14'b00001000000000: n2887_o = 1'b0;
      14'b00000100000000: n2887_o = 1'b0;
      14'b00000010000000: n2887_o = 1'b0;
      14'b00000001000000: n2887_o = 1'b0;
      14'b00000000100000: n2887_o = 1'b0;
      14'b00000000010000: n2887_o = 1'b0;
      14'b00000000001000: n2887_o = 1'b0;
      14'b00000000000100: n2887_o = 1'b0;
      14'b00000000000010: n2887_o = 1'b0;
      14'b00000000000001: n2887_o = n1635_o;
      default: n2887_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2889_o = n2832_o;
      14'b01000000000000: n2889_o = n2585_o;
      14'b00100000000000: n2889_o = n2549_o;
      14'b00010000000000: n2889_o = n2319_o;
      14'b00001000000000: n2889_o = n1180_o;
      14'b00000100000000: n2889_o = n2263_o;
      14'b00000010000000: n2889_o = n1180_o;
      14'b00000001000000: n2889_o = n1995_o;
      14'b00000000100000: n2889_o = n1180_o;
      14'b00000000010000: n2889_o = n1180_o;
      14'b00000000001000: n2889_o = n1820_o;
      14'b00000000000100: n2889_o = n1771_o;
      14'b00000000000010: n2889_o = n1682_o;
      14'b00000000000001: n2889_o = n1638_o;
      default: n2889_o = n1180_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2891_o = 1'b0;
      14'b01000000000000: n2891_o = 1'b0;
      14'b00100000000000: n2891_o = 1'b0;
      14'b00010000000000: n2891_o = 1'b0;
      14'b00001000000000: n2891_o = 1'b0;
      14'b00000100000000: n2891_o = 1'b0;
      14'b00000010000000: n2891_o = 1'b0;
      14'b00000001000000: n2891_o = 1'b0;
      14'b00000000100000: n2891_o = 1'b0;
      14'b00000000010000: n2891_o = 1'b0;
      14'b00000000001000: n2891_o = 1'b0;
      14'b00000000000100: n2891_o = 1'b0;
      14'b00000000000010: n2891_o = 1'b0;
      14'b00000000000001: n2891_o = n1640_o;
      default: n2891_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2893_o = n1183_o;
      14'b01000000000000: n2893_o = n1183_o;
      14'b00100000000000: n2893_o = n1183_o;
      14'b00010000000000: n2893_o = n1183_o;
      14'b00001000000000: n2893_o = n1183_o;
      14'b00000100000000: n2893_o = n1183_o;
      14'b00000010000000: n2893_o = n1183_o;
      14'b00000001000000: n2893_o = n1183_o;
      14'b00000000100000: n2893_o = n1183_o;
      14'b00000000010000: n2893_o = n1851_o;
      14'b00000000001000: n2893_o = n1821_o;
      14'b00000000000100: n2893_o = n1183_o;
      14'b00000000000010: n2893_o = n1183_o;
      14'b00000000000001: n2893_o = n1643_o;
      default: n2893_o = n1183_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2894_o = n1186_o;
      14'b01000000000000: n2894_o = n1186_o;
      14'b00100000000000: n2894_o = n1186_o;
      14'b00010000000000: n2894_o = n1186_o;
      14'b00001000000000: n2894_o = n1186_o;
      14'b00000100000000: n2894_o = n1186_o;
      14'b00000010000000: n2894_o = n1186_o;
      14'b00000001000000: n2894_o = n1186_o;
      14'b00000000100000: n2894_o = n1186_o;
      14'b00000000010000: n2894_o = n1186_o;
      14'b00000000001000: n2894_o = n1186_o;
      14'b00000000000100: n2894_o = n1186_o;
      14'b00000000000010: n2894_o = n1186_o;
      14'b00000000000001: n2894_o = n1645_o;
      default: n2894_o = n1186_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2895_o = n1189_o;
      14'b01000000000000: n2895_o = n1189_o;
      14'b00100000000000: n2895_o = n1189_o;
      14'b00010000000000: n2895_o = n1189_o;
      14'b00001000000000: n2895_o = n1189_o;
      14'b00000100000000: n2895_o = n1189_o;
      14'b00000010000000: n2895_o = n1189_o;
      14'b00000001000000: n2895_o = n1189_o;
      14'b00000000100000: n2895_o = n1189_o;
      14'b00000000010000: n2895_o = n1189_o;
      14'b00000000001000: n2895_o = n1189_o;
      14'b00000000000100: n2895_o = n1189_o;
      14'b00000000000010: n2895_o = n1189_o;
      14'b00000000000001: n2895_o = n1647_o;
      default: n2895_o = n1189_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2897_o = n2834_o;
      14'b01000000000000: n2897_o = n2651_o;
      14'b00100000000000: n2897_o = n2551_o;
      14'b00010000000000: n2897_o = n2389_o;
      14'b00001000000000: n2897_o = n2302_o;
      14'b00000100000000: n2897_o = n2265_o;
      14'b00000010000000: n2897_o = n2141_o;
      14'b00000001000000: n2897_o = n1997_o;
      14'b00000000100000: n2897_o = 1'b0;
      14'b00000000010000: n2897_o = 1'b0;
      14'b00000000001000: n2897_o = 1'b0;
      14'b00000000000100: n2897_o = 1'b0;
      14'b00000000000010: n2897_o = n1740_o;
      14'b00000000000001: n2897_o = n1649_o;
      default: n2897_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2900_o = n2836_o;
      14'b01000000000000: n2900_o = n2654_o;
      14'b00100000000000: n2900_o = n2553_o;
      14'b00010000000000: n2900_o = n2392_o;
      14'b00001000000000: n2900_o = 1'b0;
      14'b00000100000000: n2900_o = n2267_o;
      14'b00000010000000: n2900_o = 1'b0;
      14'b00000001000000: n2900_o = n1999_o;
      14'b00000000100000: n2900_o = 1'b0;
      14'b00000000010000: n2900_o = 1'b0;
      14'b00000000001000: n2900_o = 1'b0;
      14'b00000000000100: n2900_o = 1'b0;
      14'b00000000000010: n2900_o = n1743_o;
      14'b00000000000001: n2900_o = 1'b0;
      default: n2900_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2903_o = 1'b0;
      14'b01000000000000: n2903_o = 1'b0;
      14'b00100000000000: n2903_o = n2554_o;
      14'b00010000000000: n2903_o = n2395_o;
      14'b00001000000000: n2903_o = 1'b0;
      14'b00000100000000: n2903_o = 1'b0;
      14'b00000010000000: n2903_o = 1'b0;
      14'b00000001000000: n2903_o = n2000_o;
      14'b00000000100000: n2903_o = n1884_o;
      14'b00000000010000: n2903_o = 1'b0;
      14'b00000000001000: n2903_o = 1'b0;
      14'b00000000000100: n2903_o = 1'b0;
      14'b00000000000010: n2903_o = n1746_o;
      14'b00000000000001: n2903_o = 1'b0;
      default: n2903_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2906_o = n2837_o;
      14'b01000000000000: n2906_o = n2657_o;
      14'b00100000000000: n2906_o = 1'b0;
      14'b00010000000000: n2906_o = n2398_o;
      14'b00001000000000: n2906_o = 1'b0;
      14'b00000100000000: n2906_o = n2268_o;
      14'b00000010000000: n2906_o = n2142_o;
      14'b00000001000000: n2906_o = 1'b0;
      14'b00000000100000: n2906_o = 1'b0;
      14'b00000000010000: n2906_o = 1'b0;
      14'b00000000001000: n2906_o = 1'b0;
      14'b00000000000100: n2906_o = 1'b0;
      14'b00000000000010: n2906_o = n1749_o;
      14'b00000000000001: n2906_o = 1'b0;
      default: n2906_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2909_o = n2838_o;
      14'b01000000000000: n2909_o = n2660_o;
      14'b00100000000000: n2909_o = 1'b0;
      14'b00010000000000: n2909_o = n2401_o;
      14'b00001000000000: n2909_o = 1'b0;
      14'b00000100000000: n2909_o = n2269_o;
      14'b00000010000000: n2909_o = n2143_o;
      14'b00000001000000: n2909_o = 1'b0;
      14'b00000000100000: n2909_o = 1'b0;
      14'b00000000010000: n2909_o = 1'b0;
      14'b00000000001000: n2909_o = 1'b0;
      14'b00000000000100: n2909_o = 1'b0;
      14'b00000000000010: n2909_o = n1752_o;
      14'b00000000000001: n2909_o = 1'b0;
      default: n2909_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2912_o = n2840_o;
      14'b01000000000000: n2912_o = n2663_o;
      14'b00100000000000: n2912_o = n2556_o;
      14'b00010000000000: n2912_o = n2404_o;
      14'b00001000000000: n2912_o = 1'b0;
      14'b00000100000000: n2912_o = n2271_o;
      14'b00000010000000: n2912_o = n2145_o;
      14'b00000001000000: n2912_o = n2002_o;
      14'b00000000100000: n2912_o = n1886_o;
      14'b00000000010000: n2912_o = 1'b0;
      14'b00000000001000: n2912_o = 1'b0;
      14'b00000000000100: n2912_o = 1'b0;
      14'b00000000000010: n2912_o = n1755_o;
      14'b00000000000001: n2912_o = n1651_o;
      default: n2912_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2915_o = n2841_o;
      14'b01000000000000: n2915_o = n2666_o;
      14'b00100000000000: n2915_o = n2557_o;
      14'b00010000000000: n2915_o = n2407_o;
      14'b00001000000000: n2915_o = 1'b0;
      14'b00000100000000: n2915_o = n2272_o;
      14'b00000010000000: n2915_o = n2147_o;
      14'b00000001000000: n2915_o = n2003_o;
      14'b00000000100000: n2915_o = n1888_o;
      14'b00000000010000: n2915_o = 1'b0;
      14'b00000000001000: n2915_o = 1'b0;
      14'b00000000000100: n2915_o = 1'b0;
      14'b00000000000010: n2915_o = n1758_o;
      14'b00000000000001: n2915_o = n1653_o;
      default: n2915_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:219:5  */
  always @*
    case (n2855_o)
      14'b10000000000000: n2918_o = n2843_o;
      14'b01000000000000: n2918_o = n2669_o;
      14'b00100000000000: n2918_o = n2559_o;
      14'b00010000000000: n2918_o = n2410_o;
      14'b00001000000000: n2918_o = 1'b0;
      14'b00000100000000: n2918_o = n2274_o;
      14'b00000010000000: n2918_o = 1'b0;
      14'b00000001000000: n2918_o = n2005_o;
      14'b00000000100000: n2918_o = 1'b0;
      14'b00000000010000: n2918_o = 1'b0;
      14'b00000000001000: n2918_o = 1'b0;
      14'b00000000000100: n2918_o = 1'b0;
      14'b00000000000010: n2918_o = n1761_o;
      14'b00000000000001: n2918_o = 1'b0;
      default: n2918_o = 1'b0;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1066:12  */
  assign n2923_o = ir[1:0];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1068:16  */
  assign n2924_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1073:18  */
  assign n2925_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1074:13  */
  assign n2927_o = n2925_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1074:24  */
  assign n2929_o = n2925_o == 3'b111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1074:24  */
  assign n2930_o = n2927_o | n2929_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1076:13  */
  assign n2932_o = n2925_o == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1078:13  */
  assign n2934_o = n2925_o == 3'b001;
  assign n2935_o = {n2934_o, n2932_o, n2930_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1073:11  */
  always @*
    case (n2935_o)
      3'b100: n2940_o = 5'b01100;
      3'b010: n2940_o = 5'b00101;
      3'b001: n2940_o = 5'b00110;
      default: n2940_o = 5'b00100;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1072:9  */
  assign n2942_o = n2924_o == 3'b000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1072:20  */
  assign n2944_o = n2924_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1072:20  */
  assign n2945_o = n2942_o | n2944_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1072:28  */
  assign n2947_o = n2924_o == 3'b011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1072:28  */
  assign n2948_o = n2945_o | n2947_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1086:18  */
  assign n2949_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1087:13  */
  assign n2951_o = n2949_o == 3'b111;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1087:24  */
  assign n2953_o = n2949_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1087:24  */
  assign n2954_o = n2951_o | n2953_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1089:13  */
  assign n2956_o = n2949_o == 3'b100;
  assign n2957_o = {n2956_o, n2954_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1086:11  */
  always @*
    case (n2957_o)
      2'b10: n2961_o = 5'b01101;
      2'b01: n2961_o = 5'b01110;
      default: n2961_o = 5'b00101;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1085:9  */
  assign n2963_o = n2924_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1097:18  */
  assign n2964_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1098:13  */
  assign n2966_o = n2964_o == 3'b100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1097:11  */
  always @*
    case (n2966_o)
      1'b1: n2969_o = 5'b00101;
      default: n2969_o = 5'b00100;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1096:9  */
  assign n2971_o = n2924_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1108:18  */
  assign n2972_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1109:13  */
  assign n2974_o = n2972_o == 3'b101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1108:11  */
  always @*
    case (n2974_o)
      1'b1: n2977_o = 5'b00101;
      default: n2977_o = 5'b00100;
    endcase
  assign n2978_o = {n2971_o, n2963_o, n2948_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1068:9  */
  always @*
    case (n2978_o)
      3'b100: n2979_o = n2969_o;
      3'b010: n2979_o = n2961_o;
      3'b001: n2979_o = n2940_o;
      default: n2979_o = n2977_o;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1067:7  */
  assign n2981_o = n2923_o == 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1117:36  */
  assign n2982_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1117:14  */
  assign n2983_o = {28'b0, n2982_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1118:11  */
  assign n2985_o = n2983_o == 31'b0000000000000000000000000000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1120:11  */
  assign n2987_o = n2983_o == 31'b0000000000000000000000000000001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1122:11  */
  assign n2989_o = n2983_o == 31'b0000000000000000000000000000010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1124:11  */
  assign n2991_o = n2983_o == 31'b0000000000000000000000000000011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1126:11  */
  assign n2993_o = n2983_o == 31'b0000000000000000000000000000100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1128:11  */
  assign n2995_o = n2983_o == 31'b0000000000000000000000000000101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1130:11  */
  assign n2997_o = n2983_o == 31'b0000000000000000000000000000110;
  assign n2998_o = {n2997_o, n2995_o, n2993_o, n2991_o, n2989_o, n2987_o, n2985_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1117:9  */
  always @*
    case (n2998_o)
      7'b1000000: n3007_o = 5'b00110;
      7'b0100000: n3007_o = 5'b00101;
      7'b0010000: n3007_o = 5'b00100;
      7'b0001000: n3007_o = 5'b00011;
      7'b0000100: n3007_o = 5'b00010;
      7'b0000010: n3007_o = 5'b00001;
      7'b0000001: n3007_o = 5'b00000;
      default: n3007_o = 5'b00111;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1116:7  */
  assign n3009_o = n2923_o == 2'b01;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1137:36  */
  assign n3010_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1137:14  */
  assign n3011_o = {28'b0, n3010_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1140:18  */
  assign n3012_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1140:31  */
  assign n3014_o = n3012_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1140:47  */
  assign n3016_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1140:39  */
  assign n3017_o = n3016_o & n3014_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1140:13  */
  assign n3020_o = n3017_o ? 5'b01110 : 5'b01000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1138:11  */
  assign n3023_o = n3011_o == 31'b0000000000000000000000000000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1145:18  */
  assign n3024_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1145:31  */
  assign n3026_o = n3024_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1145:47  */
  assign n3028_o = mode != 2'b00;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1145:39  */
  assign n3029_o = n3028_o & n3026_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1145:13  */
  assign n3032_o = n3029_o ? 5'b01101 : 5'b01001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1143:11  */
  assign n3035_o = n3011_o == 31'b0000000000000000000000000000001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1148:11  */
  assign n3037_o = n3011_o == 31'b0000000000000000000000000000010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1150:11  */
  assign n3039_o = n3011_o == 31'b0000000000000000000000000000011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1154:18  */
  assign n3040_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1154:31  */
  assign n3042_o = n3040_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1154:13  */
  assign n3045_o = n3042_o ? 5'b00101 : 5'b00100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1152:11  */
  assign n3048_o = n3011_o == 31'b0000000000000000000000000000100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1159:11  */
  assign n3050_o = n3011_o == 31'b0000000000000000000000000000101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1161:11  */
  assign n3052_o = n3011_o == 31'b0000000000000000000000000000110;
  assign n3053_o = {n3052_o, n3050_o, n3048_o, n3039_o, n3037_o, n3035_o, n3023_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1137:9  */
  always @*
    case (n3053_o)
      7'b1000000: n3059_o = 5'b01101;
      7'b0100000: n3059_o = 5'b00101;
      7'b0010000: n3059_o = n3045_o;
      7'b0001000: n3059_o = 5'b01011;
      7'b0000100: n3059_o = 5'b01010;
      7'b0000010: n3059_o = n3032_o;
      7'b0000001: n3059_o = n3020_o;
      default: n3059_o = 5'b01110;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1136:7  */
  assign n3061_o = n2923_o == 2'b10;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1168:36  */
  assign n3062_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1168:14  */
  assign n3063_o = {28'b0, n3062_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1171:18  */
  assign n3065_o = ir == 8'b10111011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1171:13  */
  assign n3068_o = n3065_o ? 5'b00001 : 5'b00101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1170:11  */
  assign n3070_o = n3063_o == 31'b0000000000000000000000000000101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1185:18  */
  assign n3072_o = ir == 8'b01101011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1187:21  */
  assign n3074_o = ir == 8'b10001011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1189:21  */
  assign n3076_o = ir == 8'b00001011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1189:33  */
  assign n3078_o = ir == 8'b00101011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1189:28  */
  assign n3079_o = n3076_o | n3078_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1191:21  */
  assign n3081_o = ir == 8'b11101011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1194:42  */
  assign n3082_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1194:20  */
  assign n3083_o = {28'b0, n3082_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1195:17  */
  assign n3085_o = n3083_o == 31'b0000000000000000000000000000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1197:17  */
  assign n3087_o = n3083_o == 31'b0000000000000000000000000000001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1199:17  */
  assign n3089_o = n3083_o == 31'b0000000000000000000000000000010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1201:17  */
  assign n3091_o = n3083_o == 31'b0000000000000000000000000000011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1203:17  */
  assign n3093_o = n3083_o == 31'b0000000000000000000000000000100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1205:17  */
  assign n3095_o = n3083_o == 31'b0000000000000000000000000000101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1207:17  */
  assign n3097_o = n3083_o == 31'b0000000000000000000000000000110;
  assign n3098_o = {n3097_o, n3095_o, n3093_o, n3091_o, n3089_o, n3087_o, n3085_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1194:15  */
  always @*
    case (n3098_o)
      7'b1000000: n3107_o = 5'b00110;
      7'b0100000: n3107_o = 5'b00101;
      7'b0010000: n3107_o = 5'b00100;
      7'b0001000: n3107_o = 5'b00011;
      7'b0000100: n3107_o = 5'b00010;
      7'b0000010: n3107_o = 5'b00001;
      7'b0000001: n3107_o = 5'b00000;
      default: n3107_o = 5'b00111;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1213:42  */
  assign n3108_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1213:20  */
  assign n3109_o = {28'b0, n3108_o};  //  uext
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1214:17  */
  assign n3111_o = n3109_o == 31'b0000000000000000000000000000000;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1216:17  */
  assign n3113_o = n3109_o == 31'b0000000000000000000000000000001;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1218:17  */
  assign n3115_o = n3109_o == 31'b0000000000000000000000000000010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1220:17  */
  assign n3117_o = n3109_o == 31'b0000000000000000000000000000011;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1222:17  */
  assign n3119_o = n3109_o == 31'b0000000000000000000000000000100;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1224:17  */
  assign n3121_o = n3109_o == 31'b0000000000000000000000000000101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1228:24  */
  assign n3122_o = ir[4:2];
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1228:36  */
  assign n3124_o = n3122_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1228:19  */
  assign n3127_o = n3124_o ? 5'b10001 : 5'b01101;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1226:17  */
  assign n3130_o = n3109_o == 31'b0000000000000000000000000000110;
  assign n3131_o = {n3130_o, n3121_o, n3119_o, n3117_o, n3115_o, n3113_o, n3111_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1213:15  */
  always @*
    case (n3131_o)
      7'b1000000: n3139_o = n3127_o;
      7'b0100000: n3139_o = 5'b00101;
      7'b0010000: n3139_o = 5'b01100;
      7'b0001000: n3139_o = 5'b01011;
      7'b0000100: n3139_o = 5'b01010;
      7'b0000010: n3139_o = 5'b01001;
      7'b0000001: n3139_o = 5'b01000;
      default: n3139_o = 5'b01110;
    endcase
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1193:13  */
  assign n3140_o = alumore ? n3107_o : n3139_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1191:13  */
  assign n3142_o = n3081_o ? 5'b00111 : n3140_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1189:13  */
  assign n3144_o = n3079_o ? 5'b10000 : n3142_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1187:13  */
  assign n3146_o = n3074_o ? 5'b10010 : n3144_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1185:13  */
  assign n3148_o = n3072_o ? 5'b01111 : n3146_o;
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1168:9  */
  always @*
    case (n3070_o)
      1'b1: n3149_o = n3068_o;
      default: n3149_o = n3148_o;
    endcase
  assign n3150_o = {n3061_o, n3009_o, n2981_o};
  /* rtl/lib/vhdl/T65/T65_MCode.vhd:1066:5  */
  always @*
    case (n3150_o)
      3'b100: n3151_o = n3059_o;
      3'b010: n3151_o = n3007_o;
      3'b001: n3151_o = n2979_o;
      default: n3151_o = n3149_o;
    endcase
endmodule

module T65
  (input  [1:0] Mode,
   input  BCD_en,
   input  Res_n,
   input  Clk,
   input  Enable,
   input  [7:0] DI,
   input  Rdy,
   input  Abort_n,
   input  IRQ_n,
   input  NMI_n,
   input  SO_n,
   output [23:0] A,
   output [7:0] DO,
   output R_W_n,
   output Sync,
   output EF,
   output MF,
   output XF,
   output ML_n,
   output VP_n,
   output VDA,
   output VPA,
   output [7:0] DEBUG_I,
   output [7:0] DEBUG_A,
   output [7:0] DEBUG_X,
   output [7:0] DEBUG_Y,
   output [7:0] DEBUG_S,
   output [7:0] DEBUG_P,
   output NMI_ack);
  wire [7:0] n12_o;
  wire [7:0] n13_o;
  wire [7:0] n14_o;
  wire [7:0] n15_o;
  wire [7:0] n16_o;
  wire [7:0] n17_o;
  wire [15:0] abc;
  wire [15:0] x;
  wire [15:0] y;
  reg [7:0] p;
  reg [7:0] ad;
  reg [7:0] dl;
  wire [7:0] pwithb;
  wire [7:0] bah;
  wire [8:0] bal;
  wire [7:0] pbr;
  wire [7:0] dbr;
  reg [15:0] pc;
  reg [15:0] s;
  wire ef_i;
  wire mf_i;
  wire xf_i;
  reg [7:0] ir;
  reg [2:0] mcycle;
  reg [1:0] mode_r;
  wire bcd_en_r;
  wire [4:0] alu_op_r;
  wire [3:0] write_data_r;
  reg [1:0] set_addr_to_r;
  reg [8:0] pcadder;
  wire rstcycle;
  wire irqcycle;
  wire nmicycle;
  wire so_n_o;
  wire irq_n_o;
  wire nmi_n_o;
  wire nmiact;
  wire brk_w;
  wire [7:0] busa;
  wire [7:0] busa_r;
  wire [7:0] busb;
  wire [7:0] busb_r;
  wire [7:0] alu_q;
  wire [7:0] p_out;
  wire [2:0] lcycle;
  wire [4:0] alu_op;
  wire [3:0] set_busa_to;
  wire [1:0] set_addr_to;
  wire [3:0] write_data;
  wire [1:0] jump;
  wire [1:0] baadd;
  wire breakatna;
  wire adadd;
  wire addy;
  wire pcadd;
  wire inc_s;
  wire dec_s;
  wire lda;
  wire ldp;
  wire ldx;
  wire ldy;
  wire lds;
  wire lddi;
  wire ldalu;
  wire ldad;
  wire ldbal;
  wire ldbah;
  wire savep;
  wire write;
  wire res_n_i;
  wire res_n_d;
  wire really_rdy;
  wire wrn_i;
  wire nmi_entered;
  wire n29_o;
  wire n30_o;
  wire n33_o;
  wire n34_o;
  wire [1:0] n37_o;
  wire n39_o;
  wire [1:0] n40_o;
  wire n42_o;
  wire n43_o;
  wire [1:0] n44_o;
  wire n46_o;
  wire n47_o;
  wire n48_o;
  wire n52_o;
  wire n54_o;
  wire n55_o;
  wire n56_o;
  wire n57_o;
  wire n61_o;
  wire n62_o;
  wire n65_o;
  wire n66_o;
  wire n67_o;
  wire [7:0] n69_o;
  wire [7:0] n70_o;
  wire [7:0] n71_o;
  wire [7:0] n72_o;
  wire [2:0] mcode_lcycle;
  wire [4:0] mcode_alu_op;
  wire [3:0] mcode_set_busa_to;
  wire [1:0] mcode_set_addr_to;
  wire [3:0] mcode_write_data;
  wire [1:0] mcode_jump;
  wire [1:0] mcode_baadd;
  wire mcode_breakatna;
  wire mcode_adadd;
  wire mcode_addy;
  wire mcode_pcadd;
  wire mcode_inc_s;
  wire mcode_dec_s;
  wire mcode_lda;
  wire mcode_ldp;
  wire mcode_ldx;
  wire mcode_ldy;
  wire mcode_lds;
  wire mcode_lddi;
  wire mcode_ldalu;
  wire mcode_ldad;
  wire mcode_ldbal;
  wire mcode_ldbah;
  wire mcode_savep;
  wire mcode_write;
  wire [7:0] alu_p_out;
  wire n102_o;
  wire n114_o;
  wire n116_o;
  wire n117_o;
  wire n119_o;
  wire n120_o;
  wire n121_o;
  wire n122_o;
  wire [15:0] n124_o;
  wire n126_o;
  wire [7:0] n128_o;
  wire [7:0] n129_o;
  wire [7:0] n130_o;
  wire n131_o;
  wire n133_o;
  wire [1:0] n138_o;
  wire [15:0] n140_o;
  wire [7:0] n141_o;
  wire [15:0] n142_o;
  wire [15:0] n143_o;
  wire n144_o;
  wire n146_o;
  wire n147_o;
  wire n148_o;
  wire [15:0] n150_o;
  wire [15:0] n151_o;
  wire n153_o;
  wire n155_o;
  wire n156_o;
  wire n157_o;
  wire n158_o;
  wire n159_o;
  wire n160_o;
  wire [15:0] n162_o;
  wire [15:0] n165_o;
  wire n167_o;
  wire [15:0] n168_o;
  wire n170_o;
  wire n171_o;
  wire n172_o;
  wire n173_o;
  wire [7:0] n174_o;
  wire [7:0] n176_o;
  wire [7:0] n177_o;
  wire [7:0] n179_o;
  wire [7:0] n180_o;
  wire [7:0] n181_o;
  wire [7:0] n182_o;
  wire [7:0] n183_o;
  wire [7:0] n184_o;
  wire [7:0] n185_o;
  wire [7:0] n186_o;
  wire [7:0] n187_o;
  wire n189_o;
  wire [2:0] n190_o;
  wire [7:0] n191_o;
  wire [7:0] n192_o;
  wire [7:0] n193_o;
  wire [7:0] n194_o;
  wire [7:0] n195_o;
  wire [7:0] n196_o;
  wire [7:0] n197_o;
  reg [7:0] n198_o;
  wire [7:0] n199_o;
  wire [7:0] n200_o;
  wire [7:0] n201_o;
  wire [7:0] n202_o;
  wire [7:0] n203_o;
  wire [7:0] n204_o;
  wire [7:0] n205_o;
  reg [7:0] n206_o;
  wire [15:0] n216_o;
  wire n225_o;
  wire n226_o;
  wire n227_o;
  wire n232_o;
  wire n233_o;
  wire n234_o;
  wire n235_o;
  wire n236_o;
  wire n237_o;
  wire n238_o;
  wire n239_o;
  wire n240_o;
  wire n241_o;
  wire n242_o;
  wire n243_o;
  wire n244_o;
  wire n245_o;
  wire [7:0] n289_o;
  wire [8:0] n290_o;
  wire n291_o;
  wire [8:0] n292_o;
  wire [8:0] n293_o;
  wire [8:0] n294_o;
  wire [7:0] n295_o;
  wire [8:0] n297_o;
  wire n301_o;
  wire n304_o;
  wire n311_o;
  wire n312_o;
  wire n315_o;
  wire n317_o;
  wire n319_o;
  wire n320_o;
  wire [4:0] n323_o;
  wire n325_o;
  wire [2:0] n326_o;
  wire n329_o;
  wire n332_o;
  wire n335_o;
  wire n338_o;
  wire n341_o;
  wire n344_o;
  wire n347_o;
  wire [6:0] n348_o;
  wire n349_o;
  wire n350_o;
  wire n351_o;
  wire n352_o;
  wire n353_o;
  wire n354_o;
  wire n355_o;
  reg n356_o;
  wire n357_o;
  wire n358_o;
  wire n359_o;
  wire n360_o;
  wire n361_o;
  wire n362_o;
  wire n363_o;
  reg n364_o;
  wire n365_o;
  wire n366_o;
  wire n367_o;
  wire n368_o;
  wire n369_o;
  wire n370_o;
  wire n371_o;
  reg n372_o;
  wire n373_o;
  wire n374_o;
  wire n375_o;
  wire n376_o;
  wire n377_o;
  wire n378_o;
  wire n379_o;
  reg n380_o;
  wire [1:0] n381_o;
  wire n382_o;
  wire n383_o;
  wire n384_o;
  wire n385_o;
  wire n386_o;
  wire n387_o;
  wire n388_o;
  wire n389_o;
  wire n398_o;
  wire n399_o;
  wire n400_o;
  wire n401_o;
  wire n402_o;
  wire n403_o;
  wire n404_o;
  wire n405_o;
  wire n420_o;
  wire n421_o;
  wire n422_o;
  wire n423_o;
  wire n424_o;
  wire n425_o;
  wire n426_o;
  wire n427_o;
  wire n428_o;
  wire n429_o;
  wire n430_o;
  wire n431_o;
  wire n432_o;
  wire n433_o;
  wire n450_o;
  wire n452_o;
  wire n453_o;
  wire n454_o;
  wire n455_o;
  wire n457_o;
  wire n458_o;
  wire n459_o;
  wire n460_o;
  wire n461_o;
  wire n462_o;
  wire n463_o;
  wire n464_o;
  wire n465_o;
  wire n466_o;
  wire n467_o;
  wire n468_o;
  wire n469_o;
  wire n470_o;
  wire n471_o;
  wire n472_o;
  wire n473_o;
  wire n474_o;
  wire n475_o;
  wire [1:0] n478_o;
  wire [1:0] n479_o;
  wire [1:0] n480_o;
  wire [7:0] n482_o;
  wire [4:0] n483_o;
  wire n485_o;
  wire n487_o;
  wire n488_o;
  wire n491_o;
  wire n493_o;
  wire n495_o;
  wire n497_o;
  wire [4:0] n500_o;
  wire n502_o;
  wire n504_o;
  wire n505_o;
  wire n508_o;
  wire n510_o;
  wire n512_o;
  wire n513_o;
  wire n514_o;
  wire n515_o;
  wire n517_o;
  wire n518_o;
  wire n520_o;
  wire n521_o;
  wire n522_o;
  wire n523_o;
  wire n524_o;
  wire n525_o;
  wire n526_o;
  wire [5:0] n527_o;
  wire [5:0] n528_o;
  wire [5:0] n529_o;
  wire [7:0] n536_o;
  wire n560_o;
  wire n563_o;
  wire n565_o;
  wire n566_o;
  wire [7:0] n568_o;
  wire [7:0] n571_o;
  wire [8:0] n573_o;
  wire n575_o;
  wire [7:0] n576_o;
  wire [8:0] n577_o;
  wire [8:0] n578_o;
  wire [8:0] n579_o;
  wire n581_o;
  wire n582_o;
  wire [7:0] n584_o;
  wire [7:0] n585_o;
  wire n587_o;
  wire [2:0] n588_o;
  reg [7:0] n589_o;
  reg [7:0] n590_o;
  reg [8:0] n591_o;
  wire [7:0] n592_o;
  wire [7:0] n593_o;
  wire [7:0] n594_o;
  wire [7:0] n595_o;
  wire [7:0] n596_o;
  wire [7:0] n597_o;
  wire n599_o;
  localparam [2:0] n600_o = 3'b100;
  wire n602_o;
  wire n603_o;
  wire n604_o;
  wire n605_o;
  localparam [2:0] n606_o = 3'b010;
  wire n608_o;
  wire n611_o;
  localparam [2:0] n612_o = 3'b110;
  wire n615_o;
  localparam [8:0] n617_o = 9'b111111111;
  wire [5:0] n618_o;
  wire n620_o;
  wire n622_o;
  wire n624_o;
  wire n625_o;
  wire n626_o;
  wire n627_o;
  wire n628_o;
  wire n629_o;
  wire [1:0] n630_o;
  wire [1:0] n631_o;
  wire [1:0] n632_o;
  wire [1:0] n633_o;
  wire [1:0] n634_o;
  wire [7:0] n636_o;
  wire [8:0] n637_o;
  wire n640_o;
  wire [7:0] n641_o;
  wire [7:0] n642_o;
  wire [7:0] n643_o;
  wire [7:0] n644_o;
  wire [7:0] n645_o;
  wire [7:0] n646_o;
  wire [7:0] n647_o;
  wire n648_o;
  wire n649_o;
  wire n650_o;
  wire [7:0] n651_o;
  wire [8:0] n655_o;
  wire n659_o;
  wire n661_o;
  wire n663_o;
  wire n664_o;
  wire n665_o;
  wire n666_o;
  wire n667_o;
  wire n668_o;
  wire n669_o;
  wire n695_o;
  wire n696_o;
  wire n697_o;
  wire n698_o;
  wire n699_o;
  wire n700_o;
  wire n701_o;
  wire n703_o;
  wire [7:0] n704_o;
  wire n706_o;
  wire [7:0] n707_o;
  wire n709_o;
  wire [7:0] n710_o;
  wire n712_o;
  wire [7:0] n713_o;
  wire n715_o;
  wire n717_o;
  wire [7:0] n718_o;
  wire [7:0] n719_o;
  wire n721_o;
  wire [7:0] n722_o;
  wire [7:0] n724_o;
  wire [7:0] n725_o;
  wire n727_o;
  wire [7:0] n728_o;
  wire [7:0] n730_o;
  wire [7:0] n731_o;
  wire [7:0] n732_o;
  wire [7:0] n733_o;
  wire n735_o;
  wire [7:0] n736_o;
  wire [7:0] n737_o;
  wire [7:0] n738_o;
  wire n740_o;
  wire n743_o;
  wire [10:0] n744_o;
  reg [7:0] n746_o;
  wire [7:0] n747_o;
  wire [23:0] n749_o;
  wire n751_o;
  wire [15:0] n753_o;
  wire [23:0] n754_o;
  wire n756_o;
  wire [15:0] n758_o;
  wire [7:0] n759_o;
  wire [23:0] n760_o;
  wire n762_o;
  wire [7:0] n763_o;
  wire [15:0] n764_o;
  wire [7:0] n765_o;
  wire [23:0] n766_o;
  wire n768_o;
  wire [3:0] n769_o;
  reg [23:0] n771_o;
  wire [7:0] n773_o;
  wire n774_o;
  wire [7:0] n775_o;
  wire n777_o;
  wire [7:0] n778_o;
  wire n780_o;
  wire [7:0] n781_o;
  wire n783_o;
  wire [7:0] n784_o;
  wire n786_o;
  wire [7:0] n787_o;
  wire n789_o;
  wire n791_o;
  wire [7:0] n792_o;
  wire n794_o;
  wire [7:0] n795_o;
  wire n797_o;
  wire [7:0] n798_o;
  wire [7:0] n799_o;
  wire [7:0] n800_o;
  wire n802_o;
  wire [7:0] n803_o;
  wire [7:0] n804_o;
  wire [7:0] n805_o;
  wire [7:0] n806_o;
  wire n808_o;
  wire [7:0] n809_o;
  wire [7:0] n810_o;
  wire n812_o;
  wire [7:0] n813_o;
  wire [7:0] n814_o;
  wire n816_o;
  wire n819_o;
  wire [12:0] n820_o;
  reg [7:0] n822_o;
  wire n825_o;
  wire n827_o;
  wire n828_o;
  wire n830_o;
  wire n831_o;
  wire n832_o;
  wire n833_o;
  wire n834_o;
  wire n835_o;
  wire n838_o;
  wire n840_o;
  wire n844_o;
  wire n847_o;
  wire [2:0] n849_o;
  wire [2:0] n851_o;
  wire n856_o;
  wire n858_o;
  wire n859_o;
  wire n860_o;
  wire n861_o;
  wire n862_o;
  wire [4:0] n863_o;
  wire n865_o;
  wire n867_o;
  wire n868_o;
  wire n869_o;
  wire n870_o;
  wire n872_o;
  wire n874_o;
  wire n875_o;
  wire n876_o;
  wire n877_o;
  wire n878_o;
  wire n896_o;
  wire n897_o;
  wire [7:0] n898_o;
  wire [7:0] n899_o;
  reg [7:0] n900_q;
  wire [15:0] n902_o;
  wire n903_o;
  wire n904_o;
  wire [7:0] n905_o;
  wire [7:0] n906_o;
  reg [7:0] n907_q;
  wire [15:0] n909_o;
  wire n910_o;
  wire n911_o;
  wire [7:0] n912_o;
  wire [7:0] n913_o;
  reg [7:0] n914_q;
  wire [15:0] n916_o;
  reg [7:0] n917_q;
  wire [7:0] n918_o;
  reg [7:0] n919_q;
  wire [7:0] n920_o;
  reg [7:0] n921_q;
  wire [7:0] n922_o;
  reg [7:0] n923_q;
  wire [8:0] n924_o;
  reg [8:0] n925_q;
  wire [7:0] n926_o;
  reg [7:0] n927_q;
  wire [7:0] n928_o;
  reg [7:0] n929_q;
  wire [15:0] n930_o;
  reg [15:0] n931_q;
  wire [15:0] n932_o;
  reg [15:0] n933_q;
  wire n934_o;
  reg n935_q;
  wire n936_o;
  reg n937_q;
  wire n938_o;
  reg n939_q;
  wire [7:0] n940_o;
  reg [7:0] n941_q;
  wire [2:0] n942_o;
  reg [2:0] n943_q;
  wire [1:0] n944_o;
  reg [1:0] n945_q;
  wire n946_o;
  reg n947_q;
  wire [4:0] n948_o;
  reg [4:0] n949_q;
  wire [3:0] n950_o;
  reg [3:0] n951_q;
  wire [1:0] n952_o;
  reg [1:0] n953_q;
  wire n954_o;
  reg n955_q;
  wire n956_o;
  reg n957_q;
  wire n958_o;
  reg n959_q;
  wire n960_o;
  wire n961_o;
  reg n962_q;
  wire n963_o;
  wire n964_o;
  wire n965_o;
  reg n966_q;
  wire n967_o;
  wire n968_o;
  wire n969_o;
  reg n970_q;
  wire n971_o;
  reg n972_q;
  wire [7:0] n973_o;
  reg [7:0] n974_q;
  wire [7:0] n975_o;
  reg [7:0] n976_q;
  wire [7:0] n977_o;
  reg [7:0] n978_q;
  reg n979_q;
  reg n980_q;
  wire n981_o;
  reg n982_q;
  wire n983_o;
  wire n984_o;
  wire n985_o;
  reg n986_q;
  wire [47:0] n987_o;
  assign A = n771_o;
  assign DO = n822_o;
  assign R_W_n = wrn_i;
  assign Sync = n34_o;
  assign EF = ef_i;
  assign MF = mf_i;
  assign XF = xf_i;
  assign ML_n = n48_o;
  assign VP_n = n57_o;
  assign VDA = n62_o;
  assign VPA = n67_o;
  assign DEBUG_I = n12_o;
  assign DEBUG_A = n13_o;
  assign DEBUG_X = n14_o;
  assign DEBUG_Y = n15_o;
  assign DEBUG_S = n16_o;
  assign DEBUG_P = n17_o;
  assign NMI_ack = nmiact;
  assign n12_o = n987_o[7:0];
  assign n13_o = n987_o[15:8];
  assign n14_o = n987_o[23:16];
  assign n15_o = n987_o[31:24];
  assign n16_o = n987_o[39:32];
  assign n17_o = n987_o[47:40];
  /* rtl/lib/vhdl/T65/T65.vhd:166:10  */
  assign abc = n902_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:166:15  */
  assign x = n909_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:166:18  */
  assign y = n916_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:167:10  */
  always @*
    p = n917_q; // (isignal)
  initial
    p = 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:167:13  */
  always @*
    ad = n919_q; // (isignal)
  initial
    ad = 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:167:17  */
  always @*
    dl = n921_q; // (isignal)
  initial
    dl = 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:168:10  */
  assign pwithb = n775_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:169:10  */
  assign bah = n923_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:170:10  */
  assign bal = n925_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:171:10  */
  assign pbr = n927_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:172:10  */
  assign dbr = n929_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:173:10  */
  always @*
    pc = n931_q; // (isignal)
  initial
    pc = 16'b0000000000000000;
  /* rtl/lib/vhdl/T65/T65.vhd:174:10  */
  always @*
    s = n933_q; // (isignal)
  initial
    s = 16'b0000000000000000;
  /* rtl/lib/vhdl/T65/T65.vhd:175:10  */
  assign ef_i = n935_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:176:10  */
  assign mf_i = n937_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:177:10  */
  assign xf_i = n939_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:179:10  */
  always @*
    ir = n941_q; // (isignal)
  initial
    ir = 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:180:10  */
  always @*
    mcycle = n943_q; // (isignal)
  initial
    mcycle = 3'b001;
  /* rtl/lib/vhdl/T65/T65.vhd:182:10  */
  always @*
    mode_r = n945_q; // (isignal)
  initial
    mode_r = 2'b00;
  /* rtl/lib/vhdl/T65/T65.vhd:183:10  */
  assign bcd_en_r = n947_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:184:10  */
  assign alu_op_r = n949_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:185:10  */
  assign write_data_r = n951_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:186:10  */
  always @*
    set_addr_to_r = n953_q; // (isignal)
  initial
    set_addr_to_r = 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:187:10  */
  always @*
    pcadder = n294_o; // (isignal)
  initial
    pcadder = 9'b000000000;
  /* rtl/lib/vhdl/T65/T65.vhd:189:10  */
  assign rstcycle = n955_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:190:10  */
  assign irqcycle = n957_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:191:10  */
  assign nmicycle = n959_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:193:10  */
  assign so_n_o = n962_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:194:10  */
  assign irq_n_o = n966_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:195:10  */
  assign nmi_n_o = n970_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:196:10  */
  assign nmiact = n972_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:198:10  */
  assign brk_w = n701_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:201:10  */
  assign busa = n746_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:202:10  */
  assign busa_r = n974_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:203:10  */
  assign busb = n976_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:204:10  */
  assign busb_r = n978_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:205:10  */
  /* rtl/lib/vhdl/T65/T65.vhd:206:10  */
  assign p_out = alu_p_out; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:209:10  */
  assign lcycle = mcode_lcycle; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:210:10  */
  assign alu_op = mcode_alu_op; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:211:10  */
  assign set_busa_to = mcode_set_busa_to; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:212:10  */
  assign set_addr_to = mcode_set_addr_to; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:213:10  */
  assign write_data = mcode_write_data; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:214:10  */
  assign jump = mcode_jump; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:215:10  */
  assign baadd = mcode_baadd; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:216:10  */
  assign breakatna = mcode_breakatna; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:217:10  */
  assign adadd = mcode_adadd; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:218:10  */
  assign addy = mcode_addy; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:219:10  */
  assign pcadd = mcode_pcadd; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:220:10  */
  assign inc_s = mcode_inc_s; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:221:10  */
  assign dec_s = mcode_dec_s; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:222:10  */
  assign lda = mcode_lda; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:223:10  */
  assign ldp = mcode_ldp; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:224:10  */
  assign ldx = mcode_ldx; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:225:10  */
  assign ldy = mcode_ldy; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:226:10  */
  assign lds = mcode_lds; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:227:10  */
  assign lddi = mcode_lddi; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:228:10  */
  assign ldalu = mcode_ldalu; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:229:10  */
  assign ldad = mcode_ldad; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:230:10  */
  assign ldbal = mcode_ldbal; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:231:10  */
  assign ldbah = mcode_ldbah; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:232:10  */
  assign savep = mcode_savep; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:233:10  */
  assign write = mcode_write; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:235:10  */
  assign res_n_i = n979_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:236:10  */
  assign res_n_d = n980_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:238:10  */
  assign really_rdy = n30_o; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:239:10  */
  assign wrn_i = n982_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:241:10  */
  assign nmi_entered = n986_q; // (signal)
  /* rtl/lib/vhdl/T65/T65.vhd:247:24  */
  assign n29_o = ~wrn_i;
  /* rtl/lib/vhdl/T65/T65.vhd:247:21  */
  assign n30_o = Rdy | n29_o;
  /* rtl/lib/vhdl/T65/T65.vhd:248:27  */
  assign n33_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65.vhd:248:15  */
  assign n34_o = n33_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:253:22  */
  assign n37_o = ir[7:6];
  /* rtl/lib/vhdl/T65/T65.vhd:253:35  */
  assign n39_o = n37_o != 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:253:49  */
  assign n40_o = ir[2:1];
  /* rtl/lib/vhdl/T65/T65.vhd:253:62  */
  assign n42_o = n40_o == 2'b11;
  /* rtl/lib/vhdl/T65/T65.vhd:253:43  */
  assign n43_o = n42_o & n39_o;
  /* rtl/lib/vhdl/T65/T65.vhd:253:79  */
  assign n44_o = mcycle[2:1];
  /* rtl/lib/vhdl/T65/T65.vhd:253:92  */
  assign n46_o = n44_o != 2'b00;
  /* rtl/lib/vhdl/T65/T65.vhd:253:69  */
  assign n47_o = n46_o & n43_o;
  /* rtl/lib/vhdl/T65/T65.vhd:253:15  */
  assign n48_o = n47_o ? 1'b0 : 1'b1;
  /* rtl/lib/vhdl/T65/T65.vhd:254:47  */
  assign n52_o = mcycle == 3'b101;
  /* rtl/lib/vhdl/T65/T65.vhd:254:65  */
  assign n54_o = mcycle == 3'b110;
  /* rtl/lib/vhdl/T65/T65.vhd:254:55  */
  assign n55_o = n52_o | n54_o;
  /* rtl/lib/vhdl/T65/T65.vhd:254:35  */
  assign n56_o = n55_o & irqcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:254:15  */
  assign n57_o = n56_o ? 1'b0 : 1'b1;
  /* rtl/lib/vhdl/T65/T65.vhd:255:33  */
  assign n61_o = set_addr_to_r != 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:255:14  */
  assign n62_o = n61_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:256:23  */
  assign n65_o = jump[1];
  /* rtl/lib/vhdl/T65/T65.vhd:256:27  */
  assign n66_o = ~n65_o;
  /* rtl/lib/vhdl/T65/T65.vhd:256:14  */
  assign n67_o = n66_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:260:17  */
  assign n69_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:261:15  */
  assign n70_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:262:15  */
  assign n71_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:263:32  */
  assign n72_o = s[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:266:3  */
  t65_mcode mcode (
    .mode(mode_r),
    .ir(ir),
    .mcycle(mcycle),
    .p(p),
    .lcycle(mcode_lcycle),
    .alu_op(mcode_alu_op),
    .set_busa_to(mcode_set_busa_to),
    .set_addr_to(mcode_set_addr_to),
    .write_data(mcode_write_data),
    .jump(mcode_jump),
    .baadd(mcode_baadd),
    .breakatna(mcode_breakatna),
    .adadd(mcode_adadd),
    .addy(mcode_addy),
    .pcadd(mcode_pcadd),
    .inc_s(mcode_inc_s),
    .dec_s(mcode_dec_s),
    .lda(mcode_lda),
    .ldp(mcode_ldp),
    .ldx(mcode_ldx),
    .ldy(mcode_ldy),
    .lds(mcode_lds),
    .lddi(mcode_lddi),
    .ldalu(mcode_ldalu),
    .ldad(mcode_ldad),
    .ldbal(mcode_ldbal),
    .ldbah(mcode_ldbah),
    .savep(mcode_savep),
    .write(mcode_write));
  /* rtl/lib/vhdl/T65/T65.vhd:301:3  */
  t65_alu alu (
    .mode(mode_r),
    .bcd_en(bcd_en_r),
    .op(alu_op_r),
    .busa(busa_r),
    .busb(busb),
    .p_in(p),
    .p_out(alu_p_out),
    .q(alu_q));
  /* rtl/lib/vhdl/T65/T65.vhd:317:14  */
  assign n102_o = ~Res_n;
  /* rtl/lib/vhdl/T65/T65.vhd:328:16  */
  assign n114_o = ~res_n_i;
  /* rtl/lib/vhdl/T65/T65.vhd:349:20  */
  assign n116_o = ~write;
  /* rtl/lib/vhdl/T65/T65.vhd:349:30  */
  assign n117_o = n116_o | rstcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:357:22  */
  assign n119_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65.vhd:361:25  */
  assign n120_o = ~irqcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:361:44  */
  assign n121_o = ~nmicycle;
  /* rtl/lib/vhdl/T65/T65.vhd:361:31  */
  assign n122_o = n121_o & n120_o;
  /* rtl/lib/vhdl/T65/T65.vhd:362:24  */
  assign n124_o = pc + 16'b0000000000000001;
  /* rtl/lib/vhdl/T65/T65.vhd:365:31  */
  assign n126_o = irqcycle | nmicycle;
  /* rtl/lib/vhdl/T65/T65.vhd:365:13  */
  assign n128_o = n126_o ? 8'b00000000 : DI;
  assign n129_o = s[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n130_o = n133_o ? alu_q : n129_o;
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n131_o = n122_o & n119_o;
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n133_o = lds & n119_o;
  /* rtl/lib/vhdl/T65/T65.vhd:378:11  */
  assign n138_o = brk_w ? 2'b10 : set_addr_to;
  /* rtl/lib/vhdl/T65/T65.vhd:385:20  */
  assign n140_o = s + 16'b0000000000000001;
  assign n141_o = s[15:8];
  assign n142_o = {n141_o, n130_o};
  /* rtl/lib/vhdl/T65/T65.vhd:384:11  */
  assign n143_o = inc_s ? n140_o : n142_o;
  /* rtl/lib/vhdl/T65/T65.vhd:387:40  */
  assign n144_o = ~rstcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:387:53  */
  assign n146_o = Mode == 2'b00;
  /* rtl/lib/vhdl/T65/T65.vhd:387:46  */
  assign n147_o = n144_o | n146_o;
  /* rtl/lib/vhdl/T65/T65.vhd:387:26  */
  assign n148_o = n147_o & dec_s;
  /* rtl/lib/vhdl/T65/T65.vhd:388:20  */
  assign n150_o = s - 16'b0000000000000001;
  /* rtl/lib/vhdl/T65/T65.vhd:387:11  */
  assign n151_o = n148_o ? n150_o : n143_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:17  */
  assign n153_o = ir == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:391:41  */
  assign n155_o = mcycle == 3'b001;
  /* rtl/lib/vhdl/T65/T65.vhd:391:30  */
  assign n156_o = n155_o & n153_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:62  */
  assign n157_o = ~irqcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:391:49  */
  assign n158_o = n157_o & n156_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:81  */
  assign n159_o = ~nmicycle;
  /* rtl/lib/vhdl/T65/T65.vhd:391:68  */
  assign n160_o = n159_o & n158_o;
  /* rtl/lib/vhdl/T65/T65.vhd:392:22  */
  assign n162_o = pc + 16'b0000000000000001;
  /* rtl/lib/vhdl/T65/T65.vhd:399:24  */
  assign n165_o = pc + 16'b0000000000000001;
  /* rtl/lib/vhdl/T65/T65.vhd:398:13  */
  assign n167_o = jump == 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:401:33  */
  assign n168_o = {DI, dl};
  /* rtl/lib/vhdl/T65/T65.vhd:400:13  */
  assign n170_o = jump == 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:403:25  */
  assign n171_o = pcadder[8];
  /* rtl/lib/vhdl/T65/T65.vhd:404:22  */
  assign n172_o = dl[7];
  /* rtl/lib/vhdl/T65/T65.vhd:404:26  */
  assign n173_o = ~n172_o;
  /* rtl/lib/vhdl/T65/T65.vhd:405:40  */
  assign n174_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:405:54  */
  assign n176_o = n174_o + 8'b00000001;
  /* rtl/lib/vhdl/T65/T65.vhd:407:40  */
  assign n177_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:407:54  */
  assign n179_o = n177_o - 8'b00000001;
  /* rtl/lib/vhdl/T65/T65.vhd:404:17  */
  assign n180_o = n173_o ? n176_o : n179_o;
  assign n181_o = n162_o[15:8];
  assign n182_o = n124_o[15:8];
  assign n183_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n184_o = n131_o ? n182_o : n183_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:11  */
  assign n185_o = n160_o ? n181_o : n184_o;
  /* rtl/lib/vhdl/T65/T65.vhd:403:15  */
  assign n186_o = n171_o ? n180_o : n185_o;
  /* rtl/lib/vhdl/T65/T65.vhd:410:40  */
  assign n187_o = pcadder[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:402:13  */
  assign n189_o = jump == 2'b11;
  assign n190_o = {n189_o, n170_o, n167_o};
  assign n191_o = n165_o[7:0];
  assign n192_o = n168_o[7:0];
  assign n193_o = n162_o[7:0];
  assign n194_o = n124_o[7:0];
  assign n195_o = pc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n196_o = n131_o ? n194_o : n195_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:11  */
  assign n197_o = n160_o ? n193_o : n196_o;
  /* rtl/lib/vhdl/T65/T65.vhd:397:11  */
  always @*
    case (n190_o)
      3'b100: n198_o = n187_o;
      3'b010: n198_o = n192_o;
      3'b001: n198_o = n191_o;
      default: n198_o = n197_o;
    endcase
  assign n199_o = n165_o[15:8];
  assign n200_o = n168_o[15:8];
  assign n201_o = n162_o[15:8];
  assign n202_o = n124_o[15:8];
  assign n203_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:357:11  */
  assign n204_o = n131_o ? n202_o : n203_o;
  /* rtl/lib/vhdl/T65/T65.vhd:391:11  */
  assign n205_o = n160_o ? n201_o : n204_o;
  /* rtl/lib/vhdl/T65/T65.vhd:397:11  */
  always @*
    case (n190_o)
      3'b100: n206_o = n186_o;
      3'b010: n206_o = n200_o;
      3'b001: n206_o = n199_o;
      default: n206_o = n205_o;
    endcase
  assign n216_o = {n206_o, n198_o};
  /* rtl/lib/vhdl/T65/T65.vhd:348:9  */
  assign n225_o = n119_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:348:9  */
  assign n226_o = n119_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:348:9  */
  assign n227_o = n119_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n232_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n233_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n234_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n235_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n236_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n237_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n238_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n239_o = n225_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n240_o = n226_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n241_o = n227_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n242_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n243_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n244_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:347:7  */
  assign n245_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:418:23  */
  assign n289_o = pc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:418:14  */
  assign n290_o = {1'b0, n289_o};  //  uext
  /* rtl/lib/vhdl/T65/T65.vhd:418:59  */
  assign n291_o = dl[7];
  /* rtl/lib/vhdl/T65/T65.vhd:418:63  */
  assign n292_o = {n291_o, dl};
  /* rtl/lib/vhdl/T65/T65.vhd:418:39  */
  assign n293_o = n290_o + n292_o;
  /* rtl/lib/vhdl/T65/T65.vhd:418:72  */
  assign n294_o = pcadd ? n293_o : n297_o;
  /* rtl/lib/vhdl/T65/T65.vhd:419:23  */
  assign n295_o = pc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:419:19  */
  assign n297_o = {1'b0, n295_o};
  /* rtl/lib/vhdl/T65/T65.vhd:424:16  */
  assign n301_o = ~res_n_i;
  /* rtl/lib/vhdl/T65/T65.vhd:430:21  */
  assign n304_o = mcycle == 3'b000;
  /* rtl/lib/vhdl/T65/T65.vhd:440:21  */
  assign n311_o = lda | ldx;
  /* rtl/lib/vhdl/T65/T65.vhd:440:28  */
  assign n312_o = n311_o | ldy;
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n315_o = lda & n304_o;
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n317_o = ldx & n304_o;
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n319_o = ldy & n304_o;
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n320_o = n312_o & n304_o;
  /* rtl/lib/vhdl/T65/T65.vhd:450:16  */
  assign n323_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65.vhd:450:29  */
  assign n325_o = n323_o == 5'b11000;
  /* rtl/lib/vhdl/T65/T65.vhd:451:20  */
  assign n326_o = ir[7:5];
  /* rtl/lib/vhdl/T65/T65.vhd:452:13  */
  assign n329_o = n326_o == 3'b000;
  /* rtl/lib/vhdl/T65/T65.vhd:454:13  */
  assign n332_o = n326_o == 3'b001;
  /* rtl/lib/vhdl/T65/T65.vhd:456:13  */
  assign n335_o = n326_o == 3'b010;
  /* rtl/lib/vhdl/T65/T65.vhd:458:13  */
  assign n338_o = n326_o == 3'b011;
  /* rtl/lib/vhdl/T65/T65.vhd:460:13  */
  assign n341_o = n326_o == 3'b101;
  /* rtl/lib/vhdl/T65/T65.vhd:462:13  */
  assign n344_o = n326_o == 3'b110;
  /* rtl/lib/vhdl/T65/T65.vhd:464:13  */
  assign n347_o = n326_o == 3'b111;
  assign n348_o = {n347_o, n344_o, n341_o, n338_o, n335_o, n332_o, n329_o};
  assign n349_o = alu_q[0];
  assign n350_o = p_out[0];
  assign n351_o = p_out[0];
  assign n352_o = p[0];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n353_o = n320_o ? n351_o : n352_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n354_o = savep ? n350_o : n353_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n355_o = ldp ? n349_o : n354_o;
  /* rtl/lib/vhdl/T65/T65.vhd:451:13  */
  always @*
    case (n348_o)
      7'b1000000: n356_o = n355_o;
      7'b0100000: n356_o = n355_o;
      7'b0010000: n356_o = n355_o;
      7'b0001000: n356_o = n355_o;
      7'b0000100: n356_o = n355_o;
      7'b0000010: n356_o = 1'b1;
      7'b0000001: n356_o = 1'b0;
      default: n356_o = n355_o;
    endcase
  assign n357_o = alu_q[2];
  assign n358_o = p_out[2];
  assign n359_o = p_out[2];
  assign n360_o = p[2];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n361_o = n320_o ? n359_o : n360_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n362_o = savep ? n358_o : n361_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n363_o = ldp ? n357_o : n362_o;
  /* rtl/lib/vhdl/T65/T65.vhd:451:13  */
  always @*
    case (n348_o)
      7'b1000000: n364_o = n363_o;
      7'b0100000: n364_o = n363_o;
      7'b0010000: n364_o = n363_o;
      7'b0001000: n364_o = 1'b1;
      7'b0000100: n364_o = 1'b0;
      7'b0000010: n364_o = n363_o;
      7'b0000001: n364_o = n363_o;
      default: n364_o = n363_o;
    endcase
  assign n365_o = alu_q[3];
  assign n366_o = p_out[3];
  assign n367_o = p_out[3];
  assign n368_o = p[3];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n369_o = n320_o ? n367_o : n368_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n370_o = savep ? n366_o : n369_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n371_o = ldp ? n365_o : n370_o;
  /* rtl/lib/vhdl/T65/T65.vhd:451:13  */
  always @*
    case (n348_o)
      7'b1000000: n372_o = 1'b1;
      7'b0100000: n372_o = 1'b0;
      7'b0010000: n372_o = n371_o;
      7'b0001000: n372_o = n371_o;
      7'b0000100: n372_o = n371_o;
      7'b0000010: n372_o = n371_o;
      7'b0000001: n372_o = n371_o;
      default: n372_o = n371_o;
    endcase
  assign n373_o = alu_q[6];
  assign n374_o = p_out[6];
  assign n375_o = p_out[6];
  assign n376_o = p[6];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n377_o = n320_o ? n375_o : n376_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n378_o = savep ? n374_o : n377_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n379_o = ldp ? n373_o : n378_o;
  /* rtl/lib/vhdl/T65/T65.vhd:451:13  */
  always @*
    case (n348_o)
      7'b1000000: n380_o = n379_o;
      7'b0100000: n380_o = n379_o;
      7'b0010000: n380_o = 1'b0;
      7'b0001000: n380_o = n379_o;
      7'b0000100: n380_o = n379_o;
      7'b0000010: n380_o = n379_o;
      7'b0000001: n380_o = n379_o;
      default: n380_o = n379_o;
    endcase
  assign n381_o = {n372_o, n364_o};
  assign n382_o = alu_q[0];
  assign n383_o = p_out[0];
  assign n384_o = p_out[0];
  assign n385_o = p[0];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n386_o = n320_o ? n384_o : n385_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n387_o = savep ? n383_o : n386_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n388_o = ldp ? n382_o : n387_o;
  /* rtl/lib/vhdl/T65/T65.vhd:450:11  */
  assign n389_o = n325_o ? n356_o : n388_o;
  assign n398_o = alu_q[6];
  assign n399_o = p_out[6];
  assign n400_o = p_out[6];
  assign n401_o = p[6];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n402_o = n320_o ? n400_o : n401_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n403_o = savep ? n399_o : n402_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n404_o = ldp ? n398_o : n403_o;
  /* rtl/lib/vhdl/T65/T65.vhd:450:11  */
  assign n405_o = n325_o ? n380_o : n404_o;
  assign n420_o = alu_q[1];
  assign n421_o = p_out[1];
  assign n422_o = p_out[1];
  assign n423_o = p[1];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n424_o = n320_o ? n422_o : n423_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n425_o = savep ? n421_o : n424_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n426_o = ldp ? n420_o : n425_o;
  assign n427_o = alu_q[7];
  assign n428_o = p_out[7];
  assign n429_o = p_out[7];
  assign n430_o = p[7];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n431_o = n320_o ? n429_o : n430_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n432_o = savep ? n428_o : n431_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n433_o = ldp ? n427_o : n432_o;
  /* rtl/lib/vhdl/T65/T65.vhd:470:17  */
  assign n450_o = ir == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:470:41  */
  assign n452_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65.vhd:470:30  */
  assign n453_o = n452_o & n450_o;
  /* rtl/lib/vhdl/T65/T65.vhd:470:62  */
  assign n454_o = ~rstcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:470:49  */
  assign n455_o = n454_o & n453_o;
  assign n457_o = n381_o[0];
  assign n458_o = alu_q[2];
  assign n459_o = p_out[2];
  assign n460_o = p_out[2];
  assign n461_o = p[2];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n462_o = n320_o ? n460_o : n461_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n463_o = savep ? n459_o : n462_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n464_o = ldp ? n458_o : n463_o;
  /* rtl/lib/vhdl/T65/T65.vhd:450:11  */
  assign n465_o = n325_o ? n457_o : n464_o;
  /* rtl/lib/vhdl/T65/T65.vhd:470:11  */
  assign n466_o = n455_o ? 1'b1 : n465_o;
  assign n467_o = n381_o[1];
  assign n468_o = alu_q[3];
  assign n469_o = p_out[3];
  assign n470_o = p_out[3];
  assign n471_o = p[3];
  /* rtl/lib/vhdl/T65/T65.vhd:430:11  */
  assign n472_o = n320_o ? n470_o : n471_o;
  /* rtl/lib/vhdl/T65/T65.vhd:444:11  */
  assign n473_o = savep ? n469_o : n472_o;
  /* rtl/lib/vhdl/T65/T65.vhd:447:11  */
  assign n474_o = ldp ? n468_o : n473_o;
  /* rtl/lib/vhdl/T65/T65.vhd:450:11  */
  assign n475_o = n325_o ? n467_o : n474_o;
  assign n478_o = {1'b0, 1'b1};
  assign n479_o = {n475_o, n466_o};
  /* rtl/lib/vhdl/T65/T65.vhd:474:11  */
  assign n480_o = rstcycle ? n478_o : n479_o;
  assign n482_o = {n433_o, n405_o, 1'b1, 1'b1, n480_o, n426_o, n389_o};
  /* rtl/lib/vhdl/T65/T65.vhd:482:16  */
  assign n483_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65.vhd:482:28  */
  assign n485_o = n483_o != 5'b10000;
  /* rtl/lib/vhdl/T65/T65.vhd:482:45  */
  assign n487_o = jump != 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:482:38  */
  assign n488_o = n485_o | n487_o;
  /* rtl/lib/vhdl/T65/T65.vhd:429:9  */
  assign n491_o = n315_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:429:9  */
  assign n493_o = n317_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:429:9  */
  assign n495_o = n319_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:429:9  */
  assign n497_o = n488_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:487:14  */
  assign n500_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65.vhd:487:26  */
  assign n502_o = n500_o != 5'b10000;
  /* rtl/lib/vhdl/T65/T65.vhd:487:43  */
  assign n504_o = jump != 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:487:36  */
  assign n505_o = n502_o | n504_o;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n508_o = n491_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n510_o = n493_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n512_o = n495_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n513_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n514_o = n497_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n515_o = n505_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:494:42  */
  assign n517_o = ~SO_n;
  /* rtl/lib/vhdl/T65/T65.vhd:494:33  */
  assign n518_o = n517_o & so_n_o;
  assign n520_o = n482_o[6];
  assign n521_o = p[6];
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n522_o = n513_o ? n520_o : n521_o;
  /* rtl/lib/vhdl/T65/T65.vhd:494:17  */
  assign n523_o = n518_o ? 1'b1 : n522_o;
  assign n524_o = n482_o[7];
  assign n525_o = p[7];
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n526_o = n513_o ? n524_o : n525_o;
  assign n527_o = n482_o[5:0];
  assign n528_o = p[5:0];
  /* rtl/lib/vhdl/T65/T65.vhd:428:7  */
  assign n529_o = n513_o ? n527_o : n528_o;
  assign n536_o = {n526_o, n523_o, n529_o};
  /* rtl/lib/vhdl/T65/T65.vhd:509:16  */
  assign n560_o = ~res_n_i;
  /* rtl/lib/vhdl/T65/T65.vhd:525:28  */
  assign n563_o = set_addr_to_r == 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:525:63  */
  assign n565_o = set_addr_to_r == 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:525:46  */
  assign n566_o = n563_o | n565_o;
  /* rtl/lib/vhdl/T65/T65.vhd:526:65  */
  assign n568_o = DI + 8'b00000001;
  /* rtl/lib/vhdl/T65/T65.vhd:532:49  */
  assign n571_o = ad + 8'b00000001;
  /* rtl/lib/vhdl/T65/T65.vhd:533:51  */
  assign n573_o = bal + 9'b000000001;
  /* rtl/lib/vhdl/T65/T65.vhd:530:11  */
  assign n575_o = baadd == 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:536:56  */
  assign n576_o = bal[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:536:37  */
  assign n577_o = {1'b0, n576_o};  //  uext
  /* rtl/lib/vhdl/T65/T65.vhd:536:75  */
  assign n578_o = {1'b0, busa};  //  uext
  /* rtl/lib/vhdl/T65/T65.vhd:536:73  */
  assign n579_o = n577_o + n578_o;
  /* rtl/lib/vhdl/T65/T65.vhd:534:11  */
  assign n581_o = baadd == 2'b10;
  /* rtl/lib/vhdl/T65/T65.vhd:539:19  */
  assign n582_o = bal[8];
  /* rtl/lib/vhdl/T65/T65.vhd:540:53  */
  assign n584_o = bah + 8'b00000001;
  /* rtl/lib/vhdl/T65/T65.vhd:539:13  */
  assign n585_o = n582_o ? n584_o : bah;
  /* rtl/lib/vhdl/T65/T65.vhd:537:11  */
  assign n587_o = baadd == 2'b11;
  assign n588_o = {n587_o, n581_o, n575_o};
  /* rtl/lib/vhdl/T65/T65.vhd:529:11  */
  always @*
    case (n588_o)
      3'b100: n589_o = ad;
      3'b010: n589_o = ad;
      3'b001: n589_o = n571_o;
      default: n589_o = ad;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:529:11  */
  always @*
    case (n588_o)
      3'b100: n590_o = n585_o;
      3'b010: n590_o = bah;
      3'b001: n590_o = bah;
      default: n590_o = bah;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:529:11  */
  always @*
    case (n588_o)
      3'b100: n591_o = bal;
      3'b010: n591_o = n579_o;
      3'b001: n591_o = n573_o;
      default: n591_o = bal;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:548:63  */
  assign n592_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:548:51  */
  assign n593_o = ad + n592_o;
  /* rtl/lib/vhdl/T65/T65.vhd:550:63  */
  assign n594_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:550:51  */
  assign n595_o = ad + n594_o;
  /* rtl/lib/vhdl/T65/T65.vhd:547:13  */
  assign n596_o = addy ? n593_o : n595_o;
  /* rtl/lib/vhdl/T65/T65.vhd:546:11  */
  assign n597_o = adadd ? n596_o : n589_o;
  /* rtl/lib/vhdl/T65/T65.vhd:554:17  */
  assign n599_o = ir == 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:559:61  */
  assign n602_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65.vhd:559:51  */
  assign n603_o = n602_o & nmiact;
  /* rtl/lib/vhdl/T65/T65.vhd:559:34  */
  assign n604_o = nmicycle | n603_o;
  /* rtl/lib/vhdl/T65/T65.vhd:559:69  */
  assign n605_o = n604_o | nmi_entered;
  /* rtl/lib/vhdl/T65/T65.vhd:561:24  */
  assign n608_o = mcycle == 3'b100;
  /* rtl/lib/vhdl/T65/T65.vhd:561:15  */
  assign n611_o = n608_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:559:13  */
  assign n615_o = n605_o ? n611_o : 1'b0;
  assign n618_o = n617_o[8:3];
  /* rtl/lib/vhdl/T65/T65.vhd:557:13  */
  assign n620_o = rstcycle ? 1'b0 : n615_o;
  /* rtl/lib/vhdl/T65/T65.vhd:567:30  */
  assign n622_o = set_addr_to_r == 2'b11;
  assign n624_o = n600_o[0];
  assign n625_o = n606_o[0];
  assign n626_o = n612_o[0];
  /* rtl/lib/vhdl/T65/T65.vhd:559:13  */
  assign n627_o = n605_o ? n625_o : n626_o;
  /* rtl/lib/vhdl/T65/T65.vhd:557:13  */
  assign n628_o = rstcycle ? n624_o : n627_o;
  /* rtl/lib/vhdl/T65/T65.vhd:567:13  */
  assign n629_o = n622_o ? 1'b1 : n628_o;
  assign n630_o = n600_o[2:1];
  assign n631_o = n606_o[2:1];
  assign n632_o = n612_o[2:1];
  /* rtl/lib/vhdl/T65/T65.vhd:559:13  */
  assign n633_o = n605_o ? n631_o : n632_o;
  /* rtl/lib/vhdl/T65/T65.vhd:557:13  */
  assign n634_o = rstcycle ? n630_o : n633_o;
  /* rtl/lib/vhdl/T65/T65.vhd:554:11  */
  assign n636_o = n599_o ? 8'b11111111 : n590_o;
  assign n637_o = {n618_o, n634_o, n629_o};
  /* rtl/lib/vhdl/T65/T65.vhd:554:11  */
  assign n640_o = n599_o ? n620_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:572:11  */
  assign n641_o = lddi ? DI : dl;
  /* rtl/lib/vhdl/T65/T65.vhd:575:11  */
  assign n642_o = ldalu ? alu_q : n641_o;
  /* rtl/lib/vhdl/T65/T65.vhd:578:11  */
  assign n643_o = ldad ? DI : n597_o;
  assign n644_o = n637_o[7:0];
  assign n645_o = n591_o[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:554:11  */
  assign n646_o = n599_o ? n644_o : n645_o;
  /* rtl/lib/vhdl/T65/T65.vhd:581:11  */
  assign n647_o = ldbal ? DI : n646_o;
  assign n648_o = n637_o[8];
  assign n649_o = n591_o[8];
  /* rtl/lib/vhdl/T65/T65.vhd:554:11  */
  assign n650_o = n599_o ? n648_o : n649_o;
  /* rtl/lib/vhdl/T65/T65.vhd:584:11  */
  assign n651_o = ldbah ? DI : n636_o;
  assign n655_o = {n650_o, n647_o};
  /* rtl/lib/vhdl/T65/T65.vhd:520:9  */
  assign n659_o = n566_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:520:9  */
  assign n661_o = really_rdy ? n640_o : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n663_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n664_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n665_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n666_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n667_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n668_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:518:7  */
  assign n669_o = n659_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:592:34  */
  assign n695_o = bal[8];
  /* rtl/lib/vhdl/T65/T65.vhd:592:27  */
  assign n696_o = ~n695_o;
  /* rtl/lib/vhdl/T65/T65.vhd:592:23  */
  assign n697_o = breakatna & n696_o;
  /* rtl/lib/vhdl/T65/T65.vhd:592:64  */
  assign n698_o = pcadder[8];
  /* rtl/lib/vhdl/T65/T65.vhd:592:53  */
  assign n699_o = ~n698_o;
  /* rtl/lib/vhdl/T65/T65.vhd:592:49  */
  assign n700_o = pcadd & n699_o;
  /* rtl/lib/vhdl/T65/T65.vhd:592:39  */
  assign n701_o = n697_o | n700_o;
  /* rtl/lib/vhdl/T65/T65.vhd:596:45  */
  assign n703_o = set_busa_to == 4'b0000;
  /* rtl/lib/vhdl/T65/T65.vhd:597:10  */
  assign n704_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:597:45  */
  assign n706_o = set_busa_to == 4'b0001;
  /* rtl/lib/vhdl/T65/T65.vhd:598:8  */
  assign n707_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:598:45  */
  assign n709_o = set_busa_to == 4'b0010;
  /* rtl/lib/vhdl/T65/T65.vhd:599:8  */
  assign n710_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:599:45  */
  assign n712_o = set_busa_to == 4'b0011;
  /* rtl/lib/vhdl/T65/T65.vhd:600:25  */
  assign n713_o = s[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:600:45  */
  assign n715_o = set_busa_to == 4'b0100;
  /* rtl/lib/vhdl/T65/T65.vhd:601:45  */
  assign n717_o = set_busa_to == 4'b0101;
  /* rtl/lib/vhdl/T65/T65.vhd:602:10  */
  assign n718_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:602:23  */
  assign n719_o = n718_o & DI;
  /* rtl/lib/vhdl/T65/T65.vhd:602:45  */
  assign n721_o = set_busa_to == 4'b0110;
  /* rtl/lib/vhdl/T65/T65.vhd:603:11  */
  assign n722_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:603:24  */
  assign n724_o = n722_o | 8'b11101110;
  /* rtl/lib/vhdl/T65/T65.vhd:603:34  */
  assign n725_o = n724_o & DI;
  /* rtl/lib/vhdl/T65/T65.vhd:603:45  */
  assign n727_o = set_busa_to == 4'b0111;
  /* rtl/lib/vhdl/T65/T65.vhd:604:11  */
  assign n728_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:604:24  */
  assign n730_o = n728_o | 8'b11101110;
  /* rtl/lib/vhdl/T65/T65.vhd:604:34  */
  assign n731_o = n730_o & DI;
  /* rtl/lib/vhdl/T65/T65.vhd:604:46  */
  assign n732_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:604:41  */
  assign n733_o = n731_o & n732_o;
  /* rtl/lib/vhdl/T65/T65.vhd:604:62  */
  assign n735_o = set_busa_to == 4'b1000;
  /* rtl/lib/vhdl/T65/T65.vhd:605:10  */
  assign n736_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:605:28  */
  assign n737_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:605:23  */
  assign n738_o = n736_o & n737_o;
  /* rtl/lib/vhdl/T65/T65.vhd:605:45  */
  assign n740_o = set_busa_to == 4'b1001;
  /* rtl/lib/vhdl/T65/T65.vhd:606:45  */
  assign n743_o = set_busa_to == 4'b1010;
  assign n744_o = {n743_o, n740_o, n735_o, n727_o, n721_o, n717_o, n715_o, n712_o, n709_o, n706_o, n703_o};
  /* rtl/lib/vhdl/T65/T65.vhd:594:3  */
  always @*
    case (n744_o)
      11'b10000000000: n746_o = 8'bX;
      11'b01000000000: n746_o = n738_o;
      11'b00100000000: n746_o = n733_o;
      11'b00010000000: n746_o = n725_o;
      11'b00001000000: n746_o = n719_o;
      11'b00000100000: n746_o = p;
      11'b00000010000: n746_o = n713_o;
      11'b00000001000: n746_o = n710_o;
      11'b00000000100: n746_o = n707_o;
      11'b00000000010: n746_o = n704_o;
      11'b00000000001: n746_o = DI;
      default: n746_o = 8'bX;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:610:46  */
  assign n747_o = s[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:610:26  */
  assign n749_o = {16'b0000000000000001, n747_o};
  /* rtl/lib/vhdl/T65/T65.vhd:610:87  */
  assign n751_o = set_addr_to_r == 2'b00;
  /* rtl/lib/vhdl/T65/T65.vhd:611:11  */
  assign n753_o = {dbr, 8'b00000000};
  /* rtl/lib/vhdl/T65/T65.vhd:611:24  */
  assign n754_o = {n753_o, ad};
  /* rtl/lib/vhdl/T65/T65.vhd:611:87  */
  assign n756_o = set_addr_to_r == 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:612:18  */
  assign n758_o = {8'b00000000, bah};
  /* rtl/lib/vhdl/T65/T65.vhd:612:29  */
  assign n759_o = bal[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:612:24  */
  assign n760_o = {n758_o, n759_o};
  /* rtl/lib/vhdl/T65/T65.vhd:612:87  */
  assign n762_o = set_addr_to_r == 2'b11;
  /* rtl/lib/vhdl/T65/T65.vhd:613:32  */
  assign n763_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:613:11  */
  assign n764_o = {pbr, n763_o};
  /* rtl/lib/vhdl/T65/T65.vhd:613:73  */
  assign n765_o = pcadder[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:613:47  */
  assign n766_o = {n764_o, n765_o};
  /* rtl/lib/vhdl/T65/T65.vhd:613:87  */
  assign n768_o = set_addr_to_r == 2'b10;
  assign n769_o = {n768_o, n762_o, n756_o, n751_o};
  /* rtl/lib/vhdl/T65/T65.vhd:608:3  */
  always @*
    case (n769_o)
      4'b1000: n771_o = n766_o;
      4'b0100: n771_o = n760_o;
      4'b0010: n771_o = n754_o;
      4'b0001: n771_o = n749_o;
      default: n771_o = 24'bX;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:616:14  */
  assign n773_o = p & 8'b11101111;
  /* rtl/lib/vhdl/T65/T65.vhd:616:44  */
  assign n774_o = irqcycle | nmicycle;
  /* rtl/lib/vhdl/T65/T65.vhd:616:25  */
  assign n775_o = n774_o ? n773_o : p;
  /* rtl/lib/vhdl/T65/T65.vhd:620:43  */
  assign n777_o = write_data_r == 4'b0000;
  /* rtl/lib/vhdl/T65/T65.vhd:621:10  */
  assign n778_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:621:43  */
  assign n780_o = write_data_r == 4'b0001;
  /* rtl/lib/vhdl/T65/T65.vhd:622:8  */
  assign n781_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:622:43  */
  assign n783_o = write_data_r == 4'b0010;
  /* rtl/lib/vhdl/T65/T65.vhd:623:8  */
  assign n784_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:623:43  */
  assign n786_o = write_data_r == 4'b0011;
  /* rtl/lib/vhdl/T65/T65.vhd:624:25  */
  assign n787_o = s[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:624:43  */
  assign n789_o = write_data_r == 4'b0100;
  /* rtl/lib/vhdl/T65/T65.vhd:625:43  */
  assign n791_o = write_data_r == 4'b0101;
  /* rtl/lib/vhdl/T65/T65.vhd:626:26  */
  assign n792_o = pc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:626:43  */
  assign n794_o = write_data_r == 4'b0110;
  /* rtl/lib/vhdl/T65/T65.vhd:627:26  */
  assign n795_o = pc[15:8];
  /* rtl/lib/vhdl/T65/T65.vhd:627:43  */
  assign n797_o = write_data_r == 4'b0111;
  /* rtl/lib/vhdl/T65/T65.vhd:628:10  */
  assign n798_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:628:28  */
  assign n799_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:628:23  */
  assign n800_o = n798_o & n799_o;
  /* rtl/lib/vhdl/T65/T65.vhd:628:43  */
  assign n802_o = write_data_r == 4'b1000;
  /* rtl/lib/vhdl/T65/T65.vhd:629:10  */
  assign n803_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:629:28  */
  assign n804_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:629:23  */
  assign n805_o = n803_o & n804_o;
  /* rtl/lib/vhdl/T65/T65.vhd:629:41  */
  assign n806_o = n805_o & busb_r;
  /* rtl/lib/vhdl/T65/T65.vhd:629:64  */
  assign n808_o = write_data_r == 4'b1001;
  /* rtl/lib/vhdl/T65/T65.vhd:630:8  */
  assign n809_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:630:21  */
  assign n810_o = n809_o & busb_r;
  /* rtl/lib/vhdl/T65/T65.vhd:630:44  */
  assign n812_o = write_data_r == 4'b1010;
  /* rtl/lib/vhdl/T65/T65.vhd:631:8  */
  assign n813_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:631:21  */
  assign n814_o = n813_o & busb_r;
  /* rtl/lib/vhdl/T65/T65.vhd:631:44  */
  assign n816_o = write_data_r == 4'b1011;
  /* rtl/lib/vhdl/T65/T65.vhd:632:43  */
  assign n819_o = write_data_r == 4'b1100;
  assign n820_o = {n819_o, n816_o, n812_o, n808_o, n802_o, n797_o, n794_o, n791_o, n789_o, n786_o, n783_o, n780_o, n777_o};
  /* rtl/lib/vhdl/T65/T65.vhd:618:3  */
  always @*
    case (n820_o)
      13'b1000000000000: n822_o = 8'bX;
      13'b0100000000000: n822_o = n814_o;
      13'b0010000000000: n822_o = n810_o;
      13'b0001000000000: n822_o = n806_o;
      13'b0000100000000: n822_o = n800_o;
      13'b0000010000000: n822_o = n795_o;
      13'b0000001000000: n822_o = n792_o;
      13'b0000000100000: n822_o = pwithb;
      13'b0000000010000: n822_o = n787_o;
      13'b0000000001000: n822_o = n784_o;
      13'b0000000000100: n822_o = n781_o;
      13'b0000000000010: n822_o = n778_o;
      13'b0000000000001: n822_o = dl;
      default: n822_o = 8'bX;
    endcase
  /* rtl/lib/vhdl/T65/T65.vhd:643:16  */
  assign n825_o = ~res_n_i;
  /* rtl/lib/vhdl/T65/T65.vhd:652:21  */
  assign n827_o = mcycle == lcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:652:30  */
  assign n828_o = n827_o | brk_w;
  /* rtl/lib/vhdl/T65/T65.vhd:657:35  */
  assign n830_o = ir != 8'b00000000;
  /* rtl/lib/vhdl/T65/T65.vhd:657:29  */
  assign n831_o = n830_o & nmiact;
  /* rtl/lib/vhdl/T65/T65.vhd:660:27  */
  assign n832_o = ~irq_n_o;
  /* rtl/lib/vhdl/T65/T65.vhd:660:38  */
  assign n833_o = p[2];
  /* rtl/lib/vhdl/T65/T65.vhd:660:47  */
  assign n834_o = ~n833_o;
  /* rtl/lib/vhdl/T65/T65.vhd:660:33  */
  assign n835_o = n834_o & n832_o;
  /* rtl/lib/vhdl/T65/T65.vhd:660:13  */
  assign n838_o = n835_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:657:13  */
  assign n840_o = n831_o ? 1'b0 : n838_o;
  /* rtl/lib/vhdl/T65/T65.vhd:657:13  */
  assign n844_o = n831_o ? 1'b1 : 1'b0;
  /* rtl/lib/vhdl/T65/T65.vhd:651:9  */
  assign n847_o = n861_o ? 1'b0 : nmiact;
  /* rtl/lib/vhdl/T65/T65.vhd:664:57  */
  assign n849_o = mcycle + 3'b001;
  /* rtl/lib/vhdl/T65/T65.vhd:652:11  */
  assign n851_o = n828_o ? 3'b000 : n849_o;
  /* rtl/lib/vhdl/T65/T65.vhd:652:11  */
  assign n856_o = n831_o & n828_o;
  /* rtl/lib/vhdl/T65/T65.vhd:651:9  */
  assign n858_o = n828_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:651:9  */
  assign n859_o = n828_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:651:9  */
  assign n860_o = n828_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:651:9  */
  assign n861_o = n856_o & really_rdy;
  /* rtl/lib/vhdl/T65/T65.vhd:668:37  */
  assign n862_o = ~NMI_n;
  /* rtl/lib/vhdl/T65/T65.vhd:668:50  */
  assign n863_o = ir[4:0];
  /* rtl/lib/vhdl/T65/T65.vhd:668:62  */
  assign n865_o = n863_o != 5'b10000;
  /* rtl/lib/vhdl/T65/T65.vhd:668:79  */
  assign n867_o = jump != 2'b01;
  /* rtl/lib/vhdl/T65/T65.vhd:668:72  */
  assign n868_o = n865_o | n867_o;
  /* rtl/lib/vhdl/T65/T65.vhd:668:43  */
  assign n869_o = n868_o & n862_o;
  /* rtl/lib/vhdl/T65/T65.vhd:668:26  */
  assign n870_o = n869_o & nmi_n_o;
  /* rtl/lib/vhdl/T65/T65.vhd:668:9  */
  assign n872_o = n870_o ? 1'b1 : n847_o;
  /* rtl/lib/vhdl/T65/T65.vhd:672:9  */
  assign n874_o = nmi_entered ? 1'b0 : n872_o;
  /* rtl/lib/vhdl/T65/T65.vhd:650:7  */
  assign n875_o = really_rdy & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:650:7  */
  assign n876_o = n858_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:650:7  */
  assign n877_o = n859_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:650:7  */
  assign n878_o = n860_o & Enable;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n896_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n897_o = n508_o & n896_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n898_o = abc[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n899_o = n897_o ? alu_q : n898_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n900_q <= n899_o;
  assign n902_o = {8'bZ, n900_q};
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n903_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n904_o = n510_o & n903_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n905_o = x[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n906_o = n904_o ? alu_q : n905_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n907_q <= n906_o;
  assign n909_o = {8'bZ, n907_q};
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n910_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n911_o = n512_o & n910_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n912_o = y[7:0];
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n913_o = n911_o ? alu_q : n912_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n914_q <= n913_o;
  assign n916_o = {8'bZ, n914_q};
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk or posedge n301_o)
    if (n301_o)
      n917_q <= 8'b00000000;
    else
      n917_q <= n536_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n918_o = n663_o ? n643_o : ad;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n919_q <= 8'b00000000;
    else
      n919_q <= n918_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n920_o = n664_o ? n642_o : dl;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n921_q <= 8'b00000000;
    else
      n921_q <= n920_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n922_o = n665_o ? n651_o : bah;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n923_q <= 8'b00000000;
    else
      n923_q <= n922_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n924_o = n666_o ? n655_o : bal;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n925_q <= 9'b000000000;
    else
      n925_q <= n924_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n926_o = n232_o ? 8'b11111111 : pbr;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n927_q <= 8'b00000000;
    else
      n927_q <= n926_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n928_o = n233_o ? 8'b11111111 : dbr;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n929_q <= 8'b00000000;
    else
      n929_q <= n928_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n930_o = n234_o ? n216_o : pc;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n931_q <= 16'b0000000000000000;
    else
      n931_q <= n930_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n932_o = n235_o ? n151_o : s;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n933_q <= 16'b0000000000000000;
    else
      n933_q <= n932_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n934_o = n236_o ? 1'b0 : ef_i;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n935_q <= 1'b1;
    else
      n935_q <= n934_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n936_o = n237_o ? 1'b0 : mf_i;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n937_q <= 1'b1;
    else
      n937_q <= n936_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n938_o = n238_o ? 1'b0 : xf_i;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n939_q <= 1'b1;
    else
      n939_q <= n938_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n940_o = n239_o ? n128_o : ir;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n941_q <= 8'b00000000;
    else
      n941_q <= n940_o;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  assign n942_o = n875_o ? n851_o : mcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  always @(posedge Clk or posedge n825_o)
    if (n825_o)
      n943_q <= 3'b001;
    else
      n943_q <= n942_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n944_o = n240_o ? Mode : mode_r;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n945_q <= 2'b00;
    else
      n945_q <= n944_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n946_o = n241_o ? BCD_en : bcd_en_r;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n947_q <= 1'b1;
    else
      n947_q <= n946_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n948_o = n242_o ? alu_op : alu_op_r;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n949_q <= 5'b01100;
    else
      n949_q <= n948_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n950_o = n243_o ? write_data : write_data_r;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n951_q <= 4'b0000;
    else
      n951_q <= n950_o;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n952_o = n244_o ? n138_o : set_addr_to_r;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n953_q <= 2'b10;
    else
      n953_q <= n952_o;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  assign n954_o = n876_o ? 1'b0 : rstcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  always @(posedge Clk or posedge n825_o)
    if (n825_o)
      n955_q <= 1'b1;
    else
      n955_q <= n954_o;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  assign n956_o = n877_o ? n840_o : irqcycle;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  always @(posedge Clk or posedge n825_o)
    if (n825_o)
      n957_q <= 1'b0;
    else
      n957_q <= n956_o;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  assign n958_o = n878_o ? n844_o : nmicycle;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  always @(posedge Clk or posedge n825_o)
    if (n825_o)
      n959_q <= 1'b0;
    else
      n959_q <= n958_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n960_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n961_o = n960_o ? SO_n : so_n_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n962_q <= n961_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n963_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n964_o = n514_o & n963_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n965_o = n964_o ? IRQ_n : irq_n_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n966_q <= n965_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n967_o = ~n301_o;
  /* rtl/lib/vhdl/T65/T65.vhd:421:3  */
  assign n968_o = n515_o & n967_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  assign n969_o = n968_o ? NMI_n : nmi_n_o;
  /* rtl/lib/vhdl/T65/T65.vhd:426:5  */
  always @(posedge Clk)
    n970_q <= n969_o;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  assign n971_o = Enable ? n874_o : nmiact;
  /* rtl/lib/vhdl/T65/T65.vhd:649:5  */
  always @(posedge Clk or posedge n825_o)
    if (n825_o)
      n972_q <= 1'b0;
    else
      n972_q <= n971_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n973_o = n667_o ? busa : busa_r;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n974_q <= 8'b00000000;
    else
      n974_q <= n973_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n975_o = n668_o ? DI : busb;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n976_q <= 8'b00000000;
    else
      n976_q <= n975_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n977_o = n669_o ? n568_o : busb_r;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk or posedge n560_o)
    if (n560_o)
      n978_q <= 8'b00000000;
    else
      n978_q <= n977_o;
  /* rtl/lib/vhdl/T65/T65.vhd:320:5  */
  always @(posedge Clk or posedge n102_o)
    if (n102_o)
      n979_q <= 1'b0;
    else
      n979_q <= res_n_d;
  /* rtl/lib/vhdl/T65/T65.vhd:320:5  */
  always @(posedge Clk or posedge n102_o)
    if (n102_o)
      n980_q <= 1'b0;
    else
      n980_q <= 1'b1;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  assign n981_o = n245_o ? n117_o : wrn_i;
  /* rtl/lib/vhdl/T65/T65.vhd:346:5  */
  always @(posedge Clk or posedge n114_o)
    if (n114_o)
      n982_q <= 1'b1;
    else
      n982_q <= n981_o;
  /* rtl/lib/vhdl/T65/T65.vhd:507:3  */
  assign n983_o = ~n560_o;
  /* rtl/lib/vhdl/T65/T65.vhd:507:3  */
  assign n984_o = Enable & n983_o;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  assign n985_o = n984_o ? n661_o : nmi_entered;
  /* rtl/lib/vhdl/T65/T65.vhd:517:5  */
  always @(posedge Clk)
    n986_q <= n985_o;
  /* rtl/lib/vhdl/T65/T65.vhd:509:5  */
  assign n987_o = {p, n72_o, n71_o, n70_o, n69_o, ir};
endmodule

