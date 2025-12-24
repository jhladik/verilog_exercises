`timescale 1 ns/10 ps

module dec_2to4_tb;

reg en;
reg [1:0] a;
wire [3:0] bcode;

dec_2to4 dut (
    .en(en),
    .a(a),
    .bcode(bcode)
);

initial begin
    en = 1'b0; a = 2'b00;
    #200;
    en = 1'b1; a = 2'b00;
    #200;
    en = 1'b0; a = 2'b01;
    #200;
    en = 1'b1; a = 2'b01;
    #200;
    en = 1'b0; a = 2'b10;
    #200;
    en = 1'b1; a = 2'b10;
    #200;
    en = 1'b0; a = 2'b11;
    #200;
    en = 1'b1; a = 2'b11;
    #200;
    $finish;
end

initial begin
    $dumpfile("dec_2to4_tb.fst");
    $dumpvars(0, dec_2to4_tb);
end

endmodule
