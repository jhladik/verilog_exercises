`timescale 1 ns/10 ps

module dec_4to16_tb;

reg en;
reg [3:0] a;
wire [15:0] bcode;

dec_4to16 dut (
    .en(en),
    .a(a),
    .bcode(bcode)
);

integer i;
initial begin
    for (i = 0; i < 16; i = i + 1) begin
        en = 1'b0;
        a = i[3:0];
        #200;
        en = 1'b1;
        a = i[3:0];
        #200;
    end
    $finish;
end

initial begin
    $dumpfile("dec_4to16_tb.fst");
    $dumpvars(0, dec_4to16_tb);
end

endmodule
