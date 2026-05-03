# Proposal A Related Work and Novelty Risk

## Proposal Under Review
`Parameterized streaming linear-operator accelerator` with three architectural modes:
1. exact MAC baseline,
2. strength-reduced MCM/CSE or distributed-arithmetic mode,
3. task-partitioned aggressively pipelined streaming mode.

Current note:
This file captures the first-pass broad search.
The current live version of Proposal A is the narrower `A1` variant documented in `.brain/literature/proposal-a1-related-work.md`.

## Search Goal
The purpose of this search is not to prove absolute novelty, which literature review cannot do.
It is to determine whether a direct equivalent already appears in the literature and, if so, where a narrower and more defensible contribution might still exist.

## Search Scope
The search covered roughly `2010-2026`, with emphasis on `2023-2026` recent work and older directly relevant prior art when the newer literature clearly built on mature ideas.
The most important overlapping topics were FIR generators, multiplierless constant-coefficient hardware, distributed arithmetic, constant-matrix multiplication, streaming/dataflow DSP frameworks, and parameterized accelerator generation.

## Closest Prior Work

### 1. Design of a Hardware Accelerator Supporting Dual-Mode FIR Filtering Based on the Rocket-Chip Platform
Year/Venue: `2023`, `ICC`
DOI: `10.1109/ICC59986.2023.10421244`
Why it matters:
This is a direct challenge to novelty because it already frames FIR acceleration as a comparison of multiple architectural styles under one integrated platform.
It is narrower than Proposal A because it stays in FIR and does not appear to unify MAC, MCM/DA, and task-partitioned streaming across multiple operator classes.
Evidence quality: medium.

### 2. Performance Analysis and Optimization of Distributed Arithmetic-Based Convolutional Algorithms for FIR Filters on FPGA
Year/Venue: `2023`, `ISSC`
DOI: `10.1109/ISSC59246.2023.10162029`
Why it matters:
This paper shows that DA-based FIR throughput/area tradeoff analysis remains active and practical.
It weakens novelty claims around DA FIR acceleration, especially if the final project were to present DA as the main research contribution.
Evidence quality: medium.

### 3. Most Resource Efficient Matrix Vector Multiplication on FPGAs
Year/Venue: `2023`, `IEEE Access`
DOI: `10.1109/ACCESS.2023.3234622`
Why it matters:
This is one of the strongest direct overlaps with the "linear operator" framing, especially for constant matrix-vector style DSP kernels.
It shows that resource-efficient structured MVM engines are already an active topic, not an unclaimed design space.
Evidence quality: high.

### 4. Hardware Accelerator of Fractional-Order Operator Based on Phase Optimized Filters With Applications
Year/Venue: `2024`, `IEEE TCAS-I`
DOI: `10.1109/TCSI.2023.3342695`
Why it matters:
This is a modern example of algorithm-architecture co-design for a nontrivial DSP operator using hardware implementation evidence.
It broadens the prior art beyond plain FIR and suggests that "operator-specific accelerator with careful architectural comparison" is already a populated area.
Evidence quality: high.

### 5. Hardware efficient design and implementation of multiplierless FIR filters using Sparse PSO on FPGA and ASIC
Year/Venue: `2025`, `Integration`
DOI: `10.1016/j.vlsi.2025.102519`
Why it matters:
This is a clear reminder that multiplierless FIR hardware remains an active publication area.
It does not prevent a semester project, but it strongly argues against treating multiplierless FIR alone as new.
Evidence quality: medium.

### 6. An Efficient Constant Multiplier Architecture Based on Vertical-Horizontal Binary Common Sub-expression Elimination Algorithm for Reconfigurable FIR Filter Synthesis
Year/Venue: `2015`, `IEEE TCAS-I`
DOI: `10.1109/TCSI.2015.2388838`
Why it matters:
This paper is very close prior art for reconfigurable FIR synthesis with strength-reduced constant multiplication.
It is one of the strongest papers against any novelty claim centered on reconfigurable multiplierless FIR generation.
Evidence quality: high.

### 7. Efficient Design of FIR Filters Using Hybrid Multiple Constant Multiplications on FPGA
Year/Venue: `2014`, `ICCD`
DOI: `10.1109/ICCD.2014.6974660`
Why it matters:
It directly overlaps hybrid MCM design and area-delay-power tradeoffs for FPGA FIR hardware.
This is important because it shows that mixed exact/approximate arithmetic treatment in FIR hardware is also mature prior art.
Evidence quality: high.

### 8. Design of Low-Complexity Digital Finite Impulse Response Filters on FPGAs
Year/Venue: `2012`, `DATE`
DOI: `10.1109/DATE.2012.6176675`
Why it matters:
This is foundational FPGA-aware FIR optimization work using MCM-aware cost models.
Any new project in this space should acknowledge that FPGA-specific arithmetic reduction and synthesis-aware FIR generation have already been studied carefully.
Evidence quality: high.

### 9. High Speed Low Complexity FPGA-Based FIR Filters Using Pipelined Adder Graphs
Year/Venue: `2011`, `FPT`
DOI: `10.1109/FPT.2011.6132698`
Why it matters:
This is direct prior art for the combination of strength reduction and aggressive pipelining in FIR datapaths.
It is especially damaging to novelty claims around pipelined adder-graph realization by itself.
Evidence quality: high.

### 10. FPGA Realization of FIR Filters by Efficient and Flexible Systolization Using Distributed Arithmetic
Year/Venue: `2008`, `IEEE Transactions on Signal Processing`
DOI: `10.1109/TSP.2007.914926`
Why it matters:
This is strong, older journal prior art on fully pipelined DA-based FIR structures.
It means DA plus throughput optimization is not new, even if the exact implementation style differs.
Evidence quality: high.

### 11. Some Optimizations of Hardware Multiplication by Constant Matrices
Year/Venue: `2005`, `IEEE Transactions on Computers`
DOI: `10.1109/TC.2005.168`
Why it matters:
This is a foundational constant-matrix multiplication paper and directly attacks novelty claims for generalized fixed linear-operator hardware.
It is especially relevant if Proposal A expands from FIR into matrix-vector DSP kernels.
Evidence quality: high.

### 12. Framework and Tool Prior Art That Threatens Broad Claims
Representative systems:
`SPIRAL`, `FloPoCo`, `PAGSuite`, `FBLAS`, `CAPH`, `DSP Builder`, `Xilinx System Generator / Model Composer`.
Why they matter:
No single one of these fully subsumes Proposal A, but together they make broad claims such as "first unified framework for streaming linear operators" or "first parameterized generator for multiple DSP operator classes" very weak.
The real risk is not one identical paper, but the accumulation of adjacent generator, arithmetic, and streaming-compilation prior art.

## Novelty Verdict
Proposal A is `partially done` as originally phrased.
The literature is dense on FIR hardware, constant-coefficient arithmetic reduction, distributed arithmetic, constant-matrix multiplication, and streaming/dataflow accelerator generation.
The proposal is not convincingly novel if it remains a general statement like "build a parameterized streaming linear-operator accelerator."

## Strongest Surviving Gap
The narrowest defensible opening is:
`global mixed-mode synthesis of heterogeneous fixed-coefficient streaming operator graphs`, where different stages are mapped to exact MAC, MCM/CSE, or DA based on structure, precision, updateability, and throughput targets.

This is stronger than any of the following weaker claims:
1. a unified linear-operator generator,
2. a multiplierless FIR generator,
3. a streaming DSP compiler,
4. a constant-matrix engine.

## How To Keep Proposal A Defensible
1. Use at least two operator families, not FIR alone.
2. Make per-stage mode selection part of the contribution.
3. Treat coefficient update rate as a first-class axis.
4. Use the same streaming contract, precision, and buffering model across modes.
5. Report break-even points rather than only absolute best-case PPA.

## Recommendation
Proposal A remains viable, but only if narrowed.
The strongest version is not "another efficient DSP accelerator," but a structured comparison or synthesis framework for mixed-mode operator graphs under fixed constraints.
