# Narrowing Proposal A

## Why the Broad Version Is Weak
The broad version of Proposal A, `parameterized streaming linear-operator accelerator`, is too easy to predict and too close to existing FIR, constant-matrix, and streaming-framework literature.
It also risks feeling like a more abstract extension of the midterm project rather than a clearly separate final project.
The fix is to stop presenting A as a general framework and instead anchor it to one narrow missing capability.

## Best Narrowing Directions

### A1. Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming Subgraphs
Core idea:
Take a multi-stage streaming DSP graph and decide per subgraph whether it should use exact DSP MACs, MCM/CSE shift-add logic, or distributed arithmetic.

Why this is better:
The novelty is not in any one arithmetic technique, but in making stage-level architecture assignments under one common interface and one common metric set.
This is more specific than a generic DSP graph framework and less tied to the FIR-only flavor of the midterm.

What seems underexplored:
Recent work still tends to optimize a whole block, layer, or operator family, not a mixed pipeline with explicit per-stage mode choice.

Good use case:
A streaming front-end pipeline that mixes a constant-coefficient transform, a reduction stage, and a small control-friendly exact stage.

### A2. Direct RTL Generation for Constant-Linear Subgraphs Inside Larger HLS Streams
Core idea:
Keep most of a pipeline in a normal streaming/HLS style, but automatically replace the constant-heavy subgraphs with generated RTL blocks using DA or MCM.

Why this is better:
It is smaller and more semester-friendly than inventing a whole graph compiler.
It also makes the contribution clearly about integrating specialized arithmetic blocks into a broader streaming system.

What seems underexplored:
Some recent papers can generate Verilog for special constant-linear cases, but the direct subgraph substitution idea inside a larger stream design still looks less saturated than generic accelerator frameworks.

Good use case:
A small DSP stream with one or two constant-heavy kernels embedded in a wider dataflow graph.

### A3. Bandwidth-Aware Mixed-Architecture Mapping for Multi-Engine Streaming Graphs
Core idea:
Choose the arithmetic style and the graph partitioning together, with bandwidth and buffering treated as first-class constraints.

Why this is better:
It turns Proposal A away from just arithmetic and toward a real systems bottleneck.
That makes it feel less like a rerun of the midterm and more like a modern accelerator-design problem.

What seems underexplored:
Several recent papers explicitly admit that memory bandwidth and traffic modeling are not fully handled.

Good use case:
A branchy streaming graph where one architecture saves multipliers but causes more buffering or routing pressure than another.

## Best Recommendation
If Proposal A is kept, the strongest version is `A1`.
It is still recognizably DSP, but it does not reduce to just another filter architecture.

## Safe Framing
Avoid saying:
`a new streaming DSP framework`

Prefer saying:
`a mixed-mode mapping study for constant-dominant streaming DSP subgraphs`
