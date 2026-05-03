# Proposal A: Parameterized Streaming Linear-Operator Accelerator

## Status
Recommended primary direction.
Novelty status: viable only after narrowing.
See: `.brain/literature/proposal-a-related-work.md` and `.brain/literature/proposal-a1-related-work.md`.

## Motivation
Many DSP systems are built from structured linear operators.
Examples include FIR filters, polyphase channelizers, beamforming projections, interpolation and decimation blocks, and front-end matrix-vector transforms.
These workloads are ideal for a project that studies strength reduction, pipelining, and parallel processing together rather than in isolation.

## Core Idea
Build a parameterized streaming accelerator with at least three architectural modes:
1. exact baseline MAC array,
2. strength-reduced version using MCM or distributed arithmetic,
3. task-partitioned or more aggressively pipelined streaming version.

## Why It Fits the Course
This direction is directly aligned with Parhi-style VLSI DSP concepts.
It naturally exposes retiming, cut-set reasoning, folding or unfolding choices, and arithmetic optimization.
It also connects cleanly to the earlier FIR project without becoming a duplicate.

## Architecture Sketch
Use a simple top-level streaming interface.
Parameterize coefficient structure, operator length, and parallel factor.
Separate coefficient processing, partial-sum generation, and output accumulation into blocks that can be independently pipelined.
If a matrix-vector form is chosen, keep the matrix structured or constant so strength reduction remains meaningful.

## Evaluation Plan
Measure area, clock frequency, throughput, and latency.
If approximate arithmetic is introduced, also report numerical error or SNR-style quality impact.
The most useful comparison is not absolute performance alone, but how each transformation changes the shape of the design tradeoff.

## Why It Is Industry Relevant
The same structure appears in radios, radar, sensing, beamforming, and low-latency front-end compute blocks.
That makes the project easier to explain to a hiring manager than a narrow academic micro-benchmark.

## Main Risks
The project can become too broad if it tries to support too many kernels.
Mitigation: choose one default kernel family early and treat the rest as conceptual extensions.
The broad "unified linear-operator accelerator" framing is too generic against prior art.
Mitigation: frame the contribution around mixed-mode stage selection and fixed constraints.
