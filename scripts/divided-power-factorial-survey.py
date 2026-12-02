#!/usr/bin/env python3
"""Re-runnable survey of Lean files dividing by `n!` over `ℚ`/`ℝ` (`DP-10`, `qou-gp24`).

Turns the 2026-11-29 baseline survey (`57` Lean files dividing by `n!`) into a deterministic,
report-only census (`exit 0`, never a red gate) so the unified constructive-strata &
divided-power milestone (`qou-ifwe`) tracks how many outside-`Transcendental` files still
invert factorials without a `[CommRing R]` / `DividedPowers` / `HurwitzSeries` bridge.

Categories:
1. `excluded_finite_ratio_or_growth`: Plancherel weights `(f^λ)^2 / n!`, hook-length finite
   ratios, and Stirling / Gevrey / Cauchy growth-bound files (out of scope per `qou-b86f` / `qou-gp24`).
2. `inside_transcendental_boundary`: files under `QOU/Transcendental/` (archimedean analytic layer).
3. `bridged_divided_power`: files outside `QOU/Transcendental/` that contain a `ℚ`/`ℝ` factorial
   division specialization alongside an explicit `[CommRing` / `DividedPowers` / `HurwitzSeries` /
   `EGFJet` divided-power formulation.
4. `unbridged_outside_boundary`: remaining files outside `QOU/Transcendental/` dividing by `n!`
   without a divided-power bridge — the headline number that shrinks as `DP-*` items land.

Usage:
  python3 scripts/divided-power-factorial-survey.py
  python3 scripts/divided-power-factorial-survey.py --json
  python3 scripts/divided-power-factorial-survey.py --report docs/audits/divided-power-survey.md
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN_PKG = ROOT / "folio" / "quantum-observable-universe" / "lean"

# Strip line comments and nested /- ... -/ block comments / docstrings before matching code.
LINE_COMMENT_RE = re.compile(r"--[^\n]*")

# Matches division or inversion involving `.factorial` or postfix `!` in code:
#   `/ ... factorial`, `factorial ...⁻¹`, `1 / (n !)`, `(n ! : ℚ)⁻¹`, etc.
FACTORIAL_DIV_PATTERNS: tuple[re.Pattern[str], ...] = (
    re.compile(r"/\s*\([^()\n]*\.factorial\b"),
    re.compile(r"/\s*[A-Za-z0-9_.]+\.factorial\b"),
    re.compile(r"\([^()\n]*\.factorial[^()\n]*\)\s*⁻¹"),
    re.compile(r"\(\([^()\n]*\.factorial[^()\n]*\)\s*:\s*[^()\n]+\)\s*⁻¹"),
    re.compile(r"\b[A-Za-z0-9_.]+\.factorial\s*⁻¹"),
    re.compile(r"Ring\.inverse\s*\(?[^\n;:=]{0,25}\.factorial\b"),
    re.compile(r"/\s*\(?[A-Za-z0-9_]+\s*!"),
    re.compile(r"\([A-Za-z0-9_]+\s*!\s*:\s*[ℚℝA-Za-z0-9_]+\)\s*⁻¹"),
    re.compile(r"inverse\s*\([A-Za-z0-9_.]*\s*!"),
)

# Explicit finite-ratio (Plancherel / hook / symmetric-group character) & growth/Stirling exclusions
# per `qou-b86f` and `qou-gp24`.
EXCLUDED_PREFIXES_OR_SUBSTRINGS: tuple[str, ...] = (
    "Plancherel",
    "HookLength",
    "QHookBound",
    "Stirling",
    "YoungDiagram",
    "YoungTableau",
    "SymmetricGroup",
    "ColorAntisymmetric",
    "SuperExponential",
    "BranchingConvergence",
    "Gevrey",
    "Eisenstein",
    "CategoricalPolyJets",
)

EXCLUDED_EXACT_PATHS: frozenset[str] = frozenset(
    {
        # Infrastructure defining the ℚ-algebra bridge itself (`dpSeries_eq_egf`, `borelDivSeries`)
        "MathlibExt/RingTheory/DividedPowers/ExpLog.lean",
        "MathlibExt/FormalBorelDividedPower.lean",
        "MathlibExt/DividedPowerHurwitzRing.lean",
        "MathlibExt/PowerSeriesDividedPowers.lean",
    }
)

DIVIDED_POWER_MARKERS: tuple[str, ...] = (
    "DividedPowers",
    "HurwitzSeries",
    "dpSeries",
    "dpExp",
    "dpBesselJet",
    "dpSegmentSig",
    "dpExp516",
    "dpExpHalfTrunc",
    "EGFJet",
    "formalBorel",
)


def strip_comments(src: str) -> str:
    """Remove nested `/- ... -/` blocks and `-- ...` line comments."""
    out: list[str] = []
    i = 0
    n = len(src)
    depth = 0
    while i < n:
        if src[i : i + 2] == "/-":
            depth += 1
            i += 2
            continue
        if depth > 0 and src[i : i + 2] == "-/":
            depth -= 1
            i += 2
            continue
        if depth == 0:
            if src[i : i + 2] == "--":
                nl = src.find("\n", i)
                if nl == -1:
                    break
                i = nl
                continue
            out.append(src[i])
        i += 1
    return "".join(out)


def has_factorial_division(code: str) -> list[str]:
    matched: list[str] = []
    for pat in FACTORIAL_DIV_PATTERNS:
        m = pat.search(code)
        if m:
            matched.append(m.group(0).strip())
    return matched


def is_excluded(rel: str) -> bool:
    if rel in EXCLUDED_EXACT_PATHS:
        return True
    name = Path(rel).name
    return any(tok in name or tok in rel for tok in EXCLUDED_PREFIXES_OR_SUBSTRINGS)


def has_dp_bridge(code: str) -> bool:
    return any(tok in code for tok in DIVIDED_POWER_MARKERS)


def run_survey() -> dict:
    buckets: dict[str, list[dict[str, object]]] = {
        "unbridged_outside_boundary": [],
        "bridged_divided_power": [],
        "inside_transcendental_boundary": [],
        "excluded_finite_ratio_or_growth": [],
    }
    total_scanned = 0
    for path in sorted(LEAN_PKG.rglob("*.lean")):
        if ".lake" in path.parts:
            continue
        total_scanned += 1
        rel = str(path.relative_to(LEAN_PKG))
        raw = path.read_text(encoding="utf-8", errors="ignore")
        code = strip_comments(raw)
        hits = has_factorial_division(code)
        if not hits:
            continue
        entry = {"path": rel, "sample": hits[0]}
        if is_excluded(rel):
            buckets["excluded_finite_ratio_or_growth"].append(entry)
        elif rel.startswith("QOU/Transcendental/"):
            buckets["inside_transcendental_boundary"].append(entry)
        elif has_dp_bridge(code):
            buckets["bridged_divided_power"].append(entry)
        else:
            buckets["unbridged_outside_boundary"].append(entry)

    counts = {k: len(v) for k, v in buckets.items()}
    return {
        "baseline_2026_11_29_total_files": 57,
        "total_lean_modules_scanned": total_scanned,
        "total_factorial_division_files": sum(counts.values()),
        "counts": counts,
        "files": buckets,
    }


def format_markdown(data: dict) -> str:
    c = data["counts"]
    lines = [
        "# Divided-Power Factorial-Division Survey (`DP-10`, `qou-gp24`)",
        "",
        "Report-only re-runnable census of Lean modules under `folio/quantum-observable-universe/lean/`",
        "containing code-level division or inversion by `n!` (`scripts/divided-power-factorial-survey.py`).",
        "",
        "| Bucket | Count |",
        "|---|---:|",
        f"| **Unbridged outside `QOU/Transcendental/` (remaining `DP` candidates)** | **{c['unbridged_outside_boundary']}** |",
        f"| Bridged outside `QOU/Transcendental/` (carries `DividedPowers` / `HurwitzSeries` / `EGFJet` lift) | {c['bridged_divided_power']} |",
        f"| Inside `QOU/Transcendental/` (archimedean analytic layer) | {c['inside_transcendental_boundary']} |",
        f"| Excluded finite-ratio / growth-bound / core PD-bridge files | {c['excluded_finite_ratio_or_growth']} |",
        f"| **Total files with `n!` division** (2026-11-29 baseline: `{data['baseline_2026_11_29_total_files']}`) | **{data['total_factorial_division_files']}** |",
        "",
        "## Remaining Unbridged Files Outside `QOU/Transcendental/`",
        "",
    ]
    unbridged = data["files"]["unbridged_outside_boundary"]
    if not unbridged:
        lines.append("_None (`0` remaining)._")
    else:
        for item in unbridged:
            lines.append(f"- `{item['path']}` (`{item['sample']}`)")
    lines.append("")
    lines.append("## Bridged Files Outside `QOU/Transcendental/`")
    lines.append("")
    for item in data["files"]["bridged_divided_power"]:
        lines.append(f"- `{item['path']}` (`{item['sample']}`)")
    lines.append("")
    return "\n".join(lines)


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--json", action="store_true", help="Emit JSON report to stdout")
    ap.add_argument("--report", type=str, default="", help="Write Markdown report to path")
    args = ap.parse_args()

    data = run_survey()
    if args.report:
        out_p = Path(args.report)
        out_p.parent.mkdir(parents=True, exist_ok=True)
        out_p.write_text(format_markdown(data), encoding="utf-8")
    if args.json:
        print(json.dumps(data, indent=2))
    else:
        c = data["counts"]
        print(
            f"divided-power-factorial-survey: scanned={data['total_lean_modules_scanned']} "
            f"total_fact_div={data['total_factorial_division_files']} (2026-11-29 baseline: 57) | "
            f"unbridged_outside={c['unbridged_outside_boundary']} "
            f"bridged_dp={c['bridged_divided_power']} "
            f"transcendental={c['inside_transcendental_boundary']} "
            f"excluded={c['excluded_finite_ratio_or_growth']}"
        )
        for item in data["files"]["unbridged_outside_boundary"]:
            print(f"  UNBRIDGED  {item['path']}  [{item['sample']}]")
        for item in data["files"]["bridged_divided_power"]:
            print(f"  BRIDGED    {item['path']}  [{item['sample']}]")
    return 0


if __name__ == "__main__":
    sys.exit(main())
