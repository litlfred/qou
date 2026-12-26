#!/usr/bin/env python3
"""Pair matrix of the model's own isospin-1 bond between valence orbits (bean qou-r6r0).

Diagnostic only; see PREREGISTRATION.md and PREREGISTRATION-2-background.md. Quadrature in double precision.

Usage: python3 probe.py
"""
from __future__ import annotations

import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations")]

import _path_bridge  # noqa: E402, F401
import numpy as np  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION, M_PI_PM_MEV_VALIDATION  # noqa: E402
from coulomb_energy import HBAR_C_MEV_FM  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from qou_substrate.precision import f64_repr_strings  # noqa: E402  float64 by construction: shortest round-trip strings
from scipy.special import eval_genlaguerre, eval_legendre, gammaln  # noqa: E402

OUT = HERE / "model-pairing-force.witness.json"
WEIGHTS = REPO / "computations/probes/isospin_symmetric_symmetry_term/isospin-symmetric-symmetry-term.witness.json"

A = 208
HBARC = float(HBAR_C_MEV_FM)
M_PION, M_NUCLEON = float(M_PI_PM_MEV_VALIDATION), float(M_P_MEV_VALIDATION)
D = 1.5 * HBARC / M_PION
R0 = (3 / (4 * np.pi * np.sqrt(2))) ** (1 / 3) * D
HW = 1.25 * 1.5 ** (1 / 3) * HBARC**2 / (M_NUCLEON * R0**2) * A ** (-1 / 3)
B = HBARC / np.sqrt(M_NUCLEON * HW)

# (n, l, 2j)
SHELLS = {
    "protons 82-126": [(0, 5, 9), (1, 3, 7), (1, 3, 5), (2, 1, 3), (2, 1, 1), (0, 6, 13)],
    "neutrons 126-184": [(0, 6, 11), (1, 4, 9), (1, 4, 7), (2, 2, 5), (2, 2, 3), (3, 0, 1), (0, 7, 15)],
}


def radial(n: int, l: int, r: np.ndarray) -> np.ndarray:  # noqa: E741
    x = r / B
    ln = 0.5 * (np.log(2.0) + gammaln(n + 1) - gammaln(n + l + 1.5)) - 1.5 * np.log(B)
    return np.exp(ln - x**2 / 2) * x**l * eval_genlaguerre(n, l + 0.5, x**2)


def density(o1: tuple, o2: tuple, r: float, nodes: int = 160) -> float:
    """Product of the two pair functions, integrated over everything but the separation `r`.

    With u = r1 + r2 and w = r1 - r2 the region is u >= r, |w| <= r.
    """
    t, wt = np.polynomial.legendre.leggauss(nodes)
    top = 14 * B
    u, wu = r + (top - r) * (t + 1) / 2, wt * (top - r) / 2
    w, ww = r * t, wt * r
    r1, r2 = (u[:, None] + w) / 2, (u[:, None] - w) / 2
    c = np.clip((r1**2 + r2**2 - r**2) / (2 * r1 * r2), -1, 1)

    def pair(o: tuple) -> np.ndarray:
        n, l, _ = o  # noqa: E741
        return radial(n, l, r1) * radial(n, l, r2) * np.sqrt(2 * l + 1) / (4 * np.pi) * eval_legendre(l, c)

    return float(8 * np.pi**2 * r * np.einsum("i,j,ij->", wu, ww, r1 * r2 * pair(o1) * pair(o2)) / 2)


def main() -> int:
    w = {k: float(v) for k, v in json.loads(WEIGHTS.read_text())["weights_MeV"].items()}
    q = float(json.loads(WEIGHTS.read_text())["q0"])
    v = w["b_like"] / (q + 1 / q)
    strength = v * D**3 / np.sqrt(2) * 12 / (4 * np.pi * D**2)
    production = 3 * w["w_tet"] / np.sqrt(A)

    t, wt = np.polynomial.legendre.leggauss(60)
    rs, wr = 6 * B * (t + 1), wt * 6 * B
    # PREREGISTRATION-2: cells completed with the surrounding nucleons; w_oct = w_tet^2 / b_pair
    octa = w["w_tet"] ** 2 / w["b_pair"] / 4
    cells = v + w["w_face"] / 2 + w["w_tet"] / 8
    cost = 410.0  # MeV, isospin-1 pair on one site (2026-12-23-hop-size-and-on-site-cost.md)
    volume = D**3 / np.sqrt(2)
    # strength of a force spread over the sphere of radius r that holds `count` neighbours
    levels = {
        "bond": [(v, 12, D)],
        "bond, triangles, tetrahedra": [(cells, 12, D)],
        "all cells": [(cells + 2 * octa, 12, D), (octa, 6, np.sqrt(2) * D)],
    }
    out, worst = {}, 0.0
    for name, orbits in SHELLS.items():
        for o in {(n, l, 0) for n, l, _ in orbits}:
            worst = max(worst, abs(sum(k * density(o, o, r) for r, k in zip(rs, wr)) - 1))
        # share of spin 0 in a pair of angular momentum 0 in orbit j: (2j+1)/(2(2l+1))
        s = [np.sqrt((jj + 1) / (2 * (2 * l + 1))) for _, l, jj in orbits]
        M = np.array([[strength * s[i] * s[k] * density(a, b, D) for k, b in enumerate(orbits)]
                      for i, a in enumerate(orbits)])
        lam = float(np.linalg.eigvalsh(M)[-1])
        pairs = sum((jj + 1) / 2 for *_, jj in orbits)
        out[name] = {
            "pair_matrix_MeV": M.tolist(),
            "largest_eigenvalue_MeV": lam,
            "gap_bound_MeV": lam / 2,
            "over_production": lam / 2 / production,
            "uniform_matter_MeV": w["GA_from_bond"] / A * pairs / 2,
        }

        def matrix(r: float) -> np.ndarray:
            return np.array([[s[i] * s[k] * density(a, b, r) for k, b in enumerate(orbits)]
                             for i, a in enumerate(orbits)]) / (4 * np.pi * r**2)

        base = {}
        for label, shells in levels.items():
            total = sum(volume * u * count * matrix(r) for u, count, r in shells)
            base[label] = float(np.linalg.eigvalsh(total)[-1]) / 2
        contact = float(np.linalg.eigvalsh(volume * cost * matrix(D / 1000))[-1]) / 2
        out[name]["gap_bound_by_force_MeV"] = base
        out[name]["all_cells_over_production"] = base["all cells"] / production
        out[name]["site_sharing_cost_MeV"] = contact
    assert worst < 1e-4, worst
    res = {
        "status": "diagnostic, nothing wired",
        "inputs": {"d_fm": D, "r0_fm": R0, "hw_MeV": HW, "b_fm": B, "v_MeV": v, "neighbour_all_cells_MeV": cells + 2 * octa, "second_neighbour_MeV": octa, "production_MeV": production},
        "norm_error": worst,
        "shells": out,
        "predictions": {
            "P1": all(x["over_production"] < 0.5 for x in out.values()),
            "P3": all(x["all_cells_over_production"] > 0.25 for x in out.values()),
            "P4": all(x["all_cells_over_production"] < 1 for x in out.values()),
            "P5": all(x["site_sharing_cost_MeV"] > x["gap_bound_by_force_MeV"]["all cells"] for x in out.values()),
            "P2": all(x["gap_bound_MeV"] > 3 * x["uniform_matter_MeV"] for x in out.values()),
        },
    }
    atomic_write_json(OUT, q0_stamped(f64_repr_strings(json.loads(json.dumps(res, default=float)))))
    print(json.dumps(res, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
