#!/usr/bin/env python3
"""Pre-registration F: braid-relation mixing of the magnetic and axial operators.

Exact over Q(sqrt) with q^(1/2) = 21/20, and at q = 1. Proton p, R-check and coproduct
exactly as in computations/probes/ga_qcg_state_derivation/qcg_state_derivation_probe.py
(#10937). No measured value enters.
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
    b = build(s); q = b["q"]; Rc = b["Rc"]; I2 = sp.eye(2)
    res = {}
    check(f"{label}: Hecke quadratic", Z((Rc - q*sp.eye(4))*(Rc + sp.eye(4)/q)))
    R1, R2 = kp(Rc, I2), kp(I2, Rc)
    check(f"{label}: braid relation", Z(R1*R2*R1 - R2*R1*R2))
    p = b["p"]; MS, MV, W = b["MS"], b["MV"], b["W"]
    ex = lambda O, v=p: sp.nsimplify(sp.simplify((v.T*O*v)[0] / (v.T*v)[0]))
    mult = b["mult"]
    gram = sp.simplify(sp.Matrix(4, 4, lambda i, j: (mult[i].T*mult[j])[0]))
    check(f"{label}: multiplicity basis orthonormal", Z(gram - sp.eye(4)))
    MV4 = sp.simplify(sp.Matrix(4, 4, lambda i, j: (mult[i].T*MV*mult[j])[0]))
    res["MV_on_multiplicity_space"] = [[str(x) for x in MV4.row(i)] for i in range(4)]
    res["G_p"] = str(ex(MV)); res["S_p"] = str(ex(MS)); res["W_p"] = str(ex(W))
    res["MV_to_Delta"] = str(sp.simplify((b["Dp"].T*MV*p)[0]))
    res["MV_to_mixed"] = [str(sp.simplify((v.T*MV*p)[0])) for v in b["mix"]]
    for name, gens in b["acts"].items():
        r = {}
        r["comm_MS_zero"] = all(Z(X*MS - MS*X) for X in gens)
        r["comm_MV_zero"] = all(Z(X*MV - MV*X) for X in gens)
        r["comm_W_zero"] = all(Z(X*W - W*X) for X in gens)
        r["Delta_from_p_zero"] = all(sp.simplify((b["Dp"].T*X*p)[0]) == 0 for X in gens)
        r["mixed_from_p_zero"] = all(sp.simplify((v.T*X*p)[0]) == 0 for X in gens for v in b["mix"])
        r["first_order_on_p"] = [str(sp.simplify((p.T*(X*MV - MV*X)*p)[0])) for X in gens]
        r["second_order_on_p"] = [str(sp.nsimplify(sp.simplify((p.T*(X*(X*MV - MV*X) - (X*MV - MV*X)*X)*p)[0])))
                                  for X in gens]
        X4 = [sp.simplify(sp.Matrix(4, 4, lambda i, j: (mult[i].T*X*mult[j])[0])) for X in gens]
        pv = sp.Matrix([1, 0, 0, 1]) / sp.sqrt(2)
        r["p_eigvec"] = [bool(Z(M*pv - (pv.T*M*pv)[0]*pv)) for M in X4]
        r["generators_on_multiplicity_space"] = [[[str(x) for x in M.row(i)] for i in range(4)] for M in X4]
        res[name] = r
        check(f"{label} {name}: [M_S, X] = 0", r["comm_MS_zero"])
        check(f"{label} {name}: no N-Delta mixing", r["Delta_from_p_zero"] and r["mixed_from_p_zero"])
        check(f"{label} {name}: first-order <p|[X,M_V]|p> = 0", all(x == "0" for x in r["first_order_on_p"]))
        print(f"   {name}: [M_V,X]=0? {r['comm_MV_zero']}  p eigvec {r['p_eigvec']}  2nd order {r['second_order_on_p']}")
    out[label] = res
    print(label, "G_p", res["G_p"], "S_p", res["S_p"], "W_p", res["W_p"], "<Delta|M_V|p>", res["MV_to_Delta"])
    print("   M_V on multiplicity space:", res["MV_on_multiplicity_space"])
# prediction 3 checks
check("q=1: mirror/chiral commute with M_V", out["q=1"]["mirror"]["comm_MV_zero"] and out["q=1"]["chiral"]["comm_MV_zero"])
check("q=1: spin-only/iso-only do not", not out["q=1"]["spin-only"]["comm_MV_zero"] and not out["q=1"]["iso-only"]["comm_MV_zero"])
k = "q^(1/2)=21/20"
check("q!=1: all four fail to commute with M_V", all(not out[k][a]["comm_MV_zero"] for a in ("spin-only", "iso-only", "mirror", "chiral")))
check("M_V connects p to Delta", out[k]["MV_to_Delta"] != "0")
from pathlib import Path
_HERE = Path(__file__).resolve().parent
with (_HERE / "braid-mixing.witness.json").open("w", encoding="utf-8") as _wf:
    json.dump(_WB.stamp_staleness_metadata({"scriptFile": Path(__file__).name, "q0Anchor": "independent", "q0AnchorReason": "exact sympy at q = 1 and q^(1/2) = 21/20 only; reads no numeric q0", "preregistration": "PREREGISTRATION_F_braid_mixing.md", "results": out, "checks": checks}, script_path=__file__, engine="sympy", q0_anchor=False),
              _wf, indent=1, default=str)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
