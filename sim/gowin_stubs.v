`timescale 1ns/1ps
// Behavioural stand-ins for Gowin primitives (simulation only), after NanoDeco's sim/gowin.
module OSER10(output Q, input D0,D1,D2,D3,D4,D5,D6,D7,D8,D9, input PCLK, FCLK, RESET);
  assign Q = D0;
endmodule
module TLVDS_OBUF(input I, output O, output OB);
  assign O = I; assign OB = ~I;
endmodule
module ELVDS_OBUF(input I, output O, output OB);
  assign O = I; assign OB = ~I;
endmodule
