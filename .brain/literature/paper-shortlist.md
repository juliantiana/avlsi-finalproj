# Shortlist and Ranking Notes

This file records the current paper shortlist and why each paper survived screening.
The list is biased toward strong venues, implementation evidence, and project potential.

## Tier 1: Core Papers for the Main Report

### [1] Toward the Multiple Constant Multiplication at Minimal Hardware Cost
Venue: `IEEE TCAS-I`, 2023.
Why it stayed: best direct match to classical DSP strength reduction.
Impact signal: about `15` citations.
Project hook: exact vs bounded-error MCM in a streaming DSP datapath.
Primary caution: optimization scalability for large coefficient sets.

### [2] TAPA: A Scalable Task-parallel Dataflow Programming Framework for Modern FPGAs with Co-optimization of HLS and Physical Design
Venue: `ACM TRETS`, 2023.
Why it stayed: strongest system-level paper for task parallelism and graph-level pipelining.
Impact signal: about `37` citations.
Project hook: partition a DSP pipeline into streaming tasks and study timing vs throughput.
Primary caution: FPGA-specific evaluation.

### [3] Stream-HLS: Towards Automatic Dataflow Acceleration
Venue: `FPGA`, 2025.
Why it stayed: useful modernization of iteration-bound reasoning into compiler-visible scheduling problems.
Impact signal: about `7` citations, but very recent.
Project hook: compare manual pipeline partitioning with automated streaming decomposition ideas.
Primary caution: impact still developing.

### [4] Allo: A Programming Model for Composable Accelerator Design
Venue: `PACMPL`, 2024.
Why it stayed: good conceptual bridge from algorithm structure to organized accelerator composition.
Impact signal: about `28` citations.
Project hook: keep the final design structured rather than monolithic.
Primary caution: more methodology-heavy than circuit-heavy.

### [5] An Integer-Only and Group-Vector Systolic Accelerator for Efficiently Mapping Vision Transformer on Edge
Venue: `IEEE TCAS-I`, 2023.
Why it stayed: strong modern example of structured parallelism and co-designed arithmetic representation.
Impact signal: about `55` citations.
Project hook: adapt the structured-array mindset to DSP linear operators.
Primary caution: workload specificity.

### [6] A Generalized Adjusted Min-Sum Decoder for 5G LDPC Codes: Algorithm and Implementation
Venue: `IEEE TCAS-I`, 2024.
Why it stayed: standards-driven communications case study with solid ASIC-style evidence.
Impact signal: about `24` citations.
Project hook: shows how precision, memory, and scheduling tradeoffs appear in real deployed hardware.
Primary caution: application-specific architecture.

### [7] A Sub-0.8-pJ/bit Universal Soft-Detection Decoder Using ORBGRAND
Venue: `IEEE JSSC`, 2024.
Why it stayed: strongest measured-silicon example in the set.
Impact signal: about `12` citations for the JSSC paper, plus stronger precursor visibility.
Project hook: demonstrates the value of reframing computation at the algorithm level.
Primary caution: short-block decoding scope.

### [8] Optimal Realization of Distributed Arithmetic-Based MAC Adaptive FIR Filter Architecture Incorporating Radix-4 and Radix-8 Computation
Venue: `Electronics`, 2024.
Why it stayed: direct bridge to FIR and adaptive DSP architecture.
Impact signal: about `12` citations.
Project hook: direct DSP hardware derivative project is possible.
Primary caution: venue strength is lower than the top IEEE/ACM papers above.

## Tier 2: Backup or Optional Papers

### NN2FPGA: Optimizing CNN Inference on FPGAs With Binary Integer Programming
Useful if the final report needs more explicit scheduling optimization.
Strong project hook, but slightly less DSP-native than the main shortlist.

### FPGA-Based Approximate Multiplier for FP8
Useful if approximate arithmetic becomes a major design axis.
Very recent and practical, but not as naturally tied to Parhi-style DSP examples as MCM and distributed arithmetic.

## Current Recommendation
For the public `plan.md`, keep the main text centered on papers `[1]` through `[8]` above.
For implementation, choose a DSP kernel that makes `[1]`, `[2]`, `[3]`, and `[8]` directly actionable.
