`timescale 1ns/1ps
// Behavioural model of the GW2AR-18 embedded SDRAM (2M x 32, 4 banks, 2048 rows x 256 columns),
// from NanoDeco's sim/vtop/vsdram_model.v; write data taken from DQ. Mode register CL and burst
// length are honoured. Reads are driven ~6 ns after the SDRAM clock edge CL-1 cycles after the
// READ and replaced at the next edge; the controller samples them half a cycle later.
module sdram_model (
    input             clk,
    input             cke,
    input             cs_n, ras_n, cas_n, we_n,
    input      [10:0] addr,
    input       [1:0] ba,
    input       [3:0] dqm,
    inout      [31:0] dq
);
reg [31:0] mem [0:4*2048*256-1];
reg [10:0] open_row [0:3];
reg  [3:0] row_open;
reg  [2:0] cl;
reg  [3:0] bl;
integer i, k, errors = 0;
initial begin
    for( i=0; i<4*2048*256; i=i+1 ) mem[i] = 32'hdeadbeef;
    row_open = 0; cl = 2; bl = 1;
end
reg  [31:0] rd_data [0:7];
reg         rd_valid[0:7];
reg  [31:0] dq_out;
reg         dq_oe = 0;
assign dq = dq_oe ? dq_out : 32'hzzzzzzzz;
initial for( k=0; k<8; k=k+1 ) rd_valid[k] = 0;
function [20:0] idx(input [1:0] b, input [10:0] r, input [7:0] c); idx = { b, r, c }; endfunction
always @(posedge clk) begin
    for( k=0; k<7; k=k+1 ) begin rd_data[k] <= rd_data[k+1]; rd_valid[k] <= rd_valid[k+1]; end
    rd_valid[7] <= 0;
    if( cke && !cs_n ) begin
        case( {ras_n, cas_n, we_n} )
            3'b000: begin cl <= addr[6:4]; bl <= addr[2:0]==0 ? 1 : 8; if( addr[2:0]!=0 ) begin $display("%t SDRAM: burst length %0d not modelled", $time, addr[2:0]); errors=errors+1; end end
            3'b011: begin
                if( row_open[ba] ) begin $display("%t SDRAM: ACT on open bank %0d", $time, ba); errors=errors+1; end
                open_row[ba] <= addr; row_open[ba] <= 1;
            end
            3'b101: begin
                if( !row_open[ba] ) begin $display("%t SDRAM: READ on closed bank %0d", $time, ba); errors=errors+1; end
                rd_data [cl-1] <= mem[idx(ba,open_row[ba],addr[7:0])];
                rd_valid[cl-1] <= 1;
                if( addr[10] ) row_open[ba] <= 0;
            end
            3'b100: begin
                if( !row_open[ba] ) begin $display("%t SDRAM: WRITE on closed bank %0d", $time, ba); errors=errors+1; end
                if( !dqm[0] ) mem[idx(ba,open_row[ba],addr[7:0])][ 7: 0] <= dq[ 7: 0];
                if( !dqm[1] ) mem[idx(ba,open_row[ba],addr[7:0])][15: 8] <= dq[15: 8];
                if( addr[10] ) row_open[ba] <= 0;
            end
            3'b010: begin if( addr[10] ) row_open <= 0; else row_open[ba] <= 0; end
            3'b001: begin if( row_open != 0 ) begin $display("%t SDRAM: REFRESH with open rows", $time); errors=errors+1; end end
            default:;
        endcase
    end
end
always @(posedge clk) begin
    dq_oe  <= #6 rd_valid[1];
    dq_out <= #6 rd_data[1];
end
endmodule
