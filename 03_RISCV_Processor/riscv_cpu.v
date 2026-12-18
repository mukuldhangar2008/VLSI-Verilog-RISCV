module riscv_cpu(
    input wire clk,
    input wire reset,
    output wire [31:0] pc,
    output wire [31:0] instruction
);

// ==============================
// INTERNAL WIRES
// ==============================

wire [6:0] opcode, funct7;
wire [2:0] funct3;
wire [4:0] rs1, rs2, rd;

wire [31:0] read_data1, read_data2;
wire [31:0] imm;
wire [31:0] alu_a, alu_b;
wire [31:0] alu_result;
wire [31:0] mem_data;
wire [31:0] write_data;
wire [31:0] pc_plus4;
wire [31:0] target;

wire reg_write;
wire alusrc, alusrcA;
wire mem_read, mem_write;
wire branch, jump, jump_reg;
wire condition_met;
wire pc_select;
wire carry;

wire [1:0] result_select, alu_op;
wire [3:0] sel;


// ==============================
// 1. INSTRUCTION FETCH
// ==============================

instruction_fetch fetch_unit(
    .clk(clk),
    .reset(reset),
    .enable(1'b1),
    .branch_taken(pc_select),
    .branch_target(target),
    .pc(pc),
    .instruction(instruction)
);


// ==============================
// 2. INSTRUCTION FIELD EXTRACTION
// ==============================

assign opcode = instruction[6:0];
assign rd     = instruction[11:7];
assign funct3 = instruction[14:12];
assign rs1    = instruction[19:15];
assign rs2    = instruction[24:20];
assign funct7 = instruction[31:25];

assign pc_plus4 = pc + 32'd4;


// ==============================
// 3. MAIN CONTROL UNIT
// ==============================

main_control control_unit(
    .opcode(opcode),
    .reg_write(reg_write),
    .alusrc(alusrc),
    .alusrcA(alusrcA),
    .mem_read(mem_read),
    .mem_write(mem_write),
    .branch(branch),
    .jump(jump),
    .jump_reg(jump_reg),
    .result_select(result_select),
    .alu_op(alu_op)
);


// ==============================
// 4. REGISTER BANK
// ==============================

register_bank reg_unit(
    .clk(clk),
    .write_enable(reg_write && !reset),
    .rs1(rs1),
    .rs2(rs2),
    .rd(rd),
    .write_data(write_data),
    .read_data1(read_data1),
    .read_data2(read_data2)
);


// ==============================
// 5. IMMEDIATE GENERATOR
// ==============================

immediate_generator imm_unit(
    .instruction(instruction),
    .imm(imm)
);


// ==============================
// 6. ALU CONTROL
// ==============================

alu_control alu_ctrl_unit(
    .alu_op(alu_op),
    .funct3(funct3),
    .funct7(funct7),
    .sel(sel)
);


// ==============================
// 7. ALU INPUT MULTIPLEXER
// ==============================

alu_input_mux input_mux_unit(
    .read_data1(read_data1),
    .read_data2(read_data2),
    .pc(pc),
    .imm(imm),
    .alusrc(alusrc),
    .alusrcA(alusrcA),
    .alu_a(alu_a),
    .alu_b(alu_b)
);


// ==============================
// 8. ALU
// ==============================

alu_32bit alu_unit(
    .a(alu_a),
    .b(alu_b),
    .sel(sel),
    .y(alu_result),
    .carry(carry)
);


// ==============================
// 9. DATA MEMORY
// ==============================

data_memory dmem_unit(
    .clk(clk),
    .mem_read(mem_read),
    .mem_write(mem_write && !reset), //imp
    .address(alu_result),
    .write_data(read_data2),
    .read_data(mem_data)
);


// ==============================
// 10. WRITEBACK MULTIPLEXER
// ==============================

writeback_mux wb_unit(
    .alu_result(alu_result),
    .mem_data(mem_data),
    .pc_plus4(pc_plus4),
    .imm(imm),
    .result_select(result_select),
    .write_data(write_data)
);


// ==============================
// 11. BRANCH COMPARATOR
// ==============================

branch_comparator branch_unit(
    .a(read_data1),
    .b(read_data2),
    .funct3(funct3),
    .condition_met(condition_met)
);


// ==============================
// 12. NEXT PC LOGIC
// ==============================

next_pc_logic next_pc_unit(
    .pc(pc),
    .imm(imm),
    .read_data1(read_data1),
    .branch(branch),
    .branch_condition(condition_met), // imp
    .jump(jump),
    .jump_reg(jump_reg),
    .target(target),
    .pc_select(pc_select)
);

endmodule
