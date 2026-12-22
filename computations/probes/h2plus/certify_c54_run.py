#!/usr/bin/env python3
"""C5.4b runner (issue 14736): the cell-uniform correction certificates on cells covering the C3 window
[3/5, 61/10], the whole C3 window (the small-R cells close since the 2026-12-20 radial-weight fix), four cells at a time; each finished cell writes c54/cell-*.jsonl (skipped if present)."""
from __future__ import annotations

import sys
from fractions import Fraction as F
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import certify_c54_cell as CELL  # noqa: E402

EDGES = [F(k, 5) for k in range(3, 21)] + [F(22, 5), F(24, 5), F(26, 5), F(28, 5), F(61, 10)]
CELLS = list(zip(EDGES[:-1], EDGES[1:]))
OUT = HERE / "c54"


def one(c):
    try:
        return CELL.run_cell(c[0], c[1], OUT)
    except Exception as exc:  # noqa: BLE001  (report and continue with the other cells)
        return f"FAILED {c}: {exc!r}"


if __name__ == "__main__":
    OUT.mkdir(exist_ok=True)
    order = sorted(CELLS, key=lambda c: abs((c[0] + c[1]) / 2 - 2))      # the levels' region first
    with Pool(4) as pool:
        for r in pool.imap_unordered(one, order):
            print("done", r, flush=True)
