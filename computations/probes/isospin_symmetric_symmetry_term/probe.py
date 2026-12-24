#!/usr/bin/env python3
"""Score the symmetry term built from pieces with a stated origin (beans qou-o16c, qou-r6r0).

Diagnostic only; see PREREGISTRATION.md. The scores use the per-term production run given on the
command line (double precision). The bond weights and shares are production's own.

Usage: python3 probe.py <diag.json>
"""
from __future__ import annotations

import json
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[2]
sys.path[:0] = [str(REPO / "computations"), str(REPO / "computations/nuclear")]

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
import numpy as np  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
)
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json, q0_stamped  # noqa: E402
from unified_bstarstar_joint_probe import build_tfcg_oct_complex  # noqa: E402

DPS = 40
set_compute_dps(DPS)
OUT = HERE / "isospin-symmetric-symmetry-term.witness.json"


def shares(a: int) -> tuple[int, ...]:
    """Edge shares, triangle caps and tetrahedron caps summed over the ball of `a` sites,

    then the same sums over the edges, faces and tetrahedra that the alternating placement turns on.
    """
    set_compute_dps(DPS)
    q = q_at(DPS)
    z = q**3 / (q**2 + 1)
    c = build_tfcg_oct_complex(a, build_fcc_shell_ordering(340), {})
    deg, nt, no = c["deg"], c["edge_nt"], c["edge_no"]
    edges = [
        (u, v, mp.mpf(1) if deg[u] <= 3 and deg[v] <= 3 else z / mp.sqrt(q) ** (nt[(u, v)] + no[(u, v)]))
        for u, v in c["edges"]
    ]
    kinds = (edges, c["tri_caps"], c["tet_caps"])
    up = set(c["p_pref"])
    total = [float(mp.fsum(x[-1] for x in k)) for k in kinds]
    # an edge or face is on when it is mixed, a tetrahedron when it has two sites on each half
    on = [
        float(mp.fsum(x[-1] for x in k if sum(i in up for i in x[:-1]) in ok))
        for k, ok in zip(kinds, ((1,), (1, 2), (2,)))
    ]
    return a, *total, *on


def weights() -> dict[str, float]:
    q = q_at(DPS)

    def n(k: int) -> mp.mpf:
        return (q**k - q**-k) / (q - 1 / q)

    s1 = compute_k2_slot1_invariants(q, work_dps=DPS)
    b = mp.mpf(str(M_E_MEV)) * (1 + q) / (1 - 1 / q) ** 3 * s1["b1_k2_markov"]
    rho = mp.sqrt(n(2) * n(3) / n(4))
    like = b * s1["w_like_over_pn"]
    eta = n(2) ** 2 / (n(3) ** 2 * n(4))
    vol = (2 * like + 4 * b) / n(2) + b * (8 * rho + (2 + 6 * eta) * rho**2 + rho**4) / 4
    # production's weights: the exact volume energy quoted by the evaluation thread
    assert abs(vol - mp.mpf("15.378765")) < mp.mpf("1e-5"), vol
    x = mp.cbrt(3 * mp.pi**2 * mp.sqrt(2) / 2)
    return {
        "b_pair": float(b),
        "b_like": float(like),
        "w_face": float(b * rho),
        "w_tet": float(b * rho**2),
        "kF_d": float(x),
        "form_factor_sq": float((mp.sin(x) / x) ** 2),
        "GA_from_bond": float(12 * like / n(2) * (mp.sin(x) / x) ** 2),
    }


def main() -> int:
    d = json.loads(Path(sys.argv[1]).read_text())
    w = weights()
    T = {(r[0], r[1]): r[2:] for r in d["terms"]}
    B = {(r[0], r[1]): (r[2], r[3]) for r in d["b"]}
    keys = [k for k in B if k in T]
    with ProcessPoolExecutor() as ex:
        S = {a: s for a, *s in ex.map(shares, sorted({z + n for z, n in keys}))}

    E = np.array([B[k][0] for k in keys])
    P = np.array([B[k][1] for k in keys])
    A = np.array([z + n for z, n in keys], float)
    D = np.array([abs(n - z) for z, n in keys], float)
    prod = np.array([T[k][2] for k in keys])
    se, sf, st, oe, of, ot = (np.array([S[z + n][i] for z, n in keys]) for i in range(6))

    def count(shift: float, t: np.ndarray) -> np.ndarray:
        """Bond energy that depends on isospin; `shift` = 1 at fixed isospin, 0 at fixed Z, N."""
        Z, N = (A - t) / 2, (A + t) / 2
        pair = Z * (N + shift) / (A * (A - 1))
        quart = Z * (Z - 1) * (N + shift) * (N + shift - 1) / (A * (A - 1) * (A - 2) * (A - 3))
        return (2 * se * (w["b_pair"] - w["b_like"]) + 3 * sf * w["w_face"]) * pair + 6 * st * w["w_tet"] * quart

    bond = count(1, D) - count(1, 0 * D)
    bond_quadratic = count(0, D) - count(0, 0 * D)
    ak, ks = d["akin"], d["kss"]
    k2, k1 = -ak * D**2 / A, -2 * ak * D / A
    arms = {
        "P": prod,
        "K": k2,
        "K1": k2 + k1,
        "KB": k2 + bond,
        "K1B": k2 + k1 + bond,
        "K1Bkappa": (k2 + k1) / (1 + ks * A ** (-1 / 3)) + bond,
    }
    # PREREGISTRATION-2: surface factor of a box with hard walls at fixed central density
    wall = 1 + (9 * np.pi / 8) ** (2 / 3) / 3 * A ** (-1 / 3)
    arms["KwB"] = k2 / wall + bond
    arms["K1wB"] = (k2 + k1) / wall + bond
    # PREREGISTRATION-3: the canted state
    y = D * (D + 2) / A**2
    pair_on, quart_on = oe * (w["b_pair"] - w["b_like"]) + of * w["w_face"], ot * w["w_tet"]
    canted = -(y * pair_on + (2 * y - y**2) * quart_on)
    arms["KC"] = k2 + canted
    arms["K1C"] = k2 + k1 + canted

    def score(term: np.ndarray) -> dict[str, float]:
        new = dict(zip(keys, term - prod))
        res = E - P - (term - prod)
        qb = [
            abs(m - p2 - (new[(z + 1, n - 1)] - new[(z, n)])) / abs(m)
            for z, n, m, _p, p2 in d["qb"]
            if (z, n) in new and (z + 1, n - 1) in new
        ]
        qa = [
            abs(m - p - (new[(z - 2, n - 2)] - new[(z, n)])) / abs(m)
            for z, n, m, p in d["qa"]
            if (z, n) in new and (z - 2, n - 2) in new
        ]
        return {
            "binding_pct": 100 * float(np.median(np.abs(res / E))),
            "beta_pct": 100 * float(np.median(qb)),
            "alpha_pct": 100 * float(np.median(qa)),
            "mean_residual_MeV_A_ge_200": float(res[A >= 200].mean()),
            "n": [len(res), len(qb), len(qa)],
        }

    scores = {k: score(v) for k, v in arms.items()}
    nz = D > 0
    prod_linear = -2 * 2 * ak * D / A / (1 + ks * A ** (-1 / 3))
    p1 = float(np.median((bond - bond_quadratic)[nz] / prod_linear[nz]))
    s = scores
    preds = {
        "P1_bond_linear_share_of_production_linear": [p1, p1 < 0.15],
        "P2": s["KB"]["beta_pct"] > s["P"]["beta_pct"] and s["K1B"]["beta_pct"] > s["P"]["beta_pct"],
        "P3": s["K1B"]["beta_pct"] < s["K1"]["beta_pct"] and s["KB"]["beta_pct"] < s["K"]["beta_pct"],
        "P4": s["K1B"]["binding_pct"] > s["P"]["binding_pct"],
        "Q1": all(s[w]["beta_pct"] > s[u]["beta_pct"] for w, u in (("KwB", "KB"), ("K1wB", "K1B"))),
        "Q2": all(s[w]["binding_pct"] > s[u]["binding_pct"] for w, u in (("KwB", "KB"), ("K1wB", "K1B"))),
    }
    small = (pair_on + 2 * quart_on) / A
    ratio = float(np.median(small[nz & (A >= 40)] / (-bond[nz & (A >= 40)] * A[nz & (A >= 40)]
                                                       / (D * (D + 2))[nz & (A >= 40)])))
    preds["R1_canted_over_average"] = [ratio, 1.4 < ratio < 1.8]
    for name, key in (("R2", "beta_pct"), ("R3", "binding_pct")):
        preds[name] = all(s[c][key] < s[u][key] for c, u in (("KC", "KB"), ("K1C", "K1B")))
    preds["R4"] = min(s["KC"]["beta_pct"], s["K1C"]["beta_pct"]) > s["P"]["beta_pct"]
    canted_coef = {str(a): float(np.median(small[A == a])) for a in (40, 100, 208)}
    coef = {str(a): float(np.median(-bond[m] * A[m] / (D[m] * (D[m] + 2)))) for a in (40, 100, 208) for m in [(A == a) & nz]}
    out = {
        "status": "diagnostic, nothing wired",
        "q0": mp.nstr(q_at(DPS), 20),
        "weights_MeV": w,
        "a_kin_MeV": ak,
        "shares_by_A": S,
        "bond_coefficient_of_D(D+2)/A_MeV": coef,
        "canted_coefficient_of_D(D+2)/A_MeV": canted_coef,
        "scores": scores,
        "predictions": preds,
    }
    atomic_write_json(OUT, q0_stamped(out))
    print(json.dumps({k: v for k, v in out.items() if k != "shares_by_A"}, indent=1))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
