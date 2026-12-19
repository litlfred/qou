"""Exact arithmetic helpers for the sm_closure probes (owner, 2026-12-18: "exact where possible").

Every input decimal string is read as the exact rational it prints (`frac`). The only
irrational operation the probes need is a square root of a positive rational; it is never
evaluated as a float, only bracketed by a certified rational cut (`sqrt_cut`), and every
comparison is decided on exact rationals (squares) or on a cut that provably separates
the two sides (`decide`). Printing (`nstr`) rounds an exact rational to `n` significant
digits, half-even; it is used only for output, never fed back into a comparison.
"""
from __future__ import annotations

from fractions import Fraction
from math import isqrt
from typing import Callable


def frac(s) -> Fraction:
    """The exact rational a decimal string (or int / Fraction) denotes."""
    if isinstance(s, Fraction):
        return s
    if isinstance(s, int):
        return Fraction(s)
    if isinstance(s, str):
        return Fraction(s.strip())
    raise TypeError(f"frac: refusing non-exact input {s!r} of type {type(s).__name__}")


def sqrt_cut(x: Fraction, digits: int) -> tuple[Fraction, Fraction]:
    """Certified cut `lo <= sqrt(x) < hi`, `hi - lo = 10**-digits`, for rational `x >= 0`.

    `floor(sqrt(x) * 10**d) = isqrt(floor(x * 10**(2d)))`, an integer identity.
    """
    if x < 0:
        raise ValueError("sqrt_cut: negative argument")
    s = 10 ** digits
    n = isqrt((x.numerator * s * s) // x.denominator)
    return Fraction(n, s), Fraction(n + 1, s)


def decide(test: Callable[[int], bool | None], start: int = 30, limit: int = 2000) -> bool:
    """Refine a cut until `test(digits)` returns True or False (None = undecided at this width)."""
    d = start
    while d <= limit:
        r = test(d)
        if r is not None:
            return r
        d *= 2
    raise RuntimeError("decide: cut did not separate within the digit limit")


def _round_sig(x: Fraction, n: int) -> tuple[int, int]:
    """(m, e) with x ~ m * 10**(e - n + 1), |m| in [10**(n-1), 10**n), half-even rounding."""
    a = abs(x)
    e = len(str(a.numerator)) - len(str(a.denominator))
    if Fraction(10) ** e > a:
        e -= 1
    while True:
        scaled = a / Fraction(10) ** (e - n + 1)
        m = scaled.numerator // scaled.denominator
        rem = scaled - m
        if rem > Fraction(1, 2) or (rem == Fraction(1, 2) and m % 2 == 1):
            m += 1
        if m >= 10 ** n:
            e += 1
            continue
        return (-m if x < 0 else m), e


def nstr(x: Fraction, n: int = 6) -> str:
    """`x` to `n` significant digits, in the layout of `mpmath.nstr` (output only)."""
    if x == 0:
        return "0.0"
    m, e = _round_sig(x, n)
    sign = "-" if m < 0 else ""
    digs = str(abs(m)).rstrip("0") or "0"
    if -5 < e < n:
        if e >= 0:
            ip, fp = digs[: e + 1].ljust(e + 1, "0"), digs[e + 1:]
            return f"{sign}{ip}.{fp or '0'}"
        return f"{sign}0.{'0' * (-e - 1)}{digs}"
    mant = digs[0] + "." + (digs[1:] or "0")
    return f"{sign}{mant}e{'+' if e > 0 else '-'}{abs(e)}"


def nstr_sqrt(x: Fraction, n: int = 6, scale: Fraction = Fraction(1)) -> str:
    """`scale * sqrt(x)` to `n` significant digits, printed from a certified cut (output only)."""
    lo, _ = sqrt_cut(x, n + 30)
    return nstr(scale * lo, n)
