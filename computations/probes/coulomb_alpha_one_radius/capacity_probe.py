#!/usr/bin/env python3
"""Capacity radius of the packed FCC cluster. See PREREGISTRATION-capacity.md.

Float64 sparse linear algebra (scipy) is used for the lattice Dirichlet solves; the result is a
percent-level DIAGNOSTIC, labelled as such in the witness, and enters no proof or production number."""
from __future__ import annotations
import itertools
import json
import math  # float64-ok: f64 lattice geometry for sparse CG capacity PDE
import sys
from pathlib import Path

import numpy as np  # float64-ok: f64 sparse CG capacity PDE
import scipy.sparse as sp  # float64-ok: f64 sparse Laplacian matrix
import scipy.sparse.linalg as spla  # float64-ok: f64 CG solver
from qou_substrate.witness import q0_stamped  # noqa: E402

_HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(_HERE))
import coulomb_alpha_one_radius_probe as P  # noqa: E402
mp = P.mp
# Watson integral of the fcc lattice, closed form (Guttmann 2010, P(0;1)_fcc = 9 Gamma(1/3)^6 / (2^(14/3) pi^4) = 1.344661...)
WATSON_FCC = 9 * mp.gamma(mp.mpf(1) / 3) ** 6 / (mp.mpf(2) ** (mp.mpf(14) / 3) * mp.pi ** 4)
NB = [v for v in itertools.product((-1, 0, 1), repeat=3) if sum(abs(x) for x in v) == 2]
SIGMA = 2.0


def ball_cluster(A):
    L = 10
    pts = [p for p in itertools.product(range(-L, L + 1), repeat=3) if sum(p) % 2 == 0]
    pts.sort(key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p))
    return pts[:A]


def greedy_cluster(A):
    occ = [(0, 0, 0)]; S = set(occ); cnt = {}
    for d in NB:
        cnt[d] = 1
    while len(occ) < A:
        best = min(cnt, key=lambda q: (-cnt[q], q[0] ** 2 + q[1] ** 2 + q[2] ** 2, q))
        occ.append(best); S.add(best); del cnt[best]
        for d in NB:
            q = (best[0] + d[0], best[1] + d[1], best[2] + d[2])
            if q not in S:
                cnt[q] = cnt.get(q, 0) + 1
    return occ


_BOX = {}


def box(L):
    if L not in _BOX:
        pts = [p for p in itertools.product(range(-L, L + 1), repeat=3)
               if sum(p) % 2 == 0 and p[0] ** 2 + p[1] ** 2 + p[2] ** 2 <= L * L]
        idx = {p: i for i, p in enumerate(pts)}
        _BOX[L] = (pts, idx)
    return _BOX[L]


def cap(S, L):
    """Current to the grounded exterior of the radius-L ball with potential 1 on S (centred)."""
    S = list(S)
    cx = [sum(p[k] for p in S) / len(S) for k in range(3)]
    sh = tuple(int(round(c)) for c in cx)
    sh = (sh[0], sh[1], sh[2] - ((sh[0] + sh[1] + sh[2]) % 2))  # keep parity
    S = {(p[0] - sh[0], p[1] - sh[1], p[2] - sh[2]) for p in S}
    pts, idx = box(L)
    free = [i for i, p in enumerate(pts) if p not in S]
    fpos = {i: k for k, i in enumerate(free)}
    rows, cols, vals = [], [], []
    b = np.zeros(len(free))
    for k, i in enumerate(free):
        p = pts[i]
        rows.append(k); cols.append(k); vals.append(12.0)
        for d in NB:
            q = (p[0] + d[0], p[1] + d[1], p[2] + d[2])
            if q in S:
                b[k] += 1.0
            elif q in idx:
                rows.append(k); cols.append(fpos[idx[q]]); vals.append(-1.0)
            # else: outside the ball, potential 0
    M = sp.csr_matrix((vals, (rows, cols)), shape=(len(free), len(free)))
    phi, info = spla.cg(M, b, rtol=1e-11, maxiter=20000)  # float64-ok: scipy sparse CG rtol
    assert info == 0, info
    # current out of S = sum over bonds S -> free of (1 - phi)
    cur = 0.0
    for p in S:
        for d in NB:
            q = (p[0] + d[0], p[1] + d[1], p[2] + d[2])
            if q in S:
                continue
            cur += 1.0 - (phi[fpos[idx[q]]] if q in idx else 0.0)
    return cur


def cap_inf(S, L):
    c = cap(S, L)
    return 1.0 / (1.0 / c + 1.0 / (4 * math.pi * SIGMA * L))


def main() -> int:
    q0 = float(P.q_at(dps=30))  # float64-ok: f64 PDE scaling factor
    As = [1, 3, 4, 7, 11, 13, 15, 23, 27, 39, 100, 206, 210, 234]
    out = {"label": "float64 diagnostic (scipy spsolve), percent level; comparison only", "clusters": {}}
    for name, build in (("ball", ball_cluster), ("greedy", greedy_cluster)):
        rows = {}
        for A in As:
            S = build(A)
            c24, c32 = cap_inf(S, 24), cap_inf(S, 32)
            rows[A] = (c24, c32)
        c1, c3 = rows[1][1], rows[3][1]
        print(f"\n[{name}]  Cap(1)={c1:.5f} (Watson 12/W_fcc={mp.nstr(12 / WATSON_FCC, 6)})")
        print("   A   Cap24    Cap32   L-diff   c_Ka    c_Kb")
        tab = {}
        for A in As:
            c24, c32 = rows[A]
            ka = q0 ** 2 * c32 / c1 / A ** (1 / 3)
            kb = q0 ** 2 * 3 ** (1 / 3) * c32 / c3 / A ** (1 / 3)
            tab[A] = {"cap_L24": f"{c24:.6f}", "cap_L32": f"{c32:.6f}", "c_Ka": f"{ka:.5f}", "c_Kb": f"{kb:.5f}"}
            print(f"{A:4d} {c24:8.4f} {c32:8.4f} {abs(c24/c32-1)*100:6.3f}% {ka:7.4f} {kb:7.4f}")
        out["clusters"][name] = tab
    t = out["clusters"]
    rising = all(float(t[n][234][k]) > float(t[n][3][k]) for n in t for k in ("c_Ka", "c_Kb"))  # float64-ok: f64 PDE table check
    q2 = all(float(t[n][234]["c_Ka"]) > 2 and float(t[n][234]["c_Kb"]) > 1.5 for n in t)  # float64-ok: f64 PDE table check
    q3 = all(abs(float(t[n][A]["cap_L24"]) / float(t[n][A]["cap_L32"]) - 1) < 0.01 for n in t for A in As)  # float64-ok: f64 PDE convergence check
    out["checks"] = {"Q1_c_rises_with_A": rising, "Q2_magnitudes": q2, "Q3_box_converged_1pct": q3}
    print(json.dumps(out["checks"], indent=1))
    from qou_substrate.witness import WitnessBuilder as _WB
    _payload = q0_stamped({"id": "coulomb-capacity-radius",
        "prereg": "PREREGISTRATION-capacity.md", "data": out}, "proton")
    _WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="python+scipy", q0_anchor="proton")
    (_HERE / "capacity.witness.json").write_text(json.dumps(_payload, indent=1) + "\n")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
