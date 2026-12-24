#!/usr/bin/env python3
"""Mirror-invariance fixes the isospin-lowering convention; q-Wigner-Eckart check of the n<->p element.
Postulate (ga_qcg_state_derivation RESULT.md): physical nucleon states are fixed by T_i = R_i^spin (x) (R_i^iso)^-1.
Step 1: n = Delta(F)_iso p is T-fixed (Delta(F) commutes with R^iso); n' = Delta'(F)_iso p (opposite coproduct) is not.
Step 2: for the iso-projected (rank-1 under q-adjoint) operators, compare r_pn = <p|T_+|n>/<p|T_3|p> for
  (a) the full projected axial operator and (b) the iso-only projected sum_i E_i, both with the same Pi.
Equal r_pn => one q-CG function, i.e. an m-independent reduced element exists on this state pair."""
from qou_substrate.constants import Q_50_DIGIT_STR, Q_MP  # noqa: E402
import io, sys, types, runpy, contextlib
from pathlib import Path
from mpmath import mp, mpf, matrix
import sympy as sp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(50)
Q0 = Q_MP
stub = types.ModuleType("q_parameter"); stub.Q_MP = Q0; sys.modules["q_parameter"] = stub
old = Path(__file__).resolve().parent.parent / "magnetic_moment_definition" / "rank_projected_moment_probe.py"
src = old.read_text().split("q0 = +Q_MP")[0]          # definitions only, not the printing tail
ns = {"__file__": str(old)}
exec(compile(src, str(old), "exec"), ns)
s, p_sym, E_, F_, cops, kps, to_mp = (ns[k] for k in ("s","p_sym","E_","F_","cops","kps","to_mp"))
kp, kron, eye = ns["kp"], ns["kron"], ns["eye"]
msqrt = ns["msqrt"]
I8 = sp.eye(8)
sval = sp.sqrt(sp.Float(Q_50_DIGIT_STR, 60)); q = Q0
# --- step 1: mirror fixedness ---
def cop_op(X, n, left, right):
    return sum((kps(*([left]*i + [X] + [right]*(n-i-1))) for i in range(n)), sp.zeros(2**n))
Kh = sp.diag(s, 1/s); Khi = sp.diag(1/s, s)
Fi = kps(I8, cop_op(F_, 3, Khi, Kh))            # corpus coproduct (as in the state derivation)
Fo = kps(I8, cop_op(F_, 3, Kh, Khi))            # opposite coproduct
# braid R on C2(x)C2 (corpus R-matrix: eigenvalue q on triplet, -1/q on singlet; orthonormal q-CG basis)
qs = s**2
dE2 = lambda: cop_op(E_, 2, Khi, Kh); dF2 = lambda: cop_op(F_, 2, Khi, Kh)
up = sp.Matrix([1,0]); dn = sp.Matrix([0,1])
t1 = kps(up,up); t0 = dF2()*t1; tm = dF2()*t0; sing = kps(up,dn) - (1/qs)*kps(dn,up)
nrm = lambda v: v/sp.sqrt(sp.simplify((v.T*v)[0]))
B = sp.Matrix.hstack(nrm(t1), nrm(t0), nrm(tm), nrm(sing))
Rc = sp.simplify(B*sp.diag(qs,qs,qs,-1/qs)*B.T); Ri = sp.simplify(Rc.inv())
I2 = sp.eye(2)
Rsp = [kps(Rc, I2), kps(I2, Rc)]; Rsi = [kps(Ri, I2), kps(I2, Ri)]
T = [kps(Rsp[i], Rsi[i]) for i in range(2)]      # mirror
# mixed ordering: (spin R on spin factor) (x) (iso R^-1 on iso factor)
# spin factor first, iso factor second, matching kps(chi_spin, chi_iso)
def err(v):
    vv = to_mp(v, sval); out = []
    for Tm in T:
        w = to_mp(Tm*v, sval) - vv
        out.append(mp.mnorm(w, 1))
    return out
p = p_sym
print("mirror defect |T p - p|           :", [mp.nstr(x,3) for x in err(p)])
print("mirror defect |T Delta(F) p - ..| :", [mp.nstr(x,3) for x in err(Fi*p)], "(corpus coproduct)")
n_ = to_mp(Fi*p, sval); 
Fop = Fo*p
# T-fixedness of Delta(F)p means T(Fp)=Fp (not T(Fp)=p-related); opposite coproduct:
print("mirror defect |T Delta'(F) p - ..|:", [mp.nstr(x,3) for x in err(Fop)], "(opposite coproduct)")

# ---- step 2: q-Wigner-Eckart check with iso-projected operators ----
def gens(qv):
    sh = msqrt(qv)
    E = matrix([[0,1],[0,0]]); F = matrix([[0,0],[1,0]])
    Kh_ = matrix([[sh,0],[0,1/sh]]); Khi_ = matrix([[1/sh,0],[0,sh]])
    def cop(X):
        return sum((kp(*([Khi_]*i + [X] + [Kh_]*(2-i))) for i in range(3)), matrix(8,8))
    return cop(E), cop(F), kp(Kh_,Kh_,Kh_), kp(Khi_,Khi_,Khi_)
def ad_proj(qv):
    dE, dF, dKh, dKhi = gens(qv)
    L = lambda A, B: kron(B.T, A)
    adE = L(dE, dKhi) - L(dKhi, dKh*dE*dKhi); adF = L(dF, dKhi) - L(dKhi, dKh*dF*dKhi)
    dK, dKi = dKh*dKh, dKhi*dKhi
    adK, adKi = L(dK, dKi), L(dKi, dK)
    cas = adF*adE + (qv*adK + adKi/qv)/(qv-1/qv)**2
    c = lambda j: (qv**(2*j+1) + qv**(-2*j-1))/(qv-1/qv)**2
    P = eye(64)
    for j in (0,2,3): P = P*(cas - c(j)*eye(64))/(c(1)-c(j))
    return P
vec = lambda Y: matrix([Y[i,j] for j in range(Y.cols) for i in range(Y.rows)])
def unvec(v):
    Y = matrix(8,8)
    for j in range(8):
        for i in range(8): Y[i,j] = v[j*8+i]
    return Y
sz = matrix([[1,0],[0,-1]]); I2m = eye(2)
Em = matrix([[0,1],[0,0]])
site = lambda X, i: kp(*[X if k == i else I2m for k in range(3)])
I8m = eye(8)
Ps, Pi = ad_proj(q), ad_proj(q)       # corpus coproduct for both factors (mirror-fixed convention)
pr = lambda P, Y: unvec(P*vec(Y))
spin_A = [pr(Ps, site(sz,i)) for i in range(3)]
iso3 = [pr(Pi, site(sz,i)) for i in range(3)]
isoP = [pr(Pi, site(Em,i)) for i in range(3)]
p = to_mp(p_sym, sval); n = to_mp(Fi*p_sym, sval)
ex = lambda O, a, b: (a.T*O*b)[0]/mp.sqrt((a.T*a)[0]*(b.T*b)[0])
def sm(ms, size): return sum(ms[1:], ms[0])
G3 = sum((kron(spin_A[i], iso3[i]) for i in range(3)), matrix(64,64))
GP = sum((kron(spin_A[i], isoP[i]) for i in range(3)), matrix(64,64))
T3 = sum((kron(I8m, iso3[i]) for i in range(3)), matrix(64,64))
TP = sum((kron(I8m, isoP[i]) for i in range(3)), matrix(64,64))
r_full = ex(GP, p, n)/ex(G3, p, p)
r_iso = ex(TP, p, n)/ex(T3, p, p)
print("iso-only  T_3 on p:", mp.nstr(ex(T3,p,p),12), " T_3 on n:", mp.nstr(ex(T3,n,n),12),
      " ratio n/p:", mp.nstr(ex(T3,n,n)/ex(T3,p,p),12), " -q^-2:", mp.nstr(-q**-2,12), " -q^2:", mp.nstr(-q**2,12))
print("r_pn iso-only :", mp.nstr(r_iso, 15))
print("r_pn full proj:", mp.nstr(r_full, 15), "  difference:", mp.nstr(r_full-r_iso, 5))
import json as _json
_G_M = _json.loads((Path(__file__).resolve().parent.parent / "magnetic_moment_definition"
                  / "chiral-three-strand.witness.json").read_text())["results"]["primary_axial_chiral_magnetic_mirror"]["G_M"]
Gundef_ratio = mpf("1.6553421689629")/mpf(_G_M)
print("r_pn undeformed operator (np_result): 1.6553421689629/%s =" % _G_M, mp.nstr(Gundef_ratio, 12))

# ---- step 3: where do the operators sit relative to the braid algebra? (mirror action T_i, q0) ----
Tm = [to_mp(Tt, sval) for Tt in T]
undefA = sum((kron(site(sz,i), site(sz,i)) for i in range(3)), matrix(64,64))
Fmat = to_mp(Fi, sval)
n0 = lambda M: mp.nstr(mp.mnorm(M, 1), 4)
print("[T_i, undeformed A]          :", [n0(Tt*undefA - undefA*Tt) for Tt in Tm])
print("[T_i, projected G3 (rank-1)] :", [n0(Tt*G3 - G3*Tt) for Tt in Tm])
print("[T_i, iso lowering Delta(F)] :", [n0(Tt*Fmat - Fmat*Tt) for Tt in Tm])
