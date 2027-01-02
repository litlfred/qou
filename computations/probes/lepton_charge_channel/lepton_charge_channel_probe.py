#!/usr/bin/env python3
"""Lepton photon response: centre (charge-like) vs non-central (Pauli-like) split.

Pre-registration: PREREGISTRATION.md (commit 705b9c391). Exact in Q(q) (sympy), no float
in any conclusion. H_3(q) blocks: [3] (sigma -> q), [1^3] (sigma -> -1/q), [2,1] (2x2).
Trace: convention D, y_lambda = dim_q W_lambda / [2]^3 (as in PR #10957 section 7).
Photon: 1 + phi0 s0 + phi1 s1 + phi01 s0 s1^-1. Electron: e = s0 s1 s0.
"""
import json, sys
import sympy as sp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402

q = sp.symbols('q', positive=True)
S = lambda x: sp.factor(sp.simplify(x))
qi = lambda n: (q**n - q**-n) / (q - 1/q)

# [2,1] block: s0 = diag(q, -1/q); s1 solved from Hecke + braid relation
a, c = sp.symbols('a c')
s0 = sp.diag(q, -1/q)
s1g = sp.Matrix([[a, 1], [c, (q - 1/q) - a]])
sol = sp.solve([sp.simplify((s1g.det() + 1)),
                *sp.simplify(s0*s1g*s0 - s1g*s0*s1g)], [a, c], dict=True)
s1 = None
for so in sol:
    m = s1g.subs(so)
    if sp.simplify(m - s0) != sp.zeros(2) and all(sp.simplify(sp.diff(v, q)) is not sp.nan for v in m):
        s1 = m.applyfunc(S); break
assert s1 is not None
blocks = {  # name: (s0, s1, dim)
    '3':   (sp.Matrix([[q]]), sp.Matrix([[q]]), 1),
    '21':  (s0, s1, 2),
    '111': (sp.Matrix([[-1/q]]), sp.Matrix([[-1/q]]), 1),
}
two = q + 1/q
y = {'3': qi(4) / two**3, '21': qi(2) / two**3, '111': sp.Integer(0)}

checks = []
def check(name, ok, detail=""):
    checks.append((name, bool(ok), detail)); print(("PASS " if ok else "FAIL ") + name, detail)

# relations
for k, (A, B, d) in blocks.items():
    I = sp.eye(d); hq = q - 1/q
    check(f"hecke_{k}", sp.simplify(A*A - hq*A - I) == sp.zeros(d) and sp.simplify(B*B - hq*B - I) == sp.zeros(d))
    check(f"braid_{k}", sp.simplify(A*B*A - B*A*B) == sp.zeros(d))

def word(k, f):  # f(s0, s1) -> matrix
    A, B, d = blocks[k]; return f(A, B)
E = lambda A, B: A*B*A
X = {'s0': lambda A, B: A, 's1': lambda A, B: B, 'V': lambda A, B: A*B.inv(),
     'V_mirror': lambda A, B: B*A.inv()}
tr = lambda f: S(sum(y[k] * word(k, f).trace() for k in blocks))
chi = lambda k, f: S(word(k, f).trace())

out = {"preregistration_commit": "705b9c391"}
# P1: Delta-symmetry
t_es0 = tr(lambda A, B: E(A, B)*A); t_es1 = tr(lambda A, B: E(A, B)*B)
t_eV = tr(lambda A, B: E(A, B)*A*B.inv()); t_eVm = tr(lambda A, B: E(A, B)*B*A.inv())
check("P1_tr_e_s0_eq_tr_e_s1", sp.simplify(t_es0 - t_es1) == 0, str(t_es0))
check("P1_tr_eV_eq_tr_eVmirror", sp.simplify(t_eV - t_eVm) == 0, str(t_eV))
out["tr_e"] = str(tr(E)); out["tr_e_s"] = str(t_es0); out["tr_e_V"] = str(t_eV)

# centre split per channel
res = {}
for name in ('s0', 's1', 'V'):
    f = X[name]
    F1 = 0; F2 = 0; F2_by_block = {}
    for k, (A, B, d) in blocks.items():
        Xm = f(A, B); em = E(A, B)
        cX = Xm.trace() / d
        F1 += y[k] * (em * cX).trace()
        f2 = (em * (Xm - cX * sp.eye(d))).trace()
        F2_by_block[k] = S(f2)
        F2 += y[k] * f2
    F1, F2 = S(F1), S(F2)
    aX = S(F2 / F1) if F1 != 0 else None
    a1 = sp.simplify(aX.subs(q, 1)) if aX is not None else None
    res[name] = {"F1": str(F1), "F2": str(F2), "a": str(aX), "a_at_q1": str(a1),
                 "F2_by_block_unweighted": {k: str(v) for k, v in F2_by_block.items()}}
    check(f"P2_{name}_F2_only_in_21", F2_by_block['3'] == 0 and F2_by_block['111'] == 0)
    check(f"P3_{name}_F2_nonzero", sp.simplify(F2) != 0, str(F2))
    print(f"  {name}: F1 = {F1}\n      F2 = {F2}\n      a = {aX}\n      a(q=1) = {a1}")
out["channels"] = res
p4 = any(r["a_at_q1"] not in ("0", "None") for r in res.values())
check("P4_some_a_nonzero_at_q1", p4)

# P5: is the central projection of any channel affine in the Cartan charge insertion Z_Q (Q = J_z)?
spins = {'3': sp.Rational(3, 2), '21': sp.Rational(1, 2), '111': None}
ZQ = {}
for k, j in spins.items():
    if j is None: continue
    ms = [j - i for i in range(int(2*j) + 1)]
    ZQ[k] = S(sum(q**(2*m) * m for m in ms) / sum(q**(2*m) for m in ms))
out["Z_Q_block_values"] = {k: str(v) for k, v in ZQ.items()}
# only two blocks carry y != 0 ([3],[2,1]); affine fit through 2 points always exists -> need [1^3] too,
# where W is zero-dimensional and Z_Q is undefined. Report the two-block statement honestly.
for name in ('s0', 'V'):
    f = X[name]
    cen = {k: S(f(*blocks[k][:2]).trace() / blocks[k][2]) for k in blocks}
    out.setdefault("central_values", {})[name] = {k: str(v) for k, v in cen.items()}
print("Z_Q block values:", ZQ)
print("central values:", out["central_values"])

# Post-registration (labelled): the electron's own conjugation, e X e^-1, on the channels
post = {}
for name in ('s0', 's1', 'V'):
    f = X[name]
    comm = all(sp.simplify(E(*blocks[k][:2]) * f(*blocks[k][:2]) - f(*blocks[k][:2]) * E(*blocks[k][:2])) == sp.zeros(blocks[k][2]) for k in blocks)
    post[name] = comm
sym = all(sp.simplify(E(A, B)*(A + B) - (A + B)*E(A, B)) == sp.zeros(d) for A, B, d in blocks.values())
post["s0_plus_s1"] = sym
out["post_registration_commutes_with_e"] = post
print("commutes with e (post-registration):", post)

# orientation only (not a conclusion): value at proton pin
q0 = sp.Rational(Q_50_DIGIT_STR)  # proton pin, package constant
out["orientation_at_proton_q0_not_compared"] = {n: str(sp.N(sp.sympify(r["a"]).subs(q, q0), 15)) for n, r in res.items() if r["a"] != "None"}
out["checks"] = [{"name": n, "pass": ok, "detail": d} for n, ok, d in checks]
out["q0Anchor"] = "proton"
out["q0Value"] = Q_50_DIGIT_STR
out["q0AnchorReason"] = "q0 is read only for the labelled orientation values at the proton pin; the checks are exact in Q(q)"
atomic_write_json("lepton-charge-channel.witness.json", _WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor="proton"), indent=1, ensure_ascii=True)
print(f"{sum(ok for _, ok, _ in checks)}/{len(checks)} checks pass (FAIL on a prediction is a recorded outcome)")
