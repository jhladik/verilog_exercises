module dec_4to16 (
    input wire en,
    input wire [3:0] a,
    output wire [15:0] bcode
);

dec_2to4 dec_2to4_0 (
    .en(en & ~a[3] & ~a[2]),
    .a(a[1:0]),
    .bcode(bcode[3:0])
);

dec_2to4 dec_2to4_1 (
    .en(en & ~a[3] & a[2]),
    .a(a[1:0]),
    .bcode(bcode[7:4])
);

dec_2to4 dec_2to4_2 (
    .en(en & a[3] & ~a[2]),
    .a(a[1:0]),
    .bcode(bcode[11:8])
);

dec_2to4 dec_2to4_3 (
    .en(en & a[3] & a[2]),
    .a(a[1:0]),
    .bcode(bcode[15:12])
);

endmodule
