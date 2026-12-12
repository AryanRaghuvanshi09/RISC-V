module alu_decoder(input [1:0]AluOp,input [2:0] funct3,input [6:0]funct7,input[6:0]op,output [2:0]AluControl);
wire [1:0]concatenation;
assign concatenation={op[5],funct7[5]};
assign AluControl=(AluOp==2'b00)?3'b000:(AluOp==2'b01)?3'b001:
                   (AluOp==2'b10 && funct3==3'b000 && (concatenation==2'b00 || concatenation==2'b01 || concatenation==2'b10))?3'b000:
                   (AluOp==2'b10 && funct3==3'b000 && concatenation==2'b11)?3'b001:
                   (AluOp==2'b10 && funct3==3'b010)?3'b101:
                   (AluOp==2'b10 && funct3==3'b110)?3'b011:3'b010;
                   
endmodule;