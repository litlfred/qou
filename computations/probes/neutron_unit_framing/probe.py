#!/usr/bin/env python3
"""Framing placements of the electron class-mass split (preregistered in PREREGISTRATION.md). Scope (a), exact sympy."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import derived_masses as dm
import qou_substrate.constants as C

q = sp.symbols("q", positive=True)
a, h, z = q**-2, q - 1 / q, q**3 / (q**2 + 1)
c = 1 / (a * z)
assert sp.simplify(a**2 * z - (z - h)) == 0
# skein terms: (coefficient, trace, writhe of the term); braid writhe W, strands n
reps = {"2-braid s1^2": dict(W=2, n=2, rew=(h, z, 1), free=(1, 1, 0)),
        "3-braid s1^2 s2": dict(W=3, n=3, rew=(h, z**2, 2), free=(1, z, 1))}
def parts(rep, P):
    W, n = rep["W"], rep["n"]
    out = []
    for key in ("rew", "free"):
        co, tr, w = rep[key]
        if P == "P0": fr = a**W
        elif P == "P1": fr = a**w
        elif P == "P2": fr = 1 if key == "rew" else a**W
        elif P == "P3": fr = a**W if key == "rew" else 1
        else: fr = 1
        out.append(sp.simplify(fr * c**(n - 1) * co * tr))
    return out
f_can = q**2 * (q**2 - 1) / (q**4 + 1)
q0 = dm._q_0(); me = mp.mpf(C.M_E_MEV_STR)
Fr = (mp.mpf(C.M_N_MEV_STR) - mp.mpf(C.M_P_MEV_STR) - me) / dm.q_beta_scored_mev(q0, me)
res = {}
for P in ("P0", "P1", "P2", "P3", "P4"):
    fs = {k: sp.simplify(r / (r + fr)) for k, (r, fr) in ((k, parts(v, P)) for k, v in reps.items())}
    f2, f3 = fs.values()
    inv = sp.simplify(f2 - f3) == 0
    mult = sp.factor(sp.simplify(f_can / f2))   # unit multiplier relative to canonical (unit = 1/f)
    br = sp.factor(sp.simplify(mult / mult.subs(q, 1 / q)))
    val = sp.lambdify(q, mult, "mpmath")(q0)
    res[P] = {"f_2braid": str(sp.factor(f2)), "f_3braid": str(sp.factor(f3)), "class_invariant": inv,
              "unit_multiplier": str(mult), "bar_ratio": str(br),
              "multiplier_at_q0": mp.nstr(val, 10), "vs_F_req_pct": mp.nstr((val / Fr - 1) * 100, 6)}
out = {"F_req": mp.nstr(Fr, 12), "placements": res,
       "admissible": [k for k, v in res.items() if v["class_invariant"]]}
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps(out, indent=1, default=str))
