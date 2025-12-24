module aeqb_1bit (
    input wire a,
    input wire b,
    output wire aeqb
);

// Truth table
// a b | aeqb
// ----+-----
// 0 0 | 1 (p0)
// 0 1 | 0
// 1 0 | 0
// 1 1 | 1 (p1)

// Products
wire p0, p1, p2, p3;
assign p0 = ~a & ~b;
assign p1 =  a &  b;

// Sum of products
assign aeqb = p0 | p1;

endmodule
