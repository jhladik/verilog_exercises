module dec_2to4 (
    input wire en,
    input wire [1:0] a,
    output wire [3:0] bcode
);

// Truth table
// en aa | bcode
// ------+------
//  0 -- | 0000
//  1 00 | 0001
//  1 01 | 0010
//  1 10 | 0100
//  1 11 | 1000

// Outputs
assign bcode[0] = en & ~a[1] & ~a[0];
assign bcode[1] = en & ~a[1] &  a[0];
assign bcode[2] = en &  a[1] & ~a[0];
assign bcode[3] = en &  a[1] &  a[0];

endmodule
