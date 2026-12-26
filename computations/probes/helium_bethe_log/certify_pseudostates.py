#!/usr/bin/env python3
"""Exact certificate for the pseudostate energies of bethe.py.

As in ../helium_hylleraas/certify.py: Sylvester's law of inertia applied to H - E S by an
exact LDL^T over the rationals. The number of negative pivots equals the number of generalised
eigenvalues below E. The n-th energy (0-based, ascending) lies in [lo, hi] when
count(lo) = n and count(hi) = n + 1. The mpmath eigenvalue only proposes the interval.
"""
from fractions import Fraction

import mpmath as mp

try:
    from gmpy2 import mpq as Q
except ImportError:  # pragma: no cover
    Q = Fraction

REL_WIDTH = Fraction(1, 10 ** 20)


def negcount(S, H, E):
    n = len(S)
    E = Q(E)
    A = [[H[i][j] - E * S[i][j] for j in range(n)] for i in range(n)]
    neg = 0
    for k in range(n):
        p = A[k][k]
        if p == 0:
            raise ValueError("zero pivot; move E")
        if p < 0:
            neg += 1
        rowk = A[k]
        for i in range(k + 1, n):
            f = A[i][k] / p
            if f:
                Ai = A[i]
                for j in range(k + 1, n):
                    Ai[j] -= f * rowk[j]
    return neg


def certify(S, H, energies):
    """energies: ascending mpmath proposals. Returns list of interval records."""
    out = []
    for n, e in enumerate(energies):
        mid = Fraction(mp.nstr(e, 40))
        w = abs(mid) * REL_WIDTH
        lo, hi = mid - w, mid + w
        c_lo, c_hi = negcount(S, H, lo), negcount(S, H, hi)
        out.append({"n": n, "lo": str(lo), "hi": str(hi), "neg_below_lo": c_lo,
                    "neg_below_hi": c_hi, "certified": c_lo == n and c_hi == n + 1})
    return out
