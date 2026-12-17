module alu_32bit(
    input wire[31:0] a,b,
    input wire[3:0] sel,
    output reg[31:0] y,// reg
    output reg  carry // 1 bit carry
);
always @(*)begin
    carry=1'b0;// imp //carry is not req in alu as it retains the lower bits
    case(sel)
    4'b0000: {carry,y}={1'b0,a}+{1'b0,b}; // concatenation
    4'b0001: y=a-b;
    4'b0010: y=a&b; 
    4'b0011: y=a|b;
    4'b0100: y=a^b;
    4'b0101: y=a<<b[4:0];
    4'b0110: y=a>>b[4:0];
    4'b0111: y=$signed(a)>>>b[4:0];
    4'b1000: y=$signed(a)<$signed(b)?32'b1:32'b0;
    4'b1001: y=a<b?32'b1:32'b0;
    default: y=32'b0;
    endcase
end
endmodule
