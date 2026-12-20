"""Certified upper bound on the H2+ 1s sigma_g clamped-nuclei energy, in exact rational arithmetic.

Basis (James-Coolidge type, prolate spheroidal): phi_ij = e^{-a xi} xi^i eta^{2j}, a and R rational.
Every matrix element is pi e^{-2a} times a rational number, so the common factor drops out of the
generalized eigenproblem H c = E S c and H, S are exact rational matrices:
  T = (R/2)  int int [(xi^2-1) d_xi phi_k d_xi phi_l + (1-eta^2) d_eta phi_k d_eta phi_l]
  V = -R^2   int int xi phi_k phi_l
  S = (R^3/4) int int (xi^2-eta^2) phi_k phi_l
with int_1^inf xi^m e^{-2 a xi} d xi = e^{-2a} m! sum_{k<=m} 1/(k! (2a)^{m-k+1}) and
int_{-1}^{1} eta^n d eta = 2/(n+1) (n even).

Certificate: by Sylvester's law of inertia, the number of negative pivots of an exact LDL^T of
H - lam S equals the number of Ritz values below lam (S is positive definite). If it is >= 1, the
lowest Ritz value is < lam, and by the Rayleigh-Ritz (min-max) principle the true ground energy is
below it. So "neg(H - lam S) >= 1" is a proof of E_el(R) < lam. No floating point, no iteration
whose output is not itself a proved inequality.
"""
from __future__ import annotations

from fractions import Fraction as F


def factorial(n):
    """Integer factorial (exact; avoids the float64 math module)."""
    out = 1
    for k in range(2, n + 1):
        out *= k
    return out


def xi_moment(m, a):
    """int_1^inf xi^m e^{-2a xi} d xi divided by e^{-2a}: exact rational."""
    two_a = 2 * a
    return factorial(m) * sum(F(1, factorial(k)) / two_a ** (m - k + 1) for k in range(m + 1))


def eta_moment(n):
    return F(0) if n % 2 else F(2, n + 1)


def matrices(R, a, I, J):
    R, a = F(R), F(a)
    idx = [(i, j) for i in range(I + 1) for j in range(J + 1)]
    X = {}
    Y = {}

    def xm(m):
        if m not in X:
            X[m] = xi_moment(m, a)
        return X[m]

    def ym(n):
        if n not in Y:
            Y[n] = eta_moment(n)
        return Y[n]

    n = len(idx)
    H = [[F(0)] * n for _ in range(n)]
    S = [[F(0)] * n for _ in range(n)]
    for p, (i, j) in enumerate(idx):
        for q, (k, l) in enumerate(idx):
            if q < p:
                continue
            e = 2 * (j + l)
            # S: (xi^2 - eta^2) xi^{i+k} eta^{e}
            s = xm(i + k + 2) * ym(e) - xm(i + k) * ym(e + 2)
            # V: -R^2 xi^{i+k+1} eta^e
            v = xm(i + k + 1) * ym(e)
            # d_xi phi_ij = (i xi^{i-1} - a xi^i) eta^{2j} e^{-a xi}; product times (xi^2 - 1)
            dx = {}
            for (c1, p1) in ((i, i - 1), (-a, i)):
                for (c2, p2) in ((k, k - 1), (-a, k)):
                    if (c1 == 0) or (c2 == 0):
                        continue
                    dx[p1 + p2] = dx.get(p1 + p2, 0) + c1 * c2
            tx = sum(c * (xm(m + 2) - xm(m)) for m, c in dx.items()) * ym(e)
            # d_eta part: (1 - eta^2) (2j)(2l) eta^{2j+2l-2} xi^{i+k}
            ty = F(0)
            if j > 0 and l > 0:
                ty = 4 * j * l * xm(i + k) * (ym(e - 2) - ym(e))
            h = R / 2 * (tx + ty) - R * R * v
            sv = R ** 3 / 4 * s
            H[p][q] = H[q][p] = h
            S[p][q] = S[q][p] = sv
    return H, S


def negative_count(H, S, lam):
    """Exact count of negative eigenvalues of H - lam S by symmetric Gaussian elimination.

    Returns None if a zero pivot occurs (then lam is a Ritz value; the caller moves lam)."""
    n = len(H)
    M = [[H[r][c] - lam * S[r][c] for c in range(n)] for r in range(n)]
    neg = 0
    for k in range(n):
        piv = M[k][k]
        if piv == 0:
            return None
        if piv < 0:
            neg += 1
        inv = 1 / piv
        rowk = M[k]
        for r in range(k + 1, n):
            f = M[r][k] * inv
            if f == 0:
                continue
            rr = M[r]
            for c in range(k + 1, n):
                rr[c] -= f * rowk[c]
    return neg


def ritz_upper_bracket(H, S, lo, hi, steps):
    """Shrink [lo, hi] with neg(lo) = 0 and neg(hi) >= 1 by exact halving, `steps` times.

    Returns (lo, hi): proved lo <= lowest Ritz value < hi, hence true E_el < hi."""
    assert negative_count(H, S, lo) == 0 and negative_count(H, S, hi) >= 1
    for _ in range(steps):
        mid = (lo + hi) / 2
        c = negative_count(H, S, mid)
        if c is None:
            mid = mid + (hi - mid) / 1000
            c = negative_count(H, S, mid)
        if c >= 1:
            hi = mid
        else:
            lo = mid
    return lo, hi
