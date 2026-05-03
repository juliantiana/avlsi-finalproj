# Google Scholar Search Plan

## Practical Limitation
Google Scholar does not provide a normal public search API for arbitrary queries.
For this project, Scholar is still useful enough for manual screening if the search is focused.

## What To Do In Scholar
For each query below:
1. Search the exact phrase or keyword string.
2. Open the top `5-10` results.
3. Check `Cited by` on the most similar paper.
4. Check `Related articles` on the most similar paper.
5. Record any dangerous direct hit in `.brain/notes/manual-findings.md` if needed later.

## Proposal A1
Target idea:
`Mixed DA/MCM/DSP partitioning for constant-dominant streaming DSP subgraphs`

### Primary Queries
1. `"streaming DSP" FPGA generator MCM distributed arithmetic`
2. `"linear operator" FPGA streaming accelerator generator`
3. `"constant matrix multiplication" FPGA generator distributed arithmetic`
4. `"FIR generator" FPGA MCM distributed arithmetic pipelined`
5. `"mixed-mode synthesis" DSP hardware`
6. `"task-partitioned" FPGA DSP pipeline`

### Follow-Up Queries
1. `SPIRAL FIR generator multiplierless`
2. `FloPoCo DSP pipeline generator`
3. `PAGSuite constant matrix multiplication FPGA`
4. `"streaming linear algebra" FPGA framework`

### Dangerous Direct Hit
A paper or thesis that combines:
1. multiple operator classes,
2. exact MAC and multiplierless/DA modes,
3. one shared streaming framework,
4. mode selection or comparison under one evaluation flow.

## Proposal B
Target idea:
`Constraint-driven comparison of channelizer architectures`

### Primary Queries
1. `"polyphase filter bank" FPGA channelizer`
2. `PFB FFT channelizer FPGA ASIC`
3. `multiplierless channelizer FPGA`
4. `IFIR channelizer hardware`
5. `FRM channelizer FPGA`
6. `distributed arithmetic channelizer`

### Follow-Up Queries
1. `nonuniform channelizer FPGA`
2. `reconfigurable channelizer ASIC`
3. `"polyphase digital channelizer"`
4. `"wideband receiver" filter bank channelizer hardware`

### Dangerous Direct Hit
A paper that already performs a fixed-spec, apples-to-apples comparison of `PFB-FFT`, `FRM`, `IFIR`, and `DA/MCM` channelizer styles under the same precision and hardware constraints.

## Proposal C
Target idea:
`Structure-aware beamforming datapaths under weight-update and fixed-point constraints`

### Primary Queries
1. `beamforming FPGA distributed arithmetic`
2. `beamformer MCM FPGA`
3. `constant matrix beamformer hardware`
4. `steering vector quantization beamforming FPGA`
5. `multi beam reuse FPGA beamformer`
6. `codebook beamforming accelerator`

### Follow-Up Queries
1. `ULA beamforming hardware fixed point`
2. `digital beamforming FPGA ASIC`
3. `matrix vector engine beamforming`
4. `systolic beamformer FPGA`

### Dangerous Direct Hit
A paper that already uses structured beam weights, compares dense MAC vs DA/MCM-style reductions, and evaluates beam-quality degradation under weight-update constraints.

## Proposal D
Target idea:
`Adaptive computational-storage compression pipeline`

### Primary Queries
1. `computational storage compression hardware`
2. `SmartSSD compression offload`
3. `storage controller hardware compression bypass`
4. `compressibility estimation storage`
5. `transparent compression SSD hardware`
6. `computational storage drive compression`

### Follow-Up Queries
1. `near storage compression accelerator`
2. `adaptive compression SSD controller`
3. `controller side compression scheduling storage`
4. `inline compression NVMe controller`

### Dangerous Direct Hit
A paper or thesis that already combines compressibility estimation, compression bypass, metadata handling, and controller-side scheduling as one inline computational-storage datapath.

## Best Use Of Scholar Time
If you only do a little manual search, do this:
1. Search the `Primary Queries` for Proposal A and Proposal C.
2. Pick the closest result in each search.
3. Open `Cited by` and `Related articles`.
4. Stop once you see the same names, titles, and architecture patterns repeating.

## How To Judge Similarity Quickly
High overlap if the paper matches all of these:
1. same application,
2. same architecture idea,
3. same optimization method,
4. same evaluation framing.

Medium overlap if only two or three match.
Low overlap if it shares only one broad idea like `streaming`, `beamforming`, or `multiplierless`.

## Recommendation
If your manual Scholar pass turns up a strong direct hit for Proposal A1, switch to Proposal C or D.
If Proposal C also turns up a strong direct hit, Proposal D remains the cleanest break from the DSP-side prior art.
