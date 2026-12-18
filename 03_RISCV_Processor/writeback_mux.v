module writeback_mux(
    input wire [31:0] alu_result,
    input wire [31:0] mem_data,
    input wire [31:0] pc_plus4,
    input wire [31:0] imm,
    output reg [31:0] write_data,
    input wire [1:0] result_select
);
always@(*)begin
    case(result_select)
        2'b00: write_data = alu_result;
        2'b01: write_data = mem_data;
        2'b10: write_data = pc_plus4;
        2'b11: write_data = imm;
        default: write_data = 32'b0;
    endcase
end
endmodule