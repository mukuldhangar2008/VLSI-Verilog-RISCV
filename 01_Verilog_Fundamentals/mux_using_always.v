module mux4_1(
input wire[7:0] a,b,c,d,
input wire[1:0] sel,
output reg[7:0] y
);
always @(*) begin
    if(sel==2'b00)
    y=a;
    else if (sel==2'b01)
    y=b;
    else if (sel==2'b10)
    y=c;
    else
    y=d;
end
endmodule