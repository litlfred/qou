#!/usr/bin/env python3
"""Validated Sturm-Liouville shooting for the H2+ radial equation (issue 16411, small R).

Rigorous interval arithmetic on rationals (outward-rounded to a dyadic grid). The radial operator
    M X = ((xi^2 - 1) X')' + (2R xi - p^2 xi^2) X,   xi in [1, inf),
is bounded above, with eigenvalues mu_0 > mu_1 > ... . For mu not an eigenvalue, the number of
eigenvalues above mu equals the number of zeros in (1, inf) of the solution of M X = mu X that is
regular at xi = 1 (oscillation theorem for a Sturm-Liouville problem with a regular-singular left end
and a limit-point, non-oscillatory right end; e.g. Weidmann, Spectral Theory of Ordinary Differential
Operators, LNM 1258, Thm 14.10). This module counts those zeros rigorously:

1. Frobenius start at xi = 1 (s = xi - 1, regular solution a_0 = 1):
       a_{k+1} = -[(k(k+1) + q0) a_k + q1 a_{k-1} + q2 a_{k-2}] / (2 (k+1)^2),
   q0 = 2R - p^2 - mu, q1 = 2R - 2p^2, q2 = -p^2 (radius of convergence 2).
2. Taylor steps at regular points xi0 > 1 (u = xi - xi0, c0 = xi0^2 - 1, c1 = 2 xi0):
       x_{k+2} = -[(c1 k(k+1) + 2 xi0 (k+1)) x_{k+1} + (k(k+1) + Q0) x_k + Q1 x_{k-1} + Q2 x_{k-2}]
                 / (c0 (k+1)(k+2)),
   with Q(xi) = 2R xi - p^2 xi^2 - mu = Q0 + Q1 u + Q2 u^2 (radius xi0 - 1).
   Tails: with b_k = |x_k| r^k (r below the radius), b_{k+1} <= sigma_k max(b_k, b_{k-1}, b_{k-2}) and
   sigma_k < 1 from some K on, so every b_k (k > K) is <= B = max of the last three, and the tail of
   sum x_k h^k is <= B (h/r)^(K+1) / (1 - h/r); likewise for the derivative.
3. Zeros on a step: the series also encloses X and X' over the whole step. If the X-range excludes 0
   there is no zero; if the X'-range excludes 0 there is at most one, seen as a sign change; otherwise
   the step is halved.
4. End: past xi_end > R/p^2 with Q(xi_end) < 0, Q < 0 for all larger xi (Q concave, past its vertex).
   If X X' > 0 at xi_end, then ((xi^2-1) X')' = -Q X has the sign of X, so (xi^2-1) X' and X keep
   their sign: no further zero.
"""
from __future__ import annotations

from fractions import Fraction as F

PREC = 2 ** 160


def _dn(x):
    return F((x.numerator * PREC) // x.denominator, PREC)


def _up(x):
    return F(-((-x.numerator * PREC) // x.denominator), PREC)


class I:
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        lo = F(lo)
        hi = lo if hi is None else F(hi)
        assert lo <= hi
        self.lo, self.hi = _dn(lo), _up(hi)

    def __add__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(s.lo + o.lo, s.hi + o.hi)

    __radd__ = __add__

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, I) else I(o)))

    def __mul__(s, o):
        o = o if isinstance(o, I) else I(o)
        c = (s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi)
        return I(min(c), max(c))

    __rmul__ = __mul__

    def div_pos(s, d):
        """Divide by a positive rational d."""
        d = F(d)
        assert d > 0
        return I(s.lo / d, s.hi / d)

    def mag(s):
        return max(abs(s.lo), abs(s.hi))

    def widen(s, e):
        return I(s.lo - e, s.hi + e)

    def sign(s):
        return 1 if s.lo > 0 else (-1 if s.hi < 0 else 0)


def _tail(coef_mag, sigma_of_k, K, r, h, w=3):
    """Bound on sum_{k>K} |c_k| h^k and on sum_{k>K} k |c_k| h^(k-1), given b_k = |c_k| r^k and
    b_{k+1} <= sigma_k max(b_k, ..., b_{k-w+1}) with sigma_k < 1 (non-increasing in k) from k = K on."""
    B = max(coef_mag[K - j] * r ** (K - j) for j in range(w))
    assert sigma_of_k(K) < 1, "series tail not yet contracting"   # sigma_of_k(K) bounds every k >= K
    x = h / r
    assert x < 1
    t0 = B * x ** (K + 1) / (1 - x)
    # sum_{k>K} k x^k = x^(K+1) ((K+1) - K x) / (1-x)^2
    t1 = B * x ** (K + 1) * ((K + 1) - K * x) / ((1 - x) ** 2) / h
    return t0, t1


def frobenius(R, p, mu, h, K=60):
    """Enclosure of (X, X') at xi = 1 + h and of X, X' over [1, 1 + h], regular solution, a_0 = 1."""
    R, p, mu, h = F(R), F(p), F(mu), F(h)
    q0, q1, q2 = 2 * R - p * p - mu, 2 * R - 2 * p * p, -p * p
    a = [F(1)]
    for k in range(K):
        nxt = -((k * (k + 1) + q0) * a[k] + q1 * (a[k - 1] if k >= 1 else 0) + q2 * (a[k - 2] if k >= 2 else 0))
        a.append(nxt / (2 * (k + 1) ** 2))
    r = F(3, 2)
    # sup over k >= K of r (k(k+1) + |q0| + |q1| r + |q2| r^2) / (2 (k+1)^2), using k(k+1) <= (k+1)^2
    sig = lambda K_: r / 2 + r * (abs(q0) + abs(q1) * r + abs(q2) * r * r) / (2 * (K_ + 1) ** 2)  # noqa: E731
    t0, t1 = _tail([abs(c) for c in a], sig, K, r, h)
    X = sum(c * h ** k for k, c in enumerate(a))
    dX = sum(k * c * h ** (k - 1) for k, c in enumerate(a) if k)
    rngX = sum(abs(c) * h ** k for k, c in enumerate(a) if k) + t0
    rngD = sum(k * abs(c) * h ** (k - 1) for k, c in enumerate(a) if k >= 2) + t1
    return (I(X).widen(t0), I(dX).widen(t1), I(F(1)).widen(rngX), I(a[1]).widen(rngD))


def step(R, p, mu, xi0, X0, D0, h, K=40):
    """Taylor step from xi0 (> 1) with interval data X0, D0. Returns X, X' at xi0 + h and ranges."""
    R, p, mu, xi0, h = F(R), F(p), F(mu), F(xi0), F(h)
    c0, c1 = xi0 * xi0 - 1, 2 * xi0
    Q0 = 2 * R * xi0 - p * p * xi0 * xi0 - mu
    Q1 = 2 * R - 2 * p * p * xi0
    Q2 = -p * p
    # coefficients are linear in (X0, D0): x_k = X0 * e_k + D0 * f_k with exact rationals e_k, f_k
    out = []
    for init in ((F(1), F(0)), (F(0), F(1))):
        x = [init[0], init[1]]
        for k in range(K - 1):
            t = (c1 * k * (k + 1) + c1 * (k + 1)) * x[k + 1] + (k * (k + 1) + Q0) * x[k]
            if k >= 1:
                t += Q1 * x[k - 1]
            if k >= 2:
                t += Q2 * x[k - 2]
            x.append(-t / (c0 * (k + 1) * (k + 2)))
        out.append(x)
    e, f = out
    r = step_radius(xi0)
    assert h <= r / 2

    def sig(k):
        """sup over j >= k of the factor in b_{j+2} <= sig max(b_{j+1}, ..., b_{j-2}):
        (k+1)^2 and k(k+1) are <= (k+1)(k+2), so the sup is the k -> inf part plus the rest at k."""
        return ((c1 * r + r * r) / c0
                + (abs(Q0) * r * r + abs(Q1) * r ** 3 + abs(Q2) * r ** 4) / (c0 * (k + 1) * (k + 2)))
    mX, mD = X0.mag(), D0.mag()
    mags = [mX * abs(ek) + mD * abs(fk) for ek, fk in zip(e, f)]
    Kc = len(mags) - 1
    t0, t1 = _tail(mags, lambda k: sig(k - 1), Kc, r, h, w=4)
    Xh = X0 * sum(ek * h ** k for k, ek in enumerate(e)) + D0 * sum(fk * h ** k for k, fk in enumerate(f))
    Dh = X0 * sum(k * ek * h ** (k - 1) for k, ek in enumerate(e) if k) + D0 * sum(k * fk * h ** (k - 1) for k, fk in enumerate(f) if k)
    rngX = sum(m * h ** k for k, m in enumerate(mags) if k) + t0
    rngD = sum(k * m * h ** (k - 1) for k, m in enumerate(mags) if k >= 2) + t1
    return Xh.widen(t0), Dh.widen(t1), X0.widen(rngX), D0.widen(rngD)


def step_radius(xi0):
    """3/4 of the majorant radius (xi0^2 - 1)/(2 xi0), rounded down to a dyadic."""
    xi0 = F(xi0)
    return _dyadic_down(F(3, 4) * (xi0 * xi0 - 1) / (2 * xi0))


def _dyadic_down(x):
    k = 0
    while F(1, 2 ** k) > x:
        k += 1
    if k == 0:
        while F(2 ** (-k + 1)) <= x and k > -6:
            k -= 1
    return F(1, 2 ** k) if k >= 0 else F(2 ** (-k))


def count_above(R, p, mu, h0=F(1, 4), max_steps=4000):
    """Number of radial eigenvalues above mu (proved), or None if undecided."""
    R, p, mu = F(R), F(p), F(mu)
    X, D, rX, rD = frobenius(R, p, mu, h0)
    zeros = 0
    if rX.sign() == 0:
        if rD.sign() == 0:
            return None
        if X.sign() == 0:
            return None
        zeros += 1 if X.sign() != 1 else 0          # X(1) = 1 > 0
    xi = 1 + F(h0)
    xi_star = R / (p * p)
    steps = 0
    while True:
        Qx = 2 * R * xi - p * p * xi * xi - mu
        if xi > xi_star and Qx < 0 and X.sign() != 0 and D.sign() != 0 and X.sign() == D.sign():
            return zeros
        h = min(step_radius(xi) / 2, F(1, 2))
        while True:
            Xn, Dn, rX, rD = step(R, p, mu, xi, X, D, h)
            if rX.sign() != 0:
                break
            if rD.sign() != 0 and Xn.sign() != 0 and X.sign() != 0:
                if Xn.sign() != X.sign():
                    zeros += 1
                break
            h /= 2
            if h < F(1, 2 ** 20):
                return None
        X, D, xi = Xn, Dn, xi + h
        steps += 1
        if steps > max_steps:
            return None


if __name__ == "__main__":
    # exact test: R = 2p, p = 2/3 has eigenfunctions (xi + a) e^{-p xi} with mu = 20/9 (no node)
    # and mu = -10/9 (one node); R = p has e^{-p xi} with mu = -p^2.
    tests = [(F(4, 3), F(2, 3), F(21, 9), 0), (F(4, 3), F(2, 3), F(2), 1), (F(4, 3), F(2, 3), F(-1), 1),
             (F(4, 3), F(2, 3), F(-11, 9), 2), (F(1, 2), F(1, 2), F(-1, 5), 0), (F(1, 2), F(1, 2), F(-3, 10), 1)]
    for R, p, mu, want in tests:
        got = count_above(R, p, mu)
        print(f"R={R} p={p} mu={mu}: count={got} expected={want} {'OK' if got == want else 'FAIL'}")
