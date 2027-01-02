#!/usr/bin/env python3
"""Pre-registration I: exchange strength from the BCH second order of log(crossing).

Proton p, R-check as in braid_mixing_probe.py. log R = ln q Pi_S + (-ln q + i pi eps) Pi_A,
Pi_A = (q - R)/(q + 1/q). No measured value enters; 0.08805 (FINDINGS §15) only reports the miss.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json, sys, os
import sympy as sp
import mpmath as mp
from functools import reduce
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "../../../tools/qou-substrate/python"))
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.precision import set_compute_dps

set_compute_dps(60)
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


def M(A):
    prec = max(60, mp.mp.dps)
    return mp.matrix([[mp.mpc(sp.N(A[i, j], prec)) for j in range(A.cols)] for i in range(A.rows)])
def kron(A, B):
    C = mp.matrix(A.rows*B.rows, A.cols*B.cols)
    for i in range(A.rows):
        for j in range(A.cols):
            if A[i, j] != 0:
                for k in range(B.rows):
                    for l in range(B.cols):
                        C[i*B.rows + k, j*B.cols + l] = A[i, j]*B[k, l]
    return C
def expv(v, O):
    return (v.H*(O*v))[0] / (v.H*v)[0]


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    with mp.workdps(max(60, mp.mp.dps)):
        _H = json.load(open(os.path.join(here, "channel-split.witness.json")))["results"]["q0 proton"]["P2b chiral double commutator"]
        NEEDED = mp.mpf(_H["kappa_req"]) * mp.mpf(_H["<p|E|p>"])  # FINDINGS §15: the shift P2b needs
        out = {}
        raw = {}
        for label, s in (("q=1", sp.Integer(1)), ("q0 proton", sp.sqrt(sp.Rational(Q_50_DIGIT_STR)))):
            b = build(s); q = mp.mpf(sp.N(b["q"], max(60, mp.mp.dps)))
            Rc = M(b["Rc"]); I4 = mp.eye(4); I2 = mp.eye(2)
            PA = (q*I4 - Rc) / (q + 1/q); PS = I4 - PA
            check(f"{label}: Pi_A idempotent", mp.mnorm(PA*PA - PA, 1) < mp.mpf(10)**-45)
            p = M(b["p"]); MV = M(b["MV"])
            pH = p.H
            denom = (pH * p)[0]
            MVp = MV * p
            pH_MV = pH * MV
            base_mv = (pH * MVp)[0] / denom
            res = {}
            # all-orders, branch-free (exact Kronecker inverse + O(n^2) matvec)
            Ri = mp.inverse(Rc)
            for act in ("chiral", "mirror"):
                R_iso = Rc if act == "chiral" else Ri
                R_iso_inv = Ri if act == "chiral" else Rc
                allord = mp.mpc(0)
                for g in (0, 1):
                    A = kron(Rc, I2) if g == 0 else kron(I2, Rc)
                    B = kron(R_iso, I2) if g == 0 else kron(I2, R_iso)
                    Ai = kron(Ri, I2) if g == 0 else kron(I2, Ri)
                    Bi = kron(R_iso_inv, I2) if g == 0 else kron(I2, R_iso_inv)
                    X = kron(A, B)
                    Xi = kron(Ai, Bi)
                    allord += ((pH * X) * (MV * (Xi * p)))[0] / denom - base_mv
                res[f"{act} all-orders shift"] = mp.nstr(allord, 25)
                for eps in (1, -1):
                    logR = mp.log(q)*PS + (-mp.log(q) + 1j*mp.pi*eps)*PA
                    sgn = 1 if act == "chiral" else -1
                    Ls = []
                    for g in (0, 1):
                        a = kron(logR, I2) if g == 0 else kron(I2, logR)
                        Ls.append(kron(a, mp.eye(8)) + sgn*kron(mp.eye(8), a))
                    # O(n^2) exact matvec evaluation of <p|[L,MV]|p> and <p|[L,[L,MV]]/2|p>
                    first = mp.mpc(0)
                    second = mp.mpc(0)
                    for L in Ls:
                        pH_L = pH * L
                        Lp = L * p
                        first += ((pH_L * MVp)[0] - (pH_MV * Lp)[0]) / denom
                        second += (
                            (pH_L * (L * MVp))[0]
                            - 2 * ((pH_L * MV) * Lp)[0]
                            + (pH_MV * (L * Lp))[0]
                        ) / (2 * denom)
                    raw[(label, act, eps)] = second
                    res[f"{act} eps={eps}"] = {"first_order": mp.nstr(first, 20), "E_L": mp.nstr(second, 25),
                                               "rel_miss_vs_needed": mp.nstr(second.real/NEEDED - 1, 12) if label != "q=1" else "n/a"}
                print(label, act, {k: v for k, v in res.items() if k.startswith(act)})
            # exp(L) reproduces X (eps=+1, chiral first generator)
            logR = mp.log(q)*PS + (-mp.log(q) + 1j*mp.pi)*PA
            check(f"{label}: exp(log R) = R", mp.mnorm(mp.expm(logR) - Rc, 1) < mp.mpf(10)**-40)
            out[label] = res
        c = raw[("q=1", "chiral", 1)]
        check("prediction 1: Re<E_L> != 0 at q = 1", abs(c.real) > mp.mpf(10)**-30, c)
        hit = abs(raw[("q0 proton", "chiral", 1)].real/NEEDED - 1) < mp.mpf("0.01")
        check("prediction 2: Re<E_L> at q0 not within 1 % of 0.08805", not hit, out["q0 proton"]["chiral eps=1"]["rel_miss_vs_needed"])
        json.dump(_WB.stamp_staleness_metadata({"q0Anchor": "proton", "q0AnchorReason": "evaluates the crossing logarithm at the proton pin Q_50_DIGIT_STR",
                   "preregistration": "PREREGISTRATION_I_kappa_derivation.md", "needed_shift": mp.nstr(NEEDED, 25),
                   "results": out, "checks": checks}, script_path=__file__, engine="mpmath", q0_anchor="proton"), open(os.path.join(here, "kappa-derivation.witness.json"), "w"), indent=1, default=str)
        print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")


if __name__ == "__main__":
    main()
