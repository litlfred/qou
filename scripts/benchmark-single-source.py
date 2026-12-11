#!/usr/bin/env python3
# polynomial_q_not_applicable: data-source gate; no q-polynomial logic.
"""Benchmark targets come from the ONE shared library, never typed into compute.

Owner, 2026-12-11: "Make sure there's a common Library that's being used to ingest
across all users." Measured comparison targets (NIST ASD levels and lines, NIST
Chemistry WebBook and CCCBDB vibrational fundamentals, ...) are ingested once in the
platform layer folio-assistant-sci, ``library/<entry>/values.json`` (each row marked
``use: comparison-target``; list of sources and licences in
``library/benchmark-sources.json``). Compute reads them with

    from qou_substrate import library
    library.benchmark("nist-asd-2024", "c-i-2s2-2p2-1d2-level")   # -> "10192.657"

This check lists every compute file that types in a value string the shared library
holds (4+ significant digits, exact string match, on a line or within 3 lines of a
mention of NIST / ASD / WebBook / CCCBDB / HITRAN). The precedent is
scripts/ame2020-single-source.py. Warn-only: post-merge QA, never a merge block.

Usage:
    python3 scripts/benchmark-single-source.py            # report
    python3 scripts/benchmark-single-source.py --strict   # exit 1 on any hit
"""
from __future__ import annotations

import argparse
import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.library import LibraryNotFound, shared_library_dir  # noqa: E402

SCAN = ["computations", "qou-mass/src", "scripts"]
CUE = re.compile(r"NIST|\bASD\b|WebBook|CCCBDB|HITRAN|Kov[aá]ts|METLIN", re.I)
NUM = re.compile(r"(?<![\w.])\d+\.\d+(?![\w.])|(?<![\w.])\d{4,}(?![\w.])")


def sig_digits(s: str) -> int:
    return len(s.replace(".", "").lstrip("0"))


def targets(lib: Path) -> dict[str, list[str]]:
    out: dict[str, list[str]] = {}
    for vals in sorted(lib.glob("*/values.json")):
        for slug, rec in json.loads(vals.read_text()).items():
            v = rec.get("value") if isinstance(rec, dict) else None
            if isinstance(v, str) and rec.get("use") == "comparison-target" and sig_digits(v) >= 4:
                out.setdefault(v, []).append(f"{vals.parent.name}.{slug}")
    return out


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--strict", action="store_true")
    a = ap.parse_args()
    try:
        lib = shared_library_dir()
    except LibraryNotFound as e:
        print(f"note: {e}; nothing checked")
        return 0
    want = targets(lib)
    hits = []
    for top in SCAN:
        for p in sorted((ROOT / top).rglob("*.py")):
            if p.name == Path(__file__).name:
                continue
            lines = p.read_text(errors="replace").splitlines()
            for i, line in enumerate(lines):
                window = "\n".join(lines[max(0, i - 3): i + 4])
                if not CUE.search(window):
                    continue
                for m in NUM.finditer(line):
                    if m.group(0) in want:
                        hits.append(f"{p.relative_to(ROOT)}:{i + 1}: {m.group(0)} is "
                                    f"folio-assistant-sci.library.{want[m.group(0)][0]}; read it with library.benchmark()")
    for h in hits:
        print(h)
    print(f"{len(hits)} typed benchmark value(s); shared library {lib}")
    return 1 if (a.strict and hits) else 0


if __name__ == "__main__":
    sys.exit(main())
