# Manual Search Checklist

## Why This Exists
The current repo already contains a broad and proposal-specific literature search.
This file captures the remaining blind spots where manual checking is still useful.
The goal is not only novelty screening, but also avoiding accidental overclaiming or reuse too close to existing work.

## Important Limitation
No literature search can prove that an idea has never been done before.
What manual search can do is lower the risk of obvious overlap in places that are harder to cover automatically.

## Main Blind Spots Worth Checking Manually
1. `Google Scholar` results that include theses, dissertations, workshop papers, and obscure conference items not always indexed cleanly elsewhere.
2. `IEEE Xplore` and `ACM DL` advanced keyword searches with exact field filters and citation chaining.
3. `Google Patents`, `Lens`, `USPTO`, or `WIPO` for patent and patent-application overlap.
4. `GitHub` and university project pages for open-source or course-project implementations that never became papers.
5. Non-English literature or papers using different terminology than the obvious keywords.
6. Vendor app notes and technical reports from `AMD/Xilinx`, `Intel/Altera`, `MathWorks`, and DSP IP vendors.

## Proposal A1 Queries
Use these for `Mixed DA/MCM/DSP Partitioning for Constant-Dominant Streaming DSP Subgraphs`.

### Google Scholar / IEEE / ACM
1. `"streaming DSP" FPGA generator MCM distributed arithmetic`
2. `"linear operator" FPGA streaming accelerator generator`
3. `"constant matrix multiplication" FPGA generator distributed arithmetic`
4. `"FIR generator" FPGA MCM distributed arithmetic pipelined`
5. `"mixed-mode synthesis" DSP hardware`
6. `"task-partitioned" FPGA DSP pipeline`
7. `SPIRAL FIR generator multiplierless`
8. `FloPoCo DSP pipeline generator`
9. `PAGSuite constant matrix multiplication FPGA`
10. `"streaming linear algebra" FPGA framework`

### Patent Searches
1. `streaming DSP accelerator generator`
2. `constant coefficient hardware synthesis`
3. `distributed arithmetic generator FPGA`
4. `constant matrix multiplication hardware`
5. `mixed mode arithmetic accelerator`

## Proposal B Queries
Use these for `channelizer` or `polyphase filter-bank` work.

### Google Scholar / IEEE / ACM
1. `"polyphase filter bank" FPGA channelizer`
2. `PFB FFT channelizer FPGA ASIC`
3. `multiplierless channelizer FPGA`
4. `IFIR channelizer hardware`
5. `FRM channelizer FPGA`
6. `distributed arithmetic channelizer`
7. `nonuniform channelizer FPGA`
8. `reconfigurable channelizer ASIC`
9. `"polyphase digital channelizer"`
10. `"wideband receiver" filter bank channelizer hardware`

### Patent Searches
1. `polyphase channelizer FPGA`
2. `software defined radio channelizer hardware`
3. `filter bank channelizer ASIC`
4. `multiplierless channelizer`

## Proposal C Queries
Use these for `beamforming` or `structured matrix-vector` work.

### Google Scholar / IEEE / ACM
1. `beamforming FPGA distributed arithmetic`
2. `beamformer MCM FPGA`
3. `constant matrix beamformer hardware`
4. `steering vector quantization beamforming FPGA`
5. `multi beam reuse FPGA beamformer`
6. `codebook beamforming accelerator`
7. `ULA beamforming hardware fixed point`
8. `digital beamforming FPGA ASIC`
9. `matrix vector engine beamforming`
10. `systolic beamformer FPGA`

### Patent Searches
1. `digital beamforming hardware accelerator`
2. `beamformer matrix vector engine`
3. `beamforming fixed coefficient hardware`
4. `multi beam FPGA processor`

## Citation-Chaining Targets
If time is limited, manually do `cited by` and `related articles` on these first.

### Proposal A1
1. `Toward the Multiple Constant Multiplication at Minimal Hardware Cost`
2. `Most Resource Efficient Matrix Vector Multiplication on FPGAs`
3. `Design of low-complexity digital finite impulse response filters on FPGAs`
4. `High speed low complexity FPGA-based FIR filters using pipelined adder graphs`

### Proposal B
1. `Generalized Polyphase Digital Channelizer`
2. `Implementation of a Polyphase Filter Bank Channelizer on a Zynq FPGA`
3. `Reconfigurable Frequency Response Masking Multi-MAC Filters for Software Defined Radio Channelization`

### Proposal C
1. `A Reconfigurable Digital Beamformer Implemented on a Field-Programmable Gate Array for Real-Time and Resource-Efficient Direction-of-Arrival Estimation`
2. `Most Resource Efficient Matrix Vector Multiplication on FPGAs`
3. `A Digital Beamforming Receiver Architecture Implemented on a FPGA for Space Applications`

## Proposal D Queries
Use these for `computational storage` or `storage-side compression` work.

### Google Scholar / systems venues
1. `computational storage compression hardware`
2. `SmartSSD compression offload`
3. `storage controller hardware compression bypass`
4. `compressibility estimation storage`
5. `transparent compression SSD hardware`
6. `computational storage drive compression`
7. `near storage compression accelerator`
8. `adaptive compression SSD controller`

### Patent Searches
1. `computational storage compression controller`
2. `storage device adaptive compression`
3. `compressibility estimation SSD`
4. `inline compression NVMe controller`

## What Would Count As a Dangerous Direct Hit
Be especially cautious if you find a paper, thesis, repo, or patent with all of the following:
1. the same application domain,
2. the same core architecture idea,
3. the same optimization angle,
4. the same evaluation framing.

Examples:
1. Proposal A1: same mixed subgraph framework with per-stage DSP/MCM/DA choice.
2. Proposal B: same constrained comparison among channelizer styles under the same spec and metrics.
3. Proposal C: same beamforming-specific reuse or update-aware architecture under similar beam metrics.
4. Proposal D: same estimator-driven compression-bypass-scheduler storage datapath.

## How To Avoid Infringement or Overclaiming
1. Do not copy RTL, figures, tables, or text from papers or repos.
2. If open-source code is reused, keep the original license and attribution.
3. Build original diagrams and original measurements.
4. Cite all papers that materially influenced the architecture.
5. Avoid `first` or `novel` language unless the claim is very narrow and explicitly qualified.
6. Treat patents as separate from papers; a paper search is not a patent search.

## Simple Logging Template
If manual search turns up an important hit, record it like this:

`Title:`
`Year/Venue:`
`Link/DOI:`
`Which proposal it overlaps:`
`How close the overlap is:`
`Does it change the project framing:`

## Best Manual Priority Order
1. Google Scholar `cited by` on the strongest closest papers.
2. Patent search for the narrowed Proposal A and Proposal C titles.
3. GitHub search for direct implementations or course-project repos.
4. IEEE Xplore advanced search with exact phrase filters.
