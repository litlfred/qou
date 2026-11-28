#!/usr/bin/env python3
"""Lusztig's quantum Weyl element for the colour swap 0<->1 on V^{(x)3}, V = K^3.

Exact symbolic (sympy, formal q). No floats. Checks, for the simple root
alpha_0 of U_q(gl_3) acting on V^{(x)3} through the iterated coproduct used in
BraidKnotOctonion/JimboGl3Singlet.lean (Delta^2 E_0, Delta^2 F_0):

  T(v) = sum_{a - b + c = -n} (-1)^b q^(b - a c) E^(a) F^(b) E^(c) v,
  n = <h_0, wt v>   (Lusztig, Introduction to Quantum Groups, 5.2.1)

1. T commutes with both Jimbo braidings R12, R23.
2. T is invertible.
3. T maps each colour-content space to the 0<->1 swapped one.
4. T eps_q = eps_q exactly.
5. On V itself T is the corrected swap e0 -> -q e1, e1 -> e0, e2 -> e2.
6. On V^{(x)3}, T is NOT a scalar times the bare relabelling P (P (x) P (x) P):
   it has entries off the permutation pattern (the braiding correction).

Bean qou-et5f; conj:colour-tube-monodromy-braided. This probe was not
pre-registered; it is a direct exact computation.
"""
import sympy as sp, itertools
q=sp.symbols('q',nonzero=True)
idx=list(itertools.product(range(3),repeat=3)); pos={t:k for k,t in enumerate(idx)}
N=27
def mat(f):
    M=sp.zeros(N,N)
    for j,t in enumerate(idx):
        w={s:sp.Integer(0) for s in idx}; w[t]=sp.Integer(1)
        out=f(w)
        for s in idx:
            if out[s]!=0: M[pos[s],j]=out[s]
    return M
def Rv(v,a,b):  # v dict on pairs
    return q*v[(a,a)] if a==b else v[(b,a)]+((q-1/q)*v[(a,b)] if b<a else 0)
def R12(w): return {(a,b,c):Rv({(x,y):w[(x,y,c)] for x in range(3) for y in range(3)},a,b) for (a,b,c) in idx}
def R23(w): return {(a,b,c):Rv({(x,y):w[(a,x,y)] for x in range(3) for y in range(3)},b,c) for (a,b,c) in idx}
i=0  # simple root 0: colours 0,1
kd=lambda x: q if x==i else (1/q if x==i+1 else sp.Integer(1))
def DE3(w): return {(a,b,c):(kd(b)*kd(c)*w[(i+1,b,c)] if a==i else 0)+(kd(c)*w[(a,i+1,c)] if b==i else 0)+(w[(a,b,i+1)] if c==i else 0) for (a,b,c) in idx}
def DF3(w): return {(a,b,c):(w[(i,b,c)] if a==i+1 else 0)+(w[(a,i,c)]/kd(a) if b==i+1 else 0)+(w[(a,b,i)]/(kd(a)*kd(b)) if c==i+1 else 0) for (a,b,c) in idx}
mR12,mR23,E,F=[mat(f) for f in (R12,R23,DE3,DF3)]
def wt(t): return sum((1 if x==i else -1 if x==i+1 else 0) for x in t)
def qint(n): return sum(q**(n-1-2*k) for k in range(n))
def qfac(n):
    r=1
    for k in range(1,n+1): r*=qint(k)
    return r
def dp(X,a): return X**a/qfac(a)
T=sp.zeros(N,N)
for j,t in enumerate(idx):
    n=wt(t); col=sp.zeros(N,1); e=sp.zeros(N,1); e[j]=1
    for a in range(4):
        for c in range(4):
            b=a+c+n
            if 0<=b<=3:
                col+=(-1)**b*q**(b-a*c)*dp(E,a)*dp(F,b)*dp(E,c)*e
    T[:,j]=col
T=T.applyfunc(sp.simplify)
print("commutes R12:", (T*mR12-mR12*T).applyfunc(sp.simplify).is_zero_matrix)
print("commutes R23:", (T*mR23-mR23*T).applyfunc(sp.simplify).is_zero_matrix)
print("det nonzero:", sp.simplify(T.det())!=0)
eps={t:0 for t in idx}
for t,v in {(0,1,2):1,(0,2,1):-1/q,(1,0,2):-1/q,(1,2,0):q**-2,(2,0,1):q**-2,(2,1,0):-q**-3}.items(): eps[t]=v
ev=sp.Matrix([eps[t] for t in idx]); Te=(T*ev).applyfunc(sp.simplify)
c=sp.simplify(Te[pos[(0,1,2)]]); print("T eps = c eps, c =",c, (Te-c*ev).applyfunc(sp.simplify).is_zero_matrix)
# action on V (single factor): restrict via weights? compute on V directly
E1=sp.Matrix([[0,1,0],[0,0,0],[0,0,0]]); F1=E1.T
T1=sp.zeros(3,3)
for j in range(3):
    n=[1,-1,0][j]; e=sp.zeros(3,1); e[j]=1
    for a in range(2):
        for c in range(2):
            b=a+c+n
            if 0<=b<=1: T1[:,j]+=(-1)**b*q**(b-a*c)*E1**a*F1**b*E1**c*e
print("T on V:",T1)
# weight permutation check: T maps weight-space of colour content to swapped content
def content(t): return tuple(sorted(t))
ok=True
for j,t in enumerate(idx):
    for k in range(N):
        if sp.simplify(T[k,j])!=0:
            s=idx[k]; sw=lambda x:{0:1,1:0}.get(x,x)
            if sorted(s)!=sorted(sw(x) for x in t): ok=False
print("T swaps colour content 0<->1:",ok)
P=mat(lambda w:{(a,b,c):w[tuple({0:1,1:0}.get(x,x) for x in (a,b,c))] for (a,b,c) in idx})
print("T equals bare swap (up to scalar)?", sp.simplify((T-T[0,0]*P).applyfunc(sp.simplify)).is_zero_matrix if T[0,0]!=0 else "T[0,0]=0")
print("T = signed-diag * P?", all(sp.simplify(T[k,j])==0 for j in range(N) for k in range(N) if P[k,j]==0))
checks = {
    "commutes_R12": (T*mR12-mR12*T).applyfunc(sp.simplify).is_zero_matrix,
    "commutes_R23": (T*mR23-mR23*T).applyfunc(sp.simplify).is_zero_matrix,
    "invertible": sp.simplify(T.det()) != 0,
    "T_eps_eq_eps": (Te-ev).applyfunc(sp.simplify).is_zero_matrix,
    "T_on_V_corrected_swap": T1 == sp.Matrix([[0,1,0],[-q,0,0],[0,0,1]]),
    "swaps_colour_content": ok,
    "no_floats": not any(e.has(sp.Float) for e in T),
    "not_monomial_on_V3": not all(sp.simplify(T[k,j])==0 for j in range(N) for k in range(N) if P[k,j]==0),
}
for k,v in checks.items(): print(f"{k}: {'PASS' if v else 'FAIL'}")
import sys; sys.exit(0 if all(checks.values()) else 1)
