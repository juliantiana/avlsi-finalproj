# A1 vs C vs D Decision Memo

## Purpose
This memo compares the three strongest remaining project directions in one place.
It is meant to make final selection easier and to give another reviewer or model a compact, decision-oriented view of the project space.

## Candidates
1. `A1`: `Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`
2. `C`: `Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`
3. `D`: `Adaptive Computational-Storage Compression Pipeline`

## At-a-Glance Comparison

| Category | A1 | C | D |
| --- | --- | --- | --- |
| Core identity | Research-style mapping study | DSP application study | Product-facing hardware datapath |
| Distance from midterm | Medium | Medium-high | High |
| DSP alignment | High | Very high | Medium |
| Novelty plausibility | Highest of the three | Good if narrowed well | Good in the control/datapath layer |
| Implementation risk | Medium-high | Medium | Medium |
| GitHub clarity | Medium | High | Very high |
| Best audience fit | Research-minded reviewer | DSP/hardware reviewer | Hiring manager / product reviewer |

## Proposal A1
Title:
`Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`

### Scope
A1 is a mapping and architecture-selection project.
The project starts from a streaming DSP pipeline with several stages, identifies constant-dominant subgraphs, and decides which subgraphs should be implemented with exact `DSP/MAC`, `MCM/CSE`, or `distributed arithmetic`.
The scope stays manageable if it uses one or two pipeline case studies rather than trying to become a full compiler.

### Likely RTL Blocks
1. streaming input/output wrapper
2. exact `MAC` baseline block
3. `MCM/CSE` block generator or hand-instantiated optimized stage
4. `DA` block for one selected constant-heavy stage
5. stage-selection or comparison harness
6. counters for latency, throughput, and utilization-oriented measurements

### Evaluation Metrics
1. LUT / FF / DSP / BRAM usage
2. clock frequency
3. throughput and latency
4. pipeline depth and buffering cost
5. break-even points versus coefficient structure and updateability
6. optional numerical error if approximation is introduced

### Difficulty
`Medium-high`
The hard part is not writing one datapath.
The hard part is making the comparison honest and showing a real selection method instead of an obvious conclusion.

### GitHub Presentation Strength
`Medium to high`
It can look very strong if the repo clearly explains the mapping problem, the cost model, and the case-study results.
It is less immediately intuitive than C or D, so the documentation has to carry more of the story.

### Best Reason To Choose It
Choose A1 if the project should look like a small research contribution.
It is the strongest option if the goal is to show hardware design judgment and careful tradeoff reasoning.

### Main Risk
If the scope becomes too broad, A1 starts sounding like existing framework or generator work.
If the case study is too close to the earlier FIR assignment, it also loses distinctiveness.

## Proposal C
Title:
`Structure-Aware Beamforming Datapaths Under Weight-Update and Fixed-Point Constraints`

### Scope
C is a concrete DSP application project.
The project would implement and compare beamforming datapaths under a specific array and weight model, such as a `ULA` or codebook-based beam set.
The scope should be constrained by fixing antenna count, beam count, precision, and weight-update regime early.

### Likely RTL Blocks
1. antenna-sample input staging
2. weight storage or codebook ROM
3. dense `MAC` beamforming core
4. strength-reduced or partially shared-subexpression beamforming core
5. optional `DA` core for fixed-weight cases
6. multi-beam accumulation / reuse path if included
7. fixed-point output and comparison harness

### Evaluation Metrics
1. LUT / FF / DSP / BRAM usage
2. clock frequency
3. throughput per beam or per output vector
4. latency
5. mainlobe pointing error
6. sidelobe change or gain error
7. optional SNR / EVM / array-gain metrics
8. sensitivity to weight update rate and fixed-point width

### Difficulty
`Medium`
The datapath is more concrete than A1, and the application is easier to reason about.
The real challenge is staying narrow enough that the project does not become a generic beamforming engine.

### GitHub Presentation Strength
`High`
Beamforming gives clean visuals, concrete hardware blocks, and application-level plots.
It is easier to explain than A1 while still looking technically serious.

### Best Reason To Choose It
Choose C if the project should stay clearly inside DSP while still being distinct from the midterm.
It has the best balance between technical depth and easy explainability.

### Main Risk
If it is framed too generally, it collides with existing beamforming hardware literature.
The beamforming scenario must be specific enough that the hardware question stays sharp.

## Proposal D
Title:
`Adaptive Computational-Storage Compression Pipeline`

### Scope
D is a product-oriented streaming hardware project inspired by computational-storage systems.
The project would model the critical inline path of a storage datapath: compressibility estimation, compression or bypass selection, metadata handling, and read-path decompression.
It should avoid trying to become a full SSD controller or full storage stack.

### Likely RTL Blocks
1. request / block front end
2. block segmenter or packetizer
3. compressibility estimator
4. simple compression core
5. bypass path
6. metadata formatter / table
7. decompression path
8. scheduler and flow-control logic
9. counters for throughput, latency, and compression effectiveness

### Evaluation Metrics
1. LUT / FF / BRAM / DSP usage
2. clock frequency
3. sustained throughput
4. added write/read latency
5. compression ratio or effective-capacity gain
6. bypass accuracy or policy usefulness
7. queueing or tail-latency sensitivity under mixed traffic

### Difficulty
`Medium`
The main challenge is keeping the compression algorithm simple enough that the architecture study remains the focus.
The project becomes harder if the control policy or storage model grows too elaborate.

### GitHub Presentation Strength
`Very high`
It has the clearest product story, the cleanest block-diagram narrative, and the strongest separation from the midterm.
It is easy to visualize and explain to non-specialist reviewers.

### Best Reason To Choose It
Choose D if the project should read like a product-inspired hardware design with obvious industry relevance.
It is the best fit for a portfolio story aimed at hiring managers.

### Main Risk
It is less directly tied to textbook DSP than A1 or C.
The report and implementation need to keep the focus on hardware datapath design rather than broad storage systems discussion.

## Practical Ranking

### If the goal is strongest research-style differentiation
1. `A1`
2. `C`
3. `D`

### If the goal is clearest DSP-centered project
1. `C`
2. `A1`
3. `D`

### If the goal is strongest GitHub / hiring-manager story
1. `D`
2. `C`
3. `A1`

## Final Selection Heuristic
Choose `A1` if the final report should emphasize method, mapping logic, and architecture tradeoffs.
Choose `C` if the final report should emphasize a recognizable DSP system with both hardware and signal-quality evaluation.
Choose `D` if the final report should emphasize a modern product-facing architecture problem with a strong story and clean differentiation from the midterm.

## Current Recommendation
If the choice must optimize for a balance of originality, technical depth, and readability, `C` is the safest overall option.
If the choice must optimize for research-style distinction, `A1` is strongest.
If the choice must optimize for portfolio impact and industry framing, `D` is strongest.
