#!/usr/bin/env python3
"""Fail when a re-derived c_3 witness carries a superseded (CODATA-2018 / AME-2020 era) figure.

Scope is deliberately narrow: only the witnesses listed in WITNESSES, which were re-derived on
CODATA 2022 (PR 12428, 12448) and whose prose is built from live values. Dated audit docs and
historical-comparison probes are NOT scanned: they record old analyses on purpose.

Usage: python audits/c3_superseded_literal_audit.py   (exit 1 on a hit)
"""
from __future__ import annotations
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
WITNESSES = [
    "qbeta/qbeta-c3-phib-saddle-state-integral.witness.json",
    "qbeta/qbeta-kc19-phib-departure-bridge.witness.json",
    "qbeta/qbeta-c3-swing-selfdual-pole-vs-ladder.witness.json",
    "qbeta/qbeta-h1-significance-against-cal3-band.witness.json",
]
SUPERSEDED = ["-2.0693", "-2.0202", "1.262", "0.031 sigma", "0.48%", "-0.03946", "0.00968", "0.0394"]


def strings(node, path=""):
    if isinstance(node, str):
        yield path, node
    elif isinstance(node, dict):
        for k, v in node.items():
            yield from strings(v, f"{path}/{k}")
    elif isinstance(node, list):
        for i, v in enumerate(node):
            yield from strings(v, f"{path}[{i}]")


# Tier 2 (added 2026-12-06): no live source may carry the retired Q_beta(n) = 0.78233341 (AME-2020
# direct) or the proton c_3 = -2.0693 figure. Live values come from codata_constants / qbeta_utils.
# Files that record the old figure on purpose are listed in ALLOW (dated records, source tables);
# the list may only shrink.
RETIRED = ["0.78233341", "-2.0693"]
ALLOW = {
    "audits/c3_superseded_literal_audit.py",
    "codata_2022_source.py",
    "build_cal_3_q_beta_witness.py",
}
SCAN_GLOBS = [("computations", "**/*.py"), ("folio", "**/*.md"), ("folio", "**/*.ts")]


def tier2() -> int:
    repo = ROOT.parent
    bad = 0
    for base, glob in SCAN_GLOBS:
        for f in sorted((repo / base).glob(glob)):
            rel = str(f.relative_to(repo / "computations")) if base == "computations" else str(f.relative_to(repo))
            if rel in ALLOW or "__pycache__" in rel or "authorNotes" in f.name:
                continue
            try:
                txt = f.read_text()
            except Exception:
                continue
            # a line that names the old dataset or says it is superseded is a record, not a use
            live = [ln for ln in txt.splitlines()
                    if not any(m in ln for m in ("AME", "supersed", "retired", "stale", "old ", "was ", "until 2026"))]
            for lit in RETIRED:
                if any(lit in ln for ln in live):
                    print(f"RETIRED {lit!r} in {rel}")
                    bad += 1
    return bad


BASELINE = Path(__file__).with_name("c3_superseded_literal_baseline.txt")


def main() -> int:
    # Ratchet: files already in the baseline are tolerated while they are drained (prose and typed
    # historical targets in refuted probes). A NEW file with a retired literal fails. The baseline
    # may only shrink; never add a line to it.
    import io, contextlib
    buf = io.StringIO()
    with contextlib.redirect_stdout(buf):
        tier2()
    hits = {ln.split(" in ", 1)[1] for ln in buf.getvalue().splitlines() if ln.startswith("RETIRED")}
    known = set(BASELINE.read_text().split()) if BASELINE.exists() else set()
    new = sorted(hits - known)
    for f in new:
        print(f"RETIRED literal (new, not in baseline) in {f}")
    print(f"tier2: {len(hits)} file(s) carry a retired literal, {len(known)} in baseline, {len(hits - known)} new, {len(known - hits)} drained (shrink the baseline)")
    bad = len(new)
    for rel in WITNESSES:
        data = json.loads((ROOT / rel).read_text())
        for path, s in strings(data):
            for lit in SUPERSEDED:
                if lit in s:
                    print(f"SUPERSEDED {lit!r} in {rel} at {path}")
                    bad += 1
    print(f"c3-superseded-literal audit: {bad} hit(s) over {len(WITNESSES)} witnesses + live-source tier")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
