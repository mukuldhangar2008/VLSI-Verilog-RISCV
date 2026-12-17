module register_bank(
    input wire clk,write_enable,
    input wire [4:0] rs1,rs2,rd,
    input wire [31:0] write_data,
    output wire [31:0] read_data1,read_data2
);
reg [31:0] registers[0:31];
assign read_data1 = (rs1==5'b00000)?32'b0:registers[rs1];
assign read_data2 = (rs2==5'b00000)?32'b0:registers[rs2];
always @(posedge clk)  begin
    if(write_enable && rd != 5'b00000) begin
        registers[rd] <= write_data;
    end 
    end
endmodule