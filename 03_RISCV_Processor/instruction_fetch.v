
module instruction_fetch(

    // External control signals
    input wire clk,
    input wire reset,
    input wire enable,
    input wire branch_taken,
    input wire [31:0] branch_target,

    // Outputs of the fetch unit
    output wire [31:0] pc,
    output wire [31:0] instruction
);

    // Instantiate Program Counter
    program_counter_branch_target pc_unit (

        .clk(clk),
        .reset(reset),
        .enable(enable),
        .branch_taken(branch_taken),
        .branch_target(branch_target),

        // PC drives the shared pc wire
        .pc(pc)
    );

    // Instantiate Instruction Memory
    instruction_memory imem_unit (

        // Read address from shared pc wire
        .pc(pc),

        // Output selected instruction
        .instruction(instruction)
    );

endmodule
