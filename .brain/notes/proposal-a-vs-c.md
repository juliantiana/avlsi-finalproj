# Proposal A vs Proposal C

## Purpose
This note explains the two strongest surviving project directions after the literature and novelty-risk search.
It is meant to answer four questions for each proposal:
1. what motivates it,
2. what has already been done,
3. how it relates to the class,
4. what is actually different from prior work.

This note compares only the two DSP-first options.
Proposal D, the computational-storage option, is tracked separately because it sits in a broader hardware-design space.

## Proposal A
Suggested narrowed title:
`Mixed-Mode Synthesis of Structured Streaming DSP Operator Graphs`

### Core Idea
Proposal A is not just "build a DSP accelerator."
It is a study of how different stages in a structured streaming DSP pipeline should be implemented differently depending on coefficient structure, update rate, precision, and throughput goals.
The project would compare exact MAC-based stages against strength-reduced stages using MCM/CSE or distributed arithmetic, while also studying how task partitioning and pipelining change the overall design.

### Motivation
Real DSP pipelines are rarely made of one homogeneous operator.
Some stages have fixed coefficients, some change slowly, some are highly regular, and some are timing-critical.
A single architecture style is therefore often suboptimal.
Proposal A is motivated by the idea that the right design choice should depend on the stage, not just on the application name.

### What Has Been Done Before
Several parts of Proposal A already exist in isolation.
FIR generators, multiplierless FIR synthesis, distributed-arithmetic FIRs, constant-matrix multiplication, and streaming/dataflow DSP frameworks are all mature areas.
Representative prior art includes MCM-based FIR synthesis, DA-based fully pipelined filters, constant-matrix optimization, and broader framework/tool work such as `SPIRAL`, `FloPoCo`, `PAGSuite`, and streaming/dataflow accelerator systems.
That means Proposal A is not new if described only as a parameterized streaming linear-operator accelerator.

### Relation to the Class
Proposal A matches the class at a very deep level.
It directly uses strength reduction, pipelining, parallel processing, and algorithm-architecture co-design.
It also reflects the Parhi-style view that throughput comes from architectural transformation, not just a faster multiplier.
The earlier FIR project is a concrete special case of the same broader question.

### What Is Actually Different
The only defensible difference is not "another efficient FIR" or "another streaming framework."
The difference would be a shared framework or comparative flow that maps different stages of one streaming DSP operator graph to different hardware modes under one consistent interface and one consistent evaluation method.
In other words, the novelty is in mixed-mode selection across a pipeline, not in any single arithmetic trick.

### What Makes It Strong
It has the best chance of being research-like rather than just implementation-like.
It also gives a good GitHub story because it can show technical judgment and tradeoff analysis.

### What Makes It Risky
If the scope stays broad, it will look too similar to existing framework and generator work.
It needs to be narrowed quickly and evaluated under explicit constraints.

## Proposal C
Suggested narrowed title:
`Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`

### Core Idea
Proposal C treats beamforming as a structured DSP problem rather than as generic matrix-vector multiplication.
The project would compare dense MAC, strength-reduced, and possibly distributed-arithmetic implementations for beamforming datapaths under realistic assumptions about steering-vector structure, coefficient precision, and how often weights change.

### Motivation
Beamforming is a strong application because it is clearly DSP, clearly industry relevant, and naturally connected to structured linear algebra.
It also gives the project a realistic story in wireless, radar, and sensing systems.
Unlike a generic matrix engine, beamforming has domain-specific structure that can be exploited and measured in ways that matter to the signal-processing outcome.

### What Has Been Done Before
A lot has already been done.
There is substantial prior art on FPGA beamformers, systolic beamforming, DA-based constant-coefficient processing, constant-matrix multiplication, and fixed-point beamforming hardware.
That means Proposal C is not new if described only as "an efficient beamforming accelerator" or "a matrix-vector beamforming engine."

### Relation to the Class
Proposal C is strongly aligned with the class because it stays squarely inside DSP.
It uses fixed-point reasoning, structured arithmetic, strength reduction, pipelining, and parallelism.
It also keeps the design grounded in a real signal-processing workload rather than drifting too far into general accelerator methodology.

### What Is Actually Different
The defensible difference is not beamforming itself.
The defensible difference would come from exploiting beamforming-specific structure that generic CMVM papers do not emphasize enough.
Examples include ULA/codebook structure, multi-beam reuse, explicit weight-update-rate tradeoffs, and beam-quality-aware comparison of different architectures.
The project becomes stronger when it answers a question like: when do strength-reduced beamforming datapaths stop being worth it as weights become more dynamic?

### What Makes It Strong
It is easier to explain and more obviously industry relevant than Proposal A.
It also reads as a natural extension of VLSI DSP ideas into a realistic application.

### What Makes It Risky
If it is framed too generically, it becomes just another beamforming engine paper.
The proposal must commit to a specific beamforming scenario and a signal-quality-aware evaluation plan.

## Comparison
Proposal A is stronger if the goal is a design-method or architecture-selection story.
Proposal C is stronger if the goal is a concrete application story.
Proposal A has the better remaining research gap.
Proposal C has the cleaner DSP narrative.

## Practical Recommendation
Choose Proposal A if the project should emphasize design intelligence and architecture selection.
Choose Proposal C if the project should emphasize a specific DSP application with obvious industry relevance.
