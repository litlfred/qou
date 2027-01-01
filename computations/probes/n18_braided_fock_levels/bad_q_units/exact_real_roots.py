"""Exact real roots > 1 of the block-determinant numerator (see PREREGISTRATION.md, addendum).
No floating point in any decision: roots are isolated in rational intervals."""
import sys, time, sympy as sp, flint
from sympy.polys.matrices import DomainMatrix
q = sp.symbols('q'); K = sp.QQ.frac_field(q); Q = K.gens[0]; b = Q**2
def qp(a, m):
    r = K.one
    for k in range(m): r *= (1 - a*b**k)
    return r
def R(n, y, x):
    al = b**(-n-1)
    return sum((qp(b**(-y), m)*qp(al*al*b**(y+1), m)*qp(b**(-x), m)*qp(al*al*b**(x+1), m)
                / (qp(al*b, m)*qp(al*al*b, m)*qp(al*b, m)*qp(b, m))*b**m for m in range(min(x, y)+1)), K.zero)
def numerator(n):
    E = [k for k in range(n+1) if k % 2 == 0]; O = [k for k in range(n+1) if k % 2]
    M = DomainMatrix([[R(n, j, i) for i in O] for j in E], (len(E), len(O)), K)
    G = M if n % 2 else M.transpose()*M
    num, _ = K.to_sympy(G.det()).as_numer_denom()
    return flint.fmpz_poly([int(c) for c in reversed(sp.Poly(num, q).all_coeffs())])
for n in map(int, sys.argv[1:]):
    t = time.time(); N = numerator(n)
    c, facs = N.factor()
    roots = []
    for f, e in facs:
        P = sp.Poly(list(reversed([int(x) for x in f.coeffs()])), q)
        for (lo, hi), _ in P.intervals(inf=1, eps=sp.Rational(1, 10**6)):
            if hi > 1 and not (lo == hi == 1):
                roots.append((sp.Rational(lo), sp.Rational(hi), f.degree(), e))
    roots.sort()
    print(f"n={n} deg={N.degree()} lead={N.coeffs()[-1]} trail={N.coeffs()[[i for i,x in enumerate(N.coeffs()) if x!=0][0]]} "
          f"roots>1 (interval, factor degree, mult): " +
          ", ".join(f"[{float(lo):.6f},{float(hi):.6f}] d{d} m{e}" for lo, hi, d, e in roots) + f"  ({time.time()-t:.0f}s)", flush=True)
