`timescale 1ns/1ps
// Equivalence: sys2_audio_mix_tang must equal the core's sys2_audio_mix, delayed by one sample.
module tb_mix;
logic clk = 0; always #15 clk = ~clk;
logic rst = 1;
logic signed [17:0] yl, yr; logic signed [5:0] p1, p2; logic signed [13:0] t; logic [8:0] gy, gp, gt;
wire signed [15:0] ol, orr, nl, nr;
wire cpu_en, adc_en, scpu, sym, symp1, pk_en;
sys2_tang_clocks u_clk(.clk(clk), .reset(1'b0), .cpu_clk_en(cpu_en), .adc_clk_en(adc_en), .snd_cpu_en(scpu),
    .snd_ym_en(sym), .snd_ym_cen_p1(symp1), .snd_pokey_en(pk_en));
sys2_audio_mix      u_old(.clk(clk), .ce(pk_en), .rst(rst), .ym_l18(yl), .ym_r18(yr), .pokey1_snd(p1), .pokey2_snd(p2),
    .tms_snd(t), .gain_ym(gy), .gain_pk(gp), .gain_tms(gt), .audio_l(ol), .audio_r(orr));
sys2_audio_mix_tang u_new(.clk(clk), .ce(pk_en), .rst(rst), .ym_l18(yl), .ym_r18(yr), .pokey1_snd(p1), .pokey2_snd(p2),
    .tms_snd(t), .gain_ym(gy), .gain_pk(gp), .gain_tms(gt), .audio_l(nl), .audio_r(nr));
logic signed [15:0] pl = 0, pr = 0;
integer n = 0, bad = 0, nz = 0, mingap = 99, gap = 0;
always @(posedge clk) begin
    gap <= pk_en ? 0 : gap + 1;
    if( pk_en && !rst ) begin
        if( gap + 1 < mingap ) mingap = gap + 1;
        if( n > 2 && (nl !== pl || nr !== pr) ) begin bad++; if( bad < 10 ) $display("sample %0d: new %0d %0d, old (previous sample) %0d %0d", n, nl, nr, pl, pr); end
        if( ol != 0 ) nz++;
        pl <= ol; pr <= orr; n++;
    end
end
initial begin
    yl = 0; yr = 0; p1 = -32; p2 = -32; t = 0; gy = 256; gp = 256; gt = 128;
    repeat(40) @(posedge clk); rst = 0;
    repeat(3000000) begin
        @(posedge clk);
        if( $urandom%23 == 0 ) begin yl = $urandom; yr = $urandom; end         // full-scale noise
        if( $urandom%31 == 0 ) begin p1 = $urandom; p2 = $urandom; end
        if( $urandom%97 == 0 ) t = $urandom;
        if( $urandom%200000 == 0 ) begin gy = $urandom%257; gp = $urandom%257; gt = $urandom%257; end
    end
    $display("%0d samples compared, %0d mismatches, %0d nonzero outputs, min clocks between samples %0d", n, bad, nz, mingap);
    if( bad == 0 && nz > 1000 ) $display("PASS"); else $display("FAIL");
    $finish;
end
endmodule
