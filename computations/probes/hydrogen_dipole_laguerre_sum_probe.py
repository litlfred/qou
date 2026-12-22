"""General hydrogen radial dipole elements <n' l'|r|n l> as exact finite Gamma-moment sums (no integrator, no
closed-form transcription), compared with sympy's exact integral for every n,n' <= 5, l' = l +- 1.
Scope (a), bean qou-zf5a, follows the failed Gordon transcription recorded in PR 15815.
R_nl(r) = N_nl r^l e^{-r/n} sum_j c_j r^j, with the explicit generalized Laguerre coefficients; the matrix element
is the sum of products of coefficients times the moment int r^m e^{-a r} dr = m!/a^(m+1). Exact rationals and one
square root per element."""
import json, sys
import sympy as sp
from sympy import Rational as Q, factorial as f, binomial as C
from sympy.physics.hydrogen import R_nl

r = sp.symbols("r", positive=True)

def radial_poly(n, l):
    """(N^2 as rational, coefficient list c_j in r^(l+j)), R = sqrt(N2) e^{-r/n} sum c_j r^(l+j)."""
    k = n - l - 1
    # L^{2l+1}_k(x) = sum_j (-1)^j C(k+2l+1, k-j) x^j / j!, x = 2r/n
    c = [(-1) ** j * C(k + 2 * l + 1, k - j) * Q(2, n) ** j / f(j) for j in range(k + 1)]
    a = Q(2, n)
    norm = sum(x * y * f(2 * l + i + j + 2) / a ** (2 * l + i + j + 3) for i, x in enumerate(c) for j, y in enumerate(c))
    return 1 / norm, c           # N2 fixed by int R^2 r^2 dr = 1, same Gamma moments

def elem(n, l, n2, l2):
    N2a, ca = radial_poly(n, l)
    N2b, cb = radial_poly(n2, l2)
    a = Q(1, n) + Q(1, n2)
    tot = 0
    for i, x in enumerate(ca):
        for j, y in enumerate(cb):
            m = l + i + l2 + j + 3
            tot += x * y * f(m) / a ** (m + 1)
    return tot, N2a * N2b      # element = tot * sqrt(N2a*N2b)

res, bad = [], 0
for n in range(1, 6):
    for l in range(0, n):
        for n2 in range(1, 6):
            for l2 in (l - 1, l + 1):
                if l2 < 0 or l2 >= n2 or (n, l) > (n2, l2) and False: continue
                t, N2 = elem(n, l, n2, l2)
                ex = sp.integrate(r**3 * R_nl(n, l, r, 1) * R_nl(n2, l2, r, 1), (r, 0, sp.oo))
                d = sp.simplify(t * sp.sqrt(N2) - ex)
                ok = d == 0
                bad += (not ok)
                res.append({"n": n, "l": l, "n2": n2, "l2": l2, "value": str(sp.nsimplify(sp.simplify(t * sp.sqrt(N2)))), "match": bool(ok)})
print("elements", len(res), "mismatches", bad)
json.dump({"elements": res, "mismatches": bad}, open(sys.argv[1], "w"), indent=1)
