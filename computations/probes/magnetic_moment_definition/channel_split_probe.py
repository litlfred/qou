#!/usr/bin/env python3
"""Pre-registration H: provisional exchange current in the magnetic channel only.

Proton p, R-check, coproduct as in braid_mixing_probe.py (test F). Exact at q = 1, 50-digit at
the proton pin q0. No measured value enters; the target ratio 1.05223 defines kappa_req only.
"""
import json, sys, os
import sympy as sp
import mpmath as mp
from functools import reduce
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "../../../tools/qou-substrate/python"))
from qou_substrate.constants import Q_50_DIGIT_STR

mp.mp.dps = 60
kp = lambda *m: reduce(sp.kronecker_product, m)
checks = []
def check(name, ok, d=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(d)})
    print(("PASS " if ok else "FAIL ") + name, d)

def build(s):
    q = s**2
    E = sp.Matrix([[0, 1], [0, 0]]); F = E.T; Kh = sp.diag(s, 1/s); I2 = sp.eye(2)
    def cop(X, n):
        return sum((kp(*([Kh**-1]*i + [X] + [Kh]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
    up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
    nrm = lambda v: v / sp.sqrt(sp.simplify((v.T*v)[0]))
    t1 = kp(up, up); t0 = cop(F, 2)*t1; tm = cop(F, 2)*t0
    sing = kp(up, dn) - (1/q)*kp(dn, up)
    Bm = sp.Matrix.hstack(nrm(t1), nrm(t0), nrm(tm), nrm(sing))
    Rc = sp.simplify(Bm*sp.diag(q, q, q, -1/q)*Bm.T); Ri = sp.simplify(Rc.inv())
    def couple_half(kind):
        if kind == 'A':
            return nrm(kp(nrm(sing), up))
        c1, c2 = sp.symbols('c1 c2')
        vv = c1*kp(nrm(t1), dn) + c2*kp(nrm(t0), up)
        so = sp.solve(list(cop(E, 3)*vv), [c1, c2], dict=True)[0]
        return nrm(sp.simplify(vv.subs(so).subs({c1: 1, c2: 1})))
    chiS, chiA = couple_half('S'), couple_half('A')
    p = (kp(chiS, chiS) + kp(chiA, chiA)) / sp.sqrt(2)
    R = [kp(Rc, I2), kp(I2, Rc)]; Rinv = [kp(Ri, I2), kp(I2, Ri)]
    I8 = sp.eye(8)
    acts = {
        "spin-only": [kp(r, I8) for r in R],
        "iso-only": [kp(I8, r) for r in R],
        "mirror": [kp(R[i], Rinv[i]) for i in range(2)],
        "chiral": [kp(R[i], R[i]) for i in range(2)],
    }
    sz = sp.diag(1, -1)
    site = [kp(*[sz if k == i else I2 for k in range(3)]) for i in range(3)]
    MS = kp(site[0] + site[1] + site[2], I8)
    MV = sum((kp(site[i], site[i]) for i in range(3)), sp.zeros(64))
    W = sum((kp(site[i], site[j]) for i in range(3) for j in range(3) if i != j), sp.zeros(64))
    # Delta(3/2,3/2) state at weights (1/2,1/2): F|uuu> on each factor
    uuu = kp(up, up, up)
    d32 = nrm(cop(F, 3)*uuu)
    Dp = kp(d32, d32)
    # mixed (3/2,1/2) and (1/2,3/2) at the same weights
    mix = [kp(d32, chiS), kp(d32, chiA), kp(chiS, d32), kp(chiA, d32)]
    mult = [kp(chiS, chiS), kp(chiS, chiA), kp(chiA, chiS), kp(chiA, chiA)]
    return dict(q=q, Rc=Rc, acts=acts, MS=MS, MV=MV, W=W, p=p, Dp=Dp, mix=mix, mult=mult,
                chiS=chiS, chiA=chiA, cop=cop, E=E, F=F, Kh=Kh)



# target fixed in FINDINGS §6 from both_close_iff (not re-derived here)
TARGET = sp.Rational(1782930, 1000000) / sp.Rational(1694429, 1000000)  # 1.05223, G_M/G_A
out = {}
for label, s in (("q=1", sp.Integer(1)), ("q0 proton", sp.sqrt(sp.Rational(Q_50_DIGIT_STR)))):
    b = build(s); q = b["q"]; Rc = b["Rc"]; I2 = sp.eye(2)
    p = b["p"]; MV, MS, W = b["MV"], b["MS"], b["W"]
    ev = lambda O: sp.N(sp.simplify((p.T*O*p)[0] / (p.T*p)[0]), 50)
    GA, S = ev(MV), ev(MS)
    gens = b["acts"]["chiral"]
    E2b = sum(((X*(X*MV - MV*X) - (X*MV - MV*X)*X)/2 for X in gens), sp.zeros(64))
    # isoscalar part: same construction with M_S
    E2b_S = sum(((X*(X*MS - MS*X) - (X*MS - MS*X)*X)/2 for X in gens), sp.zeros(64))
    h = q - 1/q; br = lambda n: sum(q**(n - 1 - 2*k) for k in range(n)); d = br(3)/br(2)**2
    kappas = {"K1 h^2/4": h**2/4, "K2 h/2": h/2, "K3 1-d": 1 - d, "K4 (q-1)^2": (q - 1)**2}
    res = {"G_A": str(GA), "S": str(S), "d": str(sp.N(d, 30))}
    for name, E, ES in (("P2a W", W, None), ("P2b chiral double commutator", E2b, E2b_S)):
        e = ev(E); r = {"<p|E|p>": str(e)}
        if ES is not None:
            r["<p|E_S|p>"] = str(ev(ES))
        if e != 0:
            kreq = (TARGET*GA - GA)/e
            r["kappa_req"] = str(sp.N(kreq, 30))
            r["candidates"] = {k: {"value": str(sp.N(v, 20)),
                                   "rel_to_req": str(sp.N(v/kreq - 1, 10)) if kreq != 0 else "n/a"}
                               for k, v in kappas.items()}
        else:
            r["kappa_req"] = "undefined (<p|E|p> = 0)"
        res[name] = r
        print(label, name, r)
    out[label] = res
check("q=1: P2b vanishes on p (prediction 1)", sp.N(sp.sympify(out["q=1"]["P2b chiral double commutator"]["<p|E|p>"])) == 0)
check("q=1: P2a nonzero on p (prediction 1)", sp.N(sp.sympify(out["q=1"]["P2a W"]["<p|E|p>"])) != 0)
hits = []
for lab in ("q0 proton",):
    for op in ("P2a W", "P2b chiral double commutator"):
        for k, c in out[lab][op].get("candidates", {}).items():
            from decimal import Decimal as _Dec
            if abs(_Dec(str(c["rel_to_req"]))) < _Dec("0.01"):
                hits.append((op, k, c["rel_to_req"]))
check("no K1-K4 candidate within 1 % of kappa_req (prediction 2)", not hits, hits)
from pathlib import Path
import sys
_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))
if str(_HERE.parents[1] / "substrate") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[1] / "substrate"))
from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
with (_HERE / "channel-split.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_WB_prov.stamp_staleness_metadata({"q0Anchor": "proton", "q0AnchorReason": "evaluates <p|E|p> at the proton pin Q_50_DIGIT_STR", "preregistration": "PREREGISTRATION_H_provisional_channel_split.md", "target_GM_over_GA": str(sp.N(TARGET, 20)),
               "results": out, "checks": checks}, script_path=__file__, engine=None), _wf, indent=1, default=str)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
