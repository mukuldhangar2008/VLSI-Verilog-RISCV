module program_counter(
    input wire clk,
    input wire reset,
    input wire enable,
    output reg[31:0] pc
);
always @(posedge clk or posedge reset)begin
    if(reset)
    pc<=32'b0;
    else begin
    if(enable)
    pc<=pc+32'b100;end
end
endmodule