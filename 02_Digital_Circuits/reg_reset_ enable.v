module register_enable(
    input wire[7:0]d,
    output reg[7:0]q,
    output  reg[7:0]qbar,
    input wire clk,
    input wire reset,
    input wire enable
);
always @(posedge clk or posedge reset)begin
    if(reset)
    q<=8'b0;
    else if (enable)
    q<=d;
    assign qbar = ~q;
end
endmodule