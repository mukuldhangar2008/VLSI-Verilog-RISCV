module branch_comparator(
    input wire [31:0] a,b,
    input wire [2:0] funct3,
    output reg condition_met
);

always @(*) begin
    case(funct3)

        // BEQ
        3'b000: condition_met = (a == b);

        // BNE
        3'b001: condition_met = (a != b);

        // BLT
        3'b100: condition_met = ($signed(a) < $signed(b));

        // BGE
        3'b101: condition_met = ($signed(a) >= $signed(b));

        // BLTU
        3'b110: condition_met = (a < b);

        // BGEU
        3'b111: condition_met = (a >= b);

        default: condition_met = 1'b0;

    endcase
end

endmodule