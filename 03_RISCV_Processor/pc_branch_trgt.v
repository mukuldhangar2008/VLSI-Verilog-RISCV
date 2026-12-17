module program_counter_branch_target(
    input wire clk,
    input wire reset,
    input wire enable,
    input wire branch_taken,
    input wire [31:0] branch_target,
    output reg [31:0] pc
);

always @(posedge clk or posedge reset) begin
    if (reset)
        pc <= 32'd0;
    else begin if (enable) 
        if (branch_taken)
            pc <= branch_target;
        else
            pc <= pc + 32'd4; // Increment PC by 4 for the next instruction
    end
end

endmodule