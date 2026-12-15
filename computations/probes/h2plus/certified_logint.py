#!/usr/bin/env python3
"""Rational enclosure of  I(A, b) = int_1^inf e^{-b(x-1)} A(x) L(x)/x dx,  L(x) = ln((x+1)/(x-1)),
for a polynomial A with rational coefficients and rational b > 0 (issue 14736, step C5.1).

This is the one non-polynomial integral in the residual of a prolate-spheroidal Ritz state of H2+
(the eta-integral of 1/(xi^2 - eta^2) is done in closed form and leaves L(xi)/xi). Method, all in
exact rational interval arithmetic (no floating point, no quadrature rule):
  u = x - 1, f(u) = g(u) [ln(2+u) - ln u],  g(u) = e^{-bu} A(1+u)/(1+u).
  [0, d]      Taylor model of g at 0 (radius 1/2); the ln u part integrated exactly
              (int_0^d u^m ln u du = d^{m+1}(ln d/(m+1) - 1/(m+1)^2), d = 2^-3, ln 2 enclosed).
  [d, U]      cells [x, 3x/2] up to u = 1, then cells of width 1/8; Taylor model of f at the centre c,
              order K, with the Cauchy remainder M (h/r)^(K+1)/(1 - h/r) on the circle |z - c| = r = 4h.
  [U, inf)    |f| <= e^{-bu} |A|(1+u) * 2/u, integrated in closed form.
Transcendental constants are enclosed by series with explicit remainders: e^y (Taylor),
ln y (atanh series). Interval endpoints are rounded outward to a 2^-400 grid.
"""
from __future__ import annotations

from fractions import Fraction as F

G = 2 ** 400
K = 48
HU = F(1, 16)                                  # cell half-width beyond u = 1


def dn(x):
    return F((x.numerator * G) // x.denominator, G)


def up(x):
    return F(-((-x.numerator * G) // x.denominator), G)


class I:
    """Closed rational interval."""
    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = F(lo if hi is None else hi)

    def __add__(s, o):
        o = o if isinstance(o, I) else I(o)
        return I(dn(s.lo + o.lo), up(s.hi + o.hi))
    __radd__ = __add__

    def __neg__(s):
        return I(-s.hi, -s.lo)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, I) else I(o)))

    def __mul__(s, o):
        o = o if isinstance(o, I) else I(o)
        p = [s.lo * o.lo, s.lo * o.hi, s.hi * o.lo, s.hi * o.hi]
        return I(dn(min(p)), up(max(p)))
    __rmul__ = __mul__

    def widen(s, e):
        return I(dn(s.lo - e), up(s.hi + e))

    def __repr__(s):
        return f"I({float(s.lo):.3e}, {float(s.hi):.3e})"  # float64-ok: repr for debugging only


def fact(n):
    out = 1
    for k in range(2, n + 1):
        out *= k
    return out


def exp_I(y):
    """e^y for rational y."""
    y = F(y)
    if y < 0:
        e = exp_I(-y)
        return I(dn(1 / e.hi), up(1 / e.lo))
    n = y.numerator // y.denominator
    f = y - n
    s, t = F(0), F(1)
    for k in range(40):
        s += t
        t = t * f / (k + 1)
    ef = I(s, s + 3 * t)                      # e^f <= S + f^40 e^f/40!, f < 1
    e1s, e1t = F(0), F(1)
    for k in range(40):
        e1s += e1t
        e1t = e1t / (k + 1)
    e = I(e1s, e1s + 3 * e1t)
    out = ef
    for _ in range(n):
        out = out * e
    return out


def ln_I(y):
    """ln y for rational y > 0: 2 atanh(z), z = (y-1)/(y+1), remainder 2 z^(2N+3)/((2N+3)(1-z^2))."""
    y = F(y)
    if y < 1:
        return -ln_I(1 / y)
    k = 0
    while y > 2:                               # ln y = k ln 2 + ln(y / 2^k)
        y /= 2
        k += 1
    z = (y - 1) / (y + 1)
    s, p, n = F(0), z, 0
    while True:
        s += 2 * p / (2 * n + 1)
        p *= z * z
        n += 1
        rem = 2 * p / ((2 * n + 1) * (1 - z * z))
        if rem < F(1, 2 ** 420):
            break
    v = I(dn(s), up(s + rem))
    return v + (LN2 * k if k else 0)


LN2 = None


def _ln2():
    z = F(1, 3)
    s, p, n = F(0), z, 0
    while True:
        s += 2 * p / (2 * n + 1)
        p *= z * z
        n += 1
        rem = 2 * p / ((2 * n + 1) * (1 - z * z))
        if rem < F(1, 2 ** 420):
            return I(dn(s), up(s + rem))


LN2 = _ln2()


# ---------- truncated power series with interval coefficients -------------------------------------
def smul(a, b):
    out = [I(0)] * (K + 1)
    for i, x in enumerate(a):
        if i > K:
            break
        for j, y in enumerate(b):
            if i + j > K:
                break
            out[i + j] = out[i + j] + x * y
    return out


def poly_shift(A, c):
    """Coefficients of A(c + t) in t (exact)."""
    n = len(A)
    out = [F(0)] * n
    for k, a in enumerate(A):                  # a (c+t)^k
        binom = 1
        for j in range(k + 1):
            out[j] += a * binom * c ** (k - j)
            binom = binom * (k - j) // (j + 1)
    return out


def g_series(A, b, c):
    """Series in t of e^{-b(c+t)} A(1+c+t)/(1+c+t)."""
    e = exp_I(-b * c)
    ex = []
    t = F(1)
    for k in range(K + 1):
        ex.append(e * t)
        t = t * (-b) / (k + 1)
    pa = [I(x) for x in poly_shift(A, 1 + c)]
    inv = [I(F((-1) ** k) / (1 + c) ** (k + 1)) for k in range(K + 1)]
    return smul(smul(ex, pa), inv)


def g_bound(A, b, c, r):
    """sup |e^{-bz} A(1+z)/(1+z)| on |z - c| = r (r < 1 + c)."""
    e = exp_I(-b * (c - r)).hi
    pa = sum(abs(x) * r ** k for k, x in enumerate(poly_shift(A, 1 + c)))
    return e * pa / (1 + c - r)


def log_ratio_bound(c, r):
    """sup |ln(2+z) - ln z| on |z - c| = r, 0 < r < c."""
    big = (2 + c + r) / (c - r)
    small = (2 + c - r) / (c + r)
    m = max(big - 1, (1 / small - 1) if small < 1 else small - 1)
    return m + F(22, 7)                         # |ln w| <= |ln|w|| + pi, pi < 22/7


def integrate_series(S, lo, hi):
    """int_lo^hi sum S_k t^k dt for t in [lo, hi] (exact)."""
    out = I(0)
    for k, s in enumerate(S):
        out = out + s * ((hi ** (k + 1) - lo ** (k + 1)) / (k + 1))
    return out


def cell(A, b, c, h):
    """int_{c-h}^{c+h} f(u) du, centre c > 0."""
    r = 4 * h
    gs = g_series(A, b, c)
    lr = ln_I((2 + c) / c)
    ls = [lr]
    for k in range(1, K + 1):
        ls.append(I(F((-1) ** (k + 1), k) * (1 / (2 + c) ** k - 1 / c ** k)))
    fs = smul(gs, ls)
    val = integrate_series(fs, -h, h)
    M = g_bound(A, b, c, r) * log_ratio_bound(c, r)
    q = h / r
    rem = 2 * h * M * q ** (K + 1) / (1 - q)
    return val.widen(rem)


def near_zero(A, b, d):
    """int_0^d g(u)[ln(2+u) - ln u] du with the ln u part exact."""
    r = F(1, 2)
    gs = g_series(A, b, F(0))
    l2 = [LN2] + [I(F((-1) ** (k + 1), k) / 2 ** k) for k in range(1, K + 1)]
    part1 = integrate_series(smul(gs, l2), F(0), d)
    lnd = LN2 * (-3)                             # d = 1/8
    part2 = I(0)
    for m, gm in enumerate(gs):                  # - int_0^d u^m ln u du
        part2 = part2 + gm * (lnd * (-d ** (m + 1) / (m + 1)) + d ** (m + 1) / (m + 1) ** 2)
    M = g_bound(A, b, F(0), r)
    q = d / r
    remg = M * q ** (K + 1) / (1 - q)
    rem = remg * d * (F(3) / 2 + 4)               # |ln(2+u)| <= 3/2 and int_0^d |ln u| <= 4 d
    return (part1 + part2).widen(rem)


def tail(A, b, U):
    """Upper bound of int_U^inf |f|: |f| <= e^{-bu} sum |a_k| (1+u)^k * 2/U."""
    # int_U^inf e^{-bu} (1+u)^k du = e^{-bU} sum_j k!/(k-j)! (1+U)^(k-j) / b^(j+1)
    e = exp_I(-b * U).hi
    tot = F(0)
    for k, a in enumerate(A):
        if a:
            s = sum(F(fact(k), fact(k - j)) * (1 + U) ** (k - j) / b ** (j + 1) for j in range(k + 1))
            tot += abs(a) * s
    return e * tot * 2 / U


def logint(A, b, tol=F(1, 10 ** 30)):
    """Interval for int_1^inf e^{-b(x-1)} A(x) ln((x+1)/(x-1))/x dx, A in powers of x."""
    b = F(b)
    A = [F(x) for x in A]
    d = F(1, 8)
    total = near_zero(A, b, d)
    x = d
    while True:
        h = x / 4 if x < 1 else HU             # geometric up to u = 1, then uniform
        c = x + h
        total = total + cell(A, b, c, h)
        x = x + 2 * h
        tb = tail(A, b, x)
        if tb < tol:
            return total.widen(tb)


if __name__ == "__main__":
    import mpmath as mp
    for A, b in (([1], 3), ([0, 0, 1], F(5, 2)), ([1, -2, 3], 4)):
        v = logint(A, b)
        f = lambda x: mp.exp(-b * (x - 1)) * sum(a * x ** k for k, a in enumerate(A)) * mp.log((x + 1) / (x - 1)) / x
        ref = mp.quad(f, [1, 1.001, 1.1, 2, 10, mp.inf])
        print(A, b, mp.nstr(mp.mpf(v.lo.numerator) / v.lo.denominator, 30), mp.nstr(ref, 30),
              mp.nstr(mp.mpf((v.hi - v.lo).numerator) / (v.hi - v.lo).denominator, 3))
