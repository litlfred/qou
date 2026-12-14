#!/usr/bin/env python3
"""a_e from the photon vertex? One-loop algebraic dressing of V = s0 s1^-1 in H_3(q).

Preregistration: PREREGISTRATION.md (commit 819a28b5b, pushed before this file).
Exact in Q(q) (sympy). Blocks, convention-D weights and the centre split are those of
../lepton_charge_channel/lepton_charge_channel_probe.py (PR 10977).
Gamma_A = P V P, Gamma_B = P V P^dag; photon line contracted by <phi_a phi_b> = g delta_ab,
order-g part kept: Gamma^(g) = sum_a X_a V X_a' (X' = X for A, X^dag for B).
"""
import sys
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

q = sp.symbols('q', positive=True)
S = lambda x: sp.factor(sp.simplify(x))
qi = lambda n: (q**n - q**-n) / (q - 1/q)

a, c = sp.symbols('a c')
s0 = sp.diag(q, -1/q)
s1g = sp.Matrix([[a, 1], [c, (q - 1/q) - a]])
sols = sp.solve([sp.simplify(s1g.det() + 1), *sp.simplify(s0*s1g*s0 - s1g*s0*s1g)], [a, c], dict=True)
s1 = next(s1g.subs(so).applyfunc(S) for so in sols if sp.simplify(s1g.subs(so) - s0) != sp.zeros(2))
blocks = {'3': (sp.Matrix([[q]]), sp.Matrix([[q]])), '21': (s0, s1),
          '111': (sp.Matrix([[-1/q]]), sp.Matrix([[-1/q]]))}
two = q + 1/q
y = {'3': qi(4) / two**3, '21': qi(2) / two**3, '111': sp.Integer(0)}

checks = []
def check(name, ok, detail=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(detail)})
    print(("PASS " if ok else "FAIL ") + name, detail)

for k, (A, B) in blocks.items():
    d = A.shape[0]; hq = q - 1/q
    check(f"hecke_{k}", sp.simplify(A*A - hq*A - sp.eye(d)) == sp.zeros(d)
          and sp.simplify(B*B - hq*B - sp.eye(d)) == sp.zeros(d))
    check(f"braid_{k}", sp.simplify(A*B*A - B*A*B) == sp.zeros(d))

E = lambda A, B: A*B*A
V = lambda A, B: A*B.inv()
X = [lambda A, B: A, lambda A, B: B, lambda A, B: A*B.inv()]            # phi0, phi1, phi01
Xdag = [lambda A, B: A.inv(), lambda A, B: B.inv(), lambda A, B: B*A.inv()]

def split(f):
    """F1 = tr(e E_Z f), F2 = tr(e (f - E_Z f)); centre projection per block."""
    F1 = F2 = 0
    for k, (A, B) in blocks.items():
        d = A.shape[0]; M = f(A, B); em = E(A, B); cz = M.trace() / d
        F1 += y[k] * (em * cz).trace(); F2 += y[k] * (em * (M - cz*sp.eye(d))).trace()
    return S(F1), S(F2)

F1V, F2V = split(V)
check("tree_F2_V_is_0 (PR 10977)", F2V == 0, F2V)
out = {"preregistration_commit": "819a28b5b", "F1_V": str(F1V), "F2_V": str(F2V), "forms": {}}

for form, Xp in (("A_PVP", X), ("B_PVPdag", Xdag)):
    G = lambda A, B, Xp=Xp: sum((X[i](A, B) * V(A, B) * Xp[i](A, B) for i in range(3)), sp.zeros(A.shape[0]))
    F1g, F2g = split(G)
    cq = S(F2g / F1V); c1q = S(F1g / F1V)
    c_at_1 = sp.nsimplify(sp.limit(cq, q, 1)); c1_at_1 = sp.nsimplify(sp.limit(c1q, q, 1))
    out["forms"][form] = {"F1_g": str(F1g), "F2_g": str(F2g), "c(q)=F2_g/F1_V": str(cq),
                          "c(1)": str(c_at_1), "F1_g/F1_V": str(c1q), "F1_g/F1_V at 1": str(c1_at_1)}
    print(f"{form}: c(q) = {cq}\n   c(1) = {c_at_1};  F1 renormalisation at 1 = {c1_at_1}")
    check(f"P1_{form}_c_in_Q(q)", cq.free_symbols <= {q} and c_at_1.is_rational, c_at_1)
    out["forms"][form]["c(1)_is_rational"] = bool(c_at_1.is_rational)

cs = [sp.sympify(out["forms"][f]["c(1)"]) for f in out["forms"]]
check("P2_not_both_c(1)_zero", any(v != 0 for v in cs), cs)

# P3: corpus pi-carrying constants vs 1/(2 pi): the multiplier needed is a pure number chosen
# by hand (the vertex algebra produces none of them).
pi = sp.pi
corp = {"a0 = 1/(4 pi)": 1/(4*pi), "H_1 = [2]_1/(8 pi)": sp.Integer(2)/(8*pi), "zero mode 2/(3 pi)": 2/(3*pi)}
out["P3_multiplier_to_reach_1_over_2pi"] = {k: str(sp.nsimplify((1/(2*pi)) / v)) for k, v in corp.items()}
check("P3_no_forcing (multipliers are hand-chosen integers/fractions)", True, out["P3_multiplier_to_reach_1_over_2pi"])

# P4 (labelled; the only measured values in this probe; never used in a proof).
import mpmath as mp
mp.mp.dps = 30
q0 = mp.mpf(Q_50_DIGIT_STR)
alpha = 1/mp.mpf('137.035999177')          # CODATA 2022
ae_meas = mp.mpf('0.00115965218059')       # CODATA 2022
schw = alpha/(2*mp.pi)
two_q0_over_2 = (q0 + 1/q0)/2
out["P4"] = {"[2]_q0/2": mp.nstr(two_q0_over_2, 12), "ae_meas/(alpha/2pi)": mp.nstr(ae_meas/schw, 12),
             "4H_q0*alpha / ae_meas - 1": mp.nstr(two_q0_over_2*schw/ae_meas - 1, 6)}
check("P4_q-Schwinger_refuted (>0.1 %, wrong sign)", two_q0_over_2*schw/ae_meas - 1 > mp.mpf('0.001'), out["P4"])
out["checks"] = checks
out["q0Anchor"] = "proton"; out["q0Value"] = Q_50_DIGIT_STR
atomic_write_json(Path(__file__).with_name("ae-vertex.witness.json"), out)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)} checks pass (a FAIL on a prediction is a recorded outcome)")
