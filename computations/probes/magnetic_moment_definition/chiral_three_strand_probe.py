#!/usr/bin/env python3
"""Pre-registration E: chiral (same-chirality) three-strand covariance of the axial operator.

Proton p and R-check exactly as in computations/probes/ga_qcg_state_derivation/
qcg_state_derivation_probe.py (#10937). mpmath 50 dps throughout; p is built in sympy over
s = q^(1/2) and evaluated. The projection is computed on the weight (+1,+1) subspace (9-dim),
which every T_i preserves and which contains p.
"""
import json
import sympy as sp
from functools import reduce
from mpmath import mp, mpf, matrix, sqrt as msqrt
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2]))  # computations/
import _path_bridge  # noqa: E402, F401
from q_parameter import Q_MP  # noqa: E402
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (qou-rlqb)
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402

mp.dps = 50

# ---- proton state, symbolic in s (verbatim construction of #10937) ----
s = sp.symbols('s', positive=True); qs = s**2
E_ = sp.Matrix([[0, 1], [0, 0]]); F_ = E_.T; Kh_ = sp.diag(s, 1/s)
kps = lambda *m: reduce(lambda a, b: sp.kronecker_product(a, b), m)
def cops(X, n):
    return sum((kps(*([Kh_**-1]*i + [X] + [Kh_]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
up = sp.Matrix([1, 0]); dn = sp.Matrix([0, 1])
nrm = lambda v: v / sp.sqrt(sp.simplify((v.T*v)[0]))
t1 = kps(up, up); t0 = cops(F_, 2)*t1; tm = cops(F_, 2)*t0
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
B_sym = sp.Matrix.hstack(nrm(t1), nrm(t0), nrm(tm), nrm(sing))

def to_mp(M, sval):
    return matrix([[mpf(str(sp.N(M[i, j].subs(s, sval), 70))) for j in range(M.cols)] for i in range(M.rows)])

def kron(A, B):
    C = matrix(A.rows*B.rows, A.cols*B.cols)
    for i in range(A.rows):
        for j in range(A.cols):
            if A[i, j] != 0:
                for k in range(B.rows):
                    for l in range(B.cols):
                        C[i*B.rows+k, j*B.cols+l] = A[i, j]*B[k, l]
    return C
kp = lambda *ms: reduce(kron, ms)
eye = lambda n: mp.eye(n)

W = [1, 2, 4]                      # spin (or isospin) weight +1 states of V^{x3}: one down
IDX = [a*8 + b for a in W for b in W]


def restrict(M):
    return matrix([[M[i, j] for j in IDX] for i in IDX])


def commutant_projector(gens):
    """Frobenius-orthogonal projector onto {X : X g = g X for all g} in End(C^9)."""
    n = gens[0].rows
    rows = []
    for g in gens:
        # vec(Xg - gX), row-major vec: (Xg)_{ij} = sum_k X_ik g_kj
        for i in range(n):
            for j in range(n):
                r = [mpf(0)]*(n*n)
                for k in range(n):
                    r[i*n+k] += g[k, j]
                    r[k*n+j] -= g[i, k]
                rows.append(r)
    A = matrix(rows)
    U, S, V = mp.svd_r(A)
    null = [V.T[:, k] for k in range(V.rows) if k >= len(S) or abs(S[k]) < mpf(10)**-35]
    # V rows beyond rank
    rank = sum(1 for x in S if abs(x) > mpf(10)**-35)
    N = matrix(n*n, V.rows - rank)
    for c, k in enumerate(range(rank, V.rows)):
        for r in range(n*n):
            N[r, c] = V[k, r]
    return N, rank


def project(N, X):
    n = X.rows
    v = matrix([X[i, j] for i in range(n) for j in range(n)])
    c = N.T*v                      # N has orthonormal columns (rows of V)
    w = N*c
    return matrix([[w[i*n+j] for j in range(n)] for i in range(n)])


def run(sval):
    sv = mpf(str(sp.N(sval, 70)))
    q = sv**2
    Bm = to_mp(B_sym, sval)
    D = mp.diag([q, q, q, -1/q])
    Rc = Bm*D*Bm.T
    Ri = mp.inverse(Rc)
    I2 = eye(2)
    R1, R2 = kp(Rc, I2), kp(I2, Rc)
    R1i, R2i = kp(Ri, I2), kp(I2, Ri)
    chiral = [kp(R1, R1), kp(R2, R2)]
    mirror = [kp(R1, R1i), kp(R2, R2i)]
    sym_err = max(mp.mnorm(T - T.T, 1) for T in chiral)
    sz = matrix([[1, 0], [0, -1]])
    site = [kp(*[sz if k == i else I2 for k in range(3)]) for i in range(3)]
    I8 = eye(8)
    Sop = kron(site[0] + site[1] + site[2], I8)
    Gop = sum((kron(site[i], site[i]) for i in range(3)), matrix(64, 64))
    p = to_mp(p_sym, sval)
    pw = matrix([p[i] for i in IDX])
    leak = mp.norm(p) - mp.norm(pw)
    ex = lambda O: (pw.T*O*pw)[0] / (pw.T*pw)[0]
    out = {}
    for label, gens in (("chiral", chiral), ("mirror", mirror)):
        g9 = [restrict(T) for T in gens]
        N, rank = commutant_projector(g9)
        G9, S9 = restrict(Gop), restrict(Sop)
        EG, ES = project(N, G9), project(N, S9)
        idem = mp.mnorm(project(N, EG) - EG, 1)
        out[label] = {"commutant_dim": N.cols, "G": ex(EG), "S": ex(ES), "idempotence_err": idem}
    out["G_bare"] = ex(restrict(Gop)); out["S_bare"] = ex(restrict(Sop))
    out["T_sym_err"] = sym_err; out["p_weight_leak"] = leak
    return out


q0 = +Q_MP  # proton pin (package constant, rounded to mp.dps)
d = ((q0**3 - q0**-3)/(q0 - 1/q0)) / (q0 + 1/q0)**2
MU_R = mpf(_codata_value("proton mag. mom. to nuclear magneton ratio")) / mpf(_codata_value("neutron mag. mom. to nuclear magneton ratio"))
GA = mpf("1.2754")
# G needed for mu_p/mu_n and for g_A, read from the sibling witness (magnetic_moment_definition_probe.py)
_mm = json.loads((_Path(__file__).resolve().parent / "magnetic-moment-definition.witness.json").read_text())["data"]["mu_ratio"]
NEED = mpf(_mm["G_required_mu"]) / mpf(_mm["G_required_gA"])

res = {}
checks = []
def check(name, ok, detail=""):
    checks.append({"name": name, "pass": bool(ok), "detail": str(detail)})
    print(("PASS " if ok else "FAIL ") + name, detail)

for label, sval in (("q=1", sp.Integer(1)), ("q^(1/2)=21/20", sp.Rational(21, 20)),
                    ("q0 proton", sp.sqrt(sp.Float(Q_50_DIGIT_STR, 70)))):
    r = run(sval)
    res[label] = {k: (mp.nstr(v, 20) if not isinstance(v, dict) else
                      {kk: mp.nstr(vv, 20) if not isinstance(vv, int) else vv for kk, vv in v.items()})
                  for k, v in r.items()}
    print(label, res[label])
    tol = mpf(10)**-30
    check(f"{label}: T' symmetric", r["T_sym_err"] < tol, mp.nstr(r["T_sym_err"], 3))
    check(f"{label}: p in weight (+1,+1)", abs(r["p_weight_leak"]) < tol)
    check(f"{label}: S' = 1 (chiral)", abs(r["chiral"]["S"] - 1) < tol, mp.nstr(r["chiral"]["S"], 15))
    check(f"{label}: mirror leaves G (test D)", abs(r["mirror"]["G"] - r["G_bare"]) < tol)
    check(f"{label}: chiral projection idempotent", r["chiral"]["idempotence_err"] < tol)
    if label == "q=1":
        check("q=1: chiral leaves G", abs(r["chiral"]["G"] - r["G_bare"]) < tol)
    if label == "q0 proton":
        GM, GAp = r["G_bare"], r["chiral"]["G"]
        ratio = lambda G: (1 + 3*G)/(1 - 3*G)
        prim = {"G_M": GM, "G_A_chiral": GAp, "G_M_over_G_A": GM/GAp, "needed": NEED,
                "mu_ratio": ratio(GM), "mu_ratio_pct": 100*(ratio(GM) - MU_R)/abs(MU_R),
                "g_A": GAp*d, "g_A_pct": 100*(GAp*d - GA)/GA,
                "rel_shift_G_pct": 100*(GAp - GM)/GM}
        sec = {"G_shared": GAp, "mu_ratio": ratio(GAp), "mu_ratio_pct": 100*(ratio(GAp) - MU_R)/abs(MU_R),
               "g_A": GAp*d, "g_A_pct": 100*(GAp*d - GA)/GA}
        res["primary_axial_chiral_magnetic_mirror"] = {k: mp.nstr(v, 15) for k, v in prim.items()}
        res["secondary_both_chiral"] = {k: mp.nstr(v, 15) for k, v in sec.items()}
        print("primary:", res["primary_axial_chiral_magnetic_mirror"])
        print("secondary:", res["secondary_both_chiral"])

atomic_write_json("chiral-three-strand.witness.json",
                  {"preregistration": "PREREGISTRATION_E_chiral_three_strand.md", "results": res,
                   "checks": checks, "q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR},
                  indent=1, ensure_ascii=True)
print(f"{sum(c['pass'] for c in checks)}/{len(checks)}")
