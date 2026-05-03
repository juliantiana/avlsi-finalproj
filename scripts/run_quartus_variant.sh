#!/bin/sh
set -eu

variant="${1:-direct}"

case "$variant" in
  direct)
    revision="mixed_pipeline_direct"
    top="mixed_pipeline_direct"
    ;;
  mcm)
    revision="mixed_pipeline_mcm"
    top="mixed_pipeline_mcm"
    ;;
  *)
    printf 'Unknown variant: %s\n' "$variant" >&2
    exit 1
    ;;
esac

quartus_bin="${QUARTUS_SH:-quartus_sh}"

if ! command -v "$quartus_bin" >/dev/null 2>&1; then
    printf 'Quartus executable not found. Set QUARTUS_SH to the shared Parallels quartus_sh path and rerun.\n' >&2
    exit 2
fi

mkdir -p "build/quartus" "data/results/quartus"
"$quartus_bin" -t "vendor/quartus/run_quartus_variant.tcl" "$revision" "$top"
python3 "scripts/parse_quartus_reports.py" "build/quartus/$revision" "data/results/quartus/${revision}_summary.md"

printf 'Saved Quartus summary to data/results/quartus/%s_summary.md\n' "$revision"
