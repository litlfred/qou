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


def main() -> int:
    bad = 0
    for rel in WITNESSES:
        data = json.loads((ROOT / rel).read_text())
        for path, s in strings(data):
            for lit in SUPERSEDED:
                if lit in s:
                    print(f"SUPERSEDED {lit!r} in {rel} at {path}")
                    bad += 1
    print(f"c3-superseded-literal audit: {bad} hit(s) over {len(WITNESSES)} witnesses")
    return 1 if bad else 0


if __name__ == "__main__":
    sys.exit(main())
