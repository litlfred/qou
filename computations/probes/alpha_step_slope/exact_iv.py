"""Exact rational arithmetic and proved rational intervals for the alpha-step stage X probes.

Owner card 2026-12-15 ("Rewrite with exact intervals"): every quantity the stage computes is an exact
rational, or an algebraic or transcendental number carried as a closed rational interval [lo, hi] that
provably contains it. Nothing is evaluated to a fixed number of digits.

* `fr(x)` turns an input value into the exact rational it denotes: an mpmath value is a binary
  rational m * 2**e (read from its `_mpf_` tuple, so no digit is lost); a Python float read from a
  decimal table is the shortest decimal that prints back to it (`repr`), i.e. the table's own decimal.
* `Iv` is a closed rational interval with exact endpoint arithmetic (outward by construction).
* `root_incr(f, lo, hi, target)` encloses the root of an increasing rational function by exact
  bisection: f(lo) <= target <= f(hi) is checked, then halved until the width is below 2**-BITS.
  The caller proves monotonicity on [lo, hi] (a derivative bound).
* `cbrt`, `sqrt` enclose real roots of t**3 = x, t**2 = x the same way; `pi_iv` encloses pi by
  Machin's formula with the alternating-series remainder.
"""
from fractions import Fraction as Fr

BITS = 200
EPS = Fr(1, 2 ** BITS)


def fr(x):
    """The exact rational an input value denotes (see module docstring)."""
    if isinstance(x, Fr):
        return x
    if isinstance(x, int):
        return Fr(x)
    if isinstance(x, float):
        return Fr(repr(x))
    mpf = getattr(x, "_mpf_", None)
    if mpf is not None:
        sign, man, exp, _bc = mpf
        if man == 0:
            return Fr(0)
        v = Fr(int(man)) * (Fr(2) ** int(exp))
        return -v if sign else v
    raise TypeError(f"no exact reading of {type(x)!r}")


class Iv:
    """Closed rational interval [lo, hi]."""

    __slots__ = ("lo", "hi")

    def __init__(self, lo, hi=None):
        lo = fr(lo)
        hi = lo if hi is None else fr(hi)
        assert lo <= hi, (lo, hi)
        self.lo, self.hi = lo, hi

    @staticmethod
    def of(x):
        return x if isinstance(x, Iv) else Iv(x)

    def __add__(self, o):
        o = Iv.of(o)
        return Iv(self.lo + o.lo, self.hi + o.hi)

    __radd__ = __add__

    def __neg__(self):
        return Iv(-self.hi, -self.lo)

    def __sub__(self, o):
        return self + (-Iv.of(o))

    def __rsub__(self, o):
        return Iv.of(o) - self

    def __mul__(self, o):
        o = Iv.of(o)
        p = (self.lo * o.lo, self.lo * o.hi, self.hi * o.lo, self.hi * o.hi)
        return Iv(min(p), max(p))

    __rmul__ = __mul__

    def inv(self):
        assert self.lo > 0 or self.hi < 0, "interval contains 0"
        return Iv(1 / self.hi, 1 / self.lo)

    def __truediv__(self, o):
        return self * Iv.of(o).inv()

    def __rtruediv__(self, o):
        return Iv.of(o) * self.inv()

    def __pow__(self, k):
        assert isinstance(k, int) and k >= 0
        r = Iv(1)
        for _ in range(k):
            r = r * self
        if k % 2 == 0 and self.lo < 0 < self.hi:
            r = Iv(0, r.hi)
        return r

    def __abs__(self):
        if self.lo >= 0:
            return self
        if self.hi <= 0:
            return -self
        return Iv(0, max(-self.lo, self.hi))

    @property
    def mid(self):
        return (self.lo + self.hi) / 2

    @property
    def width(self):
        return self.hi - self.lo

    def __float__(self):  # display only
        return float(self.mid)

    def __repr__(self):
        return f"Iv({float(self.lo)!r}, {float(self.hi)!r})"


def root_incr(f, lo, hi, target, eps=EPS):
    """Enclose x in [lo, hi] with f(x) = target, f increasing there (caller proves it)."""
    lo, hi, target = fr(lo), fr(hi), fr(target)
    assert f(lo) <= target <= f(hi), "root not bracketed"
    while hi - lo > eps:
        m = (lo + hi) / 2
        if f(m) < target:
            lo = m
        else:
            hi = m
    return Iv(lo, hi)


def _root_pos(k, x):
    """[a, b] with a**k <= x <= b**k for rational x >= 0 (t**k increasing on t >= 0)."""
    x = fr(x)
    assert x >= 0
    return root_incr(lambda t: t ** k, 0, max(Fr(1), x), x)


def cbrt(x):
    """Enclosure of the real cube root of every point of a positive interval."""
    x = Iv.of(x)
    assert x.lo >= 0
    return Iv(_root_pos(3, x.lo).lo, _root_pos(3, x.hi).hi)


def sqrt(x):
    x = Iv.of(x)
    assert x.lo >= 0
    return Iv(_root_pos(2, x.lo).lo, _root_pos(2, x.hi).hi)


def _atan_inv(k, n_terms):
    """atan(1/k) between consecutive partial sums of its alternating series."""
    s, prev = Fr(0), Fr(0)
    for j in range(n_terms + 1):
        prev = s
        s += Fr((-1) ** j, (2 * j + 1) * k ** (2 * j + 1))
    return Iv(min(prev, s), max(prev, s))


def pi_iv():
    """pi = 16 atan(1/5) - 4 atan(1/239) (Machin), each atan enclosed by its series remainder."""
    n = BITS // 2 + 10  # 1/5**(2n+1) < 2**-BITS
    return 16 * _atan_inv(5, n) - 4 * _atan_inv(239, n)


def median_iv(ivs):
    """Enclosure of the median: the median is nondecreasing in each argument."""
    los = sorted(i.lo for i in ivs)
    his = sorted(i.hi for i in ivs)
    n = len(ivs)
    if n % 2:
        return Iv(los[n // 2], his[n // 2])
    return Iv((los[n // 2 - 1] + los[n // 2]) / 2, (his[n // 2 - 1] + his[n // 2]) / 2)


def poly_eval(c, x):
    """Exact value of sum c[k] x**k at a rational x (Horner)."""
    r = Fr(0)
    for ck in reversed(c):
        r = r * x + ck
    return r


def show(x):
    """Display value of an exact rational or an interval (midpoint), with its enclosure width."""
    if isinstance(x, Iv):
        return float(x.mid)
    return float(x)
