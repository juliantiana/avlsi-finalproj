# Proposal D Related Work and Second-Pass Verdict

## Proposal Under Review
`Adaptive computational-storage compression pipeline`

## Why D Exists
Proposal D is meant to capture a product-facing hardware direction inspired by ScaleFlux-like computational-storage products.
It is not a DSP-first project, but it is still a serious streaming hardware design problem with clear industrial motivation.

## Closest Prior Work

### 1. POLARDB Meets Computational Storage
Year/Venue: `2020`, `FAST`
Why it matters:
This is strong real-world deployment evidence for computational storage in production systems.
It is closer to query pushdown and storage-side processing than to adaptive compression control.

### 2. SmartSSD: FPGA Accelerated Near-Storage Data Analytics on SSD
Year/Venue: `2020`, `IEEE Computer Architecture Letters`
Why it matters:
This is canonical SmartSSD prior art for near-storage FPGA offload.
It establishes the platform model but not the adaptive compression pipeline proposed here.

### 3. INSIDER
Year/Venue: `2019`, `USENIX ATC`
Why it matters:
Foundational in-storage computing architecture with runtime and isolation support.
Important context for orchestration and controller-side decision making.

### 4. Implementing Flash-Cached Storage Systems Using Computational Storage Drive with Built-in Transparent Compression
Year/Venue: `2021`, `IEEE NAS`
Why it matters:
This is one of the closest papers because it assumes a computational-storage drive with transparent compression.
It is still more about system use than about an adaptive inline datapath policy.

### 5. Improving Relational Database Upon the Arrival of Storage Hardware with Built-in Transparent Compression
Year/Venue: `2021`, `IEEE NAS`
Why it matters:
Another close paper on the implications of storage-side compression hardware.
It does not present the controller/datapath adaptation problem as the main contribution.

### 6. When F2FS Meets Compression-Based SSD!
Year/Venue: `2023`, `HotStorage`
Why it matters:
Useful for understanding host/filesystem interaction with compression-capable SSDs.
It still does not address the internal adaptive compression datapath directly.

### 7. Cost-effective, Energy-efficient, and Scalable Storage Computing for Large-scale AI Applications
Year/Venue: `2020`, `ACM TOS`
Why it matters:
Broad context for storage-side acceleration and its system tradeoffs.

### 8. To Zip or Not to Zip
Year/Venue: `2013`, `FAST`
Why it matters:
This is foundational prior art for fast compressibility estimation and online compression filtering or bypass.
It is one of the strongest conceptual ancestors of the adaptive policy layer in D.

### 9. Improving Performance and Lifetime of Solid-State Drives Using Hardware-Accelerated Compression
Year/Venue: `2011`, `IEEE TCE`
Why it matters:
This and related `zFTL`-style work are foundational SSD-controller compression references.
They show that hardware compression in storage devices is not new.

### 10. Computational Burst Buffers: Accelerating HPC I/O via In-Storage Compression Offloading
Year/Venue: `2026`, `IEEE TPDS`
Why it matters:
This is the strongest recent compression-offload adjacent paper found in the second pass.
It is HPC-focused rather than a ScaleFlux-style CSD controller datapath.

## Second-Pass Verdict
The second pass suggests that proposal D is adjacent to existing work, but not already represented in open literature in its exact public framing.
The literature already covers computational-storage platforms, SmartSSD-style near-storage offload, built-in transparent compression, and fast compressibility estimation.
What I did not find was an open paper that combines those pieces into one explicit `adaptive computational-storage compression pipeline` with estimator-driven bypass, controller-side scheduling, and a concrete inline storage datapath as the central design problem.

## Best Defensible Claim
Do not claim computational storage or storage compression as new.
Do claim the `adaptive orchestration layer`: deciding when to compress, when to bypass, and how to schedule compression resources in a storage datapath under throughput, latency, and effective-capacity constraints.

## Recommendation
Proposal D remains viable as a strong product-oriented option.
It is most persuasive when framed as a hardware tradeoff study with a concrete inline datapath, not as a broad storage-systems proposal.
