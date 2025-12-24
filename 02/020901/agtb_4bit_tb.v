`timescale 1 ns/10 ps

module agtb_4bit_tb;

reg [3:0] a, b;
wire agtb;

agtb_4bit dut (
    .a(a),
    .b(b),
    .agtb(gt)
);

integer i;
initial begin
    for (i = 0; i < 256; i = i + 1) begin
        {a, b} = i[7:0];
        #200;
    end
    $finish;
end

initial begin
    $dumpfile("agtb_4bit_tb.fst");
    $dumpvars(0, agtb_4bit_tb);
end

endmodule
