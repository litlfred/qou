"""Exact display helpers: decimal rendering of a rational and an integer square root (closed-form cuts at display only)."""
from fractions import Fraction


def show(x, sig=5):
    """Decimal display of an exact rational to `sig` significant digits (integer arithmetic only, like mpmath.nstr)."""
    x = Fraction(x)
    if x == 0:
        return "0.0"
    sign = "-" if x < 0 else ""
    x = abs(x)
    e = 0
    while Fraction(10) ** e > x:
        e -= 1
    while Fraction(10) ** (e + 1) <= x:
        e += 1
    m = round(x / Fraction(10) ** (e - sig + 1))
    if m >= 10 ** sig:
        m //= 10
        e += 1
    d = str(m)
    if e < -4 or e >= sig:
        frac = d[1:].rstrip("0")
        return f"{sign}{d[0]}{'.' + frac if frac else ''}e{e:+d}".replace("e+", "e+").replace("e-0", "e-")
    if e >= 0:
        ip, fp = d[: e + 1], d[e + 1:]
    else:
        ip, fp = "0", "0" * (-e - 1) + d
    fp = fp.rstrip("0")
    return f"{sign}{ip}.{fp if fp else '0'}"


def signed_sqrt(x, digits=30):
    """sign(x) * sqrt(|x|) as a rational within 10^-digits (integer square root: a closed-form cut at display)."""
    from math import isqrt
    x = Fraction(x)
    s = -1 if x < 0 else 1
    x = abs(x)
    scale = 10 ** digits
    return s * Fraction(isqrt(x.numerator * scale * scale // x.denominator), scale)
