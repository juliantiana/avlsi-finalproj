SIM_OUT := build/pipeline_regression.out
SIM_SRCS := \
	rtl/include/pipeline_coeffs_pkg.sv \
	rtl/src/const_mult_shift_add.sv \
	rtl/src/prefilter_direct.sv \
	rtl/src/prefilter_mcm.sv \
	rtl/src/exact_two_sample_accum.sv \
	rtl/src/mixed_pipeline_direct.sv \
	rtl/src/mixed_pipeline_mcm.sv \
	tb/pipeline_regression_tb.sv

.PHONY: all gen sim clean

all: sim

gen:
	matlab -batch "addpath('matlab'); generate_project_artifacts"

sim: $(SIM_OUT)
	vvp $(SIM_OUT)

$(SIM_OUT): $(SIM_SRCS)
	mkdir -p build
	iverilog -g2012 -s pipeline_regression_tb -o $(SIM_OUT) $(SIM_SRCS)

clean:
	rm -rf build tb/pipeline_regression_tb.vcd
