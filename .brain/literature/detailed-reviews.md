# Detailed Annotated Reviews

This file expands the paper notes beyond the compressed public plan.
The reviews below emphasize summary, key idea, importance, validity, limitations, and future-work signals.

## [1] Toward the Multiple Constant Multiplication at Minimal Hardware Cost
Citation: O. Gustafsson and H. Johansson, `IEEE Transactions on Circuits and Systems I`, 2023.
DOI: `10.1109/TCSI.2023.3241859`.

Summary:
This paper revisits multiple-constant multiplication, one of the most classical arithmetic optimization problems in VLSI DSP.
It formulates the design problem using an ILP-based search tied to a one-bit-adder cost model and supports both exact and bounded-error implementations.
Unlike many arithmetic optimization papers, it also connects the optimization step to generated VHDL, which makes it much more useful from a hardware design perspective.

Key idea:
If coefficients are fixed, hardware should exploit that fact aggressively through shift-add sharing rather than defaulting to separate multipliers.
The paper's contribution is not only better arithmetic sharing, but a more realistic hardware-cost objective during optimization.

Importance and validity:
The topic is foundational to FIR filters, DCT-style transforms, beamforming, and other structured linear DSP kernels.
The venue is strong, the problem is classical but still relevant, and the link to generated hardware improves confidence in practical applicability.
The citation count is healthy for a recent arithmetic paper.

Limitations:
ILP-based optimality can become computationally expensive as the coefficient set grows.
The cost model is helpful, but FPGA-correlated cost is not identical to ASIC cost.

Future work:
The most interesting extensions are pipelined MCM generation, multi-objective optimization with timing awareness, and bounded-error arithmetic that is co-optimized with signal-quality constraints.

Project implication:
This paper is the best arithmetic anchor for a DSP-centered final project.

## [2] TAPA: A Scalable Task-parallel Dataflow Programming Framework for Modern FPGAs with Co-optimization of HLS and Physical Design
Citation: Y. Liang et al., `ACM Transactions on Reconfigurable Technology and Systems`, 2023.
DOI: `10.1145/3609335`.

Summary:
TAPA presents a task-parallel dataflow framework that co-optimizes HLS compilation with coarse-grained floorplanning.
The main result is practical rather than purely conceptual: task partitioning and physically aware compilation can significantly improve routability and clock rate on modern FPGA platforms.
This matters because many accelerator bottlenecks are caused by global structure and timing closure rather than local operator inefficiency.

Key idea:
Represent the accelerator as communicating tasks rather than as one flattened kernel, then use compilation and placement decisions that respect that decomposition.

Importance and validity:
This paper is one of the clearest demonstrations that system-level pipeline structure matters.
It has a strong venue, a credible citation signal, and evaluation across a nontrivial design set.
The open-source and tooling angle also makes the work more influential than a single one-off architecture paper.

Limitations:
The evaluation is mainly FPGA-based and especially relevant to large devices.
The gains depend on the workload being naturally expressible in task-parallel dataflow form.

Future work:
More automatic partitioning, better pipeline balancing, and stronger support for smaller devices or alternative backends are all promising.

Project implication:
Even if the final project is written in RTL rather than TAPA, its architecture can still borrow the task-decomposition mindset.

## [3] Stream-HLS: Towards Automatic Dataflow Acceleration
Citation: X. Chen et al., `ACM/SIGDA FPGA Symposium`, 2025.
DOI: `10.1145/3706628.3708878`.

Summary:
This paper targets a widespread practical problem in HLS workflows: converting a correct kernel into a globally efficient streaming accelerator still requires significant manual intervention.
It emphasizes loop scheduling and graph-level pipelining across kernels rather than treating acceleration as a collection of isolated local pragmas.
The result is a modern view of throughput-oriented accelerator design that aligns well with iteration-bound thinking from DSP scheduling.

Key idea:
The pipeline should be optimized at the task graph level, not only inside individual loops.

Importance and validity:
The venue is appropriate and the direction is highly relevant to both DSP and accelerator design.
Its citation signal is modest only because the paper is very recent.
The idea is conceptually strong even before large citation accumulation.

Limitations:
Recent compiler papers can look better than they are if evaluation stays on workloads that fit the intended abstraction well.
Longer-term impact still needs more community adoption.

Future work:
Irregular kernels, tighter physical design integration, and stronger automatic design-space exploration all remain open.

Project implication:
This paper supports the decision to compare local pipelining with more explicit stream partitioning in the final project.

## [4] Allo: A Programming Model for Composable Accelerator Design
Citation: Y. Zhao et al., `Proceedings of the ACM on Programming Languages`, 2024.
DOI: `10.1145/3656401`.

Summary:
Allo proposes a composable model for accelerator design that keeps compute, memory, and communication structure explicit and hierarchical.
Its main value is organizational: it enables cross-stage optimization without losing the design boundaries that make complex accelerators understandable.
That makes it useful as a design method even when the final implementation is not written in the Allo framework itself.

Key idea:
Treat accelerator customization as composition of structured transformations rather than as a flat optimization problem.

Importance and validity:
The venue is strong, the citation signal is already respectable, and the idea solves a real design maintainability problem.
This paper is more about design methodology than one datapath, but that is still important for a GitHub-facing final project.

Limitations:
Methodology papers can overstate the practical benefit if the compiler or backend does most of the hard work only on selected benchmarks.
The paper also needs a hardware-oriented companion when used in a literature synthesis.

Future work:
Physical-design awareness, DSP streaming support, and richer cost models are natural next steps.

Project implication:
The final project documentation should preserve clean architectural boundaries instead of becoming one overgrown block diagram.

## [5] An Integer-Only and Group-Vector Systolic Accelerator for Efficiently Mapping Vision Transformer on Edge
Citation: C. Zhang et al., `IEEE Transactions on Circuits and Systems I`, 2023.
DOI: `10.1109/TCSI.2023.3312775`.

Summary:
This paper co-designs an integer-only representation with a group-vector systolic array and storage strategy for edge deployment of transformer inference.
The workload is outside classical DSP, but the structural lesson is useful: regularity in representation and mapping can be worth as much as raw operator optimization.
Its strong citation signal reflects both modern application relevance and solid implementation detail.

Key idea:
Choose arithmetic format and array structure together so that the workload maps cleanly to the hardware.

Importance and validity:
The venue is strong, the paper is industry-relevant, and it offers a concrete example of co-design that does not reduce to simple RTL tuning.

Limitations:
The workload specificity matters.
Not every DSP operator looks like attention or matrix-heavy inference.

Future work:
Sparse support, variable input sizes, mixed precision, and broader deployment targets.

Project implication:
The final project can borrow the notion of structured parallelism without inheriting the entire AI workload.

## [6] A Generalized Adjusted Min-Sum Decoder for 5G LDPC Codes: Algorithm and Implementation
Citation: S. B. Kor et al., `IEEE Transactions on Circuits and Systems I`, 2024.
DOI: `10.1109/TCSI.2024.3368056`.

Summary:
This paper refines adjusted min-sum decoding for 5G LDPC codes with explicit concern for hardware efficiency and memory cost.
It is a valuable case study because it is tied to a real standard and reports strong implementation numbers in a realistic process node.
The work shows what codesign looks like when the target is not an academic benchmark but a deployed communications workload.

Key idea:
Approximate the algorithm carefully enough to retain performance while making the architecture materially cheaper and faster.

Importance and validity:
The venue is strong and the reported implementation data are substantial.
The paper is especially useful as evidence that algorithmic approximation and memory architecture must often be designed together.

Limitations:
The design is specific to 5G-style LDPC decoding and does not directly generalize to arbitrary DSP blocks.

Future work:
Adaptive iteration control, precision scaling, and memory-system refinement.

Project implication:
The paper is less about using LDPC directly and more about learning how to make hardware-aware approximation arguments.

## [7] A Sub-0.8-pJ/bit Universal Soft-Detection Decoder Using ORBGRAND
Citation: K. R. Duffy et al., `IEEE Journal of Solid-State Circuits`, 2024.
DOI: `10.1109/JSSC.2024.3502240`.

Summary:
This measured-silicon paper presents a universal soft-detection decoder with extremely strong energy numbers for short blocks.
Its biggest lesson is conceptual: when the algorithm is reframed correctly, the resulting architecture can be dramatically simpler or more efficient than traditional specialized approaches.
That makes it a strong co-design reference even outside coding theory.

Key idea:
Use a universal decoding approach that reduces the need for deeply code-specific datapaths.

Importance and validity:
This is the highest-confidence paper in the set from an evidence standpoint because it includes silicon-quality validation.
Its impact signal is also helped by the strong precursor visibility.

Limitations:
The scope is narrower than a general DSP accelerator and focuses on short-block decoding.

Future work:
Longer blocks, broader code families, and hybrid architectures.

Project implication:
The final project should stay alert to algorithm reformulations that change architecture class entirely, not only micro-optimizations.

## [8] Optimal Realization of Distributed Arithmetic-Based MAC Adaptive FIR Filter Architecture Incorporating Radix-4 and Radix-8 Computation
Citation: G. Subha and R. Veeramani, `Electronics`, 2024.
DOI: `10.3390/electronics13173551`.

Summary:
This paper returns to very course-aligned ground by optimizing adaptive FIR realization through distributed arithmetic and radix recoding.
It is a useful bridge because it ties directly to filter structures while still discussing architectural reduction in a modern publication window.
The venue is not top tier, but the technical subject is close enough to the course core that it remains worth keeping in the internal notes.

Key idea:
Exploit arithmetic regularity in adaptive FIR computation so the datapath does not pay full generic MAC cost.

Importance and validity:
This is not the strongest paper in the set by venue, but it is one of the strongest by immediate topical overlap with the course.
It is therefore better used as a supporting paper than as the sole anchor.

Limitations:
Claims should be read carefully against the chosen baseline because percentage improvements in this venue class can depend strongly on setup.

Future work:
Larger filters, wider adaptive algorithm coverage, and more rigorous power measurements.

Project implication:
This paper is the cleanest route back from modern literature to a DSP-native implementation candidate.
