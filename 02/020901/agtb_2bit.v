module agtb_2bit (
    input wire [1:0] a,
    input wire [1:0] b,
    output wire agtb
);

// truth table
// aabb | agtb
// -----+-----
// 0000 | 0
// 0001 | 0
// 0010 | 0
// 0011 | 0
// 0100 | 1 (p0)
// 0101 | 0
// 0110 | 0
// 0111 | 0
// 1000 | 1 (p1)
// 1001 | 1 (p2)
// 1010 | 0
// 1011 | 0
// 1100 | 1 (p3)
// 1101 | 1 (p4)
// 1110 | 1 (p5)
// 1111 | 0

// products
wire p0, p1, p2, p3, p4, p5;
assign p0 = ~a[1] &  a[0] & ~b[1] & ~b[0];
assign p1 =  a[1] & ~a[0] & ~b[1] & ~b[0];
assign p2 =  a[1] & ~a[0] & ~b[1] &  b[0];
assign p3 =  a[1] &  a[0] & ~b[1] & ~b[0];
assign p4 =  a[1] &  a[0] & ~b[1] &  b[0];
assign p5 =  a[1] &  a[0] &  b[1] & ~b[0];

// sum of products
assign agtb = p0 | p1 | p2 | p3 | p4 | p5;

endmodule
