module alu(input [31:0] A,input [31:0] B,input [2:0]AluControl,
output [31:0] result,output zero,negative,carry,overflow);
wire [31:0] a_or_b,a_and_b,sum,not_b,mux;
wire cout;
 assign a_or_b=A | B;
 assign a_and_b=A & B;
 assign not_b=~B;
 assign mux=(AluControl[0]==1'b0)?B:~B;
 assign {cout,sum}=A+mux+AluControl[0];
 assign result=(AluControl[1:0]==2'b00)?sum:(AluControl[1:0]==2'b01)?sum:(AluControl[1:0]==2'b10)?a_and_b:a_or_b;
 assign zero=&(~result);
 assign negative=result[31];
 assign carry=~AluControl[1] & cout;
 assign overflow=~(A[31]^B[31]^AluControl[0]) & cout & ~(sum[31] ^ A[31]);
endmodule;