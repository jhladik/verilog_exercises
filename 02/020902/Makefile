all: dec_2to4_tb dec_3to8_tb dec_4to16_tb

dec_2to4_tb:
	iverilog -o dec_2to4_tb.vvp dec_2to4.v dec_2to4_tb.v
	vvp dec_2to4_tb.vvp -fst

dec_3to8_tb:
	iverilog -o dec_3to8_tb.vvp dec_2to4.v dec_3to8.v dec_3to8_tb.v
	vvp dec_3to8_tb.vvp -fst

dec_4to16_tb:
	iverilog -o dec_4to16_tb.vvp dec_2to4.v dec_4to16.v dec_4to16_tb.v
	vvp dec_4to16_tb.vvp -fst

clean:
	rm -rf *.vvp *.fst
