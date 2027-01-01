#!/usr/bin/env python3
"""Exact checks of the hand statements in docs/audits/2027-01-01-general-binding-cost.md (sympy; no float64).
Checks of identities, not readings: nothing is compared with a measured value."""
import sys
from itertools import product
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import strand_binding_cost_probe as P  # noqa: E402

q, qn = P.q, P.qn
zero = lambda e: sp.cancel(sp.together(e)) == 0
s = sp.symbols("s")
NMAX = 6


def shapes(n, rows):
    return [m for m in product(range(n, -1, -1), repeat=rows)
            if sum(m) == n and all(a >= b for a, b in zip(m, m[1:]))]


def coeffs(expr):
    """Coefficients of s^0..s^NMAX of a product of factors 1/(1 - a s^e), given as (a, e), or (1 - a s^e), (a, -e)."""
    c = [sp.Integer(1)] + [sp.Integer(0)] * NMAX
    for a, e in expr:
        if e > 0:
            for n in range(e, NMAX + 1):
                c[n] = sp.cancel(c[n] + a * c[n - e])
        else:
            for n in range(NMAX, -e - 1, -1):
                c[n] = sp.cancel(c[n] - a * c[n + e])
    return c


# 1. total weights, graded by the number of boxes: one row, and all shapes with at most k - 1 rows
for k in (2, 3):
    y = [q ** (k - 1 - 2 * i) for i in range(k)]
    one = coeffs([(a, 1) for a in y])
    allk = coeffs([(a, 1) for a in y] + [(y[i] * y[j], 2) for i in range(k) for j in range(i + 1, k)] + [(1, -k)])
    for n in range(NMAX + 1):
        assert zero(one[n] - P.qdim((n,) if n else (), k))
        tot = sum(P.qdim(tuple(r for r in m if r), k) for m in shapes(n, k - 1))
        assert zero(allk[n] - tot), (k, n)
print("1 generating functions of the two colour rules (k = 2, 3; up to %d boxes): pass" % NMAX)

# 2. the weight of the dual strand, read from Y and read from Y*: they agree only at [k] = 1 or k = 2
for k in (2, 3, 4):
    d = P.qdim((1,) * (k - 1), k)
    assert zero(d - qn(k))
    ratio = sp.cancel((d / qn(k) ** (k - 1)) / (d / qn(k)))
    assert zero(ratio - qn(k) ** (2 - k))
print("2 weight of the dual strand, [k]^(2-k) times its weight read from itself: pass")

# 3. first coefficient of the slot: 1 for the full slot, 1 - q^(-2k) for the slot cut after k levels
for k in (1, 2, 3, 4):
    assert zero((q - 1 / q) * sum(q ** -(2 * m + 1) for m in range(k)) - (1 - q ** (-2 * k)))
print("3 first slot coefficient of the cut slot, 1 - q^(-2k): pass")
