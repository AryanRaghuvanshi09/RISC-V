`include "aludecoder.v"
`include "maindecoder.v"
module control_unit(input[6:0] op,funct7,input [2:0] funct3,output RegWrite,AluSrc,Memwrite,ResultSrc,Branch,
output [1:0]ImmSrc,output [2:0]AluControl);
wire [1:0]AluOp;
main_decoder md(.op(op),.RegWrite(RegWrite),.ImmSrc(ImmSrc),.Memwrite(Memwrite),.ResultSrc(ResultSrc),
.AluSrc(AluSrc),.AluOp(AluOp));
alu_decoder ad(.AluOp(AluOp),.funct3(funct3),.funct7(funct7),.op(op),.AluControl(AluControl));
endmodule;