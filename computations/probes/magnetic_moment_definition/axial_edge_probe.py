#!/usr/bin/env python3
"""Pre-registration G: does an edge change of the dictionary separate the g_A row?

Exact over Q(sqrt) with q^(1/2) = 21/20, and at q = 1. Proton p, R-check and coproduct as in
braid_mixing_probe.py (test F, PR #10994). No measured value enters.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sympy as sp
from functools import reduce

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



Z = lambda M: sp.simplify(M) == sp.zeros(*M.shape)
out = {}
for label, s in (("q=1", sp.Integer(1)), ("q^(1/2)=21/20", sp.Rational(21, 20))):
    b = build(s); q = b["q"]; Rc = b["Rc"]; Ri = sp.simplify(Rc.inv()); I2 = sp.eye(2); I4 = sp.eye(4)
    h = q - 1/q
    p = b["p"]; MV = b["MV"]
    sz = sp.diag(1, -1)
    site = [kp(*[sz if k == i else I2 for k in range(3)]) for i in range(3)]
    A = sum((kp(site[i], site[i]) for i in range(3)), sp.zeros(64))  # Σ σ_z τ_3, axial label
    res = {}
    check(f"{label}: A == M_V as matrices", Z(A - MV))
    ex = lambda O: sp.simplify((p.T*O*p)[0])
    base_A, base_V = ex(A), ex(MV)
    res["G_A_base"] = str(base_A); res["G_V_base"] = str(base_V)
    edges = {
        "C1 s->s^-1": lambda R, Rinv: Rinv,
        "C2 s->(s+s^-1)/2": lambda R, Rinv: (R + Rinv)/2,
        "C3 s->1": lambda R, Rinv: I4,
        "C4 s->s^2": lambda R, Rinv: R*R,
        "C5 s->q-s": lambda R, Rinv: q*I4 - R,
    }
    for act in ("chiral", "mirror"):
        for ename, f in edges.items():
            fs = f(Rc, Ri)
            ft = f(Rc, Ri) if act == "chiral" else f(Ri, Rc)  # isospin factor carries sigma^-1 in mirror
            X = kp(kp(fs, I2), kp(ft, I2))
            if sp.simplify(X.det()) != 0:
                Xi = sp.simplify(X.inv()); dress = lambda O: X*O*Xi; mode = "X O X^-1"
            else:
                dress = lambda O: X*O*X; mode = "X O X"
            dA = sp.simplify(ex(dress(A)) - base_A); dV = sp.simplify(ex(dress(MV)) - base_V)
            res[f"{act} {ename}"] = {"mode": mode, "dA": str(sp.nsimplify(dA)), "dV": str(sp.nsimplify(dV)),
                                     "dA_numeric": str(sp.N(dA, 30))}
            check(f"{label} {act} {ename}: dA == dV", sp.simplify(dA - dV) == 0, f"dA={sp.N(dA, 6)} ({mode})")
    # odd parts
    odd1 = sp.simplify((Rc - Ri)/2)
    check(f"{label}: single-factor odd part = (h/2) I", Z(odd1 - h/2*I4))
    J = kp(Rc, Rc); Jm = kp(Ri, Ri)
    oddJ = sp.simplify((J - Jm)/2)
    pred = h/2*(kp(I4, Rc) + kp(Ri, I4))
    check(f"{label}: joint odd part = (h/2)(1⊗R + R^-1⊗1)", Z(oddJ - pred))
    oddfull = sp.simplify(kp(kp(Rc, I2), kp(Rc, I2)) - kp(kp(Ri, I2), kp(Ri, I2)))/2
    v = sp.simplify(ex(oddfull))
    res["p_joint_odd_part"] = str(sp.nsimplify(v)); res["p_joint_odd_part_numeric"] = str(sp.N(v, 30))
    print(f"{label}: <p|joint odd|p> = {sp.N(v, 8)}, G_A base = {sp.N(base_A, 8)}")
    out[label] = res
k = "q=1"
check("q=1: joint odd part vanishes on p (prediction: mirror-odd is O(h))", out[k]["p_joint_odd_part"] == "0")
from pathlib import Path
_HERE = Path(__file__).resolve().parent
with (_HERE / "axial-edge.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_WB.stamp_staleness_metadata({"scriptFile": Path(__file__).name, "q0Anchor": "independent", "q0AnchorReason": "exact sympy at q = 1 and q^(1/2) = 21/20 only; reads no numeric q0", "preregistration": "PREREGISTRATION_G_axial_edge.md", "results": out, "checks": checks}, script_path=__file__, engine="sympy", q0_anchor=False),
              _wf, indent=1, default=str)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
