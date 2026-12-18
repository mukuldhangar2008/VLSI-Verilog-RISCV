`timescale 1ns / 1ps

module riscv_cpu_tb;

reg clk, reset;
wire [31:0] pc, instruction;

riscv_cpu uut(
    .clk(clk),
    .reset(reset),
    .pc(pc),
    .instruction(instruction)
);

initial clk = 0;
always #5 clk = ~clk;

initial begin
    reset = 1;

    #1;
    uut.dmem_unit.memory[0] = 32'd5;
    uut.dmem_unit.memory[1] = 32'd12;
    uut.dmem_unit.memory[2] = 32'd3;
    uut.dmem_unit.memory[3] = 32'd8;
    uut.dmem_unit.memory[4] = 32'd2;

    #11;
    reset = 0;

    repeat(120) @(posedge clk);
    #1;

    if (uut.dmem_unit.memory[0] === 32'd2 &&
        uut.dmem_unit.memory[1] === 32'd3 &&
        uut.dmem_unit.memory[2] === 32'd5 &&
        uut.dmem_unit.memory[3] === 32'd8 &&
        uut.dmem_unit.memory[4] === 32'd12 &&
        pc === 32'd44)
        $display("BUBBLE SORT TEST PASSED");
    else
        $display("BUBBLE SORT TEST FAILED");

    $finish;
end

endmodule