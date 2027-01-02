"""Preregistered probe (see PREREGISTRATION.md, issue #14072).

Exact identities with sympy; numbers with mpmath at 60 dps at the proton-pinned q0.
Measured values enter only in compare().  No float arithmetic.
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import itertools, json, sys
from fractions import Fraction
from pathlib import Path
import flint
import mpmath as mp
import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parents[2] / "substrate"))
from _precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
sys.path.insert(0, "tools/qou-substrate/python")
import qou_substrate.constants as C  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

Q0 = mp.mpf(C.q_at())

def qint(n, q=Q0):
    n = mp.mpf(n)
    return (q**n - q**(-n)) / (q - 1/q)

# ---- measured values: comparison only -------------------------------------
M_H, S_MH = mp.mpf("125.20"), mp.mpf("0.11")          # PDG 2024
V_EW = mp.mpf("246.21965")                              # from G_F
M_P = mp.mpf("0.93827208943")                           # CODATA 2022, GeV
TARGET_H = M_H / V_EW
SIG_H = S_MH / M_H
TARGET_NV = V_EW / M_P
SIG_NV = mp.mpf("256e-9")                               # block's stated scale uncertainty

def rel(x, t): return x / t - 1

out = {}

# ---- symbolic identities ----------------------------------------------------
q = sp.symbols("q", positive=True)
b2 = q + 1/q; b3 = q**2 + 1 + q**-2
out["identity_2b3_minus_3b2"] = str(sp.factor(sp.simplify(2*b3 - 3*b2 - (2*b2+1)*(b2-2))))
out["identity_b3_over_6_eq_half_mean_V1"] = str(sp.simplify(b3/6 - sp.Rational(1,2)*(q**2+1+q**-2)/3))

# ---- H1, H2: spin family and representation readings -----------------------
rows = []
for twoj in range(0, 5):
    n = twoj + 1
    val = mp.mpf(1)/2 * qint(n) / n
    rows.append({"reading": f"(1/2)[{n}]/{n} (j={Fraction(twoj,2)})", "value": mp.nstr(val, 15),
                 "rel_resid": mp.nstr(rel(val, TARGET_H), 6), "sigma": mp.nstr(rel(val, TARGET_H)/SIG_H, 4)})
for name, val in [("V(x)V* mean (1/2)[2]^2/4", mp.mpf(1)/2*qint(2)**2/4), ("singlet (1/2)", mp.mpf(1)/2)]:
    rows.append({"reading": name, "value": mp.nstr(val, 15),
                 "rel_resid": mp.nstr(rel(val, TARGET_H), 6), "sigma": mp.nstr(rel(val, TARGET_H)/SIG_H, 4)})
out["H1_H2"] = rows
shipped_r = abs(rel(qint(3)/6, TARGET_H))

# ---- H3: grammar hazard -------------------------------------------------------
base = {"1": mp.mpf(1)}
for n in range(2, 9):
    base[f"[{n}]"] = qint(n); base[f"[{n}]/{n}"] = qint(n)/n; base[f"1/[{n}]"] = 1/qint(n)
items = list(base.items())
X = dict(items)
for (a, x), (b, y) in itertools.combinations_with_replacement(items, 2):
    if a != "1" and b != "1":
        X[f"{a}*{b}"] = x*y
coeffs = sorted({Fraction(a, b) for a in range(1, 13) for b in range(1, 13)})
vals_shipped, vals_1s = {}, {}
allv = set()
for c in coeffs:
    cm = mp.mpf(c.numerator)/c.denominator
    for k, x in X.items():
        v = cm*x
        r = abs(rel(v, TARGET_H))
        key = mp.nstr(v, 20)
        if r <= shipped_r: vals_shipped.setdefault(key, f"{c}*{k}")
        if r <= SIG_H: vals_1s.setdefault(key, f"{c}*{k}")
        allv.add(key)
out["H3"] = {"grammar_size": len(coeffs)*len(X), "distinct_values": len(allv),
             "distinct_in_0.45_to_0.55": sum(1 for v in allv if 0.45 < float(v) < 0.55),
             "shipped_rank_examples": sorted(vals_shipped.values()), "shipped_abs_resid": mp.nstr(shipped_r, 6),
             "distinct_at_least_as_close_as_shipped": len(vals_shipped),
             "distinct_within_1sigma_mH": len(vals_1s),
             "examples_within_1sigma": sorted(vals_1s.values())[:25]}

# ---- V: electroweak tree structure ------------------------------------------------
P = mp.pi
def nv_root(tree):
    T = tree + 1/P
    H = qint(2)/(8*P)
    hb = 1 - 1/Q0
    c = hb**2
    with flint.ctx.workdps(80):
        poly = flint.acb_poly([
            flint.arb(-1),
            flint.arb(mp.nstr(T, 85)),
            flint.arb(mp.nstr(-H, 85)),
            flint.arb(mp.nstr(c * H, 85)),
        ])
        roots = [
            mp.mpc(r.real.mid().str(70, radius=False), r.imag.mid().str(70, radius=False))
            for r in poly.roots(tol=flint.arb(10) ** (-65))
        ]
    pos = [1/mp.re(r) for r in roots if abs(mp.im(r)) < mp.mpf(10)**-40 and mp.re(r) > 0]
    return max(pos)  # 1/alpha_v root of order N_v (the small-alpha branch)

def tree(k, trip=(4, 6, 8)):
    t = Q0**k * qint(2)/2
    for n in trip: t *= qint(n)
    return t

v1 = []
for k in [mp.mpf(x) for x in ("-2", "-1", "-0.5", "0", "0.5", "1", "1.5", "2", "3")]:
    nv = nv_root(tree(k))
    v1.append({"k": mp.nstr(k, 3), "Nv": mp.nstr(nv, 15), "rel": mp.nstr(rel(nv, TARGET_NV), 6),
               "sigma": mp.nstr(rel(nv, TARGET_NV)/SIG_NV, 4)})
out["V1"] = v1

cnt = {"1sigma": [], "1e-4": 0, "1e-3": 0, "total": 0}
for trip in itertools.combinations(range(2, 13, 2), 3):
    for k in (0, 1, 2):
        nv = nv_root(tree(k, trip)); r = abs(rel(nv, TARGET_NV)); cnt["total"] += 1
        if r <= SIG_NV: cnt["1sigma"].append(f"k={k},{trip}")
        if r <= mp.mpf("1e-4"): cnt["1e-4"] += 1
        if r <= mp.mpf("1e-3"): cnt["1e-3"] += 1
out["V2"] = cnt

# V3: N_v symmetric in the carrier triple (assignment drops out)
a, b, c3 = sp.symbols("a b c")
out["V3_symmetric"] = all(sp.simplify(a*b*c3 - sp.Mul(*p)) == 0 for p in itertools.permutations((a, b, c3)))

json.dump(out, open("computations/standard_model/higgs_prefactor_ew_tree/probe.out.json", "w"), indent=1, default=_mpf_strict_json_default)
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
