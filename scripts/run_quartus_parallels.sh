#!/bin/sh
set -eu

variant="${1:-direct}"
vm_name="${PARALLELS_VM_NAME:-Windows 11}"
quartus_bin="${PARALLELS_QUARTUS_BIN:-C:\intelFPGA_lite\21.1\quartus\bin64\quartus_sh.exe}"
quartus_pow_bin="${PARALLELS_QUARTUS_POW_BIN:-C:\intelFPGA_lite\21.1\quartus\bin64\quartus_pow.exe}"
repo_mac_path="$(pwd -P)"
home_prefix="${HOME%/}/"

case "$repo_mac_path" in
  "$HOME"/*) ;;
  *)
    printf 'Current repo path must be under %s for Parallels shared-home access.\n' "$HOME" >&2
    exit 1
    ;;
esac

repo_rel_path=${repo_mac_path#"$home_prefix"}
repo_win_path="$(python3 -c 'import sys; rel = sys.argv[1].replace("/", "\\"); print(r"C:\Mac\Home" + ((r"\\" + rel) if rel else ""))' "$repo_rel_path")"

case "$variant" in
  direct)
    revision="mixed_pipeline_direct"
    ;;
  mcm)
    revision="mixed_pipeline_mcm"
    ;;
  *)
    printf 'Unknown variant: %s\n' "$variant" >&2
    exit 1
    ;;
esac

prlctl exec "$vm_name" cmd.exe /c "cd /d ${repo_win_path} && ${quartus_bin} -t vendor\\quartus\\run_quartus_variant.tcl ${revision} ${revision}"
prlctl exec "$vm_name" cmd.exe /c "cd /d ${repo_win_path} && ${quartus_pow_bin} ${revision} -c ${revision}"

python3 "scripts/parse_quartus_reports.py" "build/quartus/${revision}" "data/results/quartus/${revision}_summary.md"

printf 'Completed Parallels Quartus flow for %s\n' "$revision"
