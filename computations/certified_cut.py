"""Certified cuts for producers that used a global mp.dps (bean qou-sdx10).

Design: docs/audits/2026-12-07-sdx10-interval-cut-design.md. Rational inputs are exact
(`Fraction`); transcendental steps are Arb balls (python-flint) built from exact rationals;
every decision on a ball is certified; a value is printed at n digits only when both ends of
its ball give the same n-digit string. No global precision is set: conversion to `mpf`
happens inside `workdps` at the output boundary.

Library module (no `__main__`): the caller opens `workprec(...)` around the computation.
"""
from __future__ import annotations

from contextlib import contextmanager
from fractions import Fraction

import mpmath as mp
from flint import arb, ctx, fmpq

from qou_substrate.exact import to_fraction

__all__ = ["workprec", "fr", "ball", "nstr", "positive", "le", "median", "mean", "to_mpf"]


@contextmanager
def workprec(bits: int = 320):
    """Arb working precision for a whole computation (radii are checked at the output)."""
    with ctx.workprec(bits):
        yield


def fr(x) -> Fraction:
    """Exact rational of an int, Fraction, decimal string or mpf (read as the binary rational
    it is). Floats are refused."""
    if isinstance(x, (int, Fraction, str)) or isinstance(x, mp.mpf):
        return to_fraction(str(x) if isinstance(x, str) else x)
    return to_fraction(x)


def src(x) -> Fraction:
    """A source constant as the exact decimal it was published as, when it is one of the
    `codata_2022_source` / `codata_constants` constants (their mpf depends on the
    precision active at import); otherwise `fr(x)`."""
    try:
        from codata_2022_source import source_fraction
    except ImportError:
        return fr(x)
    f = source_fraction(x)
    return f if f is not None else fr(x)


def ball(x) -> arb:
    """An Arb ball for an exact rational (radius 0) or an existing ball."""
    if isinstance(x, arb):
        return x
    f = fr(x)
    return arb(fmpq(f.numerator, f.denominator))


def _end_mpf(m: arb, dps: int) -> mp.mpf:
    man, exp = m.mid().man_exp()
    with mp.workdps(dps):
        return mp.mpf((int(man), int(exp)))


def to_mpf(x, dps: int = 50) -> mp.mpf:
    """Midpoint of the ball (or the exact rational) as an mpf carrying `dps` digits."""
    if isinstance(x, Fraction):
        with mp.workdps(dps):
            return mp.mpf(x.numerator) / x.denominator
    return _end_mpf(ball(x), dps)


def nstr(x, n: int, dps: int = 50) -> str:
    """`mp.nstr` at n digits, emitted only when it is certified: the midpoint, read at `dps`
    digits as the fixed-precision code held it, and both ends of the ball give one string."""
    if isinstance(x, (int, Fraction)):
        return mp.nstr(to_mpf(Fraction(x), dps), n)  # exact rational: one rounding, no ball
    b = ball(x)
    mid = mp.nstr(_end_mpf(b, dps), n)
    if b.rad() != 0:
        bits = max(ctx.prec, 64)
        with ctx.workprec(bits):
            lo = arb(b.lower())
            hi = arb(b.upper())
        ends = {mp.nstr(_end_mpf(lo, dps + 20), n), mp.nstr(_end_mpf(hi, dps + 20), n)}
        if ends != {mid}:
            raise ArithmeticError(f"{n} digits not certified: ball {b} gives {sorted(ends)} vs {mid}")
    return mid


def positive(x) -> bool:
    """Certified sign test x > 0 (raises when the ball contains 0)."""
    if isinstance(x, Fraction):
        return x > 0
    b = ball(x)
    if b > 0:
        return True
    if b <= 0:
        return False
    raise ArithmeticError(f"sign not certified: {b}")


def le(x, y) -> bool:
    """Certified x <= y."""
    d = ball(y) - ball(x)
    if d >= 0:
        return True
    if d < 0:
        return False
    raise ArithmeticError(f"order not certified: {x} vs {y}")


def _sorted_certified(v: list) -> list:
    bs = sorted((ball(x) for x in v), key=lambda b: _end_mpf(b, 60))
    return bs


def median(v: list) -> arb:
    """Median with the order at the median position certified: the median element(s) are
    disjoint from their neighbours, or equal as exact balls."""
    bs = _sorted_certified(v)
    n = len(bs)
    idx = [n // 2] if n % 2 else [n // 2 - 1, n // 2]
    for i in idx:
        for j in (i - 1, i + 1):
            if 0 <= j < n:
                a, b = (bs[j], bs[i]) if j < i else (bs[i], bs[j])
                if not (a <= b) and not (a.mid() == b.mid() and a.rad() == b.rad()):
                    raise ArithmeticError(f"median order not certified at {i}: {a} vs {b}")
    return bs[n // 2] if n % 2 else (bs[n // 2 - 1] + bs[n // 2]) / 2


def mean(v: list) -> arb:
    s = arb(0)
    for x in v:
        s += ball(x)
    return s / len(v)
