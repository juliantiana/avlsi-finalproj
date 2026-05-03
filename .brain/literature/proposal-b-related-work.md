# Proposal B Related Work and Novelty Risk

## Proposal Under Review
`Polyphase filter-bank or channelizer architecture study` for DSP/VLSI hardware.

## Search Goal
Determine whether a polyphase filter-bank or channelizer project can plausibly claim architectural novelty, or whether it should instead be framed as a careful comparison/benchmarking study.

## Search Scope
The search emphasized `2020-2026` recent work but reached further back where classical channelizer prior art is dense and directly relevant.
The main topics were PFB/FFT channelizers, FPGA/ASIC implementations, reconfigurable or nonuniform channelizers, multiplierless/IFIR/FRM-based reductions, and multirate hardware design.

## Closest Prior Work

### 1. Design and FPGA Implementation of a Polyphase Filter Bank Channelizer for UWB Radio Astronomy
Year/Venue: `2025`, `URSI AP-RASC`
DOI: `10.46620/ursiaprasc25/ygxh7489`
Why it matters:
This is a recent, direct FPGA PFB channelizer implementation for a real application.
It weakens any claim that FPGA PFB channelization itself is an open hardware topic.
Evidence quality: medium.

### 2. Reconfigurable Frequency Response Masking Multi-MAC Filters for Software Defined Radio Channelization
Year/Venue: `2024`, `Electronics`
DOI: `10.3390/electronics13214211`
Why it matters:
This paper is directly about channelization hardware with both FPGA and ASIC results.
It occupies the design space of reconfigurable, hardware-efficient SDR channelizers and shows that even recent work is still actively exploring this area.
Evidence quality: strong.

### 3. A Low-Complexity Multiplier-Less Filter Bank Based on Modified IFIR for the SDR Channelizer
Year/Venue: `2023/2024`, `IETE Journal of Research`
DOI: `10.1080/03772063.2023.2206371`
Why it matters:
This is a direct overlap with multiplierless channelizer hardware and coefficient-optimization-driven cost reduction.
It strongly reduces novelty for any proposal centered only on low-complexity filter-bank realization.
Evidence quality: medium-strong.

### 4. Design of Reconfigurable Multiplier-Less Filter Structure Based on IFIR for Digital Channelizer
Year/Venue: `2023`, `AEU - International Journal of Electronics and Communications`
DOI: `10.1016/j.aeue.2023.154904`
Why it matters:
This is further direct evidence that reconfigurable multiplierless channelizer literature is still active.
A project framed only around reconfigurable low-cost digital channelization would collide with existing work.
Evidence quality: strong.

### 5. Implementation of Efficient FIR Filter Architectures Using Distributed Arithmetic Computation for Digital Channelizer of SDR
Year/Venue: `2022`, `Research Square preprint`
DOI: `10.21203/rs.3.rs-1724960/v1`
Why it matters:
Even though the evidence quality is lower because it is a preprint, the topic overlap is very high.
This matters because it indicates that DA-driven channelizer FIR optimization has also been directly explored.
Evidence quality: low-medium.

### 6. Generalized Polyphase Digital Channelizer
Year/Venue: `2021`, `IEEE Transactions on Circuits and Systems II`
DOI: `10.1109/TCSII.2021.3069887`
Why it matters:
This is strong architecture-level prior art on generalized polyphase channelization itself.
A project claiming a generally new polyphase channelizer decomposition would need to be much more specific to avoid collision.
Evidence quality: strong.

### 7. Oversampled Filter Bank Channelizer for Cryogenic Detectors
Year/Venue: `2021`, `Review of Scientific Instruments`
DOI: `10.1063/5.0035449`
Why it matters:
This is another direct FPGA implementation with clear multirate/filter-bank structure.
It reinforces the point that FPGA PFB channelizers are not a fresh problem statement.
Evidence quality: strong.

### 8. Implementation of a Polyphase Filter Bank Channelizer on a Zynq FPGA
Year/Venue: `2020`, `IEEE CAE`
DOI: `10.1109/CAE48787.2020.9046377`
Why it matters:
This is the clearest direct baseline against any semester project whose main claim is just implementation of a PFB channelizer.
Evidence quality: medium.

### 9. Reconfigurable Low Area Complexity Filter Bank Architecture Based on Frequency Response Masking for Nonuniform Channelization in Software Radio Receivers
Year/Venue: `2011`, `IEEE Transactions on Aerospace and Electronic Systems`
DOI: `10.1109/TAES.2011.5751255`
Why it matters:
This older but strong prior art shows that low-area and reconfigurable nonuniform channelizers are also mature topics.
Evidence quality: strong.

### 10. Low-Complexity Filter Bank Channelizer for Wideband Receivers Using Minimum Adder Multiplier Blocks
Year/Venue: `2004`, `IEEE ICC`
DOI: `10.1109/ICC.2004.1313021`
Why it matters:
This is a direct challenge to novelty claims around MCM/minimum-adder-based channelizer reduction.
It shows that even this exact line of optimization has deep roots.
Evidence quality: medium-strong.

### 11. A Multistage Filterbank-Based Channelizer and Its Multiplier-Less Realization
Year/Venue: `2002`, `IEEE ISCAS`
DOI: `10.1109/ISCAS.2002.1010252`
Why it matters:
This is direct older evidence that multiplierless channelizers have long been explored.
Evidence quality: medium-strong.

### 12. On the Relationship Between Multirate Polyphase FIR Filters and Windowed, Overlapped, FFT Processing
Year/Venue: `1989`, `Asilomar`
DOI: `10.1109/ACSSC.1989.1200838`
Why it matters:
This is foundational and makes clear that the basic PFB/FFT conceptual structure is old and well understood.
Evidence quality: foundational.

## Novelty Verdict
Proposal B is `likely already done` if framed as a new polyphase filter-bank or channelizer architecture.
The prior art is dense on PFB channelizers, FPGA implementations, multiplierless reductions, IFIR/FRM strategies, and reconfigurable channelization.

## What Is Not Defensible As Novelty
1. Implementing a PFB channelizer on FPGA.
2. Comparing a few filter-bank resource numbers without hard constraints.
3. Using MCM or DA to reduce a channelizer FIR bank.
4. Claiming a reconfigurable SDR channelizer as a new idea.

## What Could Still Be Worth Doing
The contribution would have to shift from architectural novelty to `rigorous comparative evaluation`.
Examples:
1. a fixed-spec comparison of PFB-FFT, FRM, IFIR, and DA/MCM implementations,
2. a quantization-aware study of alias rejection and hardware cost,
3. a DSP-slice-minimized architecture study under explicit FPGA limits,
4. a reproducible benchmarking and verification framework.

## Recommendation
Proposal B is still a good engineering project, but it is the weakest choice if novelty matters.
It should be used only if the goal is a high-quality implementation study rather than a plausibly open-ended research direction.
