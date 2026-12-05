#!/usr/bin/env python3
"""Mirror-invariance fixes the isospin-lowering convention; q-Wigner-Eckart check of the n<->p element.
Postulate (ga_qcg_state_derivation RESULT.md): physical nucleon states are fixed by T_i = R_i^spin (x) (R_i^iso)^-1.
Step 1: n = Delta(F)_iso p is T-fixed (Delta(F) commutes with R^iso); n' = Delta'(F)_iso p (opposite coproduct) is not.
Step 2: for the iso-projected (rank-1 under q-adjoint) operators, compare r_pn = <p|T_+|n>/<p|T_3|p> for
  (a) the full projected axial operator and (b) the iso-only projected sum_i E_i, both with the same Pi.
Equal r_pn => one q-CG function, i.e. an m-independent reduced element exists on this state pair."""
import io, sys, types, runpy, contextlib
from pathlib import Path
from mpmath import mp, mpf, matrix
import sympy as sp
mp.dps = 50
Q0 = mpf("1.1099785827513808")
stub = types.ModuleType("q_parameter"); stub.Q_MP = Q0; sys.modules["q_parameter"] = stub
old = Path(__file__).resolve().parent.parent / "magnetic_moment_definition" / "rank_projected_moment_probe.py"
src = old.read_text().split("q0 = +Q_MP")[0]          # definitions only, not the printing tail
ns = {"__file__": str(old)}
exec(compile(src, str(old), "exec"), ns)
s, p_sym, E_, F_, cops, kps, to_mp = (ns[k] for k in ("s","p_sym","E_","F_","cops","kps","to_mp"))
kp, kron, eye = ns["kp"], ns["kron"], ns["eye"]
msqrt = ns["msqrt"]
I8 = sp.eye(8)
sval = sp.sqrt(sp.Float("1.1099785827513808", 60)); q = Q0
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
