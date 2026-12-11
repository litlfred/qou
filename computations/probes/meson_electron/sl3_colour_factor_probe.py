"""Labelled-mass prototype (A): sl3 colour factor of quark sub-braids, explicit Jimbo R-matrix.

Deligne product C_colour ⊠ C_weak (S3/S4 colour-on-strand-slots model): a quark strand is
W ⊠ V, a lepton strand 𝟙 ⊠ V. The colour factor of a word is the sl3 quantum trace of its quark
sub-braid, divided by the unlink value [3]^n (Hecke normalisation, eigenvalues q, -1/q; q = t^3;
pivotal diag(q^-2, 1, q^2)). Exact sympy; no floats, no measured values, nothing scored.
Finding: on the full channel W^(x3) the Borromean baryon (sigma0 sigma1^-1)^3 has colour factor
!= 1 (q0 would move); on the colour-singlet channel it is exactly 1 (PR #11308).
Ledger: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md, labelled-mass prototype section.
Run: python3 -I computations/probes/meson_electron/sl3_colour_factor_probe.py
"""
import sympy as sp
from functools import reduce
t=sp.symbols('t',positive=True); q=t**3
N=3
def E(i,j):
    M=sp.zeros(N); M[i,j]=1; return M
kr=lambda *m: reduce(lambda a,b: sp.kronecker_product(a,b), m)
# Hecke-normalised Jimbo R-check on W⊗W: eigen q (Sym), -1/q (Λ)
R=sp.zeros(N*N)
for i in range(N):
    R+= q*kr(E(i,i),E(i,i))
for i in range(N):
    for j in range(N):
        if i!=j: R+= kr(E(i,j),E(j,i))
for i in range(N):
    for j in range(N):
        if i<j: R+=(q-1/q)*kr(E(j,j),E(i,i))
R=sp.simplify(R)
print("Hecke check", sp.simplify((R-q*sp.eye(9))*(R+sp.eye(9)/q))==sp.zeros(9))
Id=sp.eye(N)
piv=sp.diag(q**-2,1,q**2)
def g(i,n,s): return kr(*([Id]*i+[R if s>0 else R.inv()]+[Id]*(n-i-2)))
def qtr(word,n):
    X=sp.eye(N**n)
    for i,s in word: X=X*g(i,n,s)
    return sp.simplify((X*kr(*([piv]*n))).trace())
d=sp.simplify(qtr([],1)); print("unknot", sp.factor(d))
# framing: Hecke R has twist; positive stabilisation factor
stab=sp.simplify(qtr([(0,1)],2)/d); print("stab factor", sp.factor(stab))
bor=[(0,1),(1,-1)]*3
Fb=sp.factor(sp.simplify(qtr(bor,3)/d**3)); print("Borromean full-channel F (writhe 0)", Fb, " at t=1:", Fb.subs(t,1))
# parallel diquark sigma^2, framing corrected by stab^-2? use per-crossing factor c with stab = c*... report raw
Fd=sp.factor(sp.simplify(qtr([(0,1),(0,1)],2)/d**2)); print("parallel (W,W) sigma^2 raw /d^2", Fd)
