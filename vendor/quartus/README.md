# Quartus Files

This directory contains the checked-in Quartus files used for the saved FPGA implementation results.

## Implementation Parameters

- Quartus Prime Lite: `21.1`
- Target family: `Cyclone V`
- Target device: `5CGXFC9E6F35C7`
- Clock target: `100 MHz`
- Revisions: `mixed_pipeline_direct`, `mixed_pipeline_mcm`
- Guest environment used for the saved results: `Windows 11` on Parallels

## Key Files

- `mixed_pipeline.sdc`
- `run_quartus_variant.tcl`
- `scripts/run_quartus_parallels.sh`
- `scripts/parse_quartus_reports.py`

## Output Locations

- Raw Quartus build trees: `build/quartus/`
- Parsed summaries: `data/results/quartus/`
