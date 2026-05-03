# Execution Checklist

## Project Snapshot
- Title: `Implementation Study of Mixed DSP/MCM Mapping for a Constant-Dominant Streaming DSP Pipeline`
- Case study: `9-tap symmetric fixed-coefficient low-pass prefilter followed by an exact two-sample accumulator`
- Target FPGA: `Cyclone V 5CGXFC9E6F35C7`
- Clock target: `100 MHz`
- Modeling flow: `MATLAB R2025b`
- Minimum deliverable: `one baseline RTL variant, one MCM shift-add RTL variant, one shared regression flow, one FPGA implementation result set, one report`
- Current status: `minimum implementation complete with Quartus results`

## Resume Here
- [ ] Optional: add one pipelined variant if a timing-closed `100 MHz` design is required.
- [ ] Optional: add more realistic pin assignments for a board-specific implementation.
- [ ] Optional: add SAIF or VCD-based power analysis instead of vectorless estimation.

## Time-Boxed Schedule
| Block | Task | Evidence | Report section |
| --- | --- | --- | --- |
| 0:00-0:20 | Create checklist, lock scope, create repo skeleton | `CHECKLIST.md`, directories, report outline | Scope, repo overview |
| 0:20-1:10 | Build MATLAB flow and export coefficients plus golden vectors | coefficient files, vector files, quantization summary | Methodology, fixed-point |
| 1:10-2:00 | Implement baseline RTL | baseline RTL, architecture note | Baseline architecture |
| 2:00-2:30 | Verify baseline RTL | sim log, waveform, latency note | Verification |
| 2:30-3:30 | Implement optimized MCM variant | optimized RTL, arithmetic note | Optimized architecture |
| 3:30-4:00 | Verify optimized RTL | regression log, waveform | Verification |
| 4:00-5:00 | Run Quartus flow or prepare remote Quartus handoff | project scripts, raw reports or ready-to-run package | Implementation flow |
| 5:00-5:40 | Extract result tables | summary table, plots | Results |
| 5:40-6:30 | Draft report | report body, figures, AI disclosure | Full report |
| 6:30-7:00 | Polish and contingency | README cleanup, final checks | Conclusion |

## Scope Locked
- [x] Keep the project implementation-based.
- [x] Use one streaming pipeline only.
- [x] Use one direct-multiplier baseline.
- [x] Use one multiplierless `MCM` shift-add variant.
- [x] Keep the exact output combiner unchanged across variants.
- [ ] Add a third `DA` variant only if the full minimum deliverable is already complete.

## Open Decisions
- [x] Default target FPGA selected.
- [x] Default modeling language selected.
- [x] Confirm whether shared Parallels Quartus access is reachable from this session.

## Workstream A - Scope and Report
- [x] Lock title and case study.
- [x] Create report skeleton in `docs/project_report.md`.
- [x] Keep citations aligned with final claim.

## Workstream B - Modeling and Quantization
- [x] Design the 9-tap prefilter in MATLAB.
- [x] Quantize coefficients and freeze data-path widths.
- [x] Export coefficient package inputs.
- [x] Export deterministic input vectors and expected outputs.
- [x] Save a quantization summary table or figure.

## Workstream C - Baseline RTL
- [x] Implement stream interface and delay line.
- [x] Implement symmetric direct-multiplier prefilter stage.
- [x] Implement exact two-sample accumulator stage.
- [x] Record latency and output width.

## Workstream D - Optimized RTL
- [x] Implement constant multiplier shift-add module.
- [x] Implement symmetric MCM prefilter stage.
- [x] Reuse the same exact output stage.
- [x] Record latency and output width.

## Workstream E - Verification
- [x] Build one shared regression testbench.
- [x] Run directed or deterministic vector tests.
- [ ] Run a randomized regression if time permits.
- [x] Save pass or fail logs and waveforms.

## Workstream F - Quartus
- [x] Create project and constraint files.
- [x] Run baseline implementation.
- [x] Run optimized implementation.
- [x] Save timing, fit, and power reports.
- [x] If Quartus is not reachable locally, leave a ready-to-run handoff package under `vendor/quartus/`.

## Workstream G - Results and Report
- [x] Build the baseline vs optimized result table.
- [x] Add one resource comparison figure.
- [x] Write the discussion and limitations.
- [x] Insert the AI disclosure.
- [x] Finalize `README.md`.

## Artifacts Produced
- [x] `docs/project_report.md`
- [x] `matlab/`
- [x] `rtl/include/`
- [x] `rtl/src/`
- [x] `tb/`
- [x] `scripts/`
- [x] `data/coeffs/final/`
- [x] `data/vectors/`
- [x] `data/results/quartus/`
- [x] `vendor/quartus/`

## Milestone Log
- [x] Milestone 1: top-level checklist created.
- [x] Milestone 2: modeling artifacts generated.
- [x] Milestone 3: baseline RTL generated.
- [x] Milestone 4: baseline verified.
- [x] Milestone 5: optimized RTL generated.
- [x] Milestone 6: optimized verified.
- [x] Milestone 7: implementation results collected.
- [x] Milestone 8: report draft completed.

## Session Handoff Notes
- The project is intentionally narrowed to a small pipeline so the evidence can come from real RTL and FPGA implementation, not only planning notes.
- If time gets tight, do not add new architectural variants after baseline plus MCM are verified.
- Local simulation, local `yosys` synthesis, and Parallels-based Quartus implementation evidence are complete.
- The strongest next improvement would be a pipelined follow-on variant, since both current versions still miss `100 MHz`.
