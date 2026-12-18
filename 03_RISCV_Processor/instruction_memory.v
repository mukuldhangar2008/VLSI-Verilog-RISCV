// module instruction_memory(
//     input wire [31:0] pc,
//     output wire [31:0] instruction
// );
// reg [31:0]memory[0:255]; // 256 words of 32 bits each
// initial begin
//     // Load instructions into memory
//     memory[0] = 32'h00500093;
//     memory[1] = 32'h00A00113;
//     memory[2] = 32'h002081B3;
// end
// assign instruction = memory[pc[9:2]]; // Use bits 9 to 2 of PC to index memory 
// endmodule
module instruction_memory(
    input wire [31:0] pc,
    output wire [31:0] instruction
);

reg [31:0] memory [0:255];

initial begin
    memory[0]  = 32'h01000113;
    memory[1]  = 32'h00000093;
    memory[2]  = 32'h0000A183;
    memory[3]  = 32'h0040A203;
    memory[4]  = 32'h00325663;
    memory[5]  = 32'h0040A023;
    memory[6]  = 32'h0030A223;
    memory[7]  = 32'h00408093;
    memory[8]  = 32'hFE20C4E3;
    memory[9]  = 32'hFFC10113;
    memory[10] = 32'hFC204EE3;
    memory[11] = 32'h0000006F;
end

assign instruction = memory[pc[9:2]];

endmodule