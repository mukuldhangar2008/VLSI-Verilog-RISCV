module main_control(
    input wire [6:0] opcode,

    output reg reg_write,
    output reg alusrc,
    output reg alusrcA,
    output reg mem_read,
    output reg mem_write,
    output reg branch,
    output reg jump,
    output reg jump_reg,
    output reg [1:0] result_select,
    output reg [1:0] alu_op
);

always @(*) begin

   
    reg_write     = 1'b0;
    alusrc        = 1'b0;
    alusrcA       = 1'b0;
    mem_read      = 1'b0;
    mem_write     = 1'b0;
    branch        = 1'b0;
    jump          = 1'b0;
    jump_reg      = 1'b0;
    result_select = 2'b00;
    alu_op        = 2'b00;

    case(opcode)

        // R-type 
        7'b0110011: begin
            reg_write = 1'b1;
            alu_op = 2'b10;
        end

        // I-type 
        7'b0010011: begin
            reg_write = 1'b1;
            alusrc = 1'b1;
            alu_op = 2'b11;
        end

        // Load
        7'b0000011: begin
            reg_write = 1'b1;
            alusrc = 1'b1;
            mem_read = 1'b1;
            result_select = 2'b01;
        end

        // Store
        7'b0100011: begin
            alusrc = 1'b1;
            mem_write = 1'b1;
        end

        // Conditional branch
        7'b1100011: begin
            alu_op = 2'b01;
            branch = 1'b1;
        end

        // JAL
        7'b1101111: begin
            reg_write = 1'b1;
            result_select = 2'b10;
            jump = 1'b1;
        end

        // JALR
        7'b1100111: begin
            reg_write = 1'b1;
            result_select = 2'b10;
            jump_reg = 1'b1;
            jump = 1'b1;
        end

        // LUI
        7'b0110111: begin
            reg_write = 1'b1;
            result_select = 2'b11;
        end

        // AUIPC
        7'b0010111: begin
            reg_write = 1'b1;
            alusrcA = 1'b1;
            alusrc = 1'b1;
            alu_op = 2'b00;
        end

        default: begin
            //this code is hard for cutu patutu mukku :( TT
        end

    endcase

end

endmodule