# Proposal C: Strength-Reduced Beamforming or Structured Matrix-Vector Engine

## Status
Best option if stronger industry language is needed.
Novelty status: viable if made beamforming-specific and structure-aware.
See: `.brain/literature/proposal-c-related-work.md`.

## Motivation
Beamforming and other structured matrix-vector operations are increasingly central in communications, radar, and sensing hardware.
They also create a natural bridge between classical DSP arithmetic and the structured-parallel ideas seen in modern accelerator papers.

## Core Idea
Implement a constant or slowly varying matrix-vector engine for beamforming-style computation.
Use the matrix structure to reduce arithmetic cost, then compare direct and strength-reduced realizations under different pipeline depths.

## Why It Fits the Course
This project remains firmly in DSP.
At the same time, it reads as more industry-facing than a filter-only project because array processing is directly relevant to wireless and sensing systems.

## Architecture Sketch
Start with a constant-coefficient or block-static matrix.
Map the design either as a streaming row-wise datapath or as a small structured array.
Introduce coefficient sharing, partial-sum reuse, and optional task-level partitioning between input staging, multiply-reduce, and output formatting.

## Evaluation Plan
Measure throughput per output vector, frequency, area, and memory footprint.
If a fixed-point path is used, quantify precision sensitivity.

## Main Risks
A fully general matrix engine can become too broad.
Mitigation: constrain the matrix family so that arithmetic structure is exploitable and the implementation stays within semester scope.
Generic matrix-vector framing collides with prior art.
Mitigation: use beamforming-specific weight structure, update-rate constraints, and beam-quality metrics.
