"""Exact check for docs/audits/2027-01-02-k-from-matter.md (sympy Rationals).

Lambda(W + V), d letters of charge 1/d (V) and e letters of charge -1/e (W). For each state S: Q_S = sum of
its letter charges, grading (-1)^|S|. Plain and graded sums of Q^2, Q^4, and the first non-vanishing graded
moment, compared with (-1)^N N! prod(c).
"""
import itertools
from math import factorial
import sympy as sp

for d, e in [(1, 1), (1, 2), (2, 2), (2, 3), (3, 3), (2, 5), (3, 4)]:
    c = [sp.Rational(1, d)] * d + [sp.Rational(-1, e)] * e
    N = d + e
    plain = {k: 0 for k in (2, 4)}
    graded = {k: 0 for k in range(0, max(N, 4) + 2)}
    for r in range(N + 1):
        for S in itertools.combinations(range(N), r):
            Q = sum(c[i] for i in S)
            for k in plain:
                plain[k] += Q ** k
            for k in graded:
                graded[k] += (-1) ** r * Q ** k
    first = next(k for k in sorted(graded) if graded[k] != 0)
    pred = (-1) ** N * factorial(N) * sp.prod(c)
    print(f"(d,e)=({d},{e}) N={N}: plain Q^2={plain[2]}, plain Q^4={plain[4]}; graded Q^2={graded[2]}, "
          f"graded Q^4={graded[4]}; first nonzero graded moment k={first}: {graded[first]} "
          f"(prediction (-1)^N N! prod c = {pred}, equal: {graded[first] == pred and first == N})")
