// Simulation (mine) side of the golden comparison: same stimulus, same output change log format
module tb_mine;
  logic clk = 0; always #15 clk = ~clk;
  integer cyc = 0; always @(posedge clk) cyc <= cyc + 1;
  wire ena; sys2_frac_cen #(.NUM(25), .DEN(1296)) u_cen(.clk(clk), .reset(1'b0), .cen(ena));
  logic wsn = 1, rsn = 1; logic [7:0] dbus = 0;
  wire [7:0] dout; wire rdyn, intn; wire signed [13:0] spkr;
  TMS5220 dut(.I_OSC(clk), .I_ENA(ena), .I_WSn(wsn), .I_RSn(rsn), .I_DATA(1'b1), .I_TEST(1'b1), .I_DBUS(dbus),
    .O_DBUS(dout), .O_RDYn(rdyn), .O_INTn(intn), .O_M0(), .O_M1(), .O_ADD8(), .O_ADD4(), .O_ADD2(), .O_ADD1(),
    .O_ROMCLK(), .O_T11(), .O_IO(), .O_PRMOUT(), .O_SPKR(spkr));
  integer fi, fo, c, w, r, d, n;
  logic [23:0] last = 24'hxxxxxx;
  always @(negedge clk) begin
    if ({dout, rdyn, intn, spkr} !== last) begin
      $fwrite(fo, "%0d %06X\n", cyc, {dout, rdyn, intn, spkr});
      last = {dout, rdyn, intn, spkr};
    end
  end
  initial begin
    fi = $fopen("stim.txt", "r"); fo = $fopen("mine.txt", "w");
    while (!$feof(fi)) begin
      n = $fscanf(fi, "%d %d %d %h\n", c, w, r, d);
      if (n != 4) break;
      while (cyc < c) @(negedge clk);
      wsn = w[0]; rsn = r[0]; dbus = d[7:0];
    end
    @(negedge clk); $fclose(fo); $finish;
  end
endmodule
