module register8(
input wire[7:0] d,
input wire clk,
output wire[7:0] qbar,
output reg[7:0] q
);
always @(posedge clk) begin
    q<=d;
    assign qbar=~q;
end
endmodule
