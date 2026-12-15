
module COMPARATOR(
 input wire[7:0] a,
 input wire[7:0] b,
 output wire equal,
 output wire signed_greater,
 output wire signed_smaller,
 output wire greater,
 output wire smaller

    );

    assign  equal=(a==b);
    assign  greater=(a>b);
    assign  smaller=(a<b);
    assign  signed_greater=($signed(a)>$signed(b));
    assign  signed_smaller=($signed(a)<$signed(b));

endmodule
