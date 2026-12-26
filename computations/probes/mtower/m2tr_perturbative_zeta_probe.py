#!/usr/bin/env python3
"""qou-m2tr, part 2 (owner pick 2026-12-07 13:42Z "Research false-theta sums").

Scheme Z (perturbative zeta): expand the Deligne-squared summand
F_N(h) = [N]^2 J_N(e^h) J_N(e^-h) in h = ln q; the coefficient of h^k is a
polynomial c_k(N) (checked here by interpolation with spare points); assign
Sum_{N>=1} N^j the value zeta(-j). Z agrees with the block's scheme S on the
unknot and the Hopf link (both 0).

Prints c_k(N) and the Z-value for unknot, trefoil, figure-eight (k <= 8,
N <= 16), then checks the level-1 cable A (x) A for the trefoil: the summand
|J(V_a (x) V_b)|^2 is, at h^0 and h^2, a polynomial in (a, b) with only
monomials a^(2i) b^(2j), i, j >= 1, so its Z-value is 0 as well.
Exact rational arithmetic (sympy). No measured value.
"""
import sympy as sp
from math import factorial
import contextlib, io
with contextlib.redirect_stdout(io.StringIO()):  # part 1 prints its own report on import
    from m2tr_transient_trace_probe import jones_trefoil, jones_fig8, qint, q
def laurent(expr):
    e=sp.expand(expr); d={}
    for t in sp.Add.make_args(e):
        c,ex=t.as_coeff_exponent(q); d[ex]=d.get(ex,0)+c
    return d

def hcoef(d,k):  # coefficient of h^k at q=e^h
    return sum(sp.Rational(c)*sp.Rational(ex)**k for ex,c in d.items())/factorial(k)

Nsym = sp.symbols('N')
def zeta_neg(j): return sp.zeta(-j) if j>0 else sp.Rational(-1,2)

def run(name,J,K=8,NMAX=16):
    F={N:laurent(qint(N)**2*J(N)*J(N).subs(q,1/q)) for N in range(1,NMAX+1)}
    print('--',name)
    for k in range(0,K+1,2):
        pts=[(N,hcoef(F[N],k)) for N in range(1,NMAX+1)]
        poly=sp.interpolate(pts[:k+4],Nsym)   # degree <= k+2 => k+3 points; one extra
        ok=all(sp.simplify(poly.subs(Nsym,N)-v)==0 for N,v in pts)
        P=sp.Poly(sp.expand(poly),Nsym)
        val=sum(c*zeta_neg(m[0]) for m,c in zip(P.monoms(),P.coeffs()))
        print(f'h^{k}: c_k(N)={sp.factor(poly)}  poly-ok={ok}  Z-value={sp.nsimplify(val)}')
run('unknot',lambda N: sp.Integer(1))
run('trefoil',jones_trefoil)
run('figure-eight',jones_fig8)

print('\n== level-1 cable A (x) A, trefoil ==')
a,b=sp.symbols('a b')
Jc={}
def U(c):  # unnormalised [c] J_c, odd extension c<=0
    if c==0: return sp.Integer(0)
    if c<0: return -U(-c)
    if c not in Jc: Jc[c]=sp.expand(qint(c)*jones_trefoil(c))
    return Jc[c]
def cableJ(A,B):  # J(V_A (x) V_B), dims A,B, c = A-B+1 .. A+B-1 step 2
    return sp.expand(sum(U(c) for c in range(A-B+1,A+B,2)))
def hcoef(e,k):
    e=sp.expand(e); s=0
    for t in sp.Add.make_args(e):
        c,ex=t.as_coeff_exponent(q); s+=c*sp.Rational(ex)**k
    return s/factorial(k)
for k in (0,2,4):
  pts=[]
  for A in range(1,7):
    for B in range(1,7):
      X=cableJ(A,B); F=sp.expand(X*X.subs(q,1/q)); pts.append((A,B,hcoef(F,k)))
  # fit polynomial in a,b of degree <= k+4 each? use least-squares exact via linear solve on monomials a^i b^j, i,j<=k+3
  D=k+3
  mons=[(i,j) for i in range(D+1) for j in range(D+1)]
  M=sp.Matrix([[A**i*B**j for (i,j) in mons] for (A,B,_) in pts]); v=sp.Matrix([p for *_,p in pts])
  if M.rows<len(mons): print(f'h^{k}: skipped (needs more sample points than the 6x6 grid)'); continue
  sol=M.solve_least_squares(v)
  resid=(M*sol-v).norm()
  odd=[ (m,c) for m,c in zip(mons,sol) if c!=0 and (m[0]%2 or m[1]%2 or m[0]==0 or m[1]==0)]
  print(f'h^{k}: resid={resid}, nonzero monomials violating (even, a^2 b^2 | ): {odd}')
