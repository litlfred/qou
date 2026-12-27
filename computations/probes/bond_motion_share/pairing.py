#!/usr/bin/env python3
"""Pairing with the attraction behind net bonds (bean qou-r6r0).

Diagnostic only; see PREREGISTRATION-4-pairing.md.

Usage: python3 pairing.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[2] / "computations"), str(HERE.parent / "model_pairing_force")]

import _path_bridge  # noqa: E402, F401
from exclusion import FORCE, SMALL, gap, lattice  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

OUT = HERE / "bond-motion-pairing.witness.json"
FERMI = json.loads((HERE / "bond-motion-share.witness.json").read_text())["fermi_MeV"]


def main() -> int:
    x = json.loads(FORCE.read_text())["inputs"]
    motion = 3 * FERMI / 5 / 6
    band, funcs = lattice(64)
    rows = {}
    for label, extra in (("bond energies as attraction", 0.0), ("motion added back", motion)):
        v = [x["neighbour_all_cells_MeV"] + extra, x["second_neighbour_MeV"]]
        rows[label] = {"attraction_MeV": v}
        for sym in ("A1g", "Eg", "T2g"):
            rows[label][sym] = gap(band, funcs[sym], v[: len(funcs[sym])], exclude=sym == "A1g")[0]
    new = rows["motion added back"]
    out = {
        "status": "diagnostic, nothing wired",
        "motion_per_pair_MeV": motion,
        "gaps_MeV": rows,
        "predictions": {"K1": new["A1g"] < SMALL, "K2": new["T2g"] > 1},
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
