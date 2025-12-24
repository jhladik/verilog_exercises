all: aeqb_2bit_tb agtb_2bit_tb agtb_4bit_tb

aeqb_2bit_tb:
	iverilog -o aeqb_2bit_tb.vvp aeqb_1bit.v aeqb_2bit.v aeqb_2bit_tb.v
	vvp aeqb_2bit_tb.vvp -fst

agtb_2bit_tb:
	iverilog -o agtb_2bit_tb.vvp agtb_2bit.v agtb_2bit_tb.v
	vvp agtb_2bit_tb.vvp -fst

agtb_4bit_tb:
	iverilog -o agtb_4bit_tb.vvp aeqb_1bit.v aeqb_2bit.v agtb_2bit.v agtb_4bit.v agtb_4bit_tb.v
	vvp agtb_4bit_tb.vvp -fst

clean:
	rm -rf *.vvp *.fst
