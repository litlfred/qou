"""Exact arithmetic for the figures of this folder: the field Q(sqrt 5), and curves with polynomial coordinates.

Everything is decided here with rational numbers. A float appears only in `float(x)` and in the `ink`
functions, which evaluate a closed form at the moment it is drawn.
"""
import math
from fractions import Fraction as Q
from functools import total_ordering

from matplotlib.patches import PathPatch
from matplotlib.path import Path


@total_ordering
class Q5:
    """a + b sqrt 5 with a, b rational."""
    __slots__ = ("a", "b")

    def __init__(self, a, b=0):
        self.a, self.b = Q(a), Q(b)

    @staticmethod
    def of(x):
        return x if isinstance(x, Q5) else Q5(x)

    def __add__(self, o):
        o = Q5.of(o)
        return Q5(self.a + o.a, self.b + o.b)

    def __neg__(self):
        return Q5(-self.a, -self.b)

    def __sub__(self, o):
        return self + -Q5.of(o)

    def __mul__(self, o):
        o = Q5.of(o)
        return Q5(self.a * o.a + 5 * self.b * o.b, self.a * o.b + self.b * o.a)

    __radd__, __rmul__ = __add__, __mul__

    def __rsub__(self, o):
        return Q5.of(o) - self

    def inverse(self):
        n = self.a * self.a - 5 * self.b * self.b
        return Q5(self.a / n, -self.b / n)

    def __truediv__(self, o):
        return self * Q5.of(o).inverse()

    def sign(self):
        a, b = self.a, self.b
        if a >= 0 and b >= 0:
            return int(a > 0 or b > 0)
        if a <= 0 and b <= 0:
            return -1
        return (1 if a > 0 else -1) * (1 if a * a > 5 * b * b else -1)

    def __eq__(self, o):
        o = Q5.of(o)
        return self.a == o.a and self.b == o.b

    def __lt__(self, o):
        return (self - o).sign() < 0

    def __hash__(self):
        return hash((self.a, self.b))

    def __float__(self):
        return float(self.a) + float(self.b) * math.sqrt(5)

    def __repr__(self):
        return f"{self.a} + {self.b}*sqrt5"


ROOT5 = Q5(0, 1)
PHI = (1 + ROOT5) / 2


def dot(u, v):
    return sum((x * y for x, y in zip(u, v)), Q5(0))


def cross(u, v):
    return (u[1] * v[2] - u[2] * v[1], u[2] * v[0] - u[0] * v[2], u[0] * v[1] - u[1] * v[0])


def combine(*terms):
    """The linear combination of vectors given as (coefficient, vector) pairs."""
    return tuple(sum((c * v[i] for c, v in terms), Q5(0)) for i in range(3))


# --- curves with polynomial coordinates, as Bezier control points with rational coordinates
def bezier_part(points, lo, hi):
    """Control points of the same curve restricted to the parameters lo <= t <= hi (blossoming)."""
    n = len(points) - 1

    def blossom(ts):
        p = [tuple(map(Q, q)) for q in points]
        for t in ts:
            p = [tuple((1 - t) * x + t * y for x, y in zip(a, b)) for a, b in zip(p, p[1:])]
        return p[0]

    return [blossom([Q(lo)] * (n - i) + [Q(hi)] * i) for i in range(n + 1)]


def graph(poly, lo, hi):
    """Control points of the graph (u, poly(u)), lo <= u <= hi, for a cubic given by coefficients c0..c3."""
    c0, c1, c2, c3 = [Q(c) for c in list(poly) + [0] * (4 - len(poly))]
    unit = [(Q(0), c0), (Q(1, 3), c0 + c1 / 3), (Q(2, 3), c0 + 2 * c1 / 3 + c2 / 3), (Q(1), c0 + c1 + c2 + c3)]
    return bezier_part(unit, lo, hi)


def poly_at(poly, u):
    return sum(Q(c) * Q(u) ** i for i, c in enumerate(poly))


def ink(ax, points, move=(0, 0), scale=(1, 1), swap=False, **kw):
    """Draw one cubic; `swap` exchanges the two coordinates."""
    pts = [(p[1], p[0]) if swap else p for p in points]
    pts = [tuple(float(Q(m) + Q(s) * c) for m, s, c in zip(move, scale, p)) for p in pts]
    kw.setdefault("capstyle", "round")
    ax.add_patch(PathPatch(Path(pts, [Path.MOVETO] + [Path.CURVE4] * 3), fc="none", **kw))
