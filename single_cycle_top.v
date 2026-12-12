`include "PC.v"
`include "instruction_mem.v"
`include "Registerfile.v"
`include "alu.v"
`include "control_unit.v"
`include "datamemory.v"
`include "PC_adder.v"
`include "signxtend.v"

module single_cycle_top(input clk,rst);
  wire [31:0] PC_top,RD_Instr,RD1_Top,Imm_Ext_Top,AluResult,ReadData,PCPlus4;
  wire RegWrite;
  wire [2:0] AluControl_top;
  P_C pc(.clk(clk),.rst(rst),.PC(PC_top),.PC_NEXT(PCPlus4));
  instruction_mem im(.A(PC_top),.rst(rst),.RD(RD_Instr));
  Reg_file rg(.clk(clk),.rst(rst),.WE3(),.WD3(ReadData),.A1(RD_Instr[19:15]),.A2(),.A3(),.RD1(RD1_Top),.RD2());
  sign_extend sx(.In(RD_Instr),.Imm_Ext(Imm_Ext_Top));
  alu alu(.A(RD1_Top),.B(Imm_Ext_Top),.result(AluResult),.AluControl(AluControl_top),.overflow(),.carry(),.zero(),
  .negative());
  control_unit cu(.op(RD_Instr[6:0]),.funct7(),.funct3(),.RegWrite(RegWrite),.AluSrc(),.Memwrite(),.ResultSrc(),.Branch(),
.ImmSrc(),.AluControl(AluControl_top));
data_mem dm(.clk(clk),.rst(rst),.WE(),.WD(),.A(AluResult),.RD(ReadData));
PC_add pca(.a(PC_top),.b(32'd4),.c(PCPlus4));
endmodule;