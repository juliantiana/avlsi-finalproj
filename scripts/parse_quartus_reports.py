from __future__ import annotations

import re
import sys
from pathlib import Path


def read_if_exists(path: Path) -> str:
    return path.read_text(errors="ignore") if path.exists() else ""


def first_match(text: str, patterns: list[str]) -> str:
    for pattern in patterns:
        match = re.search(pattern, text, re.MULTILINE)
        if match:
            return match.group(1).strip()
    return "N/A"


def locate_report(root: Path, suffixes: list[str]) -> Path | None:
    for suffix in suffixes:
        matches = sorted(root.rglob(suffix))
        if matches:
            return matches[0]
    return None


def main() -> int:
    if len(sys.argv) != 3:
        print("Usage: parse_quartus_reports.py <quartus_output_dir> <summary_md_path>")
        return 1

    report_root = Path(sys.argv[1])
    output_path = Path(sys.argv[2])

    fit_summary_report = locate_report(report_root, ["*.fit.summary"])
    fit_detail_report = locate_report(report_root, ["*.fit.rpt"])
    sta_report = locate_report(report_root, ["*.sta.rpt", "*.sta.summary"])
    pow_report = locate_report(report_root, ["*.pow.rpt", "*.pow.summary"])
    flow_summary_report = locate_report(report_root, ["*.flow.summary"])
    flow_detail_report = locate_report(report_root, ["*.flow.rpt"])

    fit_text = "\n".join(
        text
        for text in [
            read_if_exists(fit_summary_report) if fit_summary_report else "",
            read_if_exists(fit_detail_report) if fit_detail_report else "",
        ]
        if text
    )
    sta_text = read_if_exists(sta_report) if sta_report else ""
    pow_text = read_if_exists(pow_report) if pow_report else ""
    flow_text = "\n".join(
        text
        for text in [
            read_if_exists(flow_summary_report) if flow_summary_report else "",
            read_if_exists(flow_detail_report) if flow_detail_report else "",
        ]
        if text
    )

    status = first_match(
        flow_text + fit_text, [r"Fitter Status\s*:\s*(.+)", r"Flow Status\s*:\s*(.+)"]
    )
    logic_usage = first_match(
        fit_text,
        [
            r"Logic utilization \((?:in ALMs|in LEs)\)\s*:\s*([^\n]+)",
            r"Total combinational functions\s*:\s*([^\n]+)",
        ],
    )
    registers = first_match(
        fit_text,
        [
            r"Total registers\s*:\s*([^\n]+)",
            r"Dedicated logic registers\s*:\s*([^\n]+)",
        ],
    )
    dsp_blocks = first_match(
        fit_text,
        [
            r"Total DSP Blocks\s*:\s*([^\n]+)",
            r"Embedded Multiplier 9-bit elements\s*:\s*([^\n]+)",
        ],
    )
    ram_blocks = first_match(
        fit_text,
        [r"Total RAM Blocks\s*:\s*([^\n]+)", r"Total block memory bits\s*:\s*([^\n]+)"],
    )
    fmax = first_match(
        sta_text,
        [
            r";\s*([0-9.]+\s*MHz)\s*;\s*[0-9.]+\s*MHz\s*;\s*clk\s*;",
            r"Fmax Summary[\s\S]*?;\s*([0-9.]+\s*MHz)\s*;\s*[0-9.]+\s*MHz\s*;\s*clk\s*;",
        ],
    )
    slack = first_match(
        sta_text,
        [r"Slack\s*:\s*([^\n]+)", r"Worst-case setup slack is\s*([^\n]+)"],
    )
    power = first_match(
        pow_text,
        [
            r"Total thermal power estimate for the design is\s*([^\n]+)",
            r"Total Thermal Power Dissipation\s*;\s*([^\n]+)",
            r"Total thermal power dissipation\s*:\s*([^\n]+)",
        ],
    )

    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_text(
        "# Quartus Summary\n\n"
        f"- Report root: `{report_root}`\n"
        f"- Flow status: `{status}`\n\n"
        "| Metric | Value |\n"
        "| --- | --- |\n"
        f"| Logic usage | {logic_usage} |\n"
        f"| Registers | {registers} |\n"
        f"| DSP blocks | {dsp_blocks} |\n"
        f"| RAM blocks | {ram_blocks} |\n"
        f"| Fmax | {fmax} |\n"
        f"| Setup slack | {slack} |\n"
        f"| Power | {power} |\n",
        encoding="ascii",
    )

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
