#!/usr/bin/env python3
"""Exact certificate for the pseudostate energies of bethe_v2.py (PREREGISTRATION-v2.md (c)).

v1 (certify_pseudostates.py) counted the negative pivots of an exact LDL^T of H - E S, two
factorisations per energy; at the v2 sizes (n ~ 200) that is out of reach. v2 uses the same law
(Sylvester's law of inertia) through one exact congruence:

1. Round the proposed S-orthonormal generalised eigenvectors to an exact rational matrix X
   (column k = integers / 2^e_k, about XBITS bits per column).
2. Compute A = X^T H X and B = X^T S X exactly over Q.
3. B strictly diagonally dominant with positive diagonal => B positive definite => X
   nonsingular, so H - E S and A - E B have the same inertia for every rational E.
4. If A - E B is strictly diagonally dominant, its number of negative eigenvalues is the number
   of negative diagonal entries (Gershgorin discs, deformed continuously to the diagonal).
   With row sums RA_i = sum_{j != i} |A_ij|, RB_i likewise, dominance at E holds when
   |A_ii - E B_ii| > RA_i + |E| RB_i for every i.

The n-th energy (0-based, ascending) lies in [lo, hi] when count(lo) = n and count(hi) = n + 1.
Everything in steps 2-4 is exact integer / rational arithmetic.
"""
from fractions import Fraction

import mpmath as mp

try:
    from gmpy2 import mpq as Q, mpz as Zi
except ImportError:  # pragma: no cover
    Q, Zi = Fraction, int

REL_WIDTH = Fraction(1, 10 ** 20)
XBITS = 240          # each eigenvector column rounded to integers of about this size


def _common_denominator(M):
    from math import lcm
    d = 1
    for row in M:
        for x in row:
            d = lcm(d, int(Q(x).denominator))
    return d


def _int_matrix(M, d):
    return [[Zi(Q(x) * d) for x in row] for row in M]


def _round_columns(X):
    """X (list of rows, mpmath) -> integer columns Xi[k][i] and per-column scale 2^e."""
    n = len(X)
    cols, scales = [], []
    for k in range(n):
        col = [X[i][k] for i in range(n)]
        m = max(abs(v) for v in col)
        e = XBITS - int(mp.floor(mp.log(m, 2)))
        cols.append([Zi(int(mp.nint(v * mp.mpf(2) ** e))) for v in col])
        scales.append(e)
    return cols, scales


def _congruence(Mi, cols):
    """C[k][l] = cols_k^T Mi cols_l over the integers."""
    n = len(cols)
    MX = [[sum(a * b for a, b in zip(row, c)) for row in Mi] for c in cols]   # MX[l] = Mi col_l
    return [[sum(a * b for a, b in zip(cols[k], MX[l])) for l in range(n)] for k in range(n)]


def certify(S, H, energies, X):
    n = len(S)
    dS, dH = _common_denominator(S), _common_denominator(H)
    Si, Hi = _int_matrix(S, dS), _int_matrix(H, dH)
    with mp.workdps(max(mp.mp.dps, 2 * XBITS // 3 + 20)):
        cols, sc = _round_columns(X)
    Bi = _congruence(Si, cols)
    Ai = _congruence(Hi, cols)
    # X = cols_k / 2^sc_k exactly, so A = X^T H X = Ai / (dH 2^(sc_i + sc_j)), B likewise
    A = [[Q(Ai[i][j], dH * Zi(2) ** (sc[i] + sc[j])) for j in range(n)] for i in range(n)]
    B = [[Q(Bi[i][j], dS * Zi(2) ** (sc[i] + sc[j])) for j in range(n)] for i in range(n)]
    RA = [sum(abs(A[i][j]) for j in range(n) if j != i) for i in range(n)]
    RB = [sum(abs(B[i][j]) for j in range(n) if j != i) for i in range(n)]
    b_dominant = all(B[i][i] > RB[i] for i in range(n))

    def count(E):
        E = Q(E)
        neg = 0
        for i in range(n):
            dgn = A[i][i] - E * B[i][i]
            if abs(dgn) <= RA[i] + abs(E) * RB[i]:
                return None
            if dgn < 0:
                neg += 1
        return neg

    out = []
    for k, e in enumerate(energies):
        mid = Fraction(mp.nstr(e, 40))
        w = abs(mid) * REL_WIDTH
        lo, hi = mid - w, mid + w
        c_lo, c_hi = count(lo), count(hi)
        out.append({"n": k, "lo": str(lo), "hi": str(hi), "neg_below_lo": c_lo,
                    "neg_below_hi": c_hi,
                    "certified": b_dominant and c_lo == k and c_hi == k + 1})
    return {"method": "Sylvester inertia of H - E S via exact rational congruence X^T (H - E S) X "
                      "and strict diagonal dominance (certify_v2.py)",
            "relative_width": str(REL_WIDTH), "B_diagonally_dominant": b_dominant,
            "all_certified": all(x["certified"] for x in out), "intervals": out}
