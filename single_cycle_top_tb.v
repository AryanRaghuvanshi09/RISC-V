`include "single_cycle_top.v"
module single_cycle_top_tb();
 reg clk,rst;
 single_cycle_top sct(.clk(clk),.rst(rst));
 initial begin
    $dumpfile("Single Cycle.vcd");
    $dumpvars(0);
 end
 always @(*) begin
    clk=~clk;
    #50;
 end
 initial begin
    rst=1'b0;
    #150;
    $finish;
 end
endmodule