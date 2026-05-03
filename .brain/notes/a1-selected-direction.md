# A1 Selected Direction

## Selected Project
`Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`

## Why This Direction Was Chosen
Among the screened candidates, A1 retains the strongest research-style niche after the second literature pass.
It is narrower and more defensible than the earlier broad linear-operator framing, but still broad enough to demonstrate serious hardware-design judgment.
It also stays closely aligned with the course themes of strength reduction, pipelining, parallel processing, and algorithm-architecture co-design.

## Core Question
Given a streaming DSP pipeline with multiple stages, when should a constant-dominant stage be implemented with:
1. exact `DSP/MAC`,
2. `MCM/CSE` shift-add logic,
3. `distributed arithmetic`?

The goal is not to prove that one style is always best.
The goal is to identify the break-even conditions under which each style wins.

## What Makes A1 Different From Prior Work
Prior work covers the pieces separately.
There are papers on `MCM`, papers on `DA`, papers on fixed-coefficient FIR optimization, and papers on arithmetic-aware FPGA mapping.
The defensible gap is the integration layer:
1. identify constant-dominant subgraphs,
2. evaluate multiple realization styles under one cost model,
3. allow those styles to coexist inside one streaming pipeline,
4. report the conditions under which each choice is justified.

## Recommended Scope
Do not build a universal framework.
Do not study multiple pipelines.
Do build one small streaming pipeline with one clearly constant-dominant stage and one exact output stage.

### Good Default Case Study Shape
1. a small fixed-coefficient preprocessing stage,
2. one constant-dominant stage chosen for optimization,
3. a final exact accumulation or normalization stage.

This keeps the architecture mixed enough to justify the comparison without turning the project into a general accelerator study.

## Recommended Variants
1. `All-DSP baseline`
Every stage that needs multiplication uses exact `DSP/MAC` style realization.

2. `One optimized variant`
Replace one fixed, constant-dominant stage with either `MCM/CSE` or `DA`.

The semester-safe target is one baseline plus one optimized mixed-mode pipeline.

## Proposed Selection Logic
The first practical version of the selection logic should be simple and explicit.

### Stage Features
1. coefficient update rate,
2. bit width,
3. amount of constant sharing or repeated subexpressions,
4. expected DSP pressure,
5. expected LUT/BRAM pressure.

### Default Heuristic
1. use `DSP/MAC` when coefficients are dynamic or timing simplicity matters most,
2. use `MCM/CSE` when coefficients are fixed and shareable,
3. use `DA` only if bit width is modest and the storage cost is still manageable.

The project becomes meaningful when that simple rule is tested against synthesis results and shown to have limits.

## Evaluation Matrix
The minimum useful evaluation set should include:
1. LUT / FF / DSP / BRAM usage,
2. clock frequency,
3. latency,
4. sustained throughput.

Optional:
1. power or energy estimates if the toolflow supports them.

## Risks
1. The project can become too abstract if the case study is not concrete enough.
2. It can become too close to the midterm if the optimized stage is just a standard FIR with no architectural twist.
3. It can still become too large if both `MCM/CSE` and `DA` are implemented in the same semester.

## Mitigations
1. Pick one pipeline and freeze it early.
2. Choose one optimization style first: `MCM/CSE` or `DA`, not both.
3. Keep the contribution focused on one stage replacement and the measured tradeoff.

## Recommended Next Build Step
Choose one concrete streaming case study and write down the baseline implementation plus one optimized realization for the target stage before any RTL implementation starts.
That will keep the work narrow and prevent it from drifting back into a generic accelerator discussion.
