# Current Candidate Summary

## Purpose
This is the fastest way to recover the current state of the project after the first and second literature passes.
It summarizes the three live candidate directions and the current recommendation for each.

## Candidate A1
Title:
`Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`

Status:
Selected direction and most defensible research-style option.

What it is:
Identify constant-heavy regions inside a streaming DSP pipeline and decide which should use exact `DSP/MAC`, `MCM/CSE`, or `distributed arithmetic`.

Why it is still alive:
The literature covers `DA`, `MCM`, and FPGA arithmetic mapping separately, but the subgraph-level integration problem still appears underrepresented.

Main risk:
If the scope drifts back into general framework language, it becomes too similar to existing generator and streaming-tool work.

Best reason to choose it:
Strongest remaining niche if the project should feel research-like and technically differentiated.

## Candidate C
Title:
`Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`

Status:
Best DSP-application option.

What it is:
Compare dense `MAC`, strength-reduced, and possibly `DA` realizations for beamforming under structured weight families, realistic update periods, and beam-quality metrics.

Why it is still alive:
The literature covers beamforming hardware, codebooks, reconfigurable arrays, and fixed-point datapaths, but not this exact integrated framing.

Main risk:
If phrased too broadly, it collapses into generic beamforming-engine literature.

Best reason to choose it:
Most natural DSP narrative and easier to explain as a concrete system than A1.

## Candidate D
Title:
`Adaptive Computational-Storage Compression Pipeline`

Status:
Best product-facing option.

What it is:
Build a simplified computational-storage datapath that estimates compressibility, chooses compression or bypass, handles metadata, and studies throughput/latency/effective-capacity tradeoffs.

Why it is still alive:
Computational storage and built-in compression exist, but the exact adaptive estimator-plus-scheduler controller/datapath framing is not clearly represented in open literature.

Main risk:
Less directly tied to textbook DSP than A1 or C.

Best reason to choose it:
Strongest break from the midterm and strongest product story for GitHub.

## Practical Ranking
If the project should maximize research gap: `A1`.
If the project should maximize DSP clarity: `C`.
If the project should maximize product/industry framing: `D`.

## Current Choice
The current selected direction is `A1`.
The focused execution brief is `.brain/notes/a1-selected-direction.md`.

## Recommended Read Order
1. `.brain/notes/novelty-assessment.md`
2. `.brain/notes/proposal-a-vs-c.md`
3. `.brain/literature/proposal-a1-related-work.md`
4. `.brain/literature/proposal-c-related-work.md`
5. `.brain/literature/proposal-d-related-work.md`
