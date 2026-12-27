#!/usr/bin/env python3
"""Symmetry coefficient with bonds and cells at the neighbour distance (bean qou-o16c).

Diagnostic only; see PREREGISTRATION-3-cells.md. Lengths are in units of the spacing d.

Usage: python3 cells.py
"""
from __future__ import annotations

import itertools
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations")]

import _path_bridge  # noqa: E402, F401
import numpy as np  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from scipy.special import spherical_jn  # noqa: E402

OUT = HERE / "bond-motion-cells.witness.json"
WEIGHTS = REPO / "computations/probes/isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"
FERMI = json.loads((HERE / "bond-motion-share.witness.json").read_text())["fermi_MeV"]
KF = float(np.cbrt(3 * np.pi**2 / np.sqrt(2)))
X = 0.05
SPECIES = [(spin, iso) for spin in (0, 1) for iso in (0, 1)]


def cell(size: int, weight, x: float, free: bool, exchange: bool = True) -> float:
    """Average weight of a cell of `size` nucleons at mutual distance d."""
    share = {0: (1 + x) / 4, 1: (1 - x) / 4}
    f = {}
    for iso in share:
        y = KF * float(np.cbrt(4 * share[iso])) if free else KF
        f[iso] = 3 * float(spherical_jn(1, y)) / y if exchange else 0.0
    total = 0.0
    for kinds in itertools.product(SPECIES, repeat=size):
        w = weight(sum(iso for _, iso in kinds))
        if w:
            m = [[1.0 if a == b else (f[s[1]] if s == t else 0.0) for b, t in enumerate(kinds)] for a, s in enumerate(kinds)]
            total += w * float(np.prod([share[s[1]] for s in kinds])) * float(np.linalg.det(np.array(m)))
    return total


def main() -> int:
    src = json.loads(WEIGHTS.read_text())
    w, q = src["weights_MeV"], float(src["q0"])
    two = q + 1 / q
    a_kin, average_motion = FERMI / 3, 3 * FERMI / 5
    sums = {
        "pairs": (2, lambda n: 6 * (w["b_pair"] if n == 1 else w["b_like"]) / two),
        "triangles": (3, lambda n: 8 * w["w_face"] / 4 if 0 < n < 3 else 0.0),
        "tetrahedra": (4, lambda n: 2 * w["w_tet"] / 4 if n == 2 else 0.0),
        "motion held in the pairs": (2, lambda n: average_motion),
    }
    rows = {}
    for name, (size, weight) in sums.items():
        size0 = cell(size, weight, 0, False, exchange=False)
        scale = size0 / cell(size, weight, 0, True)
        rows[name] = {
            "size_MeV": size0,
            "fillings_held_MeV": (size0 - cell(size, weight, X, False, exchange=False)) / X**2,
            "fillings_free_MeV": (size0 - scale * cell(size, weight, X, True)) / X**2,
        }
    held = a_kin + sum(r["fillings_held_MeV"] for r in rows.values())
    free = a_kin + sum(r["fillings_free_MeV"] for r in rows.values())
    larger = [rows[k]["fillings_free_MeV"] - rows[k]["fillings_held_MeV"] for k in ("triangles", "tetrahedra")]
    out = {
        "status": "diagnostic, nothing wired",
        "f_squared": float((3 * spherical_jn(1, KF) / KF) ** 2),
        "rows": rows,
        "coefficient_fillings_held_MeV": held,
        "coefficient_MeV": free,
        "production_MeV": 2 * a_kin,
        "predictions": {
            "J1": abs(free - held) < 1.5,
            "J2": 2 * a_kin - free > 3,
            "J3": max(abs(v) for v in larger) < 0.5,
        },
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
