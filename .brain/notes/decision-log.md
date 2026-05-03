# Decision Log

## 2026-04-01: Initial Scope Decision
Do not anchor the final report entirely on Viterbi, Turbo, or decoder hardware.
Those topics remain useful examples of hardware/algorithm co-design, but the recent literature is broader and generally stronger in streaming accelerators, structured arithmetic, and scheduling-aware architectures.

## 2026-04-01: Textbook Alignment
Keep the project explicitly relevant to DSP because the course uses Parhi's `VLSI Digital Signal Processing Systems` perspective.
That means the report should continue to talk in terms of strength reduction, retiming, pipelining, parallel processing, and structured linear operators.

## 2026-04-01: Repository Strategy
Use a compressed public document at the root and a more detailed internal memory in `.brain/`.
This keeps the public artifact readable while preserving important reasoning for later drafting and revision.

## 2026-04-01: Literature Strategy
Use a hybrid paper set.
Most papers should be broad hardware/algorithm co-design work with strong venues and implementation evidence.
One or two communications papers are still useful as standards-driven case studies.

## 2026-04-01: Project Direction
The best synthesis project is a parameterized streaming linear-operator accelerator.
This is broad enough to cover FIR, filter banks, beamforming, or structured matrix-vector multiplication.
It is also narrow enough to remain implementable in a semester.

## 2026-04-01: Industry Relevance Rationale
Industry relevance should come from application classes rather than fashionable model names alone.
Radio front ends, radar pipelines, beamforming, and low-latency DSP preprocessing are strong choices because they are real deployment domains and still map naturally to course concepts.

## 2026-04-01: Writing Style Constraint
The final report should read like a research prospectus.
Avoid assignment phrasing such as "for this class" or rubric-oriented language.
Prefer evidence-backed claims, explicit caveats, and clear future-work links.

## Open Questions
1. Which kernel should be the default implementation target: FIR/filter bank, beamforming MVM, or another structured transform?
2. Which toolflow is most realistic for implementation evidence in this repository: RTL-only, FPGA synthesis, or a mix of both?
3. Should later drafts include diagrams rendered from Mermaid or another lightweight workflow before any PDF export step?
