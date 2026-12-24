#!/usr/bin/env python3
"""Score the touching-nucleons symmetry term against the measured tables (bean qou-o16c).

Diagnostic only. The terms are fixed by contact.py before scoring. Everything but the symmetry term stays production's.

Usage: python3 score.py diag.json
"""
from __future__ import annotations

import json
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE.parents[2] / "computations")]

import _path_bridge  # noqa: E402, F401
import numpy as np  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402

sys.path.insert(0, str(HERE.parent / "isospin_symmetric_symmetry_term"))
from probe import shares  # noqa: E402

OUT = HERE / "bond-motion-score.witness.json"
WEIGHTS = HERE.parent / "isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"


def main() -> int:
    d = json.loads(Path(sys.argv[1]).read_text())
    c = json.loads((HERE / "bond-motion-contact.witness.json").read_text())
    old = json.loads((HERE / "bond-motion-cells.witness.json").read_text())["coefficient_MeV"]
    here, a_kin = c["at d"], c["a_kin_MeV"]
    terms = {(r[0], r[1]): r[4] for r in d["terms"]}
    table = {(r[0], r[1]): (r[2], r[3]) for r in d["b"]}
    keys = [k for k in table if k in terms]
    masses = sorted({z + n for z, n in keys})
    with ProcessPoolExecutor(3) as ex:
        counts = {a: s for a, *s in ex.map(shares, masses, chunksize=8)}
    A = np.array([z + n for z, n in keys], float)
    D = np.array([abs(n - z) for z, n in keys], float)
    prod = np.array([terms[k] for k in keys])
    seen, model = np.array([table[k] for k in keys]).T
    # cells per nucleon over their bulk value: 3 weighted pairs, 2 triangle caps, 1/2 tetrahedron cap
    per = np.array([counts[z + n][:3] for z, n in keys]) / A[:, None]
    q = float(json.loads(WEIGHTS.read_text())["q0"])
    bulk = np.array([6 / (q + 1 / q), 2.0, 0.5])
    pair, tri, tet = (per / bulk).T
    motion = a_kin + here["motion held in the pairs"]
    x2 = D**2 / A
    arms = {
        "production": prod,
        "spin-blind count, 16.9": -old * x2,
        "touching, pairs only": -(motion + here["pairs"] * pair) * x2,
        "touching, all cells": -(motion + here["pairs"] * pair + here["triangles"] * tri + here["tetrahedra"] * tet) * x2,
        "touching, all cells, no surface factor": -here["coefficient_MeV"] * x2,
    }

    def score(term: np.ndarray) -> dict[str, float]:
        new = dict(zip(keys, term - prod))
        res = seen - model - (term - prod)
        beta = [
            abs(m - p - (new[(z + 1, n - 1)] - new[(z, n)])) / abs(m)
            for z, n, m, _p, p in d["qb"]
            if (z, n) in new and (z + 1, n - 1) in new
        ]
        alpha = [
            abs(m - p - (new[(z - 2, n - 2)] - new[(z, n)])) / abs(m)
            for z, n, m, p in d["qa"]
            if (z, n) in new and (z - 2, n - 2) in new
        ]
        out = {"binding_pct": np.median(np.abs(res / seen)), "beta_pct": np.median(beta), "alpha_pct": np.median(alpha)}
        return {k: 100 * float(v) for k, v in out.items()} | {"mean_residual_MeV_A_ge_200": float(res[A >= 200].mean())}

    factors = {str(a): [float(v[A == a][0]) for v in (pair, tri, tet)] for a in (40, 100, 208)}
    out = {"status": "diagnostic, nothing wired", "cell_factors_pair_triangle_tetrahedron": factors}
    out["scores"] = {k: score(v) for k, v in arms.items()}
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps(out, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
