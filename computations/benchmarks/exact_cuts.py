"""Exact rational cuts for the zero-fit benchmark scripts (milestone qou-zfm0).

Every value is a closed rational interval [lo, hi] with a proved remainder: no floating point,
no working precision. pi comes from Machin's formula, cos from its Taylor series; both are
alternating with decreasing terms, so each partial sum brackets the value.
"""
from __future__ import annotations
from fractions import Fraction as F
from math import isqrt


def _atan_inv(n: int, terms: int):
    """atan(1/n) bracketed by consecutive alternating partial sums."""
    s, prev = F(0), F(0)
    for k in range(terms + 1):
        prev = s
        s += F((-1) ** k, (2 * k + 1) * n ** (2 * k + 1))
    return (min(s, prev), max(s, prev))


def pi_cut(terms: int = 40):
    a = _atan_inv(5, terms); b = _atan_inv(239, terms)
    return (16 * a[0] - 4 * b[1], 16 * a[1] - 4 * b[0])


def cos_cut(t: F, terms: int = 60):
    """cos t for 0 <= t < 2: terms decrease from k = 1 on, so the last two sums bracket."""
    assert 0 <= t < 2
    s, prev, term = F(1), F(1), F(1)
    for k in range(1, terms + 1):
        term = -term * t * t / ((2 * k - 1) * (2 * k))
        prev, s = s, s + term
    return (min(s, prev), max(s, prev))


def cos_deg_cut(deg: F):
    """cos(deg degrees) for 0 < deg < 114 (cos decreasing on [0, pi]): an outward interval."""
    plo, phi = pi_cut()
    tlo, thi = deg * plo / 180, deg * phi / 180
    return (cos_cut(thi)[0], cos_cut(tlo)[1])


def hull(*vals):
    return (min(vals), max(vals))


def sqrt_cut(x, scale: int = 10 ** 40):
    """Outward interval for sqrt of an interval x = (lo, hi) of non-negative rationals."""
    lo, hi = x
    a = isqrt(lo.numerator * scale * scale // lo.denominator)
    b = isqrt(-(-hi.numerator * scale * scale // hi.denominator))
    return (F(a, scale), F(b + 1, scale))


def div(x, y):
    """Interval quotient for positive intervals."""
    return (x[0] / y[1], x[1] / y[0])


def dec(x, digits: int = 8):
    """Midpoint of an interval, as a decimal string to `digits` significant digits (display only)."""
    m = (x[0] + x[1]) / 2
    if m == 0:
        return "0"
    sign = "-" if m < 0 else ""
    m = abs(m)
    e = 0
    while m >= 10: m /= 10; e += 1
    while m < 1: m *= 10; e -= 1
    n = round(m * 10 ** (digits - 1))
    s = str(n)
    if len(s) > digits: s = s[:-1]; e += 1
    if e >= 0:
        ip, fp = s[: e + 1].ljust(e + 1, "0"), s[e + 1:]
    else:
        ip, fp = "0", "0" * (-e - 1) + s
    return sign + ip + ("." + fp if fp else "")
