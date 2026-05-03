#!/bin/sh
set -eu

variant="${1:-direct}"

case "$variant" in
  direct)
    top="mixed_pipeline_direct"
    ;;
  mcm)
    top="mixed_pipeline_mcm"
    ;;
  *)
    printf 'Unknown variant: %s\n' "$variant" >&2
    exit 1
    ;;
esac

mkdir -p "data/results/yosys"

yosys -p "read_verilog -sv rtl/include/pipeline_coeffs_pkg.sv rtl/src/const_mult_shift_add.sv rtl/src/prefilter_direct.sv rtl/src/prefilter_mcm.sv rtl/src/exact_two_sample_accum.sv rtl/src/mixed_pipeline_direct.sv rtl/src/mixed_pipeline_mcm.sv; hierarchy -check -top ${top}; synth -flatten; stat" > "data/results/yosys/${variant}.log"

printf 'Saved Yosys report to data/results/yosys/%s.log\n' "$variant"
