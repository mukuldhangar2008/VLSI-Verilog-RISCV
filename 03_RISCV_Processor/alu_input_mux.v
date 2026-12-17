module alu_input_mux(
    input wire [31:0] read_data1,
    input wire [31:0] read_data2,
    input wire [31:0] pc,
    input wire [31:0] imm,
    input wire alusrc,
    input wire alusrcA,
    output wire [31:0] alu_a,
    output wire [31:0] alu_b
);
assign alu_a=alusrcA?pc:read_data1;
assign alu_b=alusrc?imm:read_data2;
endmodule