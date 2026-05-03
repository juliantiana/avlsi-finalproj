# Mixed DSP/MCM Streaming Pipeline Implementation and FPGA Comparison

Julian Tiana

## 1. Introduction

This report studies a small fixed-coefficient streaming DSP pipeline and compares two hardware realizations for the same function. The core question is whether a constant-dominant stage should be implemented with direct multipliers or with multiplierless multiple-constant multiplication (`MCM`) shift-add logic.

Fixed-coefficient arithmetic remains important in modern DSP hardware, and recent work continues to revisit constant multiplication cost, distributed arithmetic, and implementation-aware throughput optimization [1]-[4]. In that context, this project implements one concrete FPGA comparison on a small streaming pipeline. The implemented case study is a `9-tap` symmetric low-pass prefilter followed by an exact two-sample accumulator.

Two SystemVerilog variants are implemented and compared on a `Cyclone V 5CGXFC9E6F35C7` FPGA:

- `mixed_pipeline_direct`: direct-multiplier baseline
- `mixed_pipeline_mcm`: multiplierless `MCM` shift-add variant

## 2. MATLAB Design and Fixed-Point Setup

### 2.1 Design point

The project uses the following design point.

| Parameter | Value |
| --- | --- |
| Prefilter type | Symmetric low-pass FIR |
| Taps | `9` |
| Cutoff | `0.20 pi` rad/sample |
| Input format | `12-bit` signed |
| Coefficient format | `12-bit` signed, `Q1.11` |
| Prefilter output width | `28-bit` signed |
| Final output width | `29-bit` signed |
| Reference vector count | `256` |
| FPGA target | `Cyclone V 5CGXFC9E6F35C7` |
| Clock target | `100 MHz` |

The MATLAB script used to generate the coefficients, vectors, and RTL package is `matlab/generate_project_artifacts.m`.

### 2.2 Quantization

The quantized integer coefficients used by the hardware are:

| Tap | Integer coefficient |
| --- | --- |
| 0 | `10` |
| 1 | `60` |
| 2 | `227` |
| 3 | `449` |
| 4 | `555` |
| 5 | `449` |
| 6 | `227` |
| 7 | `60` |
| 8 | `10` |

Figure 1 shows the floating-point and quantized prefilter response.

<p align="center"><img src="../assets/images/prefilter_response.png" alt="Figure 1. Prefilter response" width="620"></p>

The quantized coefficients preserve the expected low-pass shape and remain symmetric about the center tap. No truncation is applied inside the RTL datapath, so both hardware variants use the same widened arithmetic and produce identical integer outputs.

### 2.3 Reference model

The MATLAB flow also generates `256` deterministic signed input samples and the expected output stream used for RTL verification.

The prefilter output is computed with the quantized coefficient set, and the final pipeline output is:

```text
y[n] = p[n] + p[n-1]
```

where `p[n]` is the prefilter output and the history is zero-initialized.

The exported reference files are:

- `data/vectors/input_samples.txt`
- `data/vectors/expected_prefilter_outputs.txt`
- `data/vectors/expected_pipeline_outputs.txt`

## 3. Mathematical Formulation

For the `9-tap` prefilter, the direct form is:

```text
p[n] = sum_{k=0}^{8} h[k] x[n-k]
```

Because the coefficient set is symmetric,

```text
h[k] = h[8-k]
```

the same filter can be rewritten as:

```text
p[n] = h[0](x[n] + x[n-8])
     + h[1](x[n-1] + x[n-7])
     + h[2](x[n-2] + x[n-6])
     + h[3](x[n-3] + x[n-5])
     + h[4]x[n-4]
```

This symmetric form is used in both RTL variants. The direct baseline keeps the coefficient products as direct multiplies, while the `MCM` version replaces those products with explicit shift-add constant multipliers.

The final output stage is the same in both cases:

```text
y[n] = p[n] + p[n-1]
```

## 4. RTL Structure and Hardware Architectures

The RTL is organized around one shared coefficient package, two top-level variants, and two reusable stage modules:

- `rtl/include/pipeline_coeffs_pkg.sv`
- `rtl/src/mixed_pipeline_direct.sv`
- `rtl/src/mixed_pipeline_mcm.sv`
- `rtl/src/prefilter_direct.sv`
- `rtl/src/prefilter_mcm.sv`
- `rtl/src/exact_two_sample_accum.sv`
- `rtl/src/const_mult_shift_add.sv`

### 4.1 Direct baseline

`mixed_pipeline_direct` implements the symmetric prefilter with pairwise sample additions followed by direct coefficient multiplications. Quartus maps this style partly into hardened DSP resources.

### 4.2 MCM variant

`mixed_pipeline_mcm` keeps the same streaming interface and the same exact output stage, but replaces the prefilter multipliers with explicit shift-add constant multipliers. This removes DSP usage and moves the arithmetic fully into general FPGA fabric.

### 4.3 Common pipeline behavior

Both variants accept one input sample per cycle when `valid_in` is asserted. Both have a total latency of `2` cycles from accepted input to valid output. This keeps the comparison focused on arithmetic mapping rather than interface or pipeline changes.

### 4.4 Verification

The shared regression testbench is `tb/pipeline_regression_tb.sv`. It drives the same `256` deterministic input samples into both RTL variants and compares both output streams against the MATLAB-generated expected results.

Both variants matched all `256` expected outputs. The saved verification artifacts are:

- `data/results/sim/regression.log`
- `tb/pipeline_regression_tb.vcd`

## 5. Quartus Results (Cyclone V 5CGXFC9E6F35C7, 100 MHz target)

Quartus Prime Lite `21.1` was used for synthesis, fitting, timing analysis, and vectorless power estimation.
The compilation was performed without exact board pin assignments, so the timing results should be read as a device-level FPGA comparison rather than a board-specific signoff result.

| Architecture | Logic Usage (ALMs) | Registers | DSPs | RAMs | Fmax | Throughput | 100 MHz Slack | Power |
| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `mixed_pipeline_direct` | 75 | 155 | 3 | 0 | 66.72 MHz | 66.72 MSPS | `-4.987 ns` | 537.52 mW |
| `mixed_pipeline_mcm` | 153 | 183 | 0 | 0 | 85.98 MHz | 85.98 MSPS | `-1.631 ns` | 535.62 mW |

Figure 2 summarizes the main Quartus comparison.

<p align="center"><img src="../assets/images/quartus_comparison.png" alt="Figure 2. Quartus comparison" width="760"></p>

Both designs fit the selected device. Neither meets the `100 MHz` timing target, but the `MCM` version is substantially closer to timing closure.

The direct version uses fewer logic resources because Quartus maps part of the arithmetic into `3` DSP blocks. The `MCM` version removes DSP usage completely, but it increases logic and register count. Power is nearly unchanged between the two variants in the vectorless estimate.

## 6. Further Analysis and Conclusion

The most important result is that the arithmetic mapping decision changes the implementation tradeoff in a clear and measurable way.

The direct-multiplier version is the smaller logic implementation on this FPGA, but it depends on hardened DSP usage and has the weaker timing result. The `MCM` version uses more fabric logic and more registers, but it eliminates DSP usage entirely and improves `Fmax` from `66.72 MHz` to `85.98 MHz`.

This means the better architecture depends on the design goal.

- If minimizing fabric logic is the main goal, the direct version is better.
- If preserving DSP blocks and improving timing are the main goals, the `MCM` version is better.

For this specific pipeline, the `MCM` design is the stronger overall result because it achieves the same functional behavior, removes all DSP consumption, and comes much closer to the `100 MHz` target with almost no power penalty. The main remaining limitation is timing closure at `100 MHz`, so the next logical improvement would be a pipelined follow-on variant.

## 7. References

[1] O. Gustafsson and H. Johansson, "Toward the Multiple Constant Multiplication at Minimal Hardware Cost," `IEEE Transactions on Circuits and Systems I`, 2023.

[2] G. Subha and R. Veeramani, "Optimal Realization of Distributed Arithmetic-Based MAC Adaptive FIR Filter Architecture Incorporating Radix-4 and Radix-8 Computation," `Electronics`, 2024.

[3] Y. Liang et al., "TAPA: A Scalable Task-parallel Dataflow Programming Framework for Modern FPGAs with Co-optimization of HLS and Physical Design," `ACM Transactions on Reconfigurable Technology and Systems`, 2023.

[4] X. Chen et al., "Stream-HLS: Towards Automatic Dataflow Acceleration," `Proceedings of the ACM/SIGDA FPGA Symposium`, 2025.

## 8. Disclosure

AI tools were used throughout this project for editing and code assistance. All final technical content, design choices, reported results, and submitted materials were reviewed, checked, and approved by the author.
