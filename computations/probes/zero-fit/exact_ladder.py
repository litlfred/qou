"""Exact nuclear ladder for the operator-balance probes R27 / R28 (bean qou-zf3c).

The potential curve is the exact rational polynomial interpolating rational node values; the
nuclear Schrodinger equation (J = 0, Dirichlet ends) is solved by Rayleigh-Ritz on the finite
basis (1 - t^2) t^n, n < NB, with t the affine coordinate of [a, b]. Every matrix entry is an exact
rational (moments of polynomials). The levels are the lowest roots of the exact characteristic
polynomial det(lambda S - H) (rational coefficients, python-flint), located by certified real-root
isolation: each level is an algebraic number, printed from its isolating interval.
"""
from __future__ import annotations

import flint
import sympy as sp
from sympy.polys.domains import QQ


def toS(x):
    return sp.Rational(int(x.numerator), int(x.denominator))


def toQ(r):
    r = sp.Rational(r)
    return QQ(int(r.p), int(r.q))


def chebyshev_nodes(n, digits=4):
    """Chebyshev points of [-1, 1], each rounded to a rational with denominator 10^digits."""
    out = []
    for k in range(n):
        x = sp.cos(sp.pi*(2*k + 1)/(2*n))
        out.append(toQ(sp.Rational(int(sp.floor(sp.N(x, 30)*10**digits + sp.Rational(1, 2))), 10**digits)))
    return out


def interp(xs, ys):
    """Monomial coefficients (exact) of the polynomial through (xs, ys)."""
    n = len(xs); d = list(ys)
    for k in range(1, n):
        for i in range(n - 1, k - 1, -1):
            d[i] = (d[i] - d[i - 1])/(xs[i] - xs[i - k])
    coef = [QQ(0)]*n
    for k in range(n - 1, -1, -1):          # Horner on the Newton form
        new = [QQ(0)]*n
        for i in range(n - 1):
            new[i + 1] += coef[i]
            new[i] -= coef[i]*xs[k]
        new[0] += d[k]
        coef = new
    return coef


def pval(cf, t):
    r = QQ(0)
    for x in reversed(cf):
        r = r*t + x
    return r


def pder(cf):
    return [i*cf[i] for i in range(1, len(cf))]


def _mom(k):
    return QQ(2, k + 1) if k % 2 == 0 else QQ(0)


def _dphi(n):   # d/dt (1 - t^2) t^n as {power: coefficient}
    out = {}
    if n:
        out[n - 1] = QQ(n)
    out[n + 1] = out.get(n + 1, QQ(0)) - (n + 2)
    return out


def ritz_matrices(u, h, NB):
    """(S, V, K1) on [a, b] = c + h[-1, 1]: overlap, potential (polynomial u in t), and the kinetic
    matrix for unit reduced mass (divide by mu)."""
    W = [sum(w*_mom(k + i) for i, w in enumerate((1, 0, -2, 0, 1))) for k in range(2*NB + len(u) + 2)]
    S = [[h*W[i + j] for j in range(NB)] for i in range(NB)]
    V = [[h*sum(u[m]*W[i + j + m] for m in range(len(u))) for j in range(NB)] for i in range(NB)]
    K1 = [[sum(ci*cj*_mom(pi + pj) for pi, ci in _dphi(i).items() for pj, cj in _dphi(j).items())/(2*h)
           for j in range(NB)] for i in range(NB)]
    return S, V, K1


def _arb_q(x):
    m, e = x.man_exp()
    return QQ(int(m))*QQ(2)**int(e) if int(e) >= 0 else QQ(int(m), 2**(-int(e)))


def levels(S, V, K1, mu, nlev, bits=50):
    """The nlev lowest eigenvalues of the pencil (K1/mu + V, S): roots of the exact characteristic
    polynomial P of S^-1 H (all real and simple for a symmetric-definite pencil). Certified root
    isolation (python-flint) separates them; each is then cut to width 2^-bits by the sign of the
    exact rational P. Returns the rational midpoints of the cuts."""
    n = len(S)
    H = flint.fmpq_mat(n, n, [K1[i][j]/mu + V[i][j] for i in range(n) for j in range(n)])
    Sm = flint.fmpq_mat(n, n, [S[i][j] for i in range(n) for j in range(n)])
    P = (Sm.inv()*H).charpoly()
    roots = sorted((r for r, mult in P.complex_roots()), key=lambda r: float(r.real.mid()))
    assert len(roots) == n
    out = []
    for r in roots[:nlev]:
        lo, hi = _arb_q(r.real.lower()), _arb_q(r.real.upper())
        lo, hi = lo - (hi - lo) - QQ(1, 2**bits), hi + (hi - lo) + QQ(1, 2**bits)
        slo = P(lo) < 0
        assert slo != (P(hi) < 0)          # a sign change brackets the (simple) root
        while hi - lo > QQ(1, 2**bits):
            mid = (lo + hi)/2
            if (P(mid) < 0) == slo:
                lo = mid
            else:
                hi = mid
        out.append((lo + hi)/2)
    return out
