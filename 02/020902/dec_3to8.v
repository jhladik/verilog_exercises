module dec_3to8 (
    input wire en,
    input wire [2:0] a,
    output wire [7:0] bcode
);

dec_2to4 dec_2to4_low (
    .en(en & ~a[2]),
    .a(a[1:0]),
    .bcode(bcode[3:0])
);

dec_2to4 dec_2to4_high (
    .en(en & a[2]),
    .a(a[1:0]),
    .bcode(bcode[7:4])
);

endmodule
