`timescale 1 ns/10 ps

module aeqb_2bit_tb;

reg [1:0] a, b;
wire aeqb;

aeqb_2bit dut (
    .a(a),
    .b(b),
    .aeqb(aeqb)
);

initial begin
    // Test vector 1
    a = 2'b00; b = 2'b00;
    #200;
    // Test vector 2
    a = 2'b00; b = 2'b01;
    #200
    // Test vector 3
    a = 2'b00; b = 2'b10;
    #200;
    // Test vector 4
    a = 2'b00; b = 2'b11;
    #200;
    // Test vector 5
    a = 2'b01; b = 2'b00;
    #200;
    // Test vector 6
    a = 2'b01; b = 2'b01;
    #200;
    // Test vector 7
    a = 2'b01; b = 2'b10;
    #200;
    // Test vector 8
    a = 2'b01; b = 2'b11;
    #200;
    // Test vector 9
    a = 2'b10; b = 2'b00;
    #200;
    // Test vector 10
    a = 2'b10; b = 2'b01;
    #200;
    // Test vector 11
    a = 2'b10; b = 2'b10;
    #200;
    // Test vector 12
    a = 2'b10; b = 2'b11;
    #200;
    // Test vector 13
    a = 2'b11; b = 2'b00;
    #200;
    // Test vector 14
    a = 2'b11; b = 2'b01;
    #200;
    // Test vector 15
    a = 2'b11; b = 2'b10;
    #200;
    // Test vector 16
    a = 2'b11; b = 2'b11;
    #200;
    $finish;
end

initial begin
    $dumpfile("aeqb_2bit_tb.fst");
    $dumpvars(0, aeqb_2bit_tb);
end

endmodule
