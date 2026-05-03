# Proposal A1 Related Work and Second-Pass Verdict

## Proposal Under Review
`Mixed DA/MCM/DSP partitioning for constant-dominant streaming DSP subgraphs`

## Why A1 Exists
The broad version of Proposal A was too generic and too close to existing FIR, constant-matrix, and streaming-framework literature.
Proposal A1 narrows the question to a specific integration problem: when a streaming DSP pipeline contains constant-dominant subgraphs, which of those subgraphs should be realized with exact `DSP/MAC` blocks, `MCM/CSE` shift-add logic, or `distributed arithmetic`?

## Closest Prior Work

### 1. Efficient Multiple Constant Multiplication Using DSP Blocks in FPGA
Year/Venue: `2018`, `FPL`
DOI: `10.1109/FPL.2018.00063`
Why it matters:
This is one of the closest papers on `MCM + DSP-block` coexistence.
It is strong predecessor work, but it still lives inside the MCM design space rather than a three-way DA/MCM/DSP partitioning flow.

### 2. Hybrid Multiple Constant Multiplication for FPGAs
Year/Venue: `2012`, `ICECS`
DOI: `10.1109/ICECS.2012.6463686`
Why it matters:
This is foundational work on mixing `DSP` and `logic` resources for constant multiplication.
It is very relevant to the spirit of A1, but it does not cover DA or streaming subgraph extraction.

### 3. FIR Filter Optimization for Video Processing on FPGAs
Year/Venue: `2013`
DOI: `10.1186/1687-6180-2013-111`
Why it matters:
It explicitly considers pipelined MCM and LUT-based structures for fixed-coefficient filters.
The paper is important background, but it remains filter-centric.

### 4. Layout Aware Optimization of High Speed Fixed Coefficient FIR Filters for FPGAs
Year/Venue: `2010`
DOI: `10.1155/2010/697625`
Why it matters:
This paper directly compares multiplierless designs against vendor `DA` and `DSP MAC` implementations.
That makes it one of the strongest two-way comparison predecessors to A1.
It still stops short of a unified three-way mapping method.

### 5. Reduced-Area Constant-Coefficient and Multiple-Constant Multipliers for Xilinx FPGAs with 6-Input LUTs
Year/Venue: `2017`
DOI: `10.3390/electronics6040101`
Why it matters:
Strong reference for the LUT-side of constant-coefficient realization and for FPGA-aware arithmetic costs.

### 6. Some Optimizations of Hardware Multiplication by Constant Matrices
Year/Venue: `2005`, `IEEE Transactions on Computers`
DOI: `10.1109/TC.2005.168`
Why it matters:
This is foundational for extending the discussion from filters to general constant-linear subgraphs.

### 7. High-Level Synthesis Algorithm for the Design of Reconfigurable Constant Multiplier
Year/Venue: `2009`, `IEEE TCAD`
DOI: `10.1109/TCAD.2009.2030446`
Why it matters:
This is closer to dataflow-graph treatment of constant multiplication structures, but it still does not solve the mixed DA/MCM/DSP selection problem.

### 8. Toward the Multiple Constant Multiplication at Minimal Hardware Cost
Year/Venue: `2023`, `IEEE TCAS-I`
DOI: `10.1109/TCSI.2023.3241859`
Why it matters:
This is the strongest recent MCM optimization reference and an important arithmetic anchor.
It remains within MCM synthesis rather than mixed architecture partitioning.

### 9. Application-Specific Arithmetic in High-Level Synthesis Tools
Year/Venue: `2020`
DOI: `10.1145/3377403`
Why it matters:
This is useful tool prior art showing that arithmetic-aware mapping in HLS is active.
It is still broader and less specific than A1.

### 10. Recent DA-Only FPGA FIR Implementations
Representative example: `Efficient FPGA Implementation of FIR Filter Using Distributed Arithmetic`, `2020`.
Why it matters:
Recent DA papers confirm that DA is still treated primarily as a standalone architecture rather than one option in a unified partitioner.

## Second-Pass Verdict
A second-pass search did not uncover prior work that explicitly formulates `constant-dominant streaming DSP subgraphs` as the unit of extraction and then assigns each extracted region across `DA`, `MCM`, and `DSP-block` realizations under one shared cost model.
The literature covers strong fragments of the problem: standalone `DA` pipelines, LUT- and DSP-aware `MCM` synthesis, fixed-coefficient FIR architecture comparisons, and generic arithmetic-aware HLS/resource binding.
What remains open is the integration layer: subgraph extraction, three-way architecture choice, streaming-aware partition boundaries, and a common evaluation flow across those choices.

## Best Defensible Claim
Do not claim a new arithmetic method.
Do claim a `mixed-mode mapping flow for constant-dominant streaming DSP subgraphs` and evaluate when each realization style wins.

## Recommendation
Proposal A1 remains viable and is still the strongest research-style option in the repo.
It should be kept narrow, and its deliverable should look like a mapping study with one or two implemented case studies, not a universal compiler.
