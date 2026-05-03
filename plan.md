# Recent Hardware/Algorithm Co-Design for Throughput-Oriented DSP Accelerators

## Abstract
This document outlines a research-driven direction for an open-ended final design project in advanced computer hardware design.
The goal is not to repeat the earlier FIR assignment, but to use it as context for a broader study of recent hardware/algorithm co-design.
The course themes that matter most here are iteration-bound-aware pipelining, parallel processing, strength reduction, and architecture choices that are justified by implementation evidence.
Recent papers show that strong designs do not optimize arithmetic, scheduling, memory structure, and physical realization in isolation.
Instead, they co-design these layers together, especially when targeting streaming DSP kernels, communications hardware, or throughput-oriented edge accelerators.
The literature reviewed below points toward a final project centered on a parameterized streaming linear-operator accelerator.
That project direction is broad enough to be industry relevant, but still grounded in the VLSI DSP perspective associated with Parhi.

## Context
The midterm project in `Project.pdf` focused on a 100-tap low-pass FIR filter with quantization, pipelining, reduced-complexity parallel processing, and hardware implementation results.
That assignment is not the same as the final project, but it reveals the design vocabulary of the course very clearly.
The transferable ideas are fixed-point reasoning, throughput-aware scheduling, architectural restructuring, and evidence-based comparison of competing implementations.
The GitHub requirement in the midterm brief also matters.
The final project plan should read like an engineering research prospectus that a hiring manager could inspect.
It should therefore prioritize technical judgment, literature awareness, and a realistic implementation path over assignment-style narration.
Within a Parhi-style VLSI DSP framing, the most defensible final project is one that studies how arithmetic transformations and pipeline structure jointly shape an accelerator.
That is a stronger framing than choosing a single algorithm family too early.

## Scope and Selection Criteria
The paper set below was limited to roughly the last three years, with a bias toward peer-reviewed venues and implementation-backed results.
Priority was given to `TCAS-I`, `TCAD`, `TRETS`, `JSSC`, `PACMPL`, `FCCM`, `FPGA`, and comparable venues.
Each paper was judged on five axes.
First, relevance to course themes such as pipelining, parallelism, strength reduction, or algorithm-architecture co-design.
Second, the credibility of the evidence, with measured silicon strongest, followed by ASIC synthesis, FPGA prototypes, and then tool-only studies.
Third, citation signal and venue strength as a rough indicator of importance.
Fourth, whether the work suggests a realistic semester-scale derivative project.
Fifth, whether the paper exposes meaningful future work rather than presenting a closed result.
Citation counts referenced in this plan are snapshot values from `OpenAlex cited_by_count`, checked on `2026-04-01`.

## Literature Review
### 1. Multiple-Constant Multiplication as a Core Strength-Reduction Technique
`Toward the Multiple Constant Multiplication at Minimal Hardware Cost` [1] is the most directly aligned paper with classical VLSI DSP arithmetic optimization.
It revisits multiple-constant multiplication with an ILP-based formulation tied to a low-level hardware cost model that correlates with FPGA LUT cost.
The key idea is to replace generic multiplication with carefully optimized shift-add networks, including bounded-error variants when exactness is not mandatory.
Its importance comes from both the venue and the continued centrality of constant-coefficient arithmetic in FIR filters, transforms, beamforming, and related DSP blocks.
Its validity is strengthened by the coefficient-to-VHDL flow rather than a purely mathematical presentation.
The main caveat is scalability, since exact optimization methods can become expensive for large coefficient sets.
The future-work signal is strong: pipelined MCM generation, ASIC-aware cost models, and approximation-aware optimization are all natural extensions.

### 2. Task-Parallel Dataflow and Physically Aware Pipelining
`TAPA: A Scalable Task-parallel Dataflow Programming Framework for Modern FPGAs with Co-optimization of HLS and Physical Design` [2] is one of the strongest recent papers for system-level pipelining.
The paper argues that throughput bottlenecks are often driven by communication structure and physical timing rather than operator-level arithmetic alone.
Its key contribution is a task-parallel dataflow model combined with floorplanning-aware compilation that materially improves routability and achievable clock rate.
The work is important because it extends classical pipelining into a graph-level and physically aware setting, which is increasingly how industrial accelerators are built.
Its credibility is supported by evaluation across many designs rather than a single hand-picked benchmark.
The main limitation is that the results are FPGA-centric and may not transfer directly to ASIC methodology.
Future work is clearly implied in automatic partitioning, deeper scheduling integration, and broader backend support.

### 3. Automatic Dataflow Acceleration Beyond Manual Pragmas
`Stream-HLS: Towards Automatic Dataflow Acceleration` [3] strengthens the same theme from a more scheduling-centric angle.
The paper targets a practical weakness of common HLS flows: a correct kernel does not automatically become a globally optimized streaming accelerator.
Its key idea is to move from local pragma tuning toward loop scheduling and graph-level pipelining across kernels.
This matters to the course because it modernizes the notion of iteration bound into a compiler-visible throughput constraint.
The venue is strong, and the direction is relevant to both DSP and accelerator design, although the paper is still very recent.
The main caveat is that long-term impact is not yet fully visible in citation count or downstream adoption.
Its future-work path includes richer design-space exploration, irregular workload handling, and stronger backend portability.

### 4. Composable Accelerator Design as a Codesign Methodology
`Allo: A Programming Model for Composable Accelerator Design` [4] is valuable because it treats accelerator design as a hierarchical composition problem.
Instead of flattening everything into a single kernel, it separates algorithm specification from compute, memory, and communication customizations.
The key idea is not a new datapath primitive, but a design method that preserves structure while still enabling cross-stage optimization.
That is relevant to the final project because the proposed design should not become an unstructured collection of ad hoc RTL blocks.
The paper has a credible impact signal and a strong publication venue for systems and programming-language-guided hardware design.
Its limitation is that it is more methodology-heavy than circuit-heavy, so it must be paired with lower-level architectural papers.
Future work includes physical-design awareness, better DSP support, and richer cost models that include energy and buffering explicitly.

### 5. Structured Parallelism in a Modern Systolic Mapping
`An Integer-Only and Group-Vector Systolic Accelerator for Efficiently Mapping Vision Transformer on Edge` [5] is included not because the final project should become an AI accelerator, but because it demonstrates a strong modern form of structured parallelism.
The paper combines integer-only reformulation with a generalized systolic organization and a careful storage strategy.
Its key lesson is that arithmetic representation and array structure must be chosen together, especially when throughput and edge deployment matter.
The impact signal is strong, and the work is useful as an industry-relevant example of hardware/algorithm co-design that still echoes classical DSP concerns.
Its limitation is workload specificity, since transformer operators are not identical to fixed linear DSP kernels.
The future-work path is still useful: sparse support, mixed precision, and more portable implementations all point toward broader structured accelerators.

### 6. Standards-Driven Codesign in Communications Hardware
`A Generalized Adjusted Min-Sum Decoder for 5G LDPC Codes: Algorithm and Implementation` [6] is the clearest communications case study in the set.
The paper refines the decoding algorithm with hardware cost in mind and pairs it with a memory-conscious architecture that supports real standard configurations.
Its importance lies in showing what algorithm-architecture co-design looks like when the workload is not hypothetical but tied to 5G requirements.
The implementation evidence is strong because the paper reports realistic ASIC-style numbers rather than only abstract complexity claims.
Its main limitation is application specificity, since a standards-bound decoder does not generalize as directly as a streaming linear operator.
Even so, the paper is valuable because it shows how future work emerges at the interface between precision, iteration control, and memory organization.
That style of reasoning transfers directly to many DSP architectures.

### 7. Energy-Efficient Universal Decoding as a Silicon Reference Point
`A Sub-0.8-pJ/bit Universal Soft-Detection Decoder Using ORBGRAND` [7] provides the strongest measured-silicon anchor in the literature set.
The paper is not a generic DSP datapath paper, but it is a compelling example of how a well-chosen algorithm can enable a radically different architecture.
Its key contribution is a universal decoding engine that avoids some of the code-specific structure of traditional decoders while achieving excellent energy efficiency.
The paper matters because it demonstrates that the best co-design results often come from reframing the computational problem rather than merely optimizing a known microarchitecture.
Its validity is high because the evidence comes from a JSSC-level implementation.
The limitation is again scope: short-block decoding is not the same design space as a general-purpose DSP accelerator.
The future-work signal, however, is relevant, especially around scalability, hybrid architectures, and wider workload support.

### 8. Direct DSP Alignment Through Adaptive FIR Architecture
`Optimal Realization of Distributed Arithmetic-Based MAC Adaptive FIR Filter Architecture Incorporating Radix-4 and Radix-8 Computation` [8] is included as a direct bridge back to the earlier FIR context.
The paper combines distributed arithmetic, radix recoding, and efficient partial-product organization to reduce area and delay in adaptive FIR realization.
Its key idea is classical and useful: if the arithmetic structure is known, the datapath should exploit that structure instead of pretending every multiply-accumulate is generic.
This is highly relevant to a Parhi-centered course because it keeps the discussion anchored in DSP rather than drifting entirely into software-defined accelerator methodology.
The limitation is venue strength; it is less authoritative than `TCAS-I`, `TCAD`, or `JSSC`.
Still, it is technically aligned, recent, and useful as a seed for a semester-scale hardware study.
Its future-work direction includes broader adaptive algorithms, larger tap counts, and more rigorous power analysis.

## Cross-Paper Synthesis
Three patterns recur across the literature.
First, strength reduction remains important, but it is no longer sufficient by itself.
The best recent work combines arithmetic reduction with schedule-aware or memory-aware architecture design.
Second, pipelining has moved beyond local retiming.
Modern papers increasingly treat it as a graph-level, task-level, or physically constrained design problem.
Third, industry-relevant hardware design is now frequently shaped by how well an algorithm exposes regularity to the implementation flow.
This matters for DSP because many practical kernels, including filters, transforms, beamforming operators, equalizers, and front-end projection blocks, are structured linear operators.
They sit at exactly the intersection of constant-coefficient arithmetic, parallel processing, and streaming execution.
The literature therefore points away from a narrow decoder-only project and toward a more general accelerator study rooted in DSP structure.

## Selected Project Direction
The screened literature review initially left three viable directions, but the selected path is now `mixed DA/MCM/DSP partitioning for constant-dominant streaming DSP subgraphs`.
This is the narrowest version of the earlier broad linear-operator idea and the one with the strongest remaining research-style niche.

The core claim is not a new arithmetic primitive.
Instead, the project asks how a structured streaming DSP pipeline should be partitioned when some subgraphs are best implemented with exact `DSP/MAC` logic, some with `MCM/CSE` shift-add structures, and some with `distributed arithmetic`.
The contribution therefore sits in the mapping logic and in the shared evaluation flow, not in inventing one more optimized FIR block.

This direction remains closely aligned with the course because it directly uses strength reduction, pipelining, parallel processing, and algorithm-architecture co-design.
At the same time, it is broader than the midterm FIR assignment because the target is no longer a single filter architecture, but a multi-stage streaming pipeline whose stages can legitimately prefer different hardware styles.

The most credible implementation strategy is to keep the scope small and concrete.
One or two representative streaming pipelines should be used as case studies, with at least one pipeline containing more than one constant-dominant stage so the mixed-mode assignment problem is real rather than artificial.
The final report should show where each realization style wins, where it loses, and how those break-even points depend on coefficient structure, updateability, and throughput targets.

## Evaluation Strategy
The design should be evaluated with both algorithmic and hardware metrics.
Algorithmic metrics should include numerical error or signal-quality impact when approximate arithmetic is used.
Hardware metrics should include area, clock frequency, throughput, latency, and if possible estimated power or energy.
At least one comparison should explicitly isolate the gain from arithmetic restructuring alone.
Another should isolate the gain from pipeline and task decomposition alone.
If time permits, the strongest demonstration would include a small design-space study over tap count, coefficient structure, or parallel factor.
The project should also document where the optimized architecture stops paying off.
That negative result is often as informative as the positive one.

## Immediate Next Step
The immediate next step is to turn the selected A1 direction into one tightly scoped execution plan.
That means choosing a representative streaming DSP case study, defining a small set of stage features that drive `DSP/MAC` versus `MCM/CSE` versus `DA` selection, and implementing one exact baseline plus one or two mixed-mode variants.
The project should then compare those variants under a shared metric set so that the result reads as a disciplined mapping study rather than as a loose collection of arithmetic experiments.

## References
[1] O. Gustafsson and H. Johansson, "Toward the Multiple Constant Multiplication at Minimal Hardware Cost," `IEEE Transactions on Circuits and Systems I`, 2023. DOI: `10.1109/TCSI.2023.3241859`.
[2] Y. Liang et al., "TAPA: A Scalable Task-parallel Dataflow Programming Framework for Modern FPGAs with Co-optimization of HLS and Physical Design," `ACM Transactions on Reconfigurable Technology and Systems`, 2023. DOI: `10.1145/3609335`.
[3] X. Chen et al., "Stream-HLS: Towards Automatic Dataflow Acceleration," `Proceedings of the ACM/SIGDA FPGA Symposium`, 2025. DOI: `10.1145/3706628.3708878`.
[4] Y. Zhao et al., "Allo: A Programming Model for Composable Accelerator Design," `Proceedings of the ACM on Programming Languages`, 2024. DOI: `10.1145/3656401`.
[5] C. Zhang et al., "An Integer-Only and Group-Vector Systolic Accelerator for Efficiently Mapping Vision Transformer on Edge," `IEEE Transactions on Circuits and Systems I`, 2023. DOI: `10.1109/TCSI.2023.3312775`.
[6] S. B. Kor et al., "A Generalized Adjusted Min-Sum Decoder for 5G LDPC Codes: Algorithm and Implementation," `IEEE Transactions on Circuits and Systems I`, 2024. DOI: `10.1109/TCSI.2024.3368056`.
[7] K. R. Duffy et al., "A Sub-0.8-pJ/bit Universal Soft-Detection Decoder Using ORBGRAND," `IEEE Journal of Solid-State Circuits`, 2024. DOI: `10.1109/JSSC.2024.3502240`.
[8] G. Subha and R. Veeramani, "Optimal Realization of Distributed Arithmetic-Based MAC Adaptive FIR Filter Architecture Incorporating Radix-4 and Radix-8 Computation," `Electronics`, 2024. DOI: `10.3390/electronics13173551`.
