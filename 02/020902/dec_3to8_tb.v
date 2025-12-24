`timescale 1 ns/10 ps

module dec_3to8_tb;

reg en;
reg [2:0] a;
wire [7:0] bcode;

dec_3to8 dut (
    .en(en),
    .a(a),
    .bcode(bcode)
);

initial begin
    en = 1'b0; a = 3'b000;
    #200;
    en = 1'b1; a = 3'b000;
    #200;
    en = 1'b0; a = 3'b001;
    #200;
    en = 1'b1; a = 3'b001;
    #200;
    en = 1'b0; a = 3'b010;
    #200;
    en = 1'b1; a = 3'b010;
    #200;
    en = 1'b0; a = 3'b011;
    #200;
    en = 1'b1; a = 3'b011;
    #200;
    en = 1'b0; a = 3'b100;
    #200;
    en = 1'b1; a = 3'b100;
    #200;
    en = 1'b0; a = 3'b101;
    #200;
    en = 1'b1; a = 3'b101;
    #200;
    en = 1'b0; a = 3'b110;
    #200;
    en = 1'b1; a = 3'b110;
    #200;
    en = 1'b0; a = 3'b111;
    #200;
    en = 1'b1; a = 3'b111;
    #200;
    $finish;
end

initial begin
    $dumpfile("dec_3to8_tb.fst");
    $dumpvars(0, dec_3to8_tb);
end

endmodule
