"""Pass 9C probe: E0 from conservation at the beta vertex (no Q_beta, no measured input).

Preregistration: PREREGISTRATION.md (this directory), written before this file.
Exact: sympy over Q(q). mpmath 60 dps only for comparison numbers at the pin q0.
m_e is the CAL-1 unit; E0 posited forms come from qbeta.qbeta_e0 (comparison only).
"""
import json, pathlib
import sympy as sp
import mpmath as mp

import sys as _s, pathlib as _pl
_s.path.insert(0, str(_pl.Path(__file__).resolve().parents[3] / 'tools/qou-substrate/python'))
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = sp.symbols("q", positive=True)
qi = 1 / q
h = q - qi
hb = 1 - qi
P = q + qi - 2
two = q + qi
three = q**2 + 1 + qi**2
out = {}

# ---- (i) 2-dim Hecke rep -----------------------------------------------------
c = sp.symbols("c")
s0 = sp.Matrix([[q, 1], [0, -qi]])
s1 = sp.Matrix([[-qi, 0], [c, q]])
braid = sp.simplify(s0 * s1 * s0 - s1 * s0 * s1)
csol = sp.solve([e for e in braid if e != 0], c)
cval = csol[0] if isinstance(csol, list) else csol[c]
cval = cval if not isinstance(cval, tuple) else cval[0]
s1 = s1.subs(c, cval)
I2 = sp.eye(2)
for s in (s0, s1):
    assert sp.simplify(s * s - h * s - I2) == sp.zeros(2)
assert sp.simplify(s0 * s1 * s0 - s1 * s0 * s1) == sp.zeros(2)
s1inv = s1 - h * I2
assert sp.simplify(s1 * s1inv) == I2
V = sp.simplify(s0 * s1inv)
trV = sp.simplify(V.trace()); detV = sp.simplify(V.det())
out["i_c"] = str(cval)
out["I1_trV"] = str(sp.factor(trV)); out["I1_trV_eq_-1-h2"] = sp.simplify(trV - (-1 - h**2)) == 0
out["I1_detV_eq_1"] = sp.simplify(detV - 1) == 0
V3 = sp.simplify(V**3)
deficit = sp.simplify(2 - V3.trace())
out["I2_2-trV3"] = str(sp.factor(deficit))
out["I2_eq_h4[3]"] = sp.simplify(deficit - h**4 * three) == 0
out["I2_eq_P2(P+4)^2[3]"] = sp.simplify(deficit - P**2 * (P + 4)**2 * three) == 0
out["I2_[3]_eq_3+h2"] = sp.simplify(three - 3 - h**2) == 0
# Cayley-Hamilton: V^2 + (1+h^2) V + 1 = 0
out["I1_CH"] = sp.simplify(V**2 + (1 + h**2) * V + I2) == sp.zeros(2)

# orders at q = 1 (exact, via series in t = q-1)
t = sp.symbols("t")
def order(expr):
    e = sp.simplify(expr.subs(q, 1 + t))
    lt = sp.series(e, t, 0, 6).removeO()
    lt = sp.expand(lt)
    terms = sp.Poly(sp.expand(lt * t**6), t).monoms() if lt != 0 else []
    return min(m[0] for m in terms) - 6 if terms else None
E0_over_me = 1 / (q * (q - 1))
tower = 1 / (1 - hb**2)
E0t_over_me = sp.simplify(E0_over_me * tower)
out["I3_ord_E0"] = order(E0_over_me)
out["I3_ord_4sin2(d/2)"] = order(deficit)
# delta leading behaviour: delta = 3*theta - 2pi, cos theta = -(1+h^2)/2
# delta ~ sqrt(3) h^2 near q=1 (checked numerically below, ord 2)

# comparison numbers at q0 (comparison only)
import sys
sys.path[:0] = ["computations", "tools/qou-substrate/python"]
import qou_substrate.constants as C
q0 = mp.mpf(C.Q_50_DIGIT_STR); me = mp.mpf(C.M_E_MEV_STR)
f = lambda e: mp.mpf(sp.N(e.subs(q, sp.Rational(str(C.Q_50_DIGIT_STR))), 60))
theta0 = mp.acos(-(1 + f(h)**2) / 2)
delta0 = 3 * theta0 - 2 * mp.pi
E0 = me * f(E0_over_me); E0t = me * f(E0t_over_me)
sin2 = f(deficit)
cands = {
    "me*delta": me * delta0,
    "me*delta/P": me * delta0 / f(P),
    "me/delta": me / delta0,
    "me*hbar/delta": me * f(hb) / delta0,
    "me*4sin2/P": me * sin2 / f(P),
    "me/(4sin2)": me / sin2,
}
out["comparison_only"] = {
    "q0": mp.nstr(q0, 20), "m_e_MeV": mp.nstr(me, 15),
    "theta0_minus_2pi/3": mp.nstr(theta0 - 2 * mp.pi / 3, 15),
    "delta0": mp.nstr(delta0, 15), "sqrt3_h2": mp.nstr(mp.sqrt(3) * f(h)**2, 15),
    "check_4sin2(delta0/2)_vs_exact": mp.nstr(4 * mp.sin(delta0 / 2)**2 - sin2, 5),
    "E0_order_zero_MeV": mp.nstr(E0, 15), "E0_tower_MeV": mp.nstr(E0t, 15),
    "candidates_MeV_and_ratio_to_E0_tower": {k: [mp.nstr(v, 12), mp.nstr(v / E0t, 8)] for k, v in cands.items()},
}
# delta order: ratio delta/h^2 near q=1
qs = mp.mpf("1.000001")
hs = qs - 1 / qs
ds = 3 * mp.acos(-(1 + hs**2) / 2) - 2 * mp.pi
out["I3_delta_over_h2_at_q=1+1e-6"] = mp.nstr(ds / hs**2, 15)

# ---- (ii) conservation candidates ---------------------------------------------
ws = {"q^-2": qi**2, "2q^-1 hbar": 2 * qi * hb, "hbar^2": hb**2, "1": sp.Integer(1)}
cons = {}
for k, w in ws.items():
    e1 = sp.Rational(3, 2) * P * w
    e2 = w * ((two / 2)**3 - 1)
    cons[k] = {"3P/2*w": {"ord": order(e1), "eq_E0": sp.simplify(e1 - E0_over_me) == 0,
                          "eq_E0_tower": sp.simplify(e1 - E0t_over_me) == 0,
                          "ratio_to_E0_tower_at_q0": mp.nstr(f(e1) / f(E0t_over_me), 8)},
               "w*(([2]/2)^3-1)": {"ord": order(e2), "eq_E0": sp.simplify(e2 - E0_over_me) == 0,
                          "ratio_to_E0_tower_at_q0": mp.nstr(f(e2) / f(E0t_over_me), 8)}}
out["C1"] = cons
U = sp.factor(sp.simplify(E0_over_me / (sp.Rational(3, 2) * P)))
out["C2_needed_unit_U/me"] = str(U); out["C2_ord_U"] = order(U)
out["C2_E0_times_P_eq_qinv_hbar"] = sp.simplify(E0_over_me * P - qi * hb) == 0

# ---- (iii) tower ---------------------------------------------------------------
out["T1_V_on_trivial"] = sp.simplify(q * qi) == 1   # sigma -> q: V -> q * q^-1
out["T1_V_on_sign"] = sp.simplify((-qi) * (-q)) == 1  # sigma -> -q^-1: V -> (-q^-1)(-q)
# |eig| = 1 on 2-dim when 0 <= h^2 <= 1: disc = (1+h^2)^2 - 4 <= 0
out["T1_disc_2dim"] = str(sp.factor(sp.simplify((1 + h**2)**2 - 4)))
out["T2_1-hbar2_eq_down_weights"] = sp.simplify((1 - hb**2) - (qi**2 + 2 * qi * hb)) == 0
out["T2_tower_closed"] = str(sp.factor(sp.simplify(tower)))
N = sp.symbols("N", integer=True, positive=True)
for n in range(1, 6):
    assert sp.simplify((qi**2 + 2 * qi * hb) * sum(hb**(2 * k) for k in range(n)) - (1 - hb**(2 * n))) == 0
out["T2_truncations_exact_N1..5"] = True
# does any V-cycle quantity have ratio hbar^2? spectral radius check at q0 of V on 2-dim
# exact: char poly x^2 + (1+h^2) x + 1 has det 1; when its discriminant (1+h^2)^2 - 4 < 0 the roots are
# complex conjugates, so |lambda|^2 = det = 1 (no root finder)
_disc = (1 + f(h)**2)**2 - 4
assert _disc < 0
out["T1_abs_eig_2dim_at_q0"] = "1 (exact: det 1, discriminant < 0)"

json.dump(out, open(pathlib.Path(__file__).with_name("result.json"), "w"), indent=1, default=str)
print(json.dumps(out, indent=1, default=str))
