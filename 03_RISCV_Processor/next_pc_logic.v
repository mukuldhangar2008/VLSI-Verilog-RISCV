module next_pc_logic(
    input wire [31:0] pc,
    input wire [31:0] imm,
    input wire [31:0] read_data1,
    input wire branch,
    input wire branch_condition,
    input wire jump,
    input wire jump_reg,
    output wire [31:0] target,
    output wire pc_select



);
assign target =jump_reg?(read_data1 + imm & 32'hFFFFFFFE ):(pc + imm);
assign pc_select=jump||(branch&&branch_condition);//in nect we will connect pc_next
endmodule