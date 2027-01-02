#!/usr/bin/env python3
"""Audit dimensional eV/keV/MeV/GeV claims against the 11-digit CODATA m_e ceiling (bean qou-zufe).

Why this exists
---------------
CODATA-2022 electron rest mass `m_e = 0.51099895069(16) MeV` carries 11
significant digits (`sigma(m_e)/m_e = 16 / 51099895069 ≈ 3.131e-10`, i.e.
`-log10(sigma/m_e) ≈ 9.504` effective decimal digits; formalized in
`QOU.MassTheory.PlancherelNormalisationAndScaleBounds.relVarProduct_ge_me_floor`).
Every dimensional energy/mass prediction `M = m_e · R` in the framework inherits
this relative-uncertainty floor, whereas dimensionless ratios `(m_e · R_1)/(m_e · R_2)`
cancel `m_e` (`dimensionless_mass_ratio_cancels_me`).

Quoting a dimensional `eV`/`keV`/`MeV`/`GeV` figure to 12+ significant digits in
manuscript prose, tables, or `ACCURACY.md` over-claims precision beyond the
calibration input `m_e` (for example, `938.272089427 MeV` vs `938.272089430 MeV`
on the proton anchor exposed 12th-digit rounding noise from multiplying 11-digit
`m_e` by 13-digit `m_p/m_e`).

Scans both:
  1. Explicit inline `<decimal> [± ...] (eV|keV|MeV|GeV)` claims in `.md` / `.ts`,
  2. Markdown table cells in columns whose header explicitly carries `(MeV)` /
     `(GeV)` / `(keV)` / `(eV)` (excluding columns that also carry dimensionless
     ratios in header-less parameter tables).

Usage
-----
  python3 scripts/me-mev-precision-ceiling-audit.py --check
  python3 scripts/me-mev-precision-ceiling-audit.py --self-test
"""
from __future__ import annotations

import argparse
import re
import sys
import tempfile
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parent.parent
MAX_SIG_DIGITS = 11

INLINE_UNIT_RE = re.compile(
    r"(?<![0-9A-Za-z_.])([0-9]+\.[0-9]+)(?:\([0-9]+\))?\s*"
    r"(?:±\s*[0-9.eE+-]+\s*)?(?:\\,|\s|~|`)*(?:\\text\{|\\mathrm\{)?(MeV|GeV|keV|eV)\b"
)
HEADER_UNIT_RE = re.compile(r"\((?:MeV|GeV|keV|eV)\)|\[(?:MeV|GeV|keV|eV)\]|\b(?:MeV|GeV|keV|eV)\b")
CELL_DECIMAL_RE = re.compile(r"(?<![0-9A-Za-z_.])([0-9]+\.[0-9]+)(?![0-9])")


def sig_digit_count(num_str: str) -> int:
    return len(num_str.replace(".", "").lstrip("0"))


def scan_text(text: str, rel_path: str) -> list[dict[str, object]]:
    findings: list[dict[str, object]] = []
    seen_spans: set[tuple[int, str]] = set()
    lines = text.splitlines()
    in_table = False
    unit_cols: set[int] = set()

    for line_no, line in enumerate(lines, 1):
        for m in INLINE_UNIT_RE.finditer(line):
            num_s, unit_s = m.group(1), m.group(2)
            sig = sig_digit_count(num_s)
            if sig > MAX_SIG_DIGITS:
                key = (line_no, num_s)
                seen_spans.add(key)
                findings.append(
                    {
                        "file": rel_path,
                        "line": line_no,
                        "literal": num_s,
                        "unit": unit_s,
                        "sig_digits": sig,
                        "kind": "inline",
                    }
                )

        s = line.strip()
        if s.startswith("|") and s.endswith("|"):
            cells = [c.strip() for c in s.strip("|").split("|")]
            is_sep = all(bool(c) and set(c) <= set(":- ") for c in cells)
            if not in_table and not is_sep:
                in_table = True
                # Only treat columns whose header explicitly names eV/keV/MeV/GeV
                # (and NOT generic "Value" columns of mixed dimensionless tables).
                unit_cols = {
                    idx
                    for idx, c in enumerate(cells)
                    if HEADER_UNIT_RE.search(c)
                    and "Value" not in c
                    and "Reference" not in c
                }
                continue
            if is_sep:
                continue
            for col_idx in sorted(unit_cols):
                if col_idx >= len(cells):
                    continue
                for m in CELL_DECIMAL_RE.finditer(cells[col_idx]):
                    num_s = m.group(1)
                    if (line_no, num_s) in seen_spans:
                        continue
                    sig = sig_digit_count(num_s)
                    if sig > MAX_SIG_DIGITS:
                        seen_spans.add((line_no, num_s))
                        findings.append(
                            {
                                "file": rel_path,
                                "line": line_no,
                                "literal": num_s,
                                "unit": "table-col",
                                "sig_digits": sig,
                                "kind": "table",
                            }
                        )
        else:
            in_table = False
            unit_cols = set()

    return findings


def scan_repo(root: Path) -> tuple[int, list[dict[str, object]]]:
    targets: list[Path] = []
    acc = root / "ACCURACY.md"
    if acc.is_file():
        targets.append(acc)
    paper_dirs = [root / "folio" / "quantum-observable-universe"]
    if (root / "folio").is_dir():
        paper_dirs.extend(sorted(p for p in (root / "folio").glob("meqou-*") if p.is_dir()))
    for pdir in paper_dirs:
        if pdir.is_dir():
            for ext in ("*.md", "*.ts"):
                targets.extend(sorted(pdir.rglob(ext)))
    findings: list[dict[str, object]] = []
    for p in targets:
        rel = str(p.relative_to(root))
        findings.extend(scan_text(p.read_text(encoding="utf-8", errors="ignore"), rel))
    return len(targets), findings


def run_selftest() -> int:
    with tempfile.TemporaryDirectory() as td_raw:
        td = Path(td_raw)
        (td / "folio" / "quantum-observable-universe").mkdir(parents=True)
        # 0 files -> must fail closed (exit 2)
        n0, _ = scan_repo(Path(td_raw) / "nonexistent")
        if n0 != 0:
            print("SELFTEST FAIL: expected 0 files on nonexistent root", file=sys.stderr)
            return 1

        # Clean 11-sig-digit MeV + 13-sig-digit dimensionless ratio must pass
        (td / "ACCURACY.md").write_text(
            "| Observable | Predicted (MeV) | Ratio |\n"
            "|---|---:|---:|\n"
            "| Proton | `938.27208943 MeV` | `1836.152673426` |\n"
            "| Electron | `0.51099895069 MeV` | `1` |\n",
            encoding="utf-8",
        )
        n_clean, f_clean = scan_repo(td)
        if n_clean == 0 or f_clean:
            print(f"SELFTEST FAIL: clean fixture flagged {f_clean}", file=sys.stderr)
            return 1

        # 12-sig-digit inline MeV and 12-sig-digit table MeV must BOTH fire (across legacy and meqou-* roots)
        (td / "folio" / "quantum-observable-universe" / "bad.md").write_text(
            "Inline over-claim: 105.658397811 MeV.\n",
            encoding="utf-8",
        )
        (td / "folio" / "meqou-foundations").mkdir(parents=True)
        (td / "folio" / "meqou-foundations" / "bad_table.md").write_text(
            "| Nuclide | Mass (MeV) |\n"
            "|---|---:|\n"
            "| p | 938.272089427 |\n",
            encoding="utf-8",
        )
        _, f_bad = scan_repo(td)
        if len(f_bad) != 2:
            print(f"SELFTEST FAIL: expected 2 findings on bad fixture, got {len(f_bad)}: {f_bad}", file=sys.stderr)
            return 1

    print("SELFTEST PASS: m_e 11-digit MeV precision-ceiling detector verified.")
    return 0


def main() -> int:
    ap = argparse.ArgumentParser(description="Audit dimensional MeV claims against the 11-digit CODATA m_e ceiling.")
    ap.add_argument("--check", action="store_true", help="Exit 1 if any >11 sig-digit dimensional claim is found")
    ap.add_argument("--self-test", action="store_true", help="Run positive and negative self-tests")
    ap.add_argument("--root", default=str(REPO_ROOT), help="Repository root")
    args = ap.parse_args()

    if args.self_test:
        return run_selftest()

    n_files, findings = scan_repo(Path(args.root).resolve())
    if n_files == 0:
        print("ERROR: me-mev-precision-ceiling-audit scanned 0 files — check --root.", file=sys.stderr)
        return 2

    print(
        f"m_e 11-digit MeV precision-ceiling audit: scanned {n_files} file(s), "
        f"{len(findings)} >{MAX_SIG_DIGITS}-sig-digit finding(s)"
    )
    for f in findings[:25]:
        print(
            f"  {f['file']}:{f['line']}  {f['literal']} ({f['unit']}, "
            f"{f['sig_digits']} sig digits > {MAX_SIG_DIGITS})"
        )
    if args.check and findings:
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
