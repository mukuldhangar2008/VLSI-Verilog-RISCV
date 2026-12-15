module alu(
input wire[7:0] a,b,
input wire[1:0] sel,
output reg[7:0] y,// reg
output reg  carry // 1 bit carry
);
always @(*) begin
    carry=1'b0;// imp 
    case(sel)
    2'b00: {carry,y}={1'b0,a}+{1'b0,b}; // concatenation
    2'b01: y=a-b;
    2'b10: y=a&b;
    2'b11: y=a|b;
    default: y=8'b0;
    endcase
end
endmodule