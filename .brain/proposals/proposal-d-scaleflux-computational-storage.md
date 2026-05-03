# Proposal D: ScaleFlux-Inspired Computational Storage Compression Pipeline

## Status
New option motivated by ScaleFlux-style products.
Novelty status: not a clean DSP topic, but potentially strong as an industry-facing hardware project.
See: `.brain/literature/proposal-d-related-work.md`.

## Motivation
ScaleFlux public product positioning is centered on computational storage, inline data reduction, and storage-side hardware offload.
The clearest product-aligned idea is a storage datapath that performs transparent compression or related block processing before data reaches flash.
This is attractive because it has an obvious real-world use case and a clear product story.

## Core Idea
Build a simplified computational-storage pipeline with:
1. a host-side request path,
2. block classification or compressibility estimation,
3. compression / bypass selection,
4. metadata handling,
5. decompression on reads,
6. a simple scheduler or QoS policy.

The project does not need to be a full SSD controller.
It only needs to model the critical inline datapath and the control decisions around compression and bypass.

## Why It Fits an Advanced Hardware Design Course
This direction is more computer-architecture and systems-oriented than the DSP proposals, but it still uses core hardware design ideas:
1. pipelined streaming datapaths,
2. throughput and latency tradeoffs,
3. buffer sizing,
4. control and scheduling,
5. algorithm-architecture co-design,
6. FPGA-friendly acceleration structure.

## How It Relates to the Class
It is less directly tied to Parhi-style DSP than Proposal A or C.
However, it still uses structured dataflow, pipeline balancing, and hardware-efficient offload.
If the class allows broader hardware design beyond pure DSP kernels, this is a strong product-inspired option.

## What Has Been Done Before
Computational storage, near-storage processing, and compression offload are all active areas.
ScaleFlux-like products already exist, and storage-side compression is not a novel idea by itself.
That means Proposal D should not claim to invent computational storage or inline compression.

## What Could Be Different
The best defensible angle is adaptive policy rather than the existence of compression itself.
Examples:
1. early bypass of incompressible blocks,
2. switching between compression modes based on block history,
3. balancing effective capacity gain against latency,
4. scheduling compression under throughput or power constraints.

## Likely Architecture Blocks
1. request front end,
2. compressibility estimator,
3. compression engine,
4. decompression engine,
5. metadata table,
6. buffering and flow control,
7. scheduler,
8. performance counters.

## Strengths
1. Very industry-facing.
2. Easy to explain to a hiring manager.
3. Clear visualizations and evaluation metrics.
4. Distinct from the midterm project.

## Risks
1. Less tightly aligned with the DSP emphasis of the course.
2. Can drift into systems architecture unless the hardware datapath stays central.
3. Compression algorithm choice can dominate the schedule if not kept simple.

## Good Framing
`An adaptive computational-storage compression pipeline for throughput, latency, and effective-capacity tradeoff analysis`

## When To Choose It
Choose Proposal D if:
1. strong industry/product relevance matters more than staying close to textbook DSP,
2. the course allows broader accelerator or storage hardware themes,
3. you want a project clearly distinct from the earlier FIR work.
