"""Certified enclosures for the proton-twelve probes (no iteration, no root finder).

Every number these helpers return is an interval with a proof that it holds what it
claims. Arithmetic is mpmath's outward-rounded interval arithmetic (`mpmath.iv`).

- `vol41()`: an enclosure of Vol(4_1) = 2 Cl2(pi/3), from the Bernoulli series
  Cl2(t) = t - t log t + sum_{n>=1} |B_2n| t^(2n+1) / (2n (2n+1)!)   (0 < t < 2 pi),
  whose terms are positive, with the proved tail bound: since zeta(2n) < 2,
  |B_2n| < 4 (2n)! / (2 pi)^(2n), so the tail after N terms is below
  4 t (t / 2 pi)^(2N+2) / (1 - (t / 2 pi)^2).
- `enclose_1d(f, lo, hi, halvings)`: f is an interval extension of a function that is
  continuous on [lo, hi]. If f is certified to have opposite signs at the two ends,
  the intermediate value theorem puts a zero in [lo, hi]; each halving keeps the half
  whose ends are certified to differ in sign. The result is a rational interval
  that provably contains a zero.
- `krawczyk_2d(f_targets, box)`: the Krawczyk test for g(x, y) = (|f1(q)| - t1,
  |f2(q)| - t2), q = x + iy, with f1, f2 holomorphic on the box (their complex
  derivatives come from forward-mode differentiation in complex-interval arithmetic,
  class `Dual`). With c the box centre, A a fixed rational approximate inverse of the
  Jacobian at c and J(B) an interval enclosure of the Jacobian over the box B,
  K = c - A g(c) + (1 - A J(B)) (B - c). If K lies in the interior of B, then g has
  exactly one zero in B (Krawczyk 1969; Moore 1977). The test proves the zero; how A
  was obtained does not enter the proof.
"""
from fractions import Fraction
from mpmath import iv, mp


def I(x):
    """An exact rational (or int) as an outward-rounded interval."""
    x = Fraction(x)
    return iv.mpf(x.numerator) / x.denominator


def vol41(terms=60):
    t = iv.pi / 3
    s = t - t * iv.log(t)
    for n in range(1, terms + 1):
        b = mp.bernfrac(2 * n)
        s += I(abs(Fraction(int(b[0]), int(b[1])))) * t**(2 * n + 1) / (2 * n * iv.factorial(2 * n + 1))
    r = (t / (2 * iv.pi))**2
    tail = 4 * t * r**(terms + 1) / (1 - r)
    s += iv.mpf([0, tail.b])
    return 2 * s


def _pos(x):
    return x.a > 0


def _neg(x):
    return x.b < 0


def _sign(x):
    return 1 if _pos(x) else (-1 if _neg(x) else 0)


def enclose_1d(f, lo, hi, halvings=170):
    lo, hi = Fraction(lo), Fraction(hi)
    slo, shi = _sign(f(I(lo))), _sign(f(I(hi)))
    if slo == 0 or shi == 0 or slo == shi:
        raise ValueError('no certified sign change on the bracket')
    for _ in range(halvings):
        m = (lo + hi) / 2
        sm = _sign(f(I(m)))
        if sm == 0:
            break                       # the midpoint itself is unresolved: stop here
        if sm == slo:
            lo = m
        else:
            hi = m
    return lo, hi


def bracket_1d(f, centre, rel=Fraction(1, 10**6)):
    """Widen [centre(1-d), centre(1+d)] by doubling d until the ends differ in sign."""
    c = Fraction(centre)
    d = rel
    for _ in range(60):
        lo, hi = c * (1 - d), c * (1 + d)
        s1, s2 = _sign(f(I(lo))), _sign(f(I(hi)))
        if s1 and s2 and s1 != s2:
            return lo, hi
        d *= 2
    raise ValueError('no certified bracket found')


class CI:
    """A complex interval: a rectangle re + i im with real interval parts."""

    def __init__(self, re, im=0):
        cv = lambda v: I(v) if isinstance(v, (int, Fraction)) else iv.mpf(v)
        self.re, self.im = cv(re), cv(im)

    def __add__(self, o):
        o = o if isinstance(o, CI) else CI(o)
        return CI(self.re + o.re, self.im + o.im)

    __radd__ = __add__

    def __sub__(self, o):
        o = o if isinstance(o, CI) else CI(o)
        return CI(self.re - o.re, self.im - o.im)

    def __rsub__(self, o):
        return CI(o) - self

    def __mul__(self, o):
        o = o if isinstance(o, CI) else CI(o)
        return CI(self.re * o.re - self.im * o.im, self.re * o.im + self.im * o.re)

    __rmul__ = __mul__

    def __truediv__(self, o):
        o = o if isinstance(o, CI) else CI(o)
        d = o.re * o.re + o.im * o.im
        return CI((self.re * o.re + self.im * o.im) / d, (self.im * o.re - self.re * o.im) / d)

    def __rtruediv__(self, o):
        return CI(o) / self

    def __pow__(self, n):
        r = CI(1)
        for _ in range(abs(n)):
            r = r * self
        return r if n >= 0 else CI(1) / r

    def abs(self):
        return iv.sqrt(self.re * self.re + self.im * self.im)


def ends(x):
    """The lower and upper ends of an interval, as exact Fractions."""
    x = I(x) if isinstance(x, (int, Fraction)) else iv.mpf(x)
    lo, hi = x._mpi_
    return _fr(lo), _fr(hi)


def _fr(m):
    sign, man, exp, _ = m
    v = Fraction(man) * (Fraction(2)**exp)
    return -v if sign else v


def show(x):
    """An interval as [lower, upper] strings."""
    lo, hi = ends(x)
    with mp.workdps(60):
        return [mp.nstr(mp.mpf(lo.numerator) / lo.denominator, 40),
                mp.nstr(mp.mpf(hi.numerator) / hi.denominator, 40)]


class Dual:
    """A complex-interval value with its complex derivative (forward mode)."""

    def __init__(self, v, d=0):
        self.v = v if isinstance(v, CI) else CI(v)
        self.d = d if isinstance(d, CI) else CI(d)

    @staticmethod
    def _c(o):
        return o if isinstance(o, Dual) else Dual(o)

    def __add__(self, o):
        o = self._c(o)
        return Dual(self.v + o.v, self.d + o.d)

    __radd__ = __add__

    def __sub__(self, o):
        o = self._c(o)
        return Dual(self.v - o.v, self.d - o.d)

    def __rsub__(self, o):
        return self._c(o) - self

    def __mul__(self, o):
        o = self._c(o)
        return Dual(self.v * o.v, self.d * o.v + self.v * o.d)

    __rmul__ = __mul__

    def __truediv__(self, o):
        o = self._c(o)
        return Dual(self.v / o.v, (self.d * o.v - self.v * o.d) / (o.v * o.v))

    def __rtruediv__(self, o):
        return self._c(o) / self

    def __pow__(self, n):
        r = Dual(1)
        for _ in range(abs(n)):
            r = r * self
        return r if n >= 0 else Dual(1) / r


def _absgrad(F):
    """|f| and its gradient in (x, y) for a Dual F = (f, f')."""
    f, fp = F.v, F.d
    m = f.abs()
    w = CI(f.re, -f.im) * fp                    # conj(f) f'
    return m, w.re / m, -w.im / m


def krawczyk_2d(fs, targets, box):
    (x0, x1), (y0, y1) = box
    cx, cy = (x0 + x1) / 2, (y0 + y1) / 2
    rx, ry = (x1 - x0) / 2, (y1 - y0) / 2

    def evaluate(x, y):
        q = Dual(CI(x, y), 1)
        rows = [_absgrad(f(q)) for f in fs]
        return [m - t for (m, _, _), t in zip(rows, targets)], [[gx, gy] for _, gx, gy in rows]

    gc, Jc = evaluate(I(cx), I(cy))
    jc = [[ends(Jc[i][j])[0] for j in range(2)] for i in range(2)]
    det = jc[0][0] * jc[1][1] - jc[0][1] * jc[1][0]
    A = [[jc[1][1] / det, -jc[0][1] / det], [-jc[1][0] / det, jc[0][0] / det]]
    A = [[I(a) for a in row] for row in A]
    Bx, By = iv.mpf([I(x0).a, I(x1).b]), iv.mpf([I(y0).a, I(y1).b])
    _, JB = evaluate(Bx, By)
    dX, dY = iv.mpf([I(-rx).a, I(rx).b]), iv.mpf([I(-ry).a, I(ry).b])
    K = []
    for i, c in enumerate((cx, cy)):
        Ag = A[i][0] * gc[0] + A[i][1] * gc[1]
        M0 = (1 if i == 0 else 0) - (A[i][0] * JB[0][0] + A[i][1] * JB[1][0])
        M1 = (1 if i == 1 else 0) - (A[i][0] * JB[0][1] + A[i][1] * JB[1][1])
        K.append(I(c) - Ag + M0 * dX + M1 * dY)
    inside = (I(x0).b < K[0].a and K[0].b < I(x1).a and I(y0).b < K[1].a and K[1].b < I(y1).a)
    return inside, K
