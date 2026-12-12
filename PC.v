module P_C(input [31:0]  PC_NEXT,output reg [31:0]  PC,input rst,input clk);
always @(posedge clk) begin
    if (rst==1'b0) begin
        PC<=32'h00000000;
    end
    else PC<=PC_NEXT;
end
endmodule;