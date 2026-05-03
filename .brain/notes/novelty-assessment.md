# Cross-Proposal Novelty Assessment

## Important Caveat
Literature search cannot prove that an idea has never been done before.
What it can do is reduce the risk of obvious duplication by identifying whether the proposal collides with strong, direct prior art.

## Ranking by Novelty Potential
1. `Proposal A1`, the narrowed version of Proposal A.
2. `Proposal C`, if made beamforming-specific and structure-aware.
3. `Proposal D`, if kept hardware-centered rather than drifting into broad storage systems.
4. `Proposal B`, which is best treated as a comparison study rather than a new architecture claim.

## Proposal A1 Verdict
`Partially represented`, but the narrowed subgraph-level mixed `DA/MCM/DSP` mapping problem still looks open enough.
Weak framing: broad unified linear-operator framework.
Strong framing: mixed-mode mapping of constant-dominant streaming DSP subgraphs under one cost model and one streaming contract.

## Proposal B Verdict
`Likely already done` if the claim is a new polyphase filter-bank or channelizer architecture.
Weak framing: new channelizer design.
Strong framing: reproducible and tightly constrained comparative evaluation of existing channelizer styles.

## Proposal C Verdict
`Partially represented`, but still usable if the project exploits beamforming-specific matrix structure, multi-beam reuse, or update-aware design tradeoffs.
Weak framing: efficient beamforming engine.
Strong framing: structure-aware beamforming datapath with beam-quality-aware hardware comparison.

## Proposal D Verdict
`Adjacent to existing work`, but not clearly represented in open literature in the exact adaptive controller/datapath framing.
Weak framing: computational storage with compression.
Strong framing: adaptive estimator-plus-bypass-plus-scheduler hardware pipeline for computational storage.

## Best Recommendation Right Now
If the goal is the strongest GitHub-facing final project with a plausible research gap, use Proposal `A1`.
If the goal is the most application-grounded DSP topic, use Proposal C and commit to a concrete beamforming scenario.
If the goal is strongest product relevance and distance from the midterm, use Proposal D.
If the goal is implementation clarity over novelty, Proposal B remains technically solid.

## Suggested Narrowed Titles
Proposal A1:
`Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`

Proposal C:
`Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`

Proposal D:
`Adaptive Computational-Storage Compression Pipeline`

Proposal B:
`A Constraint-Driven Comparison of Channelizer Architectures for FPGA and ASIC DSP Front Ends`
