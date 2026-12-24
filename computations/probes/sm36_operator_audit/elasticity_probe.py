import sys
import sympy as sp
from mpmath import mp
# Exact rewrite: every candidate C(q) is a rational function of q (tanh(ln q) = (q^2-1)/(q^2+1)),
# so its elasticity q C'(q)/C(q) is an exact rational function, differentiated symbolically and
# evaluated at the exact rational q0 below. X1 is an exact log ratio. sp.N(., 60) only to compare/print.
# q0: the substrate q quoted to 50 significant digits (qou_substrate.constants.q_at), as an exact string.
q0 = sp.Rational("1.1099785827513808075916690956107688798744991218736")
q = sp.symbols("q", positive=True)
o = (q**2 - 1)/(q**2 + 1)  # tanh(log q)
C = {
 "z_D": q**3/(q**2+1),
 "1+o": 1+o,
 "1-o": 1-o,
 "1/(1+o)": 1/(1+o),
 "h": q-1/q,
 "hbar": 1-1/q,
 "[2]": q+1/q,
 "[3]": q**2+1+q**-2,
 "q(q-1)": q*(q-1),
 "1-hbar^2": 1-(1-1/q)**2,
 "(1+o)/(1-o)": (1+o)/(1-o),
 "q^2+1": q**2+1,
}
def el(f, x): return (q*sp.diff(f, q)/f).subs(q, x)
def nstr(x, k): return mp.nstr(mp.mpf(str(sp.N(x, 60))), k)
def lt(a, b): return bool(sp.N(a - b, 60) < 0)
X1 = sp.log(sp.Rational(1, 2))/sp.log(C["z_D"].subs(q, q0)); X2 = sp.Integer(2)
TOL = sp.Rational(1, 1000)
print("X1 =", nstr(X1, 10))
hits = 0
for k, f in C.items():
    e = el(f, q0); e1 = el(f, 1 + sp.Rational(1, 10**12))
    h1 = lt(abs(e-X1)/X1, TOL); h2 = lt(abs(e-X2)/X2, TOL)
    hits += h1+h2
    print(f"{k:12s} elasticity(q0)={nstr(e,10):>14s}  q->1: {nstr(e1,6):>9s}  hitX1={h1} hitX2={h2}")
print("total hits", hits, "(null expectation ~0.04)")
