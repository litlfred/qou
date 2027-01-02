#!/usr/bin/env python3
"""Pre-registration D: does braid covariance give a two-body magnetic term on the proton?

Exact over Q with q^{1/2} = 21/20. Proton p, R-check and mirror action T_i exactly as in
computations/probes/ga_qcg_state_derivation/qcg_state_derivation_probe.py (#10937).
"""
import json, itertools, sys
import sympy as sp
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from qou_substrate.witness import atomic_write_json, WitnessBuilder as _WB  # noqa: E402
from functools import reduce

s = sp.Rational(21, 20); q = s**2
E = sp.Matrix([[0, 1], [0, 0]]); F = E.T; K = sp.diag(q, 1/q); Kh = sp.diag(s, 1/s); I2 = sp.eye(2)
kp = lambda *m: reduce(sp.kronecker_product, m)
def cop(X, n, left, right):
    return sum((kp(*([left]*i + [X] + [right]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
dE = lambda n: cop(E, n, Kh**-1, Kh); dF = lambda n: cop(F, n, Kh**-1, Kh)
up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
t1 = kp(up, up); t0 = dF(2)*t1; tm = dF(2)*t0
sing = kp(up, dn) - (1/q)*kp(dn, up)
nrm = lambda v: v / sp.sqrt((v.T*v)[0])
Bm = sp.Matrix.hstack(nrm(t1), nrm(t0), nrm(tm), nrm(sing))
Rc = sp.simplify(Bm*sp.diag(q, q, q, -1/q)*Bm.T); Rinv = Rc.inv()
R1, R2, R1i, R2i = kp(Rc, I2), kp(I2, Rc), kp(Rinv, I2), kp(I2, Rinv)
def couple_half(kind):
    if kind == 'A':
        return nrm(kp(nrm(sing), up))
    c1, c2 = sp.symbols('c1 c2')
    vv = c1*kp(nrm(t1), dn) + c2*kp(nrm(t0), up)
    so = sp.solve(list(dE(3)*vv), [c1, c2], dict=True)[0]
    return nrm(sp.simplify(vv.subs(so).subs({c1: 1, c2: 1})))
chiS, chiA = couple_half('S'), couple_half('A')
p = (kp(chiS, chiS) + kp(chiA, chiA)) / sp.sqrt(2)
p = p.applyfunc(sp.nsimplify) if False else p

T = {'T1': kp(R1, R1i), 'T2': kp(R2, R2i)}
Ti = {k: v.inv() for k, v in T.items()}
checks = []
def check(name, ok, d=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(d)}); print(("PASS " if ok else "FAIL ") + name, d)

for k, v in T.items():
    check(f"{k}_symmetric", sp.simplify(v - v.T) == sp.zeros(64))
    check(f"{k}_fixes_p", sp.simplify(v*p - p) == sp.zeros(64, 1))

sz = sp.diag(1, -1)
site = [kp(*[sz if k == i else I2 for k in range(3)]) for i in range(3)]
I8 = sp.eye(8)
Sop = kp(site[0] + site[1] + site[2], I8)
Gop = sum((kp(site[i], site[i]) for i in range(3)), sp.zeros(64))
ex = lambda O: sp.nsimplify(sp.simplify((p.T*O*p)[0] / (p.T*p)[0]))
S0, G0 = ex(Sop), ex(Gop)
print("one-body: S =", S0, " G =", G0, "=", sp.N(G0, 15))

gens = [('T1', 1), ('T1', -1), ('T2', 1), ('T2', -1)]
words = [[g] for g in gens] + [[g, h] for g in gens for h in gens if not (g[0] == h[0] and g[1] == -h[1])]
mat = lambda g: T[g[0]] if g[1] > 0 else Ti[g[0]]
res = {}
for w in words:
    W = reduce(lambda A, B: A*B, [mat(g) for g in w]); Wi = W.inv()
    dS = sp.simplify(ex(W*Sop*Wi) - S0); dG = sp.simplify(ex(W*Gop*Wi) - G0)
    res[str(w)] = {"dS": str(dS), "dG": str(dG)}
    check(f"conj_invariant_{w}", dS == 0 and dG == 0, f"dS={dS} dG={dG}")
# the two-body pieces themselves are nonzero operators (so the vanishing is on p, not trivial)
M2 = T['T1']*Gop*Ti['T1'] - Gop
check("two_body_piece_nonzero_operator", M2 != sp.zeros(64))
atomic_write_json("two-body-moment.witness.json",
                  _WB.stamp_staleness_metadata({"preregistration": "PREREGISTRATION_D_two_body.md", "q_half": "21/20",
                   "S_one_body": str(S0), "G_one_body": str(G0), "conjugations": res, "checks": checks,
                   "q0Anchor": "independent",
                   "q0AnchorReason": "exact over Q at the test point q^(1/2) = 21/20; never reads q0"}, script_path=__file__, engine="sympy", q0_anchor=False),
                  indent=1, ensure_ascii=True)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
