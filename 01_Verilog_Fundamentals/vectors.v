
module LOGIC_UNIT(
 input wire[7:0] a,
 input wire[7:0] b,
 output wire [7:0]y_and,
 output wire[7:0] y_or,
 output wire [7:0]y_xor,
 output wire[7:0] y_nand,
 output wire [7:0]y_not,
 output wire [3:0]upper,
 output wire [3:0]lower

    );
    assign  y_and=a&b;
    assign  y_or=a|b;
    assign  y_xor=a^b;
    assign  y_nand=~(a&b);
    assign  y_not=~(a);
    assign  upper=a[7:4];
    assign  lower=a[3:0];

endmodule
