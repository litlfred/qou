"""Exact decision and printing helpers for probes (owner, 2026-12-18: "exact where possible").

Values are exact rationals (`fractions.Fraction`) or certified Arb balls (python-flint: the radius
is a proved bound, so a ball is a closed-form cut). Comparisons are decided only when the cut
separates the two sides (`ball_lt`), otherwise they raise; nothing is decided on a rounded value.
`nstr` prints an exact rational, or a ball's midpoint, to `n` significant digits in the layout of
`mpmath.nstr`; it is for output only.
"""
from __future__ import annotations

from fractions import Fraction

from flint import arb, fmpq


def frac(s) -> Fraction:
    """The exact rational of an int, Fraction, fmpq or decimal string; floats are refused."""
    if isinstance(s, Fraction):
        return s
    if isinstance(s, int):
        return Fraction(s)
    if isinstance(s, fmpq):
        return Fraction(int(s.p), int(s.q))
    if isinstance(s, str):
        return Fraction(s.strip())
    raise TypeError(f"frac: refusing non-exact input {s!r} ({type(s).__name__})")


def ball(x) -> arb:
    """An exact rational as a zero-radius Arb ball (balls pass through)."""
    if isinstance(x, arb):
        return x
    f = frac(x)
    return arb(fmpq(f.numerator, f.denominator))


def mid(b) -> Fraction:
    """The exact binary-rational midpoint of a ball (a rational passes through)."""
    if not isinstance(b, arb):
        return frac(b)
    man, exp = b.mid().man_exp()
    man, exp = int(man), int(exp)
    return Fraction(man) * (Fraction(2) ** exp)


def rad(b) -> Fraction:
    if not isinstance(b, arb):
        return Fraction(0)
    man, exp = b.rad().man_exp()
    return Fraction(int(man)) * (Fraction(2) ** int(exp))


def interval(b) -> tuple[Fraction, Fraction]:
    m, r = mid(b), rad(b)
    return m - r, m + r


def ball_lt(a, b) -> bool:
    """Decide a < b on certified cuts; raise if the cuts overlap."""
    alo, ahi = interval(a)
    blo, bhi = interval(b)
    if ahi < blo:
        return True
    if bhi <= alo:
        return False
    raise ArithmeticError("ball_lt: cuts overlap; raise the working precision")


def _round_sig(x: Fraction, n: int) -> tuple[int, int]:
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


def nstr(x, n: int = 6) -> str:
    """`x` (rational, or a ball's midpoint) to `n` significant digits, `mpmath.nstr` layout."""
    x = mid(x)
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
