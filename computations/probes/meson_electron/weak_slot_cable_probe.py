"""Option (e) for qou-wp3y: the boson strand reads V (x) V* (weak slot) instead of V.

For sl2, V* = V through the pivotal structure, so a strand coloured V (x) V* is the 2-cable
of that strand. def:mass-identity is unchanged: m(W) = qtr(W) q^(-2w) on V^(x n), V = Q(q)^2,
Jimbo R-matrix, pivotal element diag(q^-1, q). Calibrated: m(sigma1^2) = m(sigma1 sigma2 sigma1)
= (q^2+1)(q^4+1)/q^6 = [4]/q^3 (the electron).

Exact sympy over Q(q); no floats, no measured values, nothing scored. Ledger:
docs/audits/2026-12-04-mass-tower-unknowns-ledger.md section 5, option (e).
Caveat: the cable uses the blackboard framing of the 2-cable, and the writhe w counts every
crossing of the cabled word; a different framing convention multiplies by a power of q.

Run: python3 -I computations/probes/meson_electron/weak_slot_cable_probe.py
"""
import sympy as sp
from functools import reduce
q=sp.symbols('q',positive=True)
I2=sp.eye(2)
# Jimbo R-check on V⊗V, basis 00,01,10,11; eigenvalues q (sym, x3) and -1/q (antisym)
R=sp.Matrix([[q,0,0,0],[0,q-1/q,1,0],[0,1,0,0],[0,0,0,q]])
def kron(*ms): return reduce(lambda a,b: sp.kronecker_product(a,b), ms)
def gen(i,n,sign):
    Ri = R if sign>0 else R.inv()
    return kron(*([I2]*i+[Ri]+[I2]*(n-i-2)))
mu=sp.diag(q**-1,q)  # pivotal
def qtr(word,n):
    X=sp.eye(2**n)
    for i,s in word: X=X*gen(i,n,s)
    return sp.simplify((X*kron(*([mu]*n))).trace())
def check(word,n):
    t=qtr(word,n); w=sum(s for _,s in word); return sp.factor(t), w
for name,word,n in [("unknot",[],1),("meson s1^2",[(0,1),(0,1)],2),("electron",[(0,1),(1,1),(0,1)],3)]:
    print(name,check(word,n))
def mass(word,n):
    t,w=check(word,n); return sp.factor(sp.simplify(t*q**(-2*w)))
cab=[(1,1),(0,1),(2,1),(1,1)]
print("W",mass([(0,1)]*4,2))
print("mu",mass([(0,1)]*4+[(1,-1)],3))
print("W cabled (V⊗V on both strands)",mass(cab*4,4))
print("Z",mass([(0,1)]*6,2))
print("tau",mass([(0,1)]*6+[(1,-1)],3))
print("meson cabled",mass(cab*2,4))
print("unlink of two V⊗V",mass([],4))
def massP2(word,n,pairs):
    X=sp.eye(2**n)
    P=(R+sp.eye(4)/q)/(q+1/q)
    for i in pairs: X=X*kron(*([I2]*i+[P]+[I2]*(n-i-2)))
    for i,s in word: X=X*gen(i,n,s)
    w=sum(s for _,s in word)
    return sp.factor(sp.simplify((X*kron(*([mu]*n))).trace()*q**(-2*w)))
print("W adjoint-only (P2 on each cable)", massP2(cab*4,4,[0,2]))
print("Z adjoint-only (P2 on each cable)", massP2(cab*6,4,[0,2]))
print("Z cabled V⊗V", mass(cab*6,4))
