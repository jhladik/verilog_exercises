module agtb_4bit (
    input wire [3:0] a,
    input wire [3:0] b,
    output wire agtb
);

// a: 99  b: 99  a = b?
// a: 99  b: 99  a > b?
// a: 9999  b: 9999  a > b?
//    ^^       ^^    a_high > b_high? => a > b!
//    ^^**     ^^**  a_high = b_high AND a_low > b_low? => a > b
//    
// Therefore:
// a_high > b_high OR (a_high = b_high AND a_low > b_low)

wire agtb_high;
agtb_2bit agtb_2bit_high (
    .a(a[3:2]),
    .b(b[3:2]),
    .agtb(agtb_high)
);

wire aeqb_high;
aeqb_2bit aeqb_2bit_high (
    .a(a[3:2]),
    .b(b[3:2]),
    .aeqb(aeqb_high)
);

wire agtb_low;
agtb_2bit agtb_2bit_low (
    .a(a[1:0]),
    .b(b[1:0]),
    .agtb(agtb_low)
);

assign agtb = agtb_high | (aeqb_high & agtb_low);

endmodule
