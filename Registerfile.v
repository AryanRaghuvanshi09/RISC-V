module Reg_file(input [4:0] A1,A2,A3,input [31:0] WD3,input WE3,clk,rst,output [31:0] RD1,RD2);
 reg [31:0] Registers[31:0];
 assign RD1=(!rst)?32'h00000000:Registers[A1];
 assign RD2=(!rst)?32'h00000000:Registers[A2];
 always @(posedge clk ) begin
    if(WE3) Registers[A3]<=WD3;
 end
endmodule; 