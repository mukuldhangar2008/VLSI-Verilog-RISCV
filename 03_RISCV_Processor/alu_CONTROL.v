module alu_control(
    input wire [1:0] alu_op,
    input wire [2:0] funct3,
    input wire [6:0] funct7,
    output reg [3:0] sel
);

always @(*) begin
    sel = 4'b0000;

    case(alu_op)

        // Direct addition
        2'b00: sel = 4'b0000;

        // Branch subtraction
        2'b01: sel = 4'b0001;

        // R-type decoding
        2'b10: begin
            case(funct3)
                3'b000: sel = (funct7[5]) ? 4'b0001 : 4'b0000; // ADD/SUB
                3'b001: sel = 4'b0101; // SLL
                3'b010: sel = 4'b1000; // SLT
                3'b011: sel = 4'b1001; // SLTU
                3'b100: sel = 4'b0100; // XOR
                3'b101: sel = (funct7[5]) ? 4'b0111 : 4'b0110; // SRL/SRA
                3'b110: sel = 4'b0011; // OR
                3'b111: sel = 4'b0010; // AND
            endcase
        end

        // I-type decoding
        2'b11: begin
        case(funct3)
        3'b000: sel = 4'b0000; // ADDI
        3'b001: sel = 4'b0101; // SLLI
        3'b010: sel = 4'b1000; // SLTI
        3'b011: sel = 4'b1001; // SLTIU
        3'b100: sel = 4'b0100; // XORI
        3'b101: sel = funct7[5] ? 4'b0111 : 4'b0110;
        3'b110: sel = 4'b0011; // ORI
        3'b111: sel = 4'b0010; // ANDI
        endcase
        end

    endcase
end

endmodule