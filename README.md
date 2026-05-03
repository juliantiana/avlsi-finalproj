# Mixed DSP/MCM Streaming Pipeline - FPGA Implementation

This repository contains a fixed-coefficient streaming DSP implementation study comparing a direct-multiplier baseline against a multiplierless `MCM` shift-add variant on a `Cyclone V` FPGA.

## Start Here

- Report: `docs/project_report.md`
- MATLAB artifact generator: `matlab/generate_project_artifacts.m`
- Locked coefficient package: `rtl/include/pipeline_coeffs_pkg.sv`
- Top-level RTL variants: `rtl/src/mixed_pipeline_direct.sv`, `rtl/src/mixed_pipeline_mcm.sv`
- Shared regression testbench: `tb/pipeline_regression_tb.sv`
- Quartus summaries: `data/results/quartus/`
- Figures: `assets/images/`

## Design Point

| Parameter | Value |
| --- | --- |
| Prefilter | `9-tap` symmetric low-pass FIR |
| Cutoff | `0.20 pi` rad/sample |
| Input format | `12-bit` signed |
| Coefficient format | `12-bit` signed (`Q1.11`) |
| Final output width | `29-bit` signed |
| Reference vectors | `256` |
| FPGA target | `Cyclone V 5CGXFC9E6F35C7` |
| Quartus version | `21.1 Lite` |
| Clock target | `100 MHz` |

## Quartus Results Summary

| Architecture | Logic Usage (ALMs) | Registers | DSPs | Fmax | 100 MHz Slack | Power |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| `mixed_pipeline_direct` | 75 | 155 | 3 | 66.72 MHz | `-4.987 ns` | 537.52 mW |
| `mixed_pipeline_mcm` | 153 | 183 | 0 | 85.98 MHz | `-1.631 ns` | 535.62 mW |

Both designs fit the device. The direct version uses fewer logic resources, while the `MCM` version removes DSP usage and improves timing.

## Repository Layout

- `docs/` report
- `matlab/` coefficient, vector, and figure generation
- `rtl/include/` generated coefficient package
- `rtl/src/` synthesis-target SystemVerilog modules
- `tb/` regression testbench and waveform output
- `data/coeffs/final/` saved coefficient artifacts
- `data/vectors/` deterministic input and expected output vectors
- `data/results/` Quartus and simulation summaries
- `vendor/quartus/` Quartus Tcl and constraints
- `assets/images/` report figures

## Structure Notes

- The two compared top-level designs are `mixed_pipeline_direct` and `mixed_pipeline_mcm`.
- Both variants share the same exact output stage in `rtl/src/exact_two_sample_accum.sv`.
- Quartus build products are saved under `build/quartus/`.
