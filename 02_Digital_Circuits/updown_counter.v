module updown_counter(
    input wire clk,
    input wire reset,
    input wire enable,
    input wire up_down,
    output reg[7:0] count   
);
always @(posedge clk or posedge reset)begin
    if(reset)
    count<=8'b0;
    else begin
        if(enable) begin
        if(up_down)
        count <= count + 8'b00000001;
        else 
        count <= count - 8'b00000001;
        end
    end
end
endmodule