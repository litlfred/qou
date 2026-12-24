"""N23 research path: a conjugation-invariant fidelity chart from the bar anti-involution.

The current chart uses the linear dagger s^+ = s (reverse the word, keep the letters), and the
fidelity ratio R^ = w(W^+ W)/w(W)^2 changes under conjugation W -> y W y^-1 (N23, fixed
presentations). The Kazhdan-Lusztig bar map composed with word reversal is an ANTILINEAR
anti-involution iota of the Hecke algebra: q -> 1/q on coefficients, e_i -> e_i, so
iota(sigma_i) = q^-1 - e_i = sigma_i^-1. Hence iota(y) = y^-1 for every braid y, and
w(iota(y W y^-1) y W y^-1) = w(y iota(W) W y^-1) = w(iota(W) W): conjugation-invariant.
Cost: no Cauchy-Schwarz (iota is not a positive dagger at real q), so R^ can drop below 1.

Exact sympy on V^(x3) (Jimbo R, pivotal diag(1/q, q)); the test element is illustrative,
not a production piece. No floats in the algebra; the q = 1.06 values are display only.
Ledger: docs/audits/2026-12-04-mass-tower-unknowns-ledger.md, N23 research path.
Run: python3 -I computations/probes/meson_electron/n23_bar_dagger_probe.py
"""
import sympy as sp
from functools import reduce
q=sp.symbols('q',positive=True)
I2=sp.eye(2)
R=sp.Matrix([[q,0,0,0],[0,q-1/q,1,0],[0,1,0,0],[0,0,0,q]])
kr=lambda *m: reduce(lambda a,b: sp.kronecker_product(a,b), m)
n=3
def g(i,s): return kr(*([I2]*i+[R if s>0 else R.inv()]+[I2]*(n-i-2)))
mu=kr(*([sp.diag(1/q,q)]*n))
def tr(X): return sp.simplify((X*mu).trace()/((q+1/q)**n))
# Hecke element as list of (coeff(q), word)
h=q-1/q
photon=[(1,[]),(q*h,[(0,1)]),(-h/q,[(1,1)]),(h,[(0,1),(1,-1)])]   # symbolic weights (illustrative)
def mat(el): return sp.simplify(sum((c*reduce(lambda A,B:A*B,[g(i,s) for i,s in w],sp.eye(2**n)) for c,w in el), sp.zeros(2**n)))
def herm(el): return [(c,list(reversed(w))) for c,w in el]
def iota(el): return [(sp.simplify(sp.sympify(c).subs(q,1/q)),[(i,-s) for i,s in reversed(w)]) for c,w in el]
def conj(el,y): yi=[(i,-s) for i,s in reversed(y)]; return [(c,y+w+yi) for c,w in el]
def Rhat(el,dag):
    W=mat(el); D=mat(dag(el)); return sp.simplify(tr(D*W)/tr(W)**2)
y=[(0,1)]
for name,d in [("herm (current)",herm),("iota (bar, s->s^-1)",iota)]:
    a=Rhat(photon,d); b=Rhat(conj(photon,y),d)
    print(name,"conjugation-invariant:", sp.simplify(a-b)==0)
    print("   R at q=1.06:", sp.N(a.subs(q,sp.Rational(106,100)),8), sp.N(b.subs(q,sp.Rational(106,100)),8))
# pure braid: iota gives W^iota W = 1
br=[(1,[(0,1),(1,-1),(0,1)])]
print("braid: W^iota W = 1:", sp.simplify(mat(iota(br))*mat(br)-sp.eye(8))==sp.zeros(8))
