# Proposal B: Polyphase Filter-Bank or Channelizer Architecture Study

## Status
Strong DSP-specific alternative.
Novelty status: weak as a new architecture, stronger as a benchmark/comparison study.
See: `.brain/literature/proposal-b-related-work.md`.

## Motivation
If the final project should stay very close to classical DSP while still expanding beyond a single FIR core, a polyphase channelizer is a strong candidate.
It generalizes the filter mindset into a more system-level datapath and introduces richer opportunities for parallel processing and scheduling.

## Core Idea
Design a channelizer or polyphase filter bank with multiple implementation styles.
Compare a direct realization against a polyphase or strength-reduced formulation.
Add pipelining and parallel decomposition to study the throughput and area consequences.

## Why It Fits the Course
This direction stays very close to topics that appear naturally in VLSI DSP texts.
It supports retiming, unfolding, strength reduction, coefficient reuse, and multirate reasoning.

## Evaluation Plan
Use channel count, filter length, and parallel factor as parameters.
Compare area, Fmax, throughput, and possibly coefficient-memory cost.
If the architecture uses constant coefficients, MCM and distributed arithmetic become especially relevant.

## Industry Relevance
Channelization remains important in communications receivers, sensing, spectral analysis, and software-defined radio front ends.

## Main Risks
Verification can become more demanding than for a single filter.
Mitigation: keep the number of channels modest and focus the report on architecture rather than full application integration.
Novelty risk is high because direct prior art is dense.
Mitigation: treat this as a tightly constrained comparison study, not as a first-of-its-kind design.
