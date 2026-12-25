"""Tree-structure selection probe for v_weak (qou-vewd). See PREREGISTRATION.md.

Exact symbolic arithmetic (sympy): q is the rational proton-pin decimal and pi stays
symbolic. No radicals and no precision setting: roots of the cubic are never computed;
"how many roots lie in (lo, hi)" is a Sturm-sequence count at the rational endpoints, and
every sign is decided by sympy certified evaluation. The one deviation printed for the hit
is bracketed by exact bisection on the sign of the cubic.
"""
from itertools import combinations
from sympy import Rational, pi, sqrt, N, S as SYM

def _ev(cs, x):
    v = SYM(0)
    for c in cs: v = v*x + c
    return v

def _rem(u, v):
    """Remainder of u by v (coefficient lists, highest degree first)."""
    u = list(u)
    while len(u) >= len(v):
        k = u[0]/v[0]
        for i in range(len(v)): u[i] -= k*v[i]
        u.pop(0)
    return u

def sturm(b, c, d):
    """Sturm sequence of the monic cubic x^3 + b x^2 + c x + d (no radicals)."""
    s0 = [SYM(1), b, c, d]
    s1 = [3*SYM(1), 2*b, c]
    s2 = [-t for t in _rem(s0, s1)]
    s3 = [-t for t in _rem(s1, s2)]
    return [s0, s1, s2, s3]

def _sign_changes(seq, x):
    sg = [1 if _ev(cs, x) > 0 else -1 for cs in seq if _ev(cs, x) != 0]
    return sum(1 for u, v in zip(sg, sg[1:]) if u != v)

def count_roots(f, b, c, lo, hi):
    """Number of distinct real roots of the cubic in (lo, hi], by a Sturm sequence
    evaluated at the rational endpoints. d is recovered from f."""
    d = f(SYM(0))
    seq = sturm(b, c, d)
    return _sign_changes(seq, lo) - _sign_changes(seq, hi)

def bisect_root(f, lo, hi, tol=Rational(1, 10**15)):
    """Exact-sign bisection of the single root of f in (lo, hi)."""
    while hi - lo > tol*hi:
        mid = (lo + hi)/2
        if f(lo)*f(mid) <= 0: hi = mid
        else: lo = mid
    return (lo + hi)/2
q = Rational("1.10997858275138080759")
def qi(n): return (q**n - q**(-n)) / (q - 1/q)
hb = 1 - 1/q
meas = Rational("246.21965")/Rational("0.938272088")
SIG = Rational("267e-9")
P = 1/pi; H = qi(2)/(8*pi); s = -1
rows = []
def has_root_between(cf, lo, hi):
    f, b, c = cf
    return count_roots(f, b, c, lo, hi) > 0
for a in (0,1,2):
  for r in (2,3,4):
    for S in combinations((2,4,6,8,10,12), r):
      for dn, D in (("1", SYM(1)), ("[2]/2", qi(2)/2)):
        T = q**a
        for k in S: T *= qi(k)
        C = T*D + P
        b_, c_, d_ = -C, -s*H, s*H*hb**2
        f = lambda x, b_=b_, c_=c_, d_=d_: ((x + b_)*x + c_)*x + d_
        bound = 1 + max(abs(b_), abs(c_), abs(d_))
        if count_roots(f, b_, c_, SYM(0), bound) > 0: rows.append((a, S, dn, (f, b_, c_)))
def near(row, tol):
    f, b_, c_ = row[3]
    return count_roots(f, b_, c_, meas*(1 - tol), meas*(1 + tol)) > 0
def dev(row):
    f, b_, c_ = row[3]
    return N(bisect_root(f, meas*(1 - SIG), meas*(1 + SIG))/meas - 1, 4)
print("variants", len(rows))
for tol,name in ((SIG,"1 sigma"),(Rational("1e-4"),"1e-4")):
    hits=[x for x in rows if near(x, tol)]
    print(f"within {name}: {len(hits)}")
    for x in hits: print("  a,S,D =", x[:3], dev(x))
for tol in (Rational("0.1"), Rational("1e-2"), Rational("1e-3")):
    print("within", N(tol, 3), sum(1 for x in rows if near(x, tol)))
