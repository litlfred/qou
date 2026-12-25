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

import math
from fractions import Fraction as F
from functools import lru_cache

_SHIFT = 400
G = 1 << _SHIFT
K = 48
HU = F(1, 16)                                  # cell half-width beyond u = 1


def dn(x):
    return F((x.numerator << _SHIFT) // x.denominator, G)


def up(x):
    return F(-(((-x.numerator) << _SHIFT) // x.denominator), G)


def _dn_i(x):
    return (x.numerator << _SHIFT) // x.denominator


def _up_i(x):
    return -(((-x.numerator) << _SHIFT) // x.denominator)


def _f_ii(x):
    lo = (x.numerator << _SHIFT) // x.denominator
    hi = lo if (x.numerator << _SHIFT) % x.denominator == 0 else lo + 1
    return (lo, hi)


def _I_ii(iv):
    return (_dn_i(iv.lo), _up_i(iv.hi))


def _ii_I(t):
    return I(F(t[0], G), F(t[1], G))


def _ii_mul(a, b):
    a0, a1 = a
    b0, b1 = b
    p0 = a0 * b0
    p1 = a0 * b1
    p2 = a1 * b0
    p3 = a1 * b1
    lo = p0 if p0 < p1 else p1
    if p2 < lo:
        lo = p2
    if p3 < lo:
        lo = p3
    hi = p0 if p0 > p1 else p1
    if p2 > hi:
        hi = p2
    if p3 > hi:
        hi = p3
    return (lo >> _SHIFT, -((-hi) >> _SHIFT))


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
    return math.factorial(n)


def _make_e1():
    e1s, e1t = F(0), F(1)
    for k in range(40):
        e1s += e1t
        e1t = e1t / (k + 1)
    return _I_ii(I(e1s, e1s + 3 * e1t))


_E1_II = _make_e1()


@lru_cache(maxsize=4096)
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
    out = _I_ii(I(s, s + 3 * t))              # e^f <= S + f^40 e^f/40!, f < 1
    for _ in range(n):
        out = _ii_mul(out, _E1_II)
    return _ii_I(out)


@lru_cache(maxsize=4096)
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
_LN2_II = _I_ii(LN2)


# ---------- truncated power series with interval coefficients -------------------------------------
def _smul_ii(a, b):
    na = min(len(a), K + 1)
    nb = min(len(b), K + 1)
    out_lo = [0] * (K + 1)
    out_hi = [0] * (K + 1)
    for i in range(na):
        a0, a1 = a[i]
        if a0 == 0 and a1 == 0:
            continue
        lim = min(nb, K + 1 - i)
        for j in range(lim):
            b0, b1 = b[j]
            if b0 == 0 and b1 == 0:
                continue
            p0 = a0 * b0
            p1 = a0 * b1
            p2 = a1 * b0
            p3 = a1 * b1
            lo = p0 if p0 < p1 else p1
            if p2 < lo:
                lo = p2
            if p3 < lo:
                lo = p3
            hi = p0 if p0 > p1 else p1
            if p2 > hi:
                hi = p2
            if p3 > hi:
                hi = p3
            idx = i + j
            out_lo[idx] += lo >> _SHIFT
            out_hi[idx] += -((-hi) >> _SHIFT)
    return list(zip(out_lo, out_hi))


def smul(a, b):
    return [_ii_I(t) for t in _smul_ii([_I_ii(x) for x in a], [_I_ii(x) for x in b])]


def _poly_shift_ints(A_ints, dA, c):
    """Exact coefficients of A(c + t) in t given A[k] = A_ints[k] / dA."""
    n = len(A_ints)
    if n == 0:
        return []
    cp, cq = c.numerator, c.denominator
    # Shift polynomial P(x) = sum A_ints[k] x^k to Q(t) = P(cp/cq + t) via scaled synthetic division
    # cq^(n-1) * Q(t) = sum_j q_j t^j with integer q_j; instead use direct integer binomial with powers of cp, cq
    p_pow = [1] * n
    q_pow = [1] * n
    for k in range(1, n):
        p_pow[k] = p_pow[k - 1] * cp
        q_pow[k] = q_pow[k - 1] * cq
    q_max = q_pow[n - 1]
    out_num = [0] * n
    for k, a in enumerate(A_ints):
        if not a:
            continue
        # a * (cp/cq + t)^k = (a * cq^(n-1-k)) * sum_j C(k,j) cp^(k-j) cq^j t^j / cq^(n-1)
        scale = a * q_pow[n - 1 - k]
        binom = 1
        for j in range(k + 1):
            out_num[j] += scale * binom * p_pow[k - j] * q_pow[j]
            binom = binom * (k - j) // (j + 1)
    den = dA * q_max
    return [F(v, den) for v in out_num]


def poly_shift(A, c):
    """Coefficients of A(c + t) in t (exact)."""
    c = F(c)
    if not A:
        return []
    dA = math.lcm(*(x.denominator for x in A if x)) if any(A) else 1
    A_ints = [x.numerator * (dA // x.denominator) for x in A]
    return _poly_shift_ints(A_ints, dA, c)


def _g_series_ii(pa_f, b, c):
    """Scaled-integer series in t of e^{-b(c+t)} A(1+c+t)/(1+c+t)."""
    e = _I_ii(exp_I(-b * c))
    ex = []
    t = F(1)
    for k in range(K + 1):
        ex.append(_ii_mul(e, _f_ii(t)))
        t = t * (-b) / (k + 1)
    pa = [_f_ii(x) for x in pa_f[:K + 1]]
    inv_c1 = F(1) / (1 + c)
    inv = []
    pw = inv_c1
    for k in range(K + 1):
        inv.append(_f_ii(pw if k % 2 == 0 else -pw))
        pw *= inv_c1
    return _smul_ii(_smul_ii(ex, pa), inv)


def g_series(A, b, c):
    """Series in t of e^{-b(c+t)} A(1+c+t)/(1+c+t)."""
    return [_ii_I(t) for t in _g_series_ii(poly_shift(A, 1 + c), b, c)]


def _g_bound_from_pa(pa_f, b, c, r):
    """sup |e^{-bz} A(1+z)/(1+z)| on |z - c| = r (r < 1 + c)."""
    e = exp_I(-b * (c - r)).hi
    pa = F(0)
    rk = F(1)
    for x in pa_f:
        if x:
            pa += abs(x) * rk
        rk *= r
    return e * pa / (1 + c - r)


def g_bound(A, b, c, r):
    """sup |e^{-bz} A(1+z)/(1+z)| on |z - c| = r (r < 1 + c)."""
    return _g_bound_from_pa(poly_shift(A, 1 + c), b, c, r)


def log_ratio_bound(c, r):
    """sup |ln(2+z) - ln z| on |z - c| = r, 0 < r < c."""
    big = (2 + c + r) / (c - r)
    small = (2 + c - r) / (c + r)
    m = max(big - 1, (1 / small - 1) if small < 1 else small - 1)
    return m + F(22, 7)                         # |ln w| <= |ln|w|| + pi, pi < 22/7


def _integrate_series_ii(S, lo, hi):
    out_lo, out_hi = 0, 0
    lo_p, hi_p = lo, hi
    for k, s in enumerate(S):
        coef = _f_ii((hi_p - lo_p) / (k + 1))
        t0, t1 = _ii_mul(s, coef)
        out_lo += t0
        out_hi += t1
        lo_p *= lo
        hi_p *= hi
    return (out_lo, out_hi)


def integrate_series(S, lo, hi):
    """int_lo^hi sum S_k t^k dt for t in [lo, hi] (exact)."""
    return _ii_I(_integrate_series_ii([_I_ii(s) for s in S], F(lo), F(hi)))


def _cell_ii(pa_f, b, c, h):
    r = 4 * h
    gs = _g_series_ii(pa_f, b, c)
    lr = _I_ii(ln_I((2 + c) / c))
    ls = [lr]
    inv2c = F(1) / (2 + c)
    invc = F(1) / c
    p2c, pc = inv2c, invc
    for k in range(1, K + 1):
        val_k = (p2c - pc) / k
        if k % 2 == 0:
            val_k = -val_k
        ls.append(_f_ii(val_k))
        p2c *= inv2c
        pc *= invc
    fs = _smul_ii(gs, ls)
    val = _integrate_series_ii(fs, -h, h)
    M = _g_bound_from_pa(pa_f, b, c, r) * log_ratio_bound(c, r)
    q = h / r
    rem = 2 * h * M * q ** (K + 1) / (1 - q)
    return (val[0] - _up_i(rem), val[1] + _up_i(rem))


def cell(A, b, c, h):
    """int_{c-h}^{c+h} f(u) du, centre c > 0."""
    return _ii_I(_cell_ii(poly_shift(A, 1 + c), b, c, h))


def _near_zero_ii(pa_f, b, d):
    r = F(1, 2)
    gs = _g_series_ii(pa_f, b, F(0))
    l2 = [_LN2_II] + [_f_ii(F((-1) ** (k + 1), k) / (1 << k)) for k in range(1, K + 1)]
    part1 = _integrate_series_ii(_smul_ii(gs, l2), F(0), d)
    lnd = (-3 * _LN2_II[1], -3 * _LN2_II[0])     # LN2 * (-3), d = 1/8
    p2_lo, p2_hi = 0, 0
    dp = d
    for m, gm in enumerate(gs):                  # - int_0^d u^m ln u du
        c1 = _f_ii(-dp / (m + 1))
        c2 = _f_ii(dp / ((m + 1) ** 2))
        t1 = _ii_mul(lnd, c1)
        term = (t1[0] + c2[0], t1[1] + c2[1])
        prod = _ii_mul(gm, term)
        p2_lo += prod[0]
        p2_hi += prod[1]
        dp *= d
    M = _g_bound_from_pa(pa_f, b, F(0), r)
    q = d / r
    remg = M * q ** (K + 1) / (1 - q)
    rem = remg * d * (F(3) / 2 + 4)               # |ln(2+u)| <= 3/2 and int_0^d |ln u| <= 4 d
    rem_i = _up_i(rem)
    return (part1[0] + p2_lo - rem_i, part1[1] + p2_hi + rem_i)


def near_zero(A, b, d):
    """int_0^d g(u)[ln(2+u) - ln u] du with the ln u part exact."""
    return _ii_I(_near_zero_ii(poly_shift(A, 1), b, d))


def tail(A, b, U):
    """Upper bound of int_U^inf |f|: |f| <= e^{-bu} sum |a_k| (1+u)^k * 2/U."""
    # int_U^inf e^{-bu} (1+u)^k du = e^{-bU} sum_j k!/(k-j)! (1+U)^(k-j) / b^(j+1)
    e = exp_I(-b * U).hi
    n = len(A)
    if n == 0:
        return F(0)
    u1 = 1 + U
    inv_b = F(1) / b
    # Precompute I_k = int_U^inf e^{-b(u-U)} (1+u)^k du via recurrence:
    # I_0 = 1/b,  I_k = ((1+U)^k + k * I_{k-1}) / b
    Ik = inv_b
    u1_pow = F(1)
    tot = abs(A[0]) * Ik if A[0] else F(0)
    for k in range(1, n):
        u1_pow *= u1
        Ik = (u1_pow + k * Ik) * inv_b
        a = A[k]
        if a:
            tot += abs(a) * Ik
    return e * tot * 2 / U


def logint(A, b, tol=F(1, 10 ** 30)):
    """Interval for int_1^inf e^{-b(x-1)} A(x) ln((x+1)/(x-1))/x dx, A in powers of x."""
    b = F(b)
    A = [F(x) for x in A]
    dA = math.lcm(*(x.denominator for x in A if x)) if any(A) else 1
    A_ints = [x.numerator * (dA // x.denominator) for x in A]
    d = F(1, 8)
    tot_lo, tot_hi = _near_zero_ii(_poly_shift_ints(A_ints, dA, F(1)), b, d)
    x = d
    while True:
        h = x / 4 if x < 1 else HU             # geometric up to u = 1, then uniform
        c = x + h
        c_lo, c_hi = _cell_ii(_poly_shift_ints(A_ints, dA, 1 + c), b, c, h)
        tot_lo += c_lo
        tot_hi += c_hi
        x = x + 2 * h
        tb = tail(A, b, x)
        if tb < tol:
            tb_i = _up_i(tb)
            return _ii_I((tot_lo - tb_i, tot_hi + tb_i))


if __name__ == "__main__":
    import mpmath as mp
    q = lambda x: mp.nstr(mp.mpf(x.numerator) / x.denominator, 30)
    for A, b in (([1], 3), ([0, 0, 1], F(5, 2)), ([1, -2, 3], 4)):
        v = logint(A, b)
        print(A, b, q(v.lo), q(v.hi), q(v.hi - v.lo))
