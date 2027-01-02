#!/usr/bin/env python3
"""Part A of PREREGISTRATION.md: knot per edge row from cell geometry (rules R1, R2). Nothing wired."""
from __future__ import annotations
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # noqa: E402
import json, sys, warnings, random
from pathlib import Path
warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
for p in (COMP, COMP / "substrate", COMP.parent / "tools" / "qou-substrate" / "python"):
    sys.path.insert(0, str(p))
import mpmath as mp  # noqa: E402
import snappy  # noqa: E402,F401
import spherogram as sp  # noqa: E402
import tetrahedral_3d_simplicial_binding as TB  # noqa: E402

set_compute_dps(50)
CLOS = [4, 10, 14, 20, 25, 35, 41, 63]
REF = ["8_5", "8_9", "8_10", "8_16", "8_17", "10_64", "10_79", "10_91", "10_94", "10_99",
       "10_100", "10_104", "10_106", "10_109", "4_1"]
pts = TB.build_fcc_shell_ordering(262, layers=False)


def d2(a, b):
    return sum((x - y) ** 2 for x, y in zip(a, b))


def exps(n, rule):
    A = 4 * n
    out = []
    for i in range(A - 6, A):
        if rule == "R1":
            g = sum(1 for j in range(i) if d2(pts[i], pts[j]) == 2)
        else:
            g = sum(1 for j in range(A) if j != i and d2(pts[i], pts[j]) == 2)
        out.append(min(max(g, 1), 3))
    return out


_c = {}


def knot(e):
    key = tuple(e)
    if key in _c:
        return _c[key]
    word = []
    for i, x in enumerate(e):
        word += [(1 if i % 2 == 0 else -2)] * x
    L = sp.Link(braid_closure=word)
    M = L.exterior()
    hyp = M.solution_type() == "all tetrahedra positively oriented"
    v = mp.mpf(str(M.high_precision().volume())) if hyp else mp.mpf(0)
    out = (v, hyp)
    _c[key] = out
    return out


refvol = {}
for r in REF:
    refvol[r] = mp.mpf(str(snappy.Manifold(r).high_precision().volume()))
refvol["Borromean"] = mp.mpf(str(snappy.Manifold("L6a4").high_precision().volume()))


def ident(v):
    for k, x in refvol.items():
        if v > 0 and abs(v - x) < mp.mpf(10) ** -20:
            return k
    return None


def same(a, b):
    return abs(a - b) < mp.mpf(10) ** -20


rng = random.Random(0)
excl = set()
for c in CLOS:
    excl |= {c - 1, c, c + 1}
ctrl = sorted(rng.sample([n for n in range(2, 64) if n not in excl], 8))
res = {}
for rule in ("R1", "R2"):
    V = {n: knot(exps(n, rule)) for n in range(1, 65)}
    def stat(S):
        return sum(1 for n in S if not same(V[n][0], V[n - 1][0]) and not same(V[n][0], V[n + 1][0]))
    sc, sk = stat(CLOS), stat(ctrl)
    res[rule] = {
        "closure_hits": sc, "control_hits": sk, "passes": bool(sc >= 5 and sk <= 3),
        "exps_at_closures": {n: exps(n, rule) for n in CLOS},
        "volumes_at_closures": {n: mp.nstr(V[n][0], 12) for n in CLOS},
        "hyperbolic_at_closures": {n: V[n][1] for n in CLOS},
        "reference_matches": {n: ident(V[n][0]) for n in range(1, 65) if ident(V[n][0])},
        "distinct_volumes": len({mp.nstr(V[n][0], 20) for n in range(1, 65)}),
        "n_hyperbolic": sum(1 for n in V if V[n][1]),
    }
    print(rule, json.dumps(res[rule], default=str)[:1500])
res["control_n"] = ctrl
(HERE / "shell-knot-per-edge-row.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(res, 'independent', 'snappy hyperbolic volumes and FCC shell geometry; never reads q0'), script_path=__file__, engine="mpmath", q0_anchor=False), indent=1, default=str))
