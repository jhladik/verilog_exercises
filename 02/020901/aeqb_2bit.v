module aeqb_2bit (
    input [1:0] a,
    input [1:0] b,
    output aeqb
);

wire e0, e1;

aeqb_1bit aeqb_0 ( .a(a[0]), .b(b[0]), .aeqb(e0));
aeqb_1bit aeqb_1 ( .a(a[1]), .b(b[1]), .aeqb(e1));

assign aeqb = e0 & e1;

endmodule
