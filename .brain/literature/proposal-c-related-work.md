# Proposal C Related Work and Novelty Risk

## Proposal Under Review
`Strength-reduced beamforming or structured matrix-vector engine` for communications, radar, or sensing hardware.

Second-pass note:
The current narrowed framing is `Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`.
The broad search in this file still applies, but the current live claim is the narrower cross-layer combination of structured weights, update-rate constraints, and beam-quality-aware hardware comparison.

## Search Goal
Determine whether a beamforming-centered project can be made more specific and defensible than a generic matrix-vector or DSP accelerator.

## Search Scope
The search covered roughly `2005-2026`, with emphasis on recent FPGA/ASIC beamforming hardware, resource-efficient matrix-vector engines, distributed arithmetic, constant-matrix optimization, and fixed-point beamforming implementation tradeoffs.

## Closest Prior Work

### 1. A Reconfigurable Digital Beamformer Implemented on a Field-Programmable Gate Array for Real-Time and Resource-Efficient Direction-of-Arrival Estimation
Year/Venue: `2025`, `Sensors`
DOI: `10.3390/s25082497`
Why it matters:
This is a direct recent beamforming FPGA implementation with reconfiguration, weight memory, and real-time framing.
It strongly reduces novelty for any general claim of a resource-efficient FPGA beamformer.
Evidence quality: high.

### 2. A Digital Beamforming Receiver Architecture Implemented on a FPGA for Space Applications
Year/Venue: `2024`, preprint associated with `Microprocessors and Microsystems`
ArXiv: `10.48550/arXiv.2405.18992`
Why it matters:
This paper shows that algorithmic reorderings inside the signal flow can materially reduce hardware burden.
It is important because it shifts the beamforming novelty question away from raw multiplier count and toward structural signal-flow co-design.
Evidence quality: medium.

### 3. Most Resource Efficient Matrix Vector Multiplication on FPGAs
Year/Venue: `2023`, `IEEE Access`
DOI: `10.1109/ACCESS.2023.3234622`
Why it matters:
This is strong direct prior art for structured matrix-vector acceleration on FPGA.
Any beamforming engine framed too generically as a matrix-vector block will collide with this literature.
Evidence quality: high.

### 4. da4ml: Distributed Arithmetic for Real-Time Neural Networks on FPGAs
Year/Venue: `2025`, `ACM TRETS`
DOI: `10.1145/3777387`
Why it matters:
The application is ML rather than beamforming, but the hardware problem is still constant matrix-vector multiplication with distributed arithmetic.
This makes it relevant negative evidence against novelty claims around DA-based structured MVM engines.
Evidence quality: high for engine overlap.

### 5. A Heuristic for the Constant Matrix Multiplication Problem
Year/Venue: `2016`, book chapter
DOI: `10.1007/978-3-658-13323-8_6`
Why it matters:
This is direct prior art for optimizing constant matrix multiplication through generalized MCM-style reasoning.
It is especially important if Proposal C relies on static or slowly varying beamforming weights.
Evidence quality: medium.

### 6. Towards a Universal FPGA Matrix-Vector Multiplication Architecture
Year/Venue: `2012`, `FCCM`
DOI: `10.1109/FCCM.2012.12`
Why it matters:
This is direct framework-level prior art for reusable MVM hardware on FPGA.
It reduces novelty for any claim centered on "universal" or broadly reusable matrix-vector hardware.
Evidence quality: high.

### 7. Some Optimizations of Hardware Multiplication by Constant Matrices
Year/Venue: `2005`, `IEEE Transactions on Computers`
DOI: `10.1109/TC.2005.168`
Why it matters:
This is foundational prior art for strength-reduced constant matrix multiplication.
No project in this space should imply that coefficient-shared constant-matrix reduction is new.
Evidence quality: high.

### 8. Applications of Distributed Arithmetic to Digital Signal Processing: A Tutorial Review
Year/Venue: `1989`, `IEEE ASSP Magazine`
DOI: `10.1109/53.29648`
Why it matters:
This is foundational prior art for DA-based constant-coefficient computation.
It remains relevant because beamforming with fixed or slowly updated weights can map naturally onto DA.
Evidence quality: foundational.

### 9. An FPGA-Based MVDR Beamformer Using Dichotomous Coordinate Descent Iterations
Year/Venue: `2007`, `IEEE ICC`
DOI: `10.1109/ICC.2007.422`
Why it matters:
This is direct beamforming hardware prior art that already uses algorithm-hardware co-design to reduce computational burden.
Evidence quality: high.

### 10. Radio-Frequency Beamforming Using Systolic FPGA-Based Two Dimensional IIR Space-Time Filters
Year/Venue: `2010`, book chapter
DOI: `10.5772/8250`
Why it matters:
This is direct older evidence that systolic and streaming beamforming architectures have already been explored.
Evidence quality: medium.

## Novelty Verdict
Proposal C is `partially done` if framed too broadly.
The prior art is dense on beamforming hardware, constant-matrix/vector acceleration, distributed arithmetic, and systolic realizations.
The proposal remains more defensible than Proposal B because beamforming introduces domain-specific structure that can still be exploited in a sharper way.

## Strongest Surviving Gap
The best surviving angle is not generic beamforming hardware, but `beamforming-specific structured constant-matrix/vector acceleration` under realistic constraints.
Useful distinguishing axes are:
1. weight update rate,
2. multi-beam reuse,
3. steering-vector structure,
4. beam-quality-aware fixed-point or approximation tradeoffs.

## What Could Make Proposal C Strong
1. Restrict the weights to a structured family such as ULA steering vectors or codebook beams.
2. Compare dense MAC, DA, and MCM/shared-subexpression versions under the same beam-quality metrics.
3. Explicitly study when strength reduction stops being useful as weights become more dynamic.
4. Reuse partial sums across nearby beams or simultaneous beams.

## Recommendation
Proposal C is viable if narrowed to beamforming-specific structure and evaluation metrics.
It is weaker than a carefully narrowed Proposal A on generality, but stronger than Proposal B on novelty potential.

## Second-Pass Verdict
A later targeted pass did not uncover a paper that explicitly combines structured beam/codebook constraints, weight-update-rate as a first-class hardware variable, fixed-point beam-quality analysis, and direct comparison between dense MAC and strength-reduced or DA-like realizations in one unified design study.
That integrated framing remains the most defensible niche for Proposal C.
