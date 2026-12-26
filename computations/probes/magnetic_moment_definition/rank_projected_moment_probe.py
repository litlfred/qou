#!/usr/bin/env python3
"""Rank-projected magnetic and axial operators (PREREGISTRATION_A_rank_projection.md).

Proton state p and Hopf structure exactly as in
computations/probes/ga_qcg_state_derivation/qcg_state_derivation_probe.py (#10937).
Linear algebra in mpmath at 50 dps; p is built in sympy over s = q^(1/2) and evaluated.
"""
import sys
import sympy as sp
from functools import reduce
from mpmath import mp, mpf, matrix, sqrt as msqrt
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (qou-rlqb)

with mp.workdps(max(50, mp.dps)):

    # ---------------- proton state (verbatim construction from #10937) ----------------
    s = sp.symbols('s', positive=True)
    qs = s**2
    E_ = sp.Matrix([[0, 1], [0, 0]]); F_ = E_.T
    Kh_ = sp.diag(s, 1/s)
    kps = lambda *m: reduce(lambda a, b: sp.kronecker_product(a, b), m)
    def cops(X, n):
        return sum((kps(*([Kh_**-1]*i + [X] + [Kh_]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
    up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
    nrm = lambda v: v / sp.sqrt(sp.simplify((v.T*v)[0]))
    t1 = kps(up, up); t0 = cops(F_, 2)*t1
    sing = kps(up, dn) - (1/qs)*kps(dn, up)
    def couple_half(kind):
        if kind == 'A':
            return nrm(kps(nrm(sing), up))
        c1, c2 = sp.symbols('c1 c2')
        vv = c1*kps(nrm(t1), dn) + c2*kps(nrm(t0), up)
        so = sp.solve(list(cops(E_, 3)*vv), [c1, c2], dict=True)[0]
        return nrm(sp.simplify(vv.subs(so).subs({c1: 1, c2: 1})))
    chiS, chiA = couple_half('S'), couple_half('A')
    p_sym = (kps(chiS, chiS) + kps(chiA, chiA)) / sp.sqrt(2)
    Fs_sym = kps(cops(F_, 3), sp.eye(8))   # spin lowering, for the m_s = -1/2 member


    def to_mp(M, sval):
        return matrix([[mpf(str(sp.N(M[i, j].subs(s, sval), 60))) for j in range(M.cols)]
                       for i in range(M.rows)])


    # ---------------- mpmath linear algebra ----------------
    def kron(A, B):
        C = matrix(A.rows*B.rows, A.cols*B.cols)
        for i in range(A.rows):
            for j in range(A.cols):
                a = A[i, j]
                if a == 0:
                    continue
                for k in range(B.rows):
                    for l in range(B.cols):
                        C[i*B.rows+k, j*B.cols+l] = a*B[k, l]
        return C


    def eye(n):
        return matrix(n, n) + mp.eye(n)


    def kp(*ms):
        return reduce(kron, ms)


    def run(qv, sval, qiso):
        """Return S', G' (spin-up), G' (spin-down), sanity data, at q = qv; isospin adjoint at qiso."""
        def gens(q):
            sh = msqrt(q)
            E = matrix([[0, 1], [0, 0]]); F = matrix([[0, 0], [1, 0]])
            Kh = matrix([[sh, 0], [0, 1/sh]]); Khi = matrix([[1/sh, 0], [0, sh]])
            I2 = eye(2)
            def cop(X):
                return sum((kp(*([Khi]*i + [X] + [Kh]*(2-i))) for i in range(3)), matrix(8, 8))
            dE, dF = cop(E), cop(F)
            dKh, dKhi = kp(Kh, Kh, Kh), kp(Khi, Khi, Khi)
            return dE, dF, dKh, dKhi

        def ad_mats(q):
            dE, dF, dKh, dKhi = gens(q)
            # vec(A Y B) = (B^T kron A) vec(Y), column-stacked vec
            L = lambda A, B: kron(B.T, A)
            adE = L(dE, dKhi) - L(dKhi, dKh*dE*dKhi)
            adF = L(dF, dKhi) - L(dKhi, dKh*dF*dKhi)
            dK, dKi = dKh*dKh, dKhi*dKhi
            adK, adKi = L(dK, dKi), L(dKi, dK)
            cas = adF*adE + (q*adK + adKi/q) / (q - 1/q)**2
            c = lambda j: (q**(2*j+1) + q**(-2*j-1)) / (q - 1/q)**2
            P = eye(64)
            for j in (0, 2, 3):
                P = P * (cas - c(j)*eye(64)) / (c(1) - c(j))
            return P, adE

        def vec(Y):
            return matrix([Y[i, j] for j in range(Y.cols) for i in range(Y.rows)])

        def unvec(v):
            Y = matrix(8, 8)
            for j in range(8):
                for i in range(8):
                    Y[i, j] = v[j*8 + i]
            return Y

        sz = matrix([[1, 0], [0, -1]]); I2 = eye(2)
        site = [kp(*[sz if k == i else I2 for k in range(3)]) for i in range(3)]
        H = site[0] + site[1] + site[2]
        if qv == 1:
            Ps = Pi = eye(64)
            idem = 0
        else:
            Ps, adEs = ad_mats(qv)
            Pi, _ = ad_mats(qiso)
            idem = mp.mnorm(Ps*Ps - Ps, 1)
        proj = lambda P, Y: unvec(P*vec(Y))
        Hp = proj(Ps, H)
        Asp = [proj(Ps, X) for X in site]
        Ais = [proj(Pi, X) for X in site]
        I8 = eye(8)
        Sop = kron(Hp, I8)
        Gop = sum((kron(Asp[i], Ais[i]) for i in range(3)), matrix(64, 64))
        G0op = sum((kron(site[i], site[i]) for i in range(3)), matrix(64, 64))
        p = to_mp(p_sym, sval); pd = to_mp(Fs_sym*p_sym, sval)
        ex = lambda O, v: (v.T*O*v)[0] / (v.T*v)[0]
        return dict(S=ex(Sop, p), G=ex(Gop, p), G_down=ex(Gop, pd), S_down=ex(Sop, pd),
                    G_undeformed=ex(G0op, p), idempotence_err=idem)


    q0 = +Q_MP  # proton pin (package constant, rounded to mp.dps)
    d = ((q0**3 - q0**-3)/(q0 - 1/q0)) / (q0 + 1/q0)**2
    MU_R = mpf(_codata_value("proton mag. mom. to nuclear magneton ratio")) / mpf(_codata_value("neutron mag. mom. to nuclear magneton ratio"))
    GA = mpf("1.2754")

    print("sanity q = 1:")
    r1 = run(mpf(1), 1, mpf(1))
    print("  S' =", mp.nstr(r1["S"], 15), " G' =", mp.nstr(r1["G"], 15))
    sv = sp.sqrt(sp.Float("1.1099785827513808", 60))
    for label, qiso in (("primary (iso at q)", q0), ("secondary (iso at 1/q)", 1/q0)):
        r = run(q0, sv, qiso)
        Sp, Gp = r["S"], r["G"]
        ratio = (Sp + 3*Gp) / (Sp - 3*Gp)
        gA = Gp*d
        print(f"\n{label}:  idempotence error {mp.nstr(r['idempotence_err'], 3)}")
        print(f"  undeformed G (check vs #10937 1.685813) = {mp.nstr(r['G_undeformed'], 12)}")
        print(f"  S' = {mp.nstr(Sp, 15)}   G' = {mp.nstr(Gp, 15)}   G'/S' = {mp.nstr(Gp/Sp, 12)}")
        print(f"  spin-down: S' = {mp.nstr(r['S_down'], 12)}  G' = {mp.nstr(r['G_down'], 12)}")
        print(f"  mu_p/mu_n = {mp.nstr(ratio, 12)}  ({mp.nstr(100*(ratio-MU_R)/abs(MU_R), 5)} %)")
        print(f"  g_A       = {mp.nstr(gA, 12)}  ({mp.nstr(100*(gA-GA)/GA, 5)} %)")
    print("\nclosure would need S' = 0.95040, G' = 1.69443")
