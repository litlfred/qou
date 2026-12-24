#!/usr/bin/env python3
"""Static (reversal-consistent) reading of the one-sided vertex factor. Preregistered in PREREGISTRATION.md.

Scope (a). Exact sympy for T1 and the first-order bound; mpmath (set_compute_dps) for values.
The CODATA difference enters only as the comparison target Q_target; it feeds no formula.
"""
import itertools, json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
import sympy as sp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
import derived_masses as dm
import qbeta.qbeta_e0 as e0
import qou_substrate.constants as C

out = {}
# ---------------- T1 (exact) ----------------
q = sp.symbols("q", positive=True)
bar = lambda f: sp.simplify(f.subs(q, 1 / q))
two = q + 1 / q
o = (q - 1 / q) / two
P = q**12 - 3*q**10 + 3*q**8 - 5*q**6 + 3*q**4 - 3*q**2 + 1
eps = (q**2 - 1) * P / (q**4 * (q**2 + 1)**3)
eps_ps = two**3 / 3 * eps
fac = (1 + o)**-2
inv = two**2 / 4
t1 = {
    "eps_ps_bar_odd": sp.simplify(bar(eps_ps) + eps_ps) == 0,
    "factor_eq_qm2_times_inv": sp.simplify(fac - q**-2 * inv) == 0,
    "inv_bar_invariant": sp.simplify(bar(inv) - inv) == 0,
    "inv_minus_1": str(sp.factor(sp.simplify(inv - 1))),          # (q^2-1)^2/(4q^2) >= 0
    "factor_bar_is_(1-o)^-2": sp.simplify(bar(fac) - (1 - o)**-2) == 0,
    "factor_bar_over_factor": str(sp.simplify(bar(fac) / fac)),   # q^4
    "factor_not_bar_invariant": sp.simplify(bar(fac) - fac) != 0,
}
out["T1"] = t1

# first-order coefficients: ln([n]/n) = (n^2-1) x/24 + O(x^2), x = (q-1/q)^2
lam = sp.symbols("lam")
xs = (2 * sp.sinh(lam))**2
coef = {}
for n in (2, 3, 4, 5):
    qn = sp.sinh(n * lam) / sp.sinh(lam)
    s = sp.series(sp.log(qn / n), lam, 0, 4).removeO()
    coef[n] = sp.nsimplify(sp.simplify(s.coeff(lam, 2) / 4))      # x = 4 lam^2 + O(lam^4)
out["first_order_ln([n]/n)_over_x"] = {n: str(c) for n, c in coef.items()}

# ---------------- values ----------------
mpf = mp.mpf
q0 = dm._q_0()
me = mpf(C.M_E_MEV_STR); mn = mpf(C.M_N_MEV_STR); mpr = mpf(C.M_P_MEV_STR)
Qt = mn - mpr - me
Qs = dm.q_beta_scored_mev(q0, me)
Fr = Qt / Qs
x0 = (q0 - 1 / q0)**2
qn = lambda n, qq: (qq**n - qq**-n) / (qq - 1 / qq)
out["values"] = {"q0": mp.nstr(q0, 20), "F_req": mp.nstr(Fr, 12), "x": mp.nstr(x0, 12),
                 "lnF_over_x": mp.nstr(mp.log(Fr) / x0, 8)}

# ---------------- T2 (family) ----------------
r2 = qn(2, q0) / 2; r3 = qn(3, q0) / 3; rho = 4 * qn(3, q0) / (3 * qn(2, q0)**2)
fam = {}
for a, b in itertools.product(range(-3, 4), repeat=2):
    fam[f"([2]/2)^{a} ([3]/3)^{b}"] = r2**a * r3**b
for k in (-2, -1, 1, 2):
    fam[f"rho^{k}"] = rho**k
dev = {k: v / Fr - 1 for k, v in fam.items()}
hits = [k for k, d in dev.items() if abs(d) < mpf("0.01")]
best = sorted(dev.items(), key=lambda kv: abs(kv[1]))[:5]
span = mp.log(3) - mp.log(mpf("0.3"))
out["T2"] = {"N": len(fam), "hits_within_1pct": hits,
             "null_expected": mp.nstr(len(fam) * 2 * mp.log(mpf("1.01")) / span, 6),
             "nearest": [(k, mp.nstr(d * 100, 6) + " %") for k, d in best],
             "min_G": mp.nstr(min(fam.values()), 8),
             "reach_first_order_bound": "3*(3+8)/24 = 1.375 (in units of x)"}

# ---------------- T3 (reading) ----------------
out["T3"] = {"q^-2 (handed piece, into E0)": mp.nstr((q0**-2 / Fr - 1) * 100, 6) + " %",
             "[2]^2/4 (invariant piece)": mp.nstr((qn(2, q0)**2 / 4 - 1) * 100, 6) + " %",
             "product = (1+o)^-2": mp.nstr((q0**-2 * qn(2, q0)**2 / 4 / Fr - 1) * 100, 6) + " %"}

# ---------------- B (sensitivity) ----------------
def Qcell(qq, tower="ruled", unit=True):
    hb = 1 - 1 / qq
    t = {"ruled": 1 / (1 - hb**2), "none": mpf(1), "mode2": 1 / (1 - hb**2 * qn(2, qq)**2),
         "bar-pairing": qq / (qq**2 - qq + 1)}[tower]
    E = me / (qq * (qq - 1)) * t / (e0.u1_class_factor(qq) if unit else 1)
    return abs(dm.eps_flavour_v3_per_state(qq)) * E
assert abs(Qcell(q0) / Qs - 1) < mpf(10) ** -40, "cell reconstruction failed"
qm = dm._q_0_muon()
sens = {"muon pin": Qt / Qcell(qm), "tower none": Qt / Qcell(q0, "none"), "tower mode 2": Qt / Qcell(q0, "mode2"),
        "tower bar-pairing": Qt / Qcell(q0, "bar-pairing"), "no class unit": Qt / Qcell(q0, unit=False)}
out["B"] = {k: {"F_req": mp.nstr(v, 10), "shift_pct": mp.nstr((v / Fr - 1) * 100, 6)} for k, v in sens.items()}
out["B"]["near_hit_spread_pct"] = "-0.536 ((1+o)^-2), -0.17 (H_q), +0.354 (1/(1+2o)), +0.539 (composed)"

(HERE / "result.json").write_text(json.dumps(out, indent=1, default=str))
print(json.dumps(out, indent=1, default=str))
