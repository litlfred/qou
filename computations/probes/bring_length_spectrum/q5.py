"""Exact arithmetic in Q(sqrt5) and in the quaternion algebra A = (-1, phi / Q(sqrt5)).

An element of Q(sqrt5) is a pair (a, b) of Fractions meaning a + b*sqrt5.
A quaternion is a 4-tuple (x0, x1, x2, x3) meaning x0 + x1 i + x2 j + x3 k,
with i^2 = -1, j^2 = phi, k = ij, so k^2 = phi, ji = -k.
"""
from fractions import Fraction as F
import math

S5 = math.sqrt(5.0)


class K:
    __slots__ = ("a", "b")

    def __init__(self, a=0, b=0):
        self.a = F(a)
        self.b = F(b)

    def __add__(s, o):
        o = k(o); return K(s.a + o.a, s.b + o.b)
    __radd__ = __add__

    def __neg__(s):
        return K(-s.a, -s.b)

    def __sub__(s, o):
        o = k(o); return K(s.a - o.a, s.b - o.b)

    def __rsub__(s, o):
        return k(o) - s

    def __mul__(s, o):
        o = k(o); return K(s.a * o.a + 5 * s.b * o.b, s.a * o.b + s.b * o.a)
    __rmul__ = __mul__

    def conj(s):
        return K(s.a, -s.b)

    def norm(s):
        return s.a * s.a - 5 * s.b * s.b

    def inv(s):
        n = s.norm(); return K(s.a / n, -s.b / n)

    def __truediv__(s, o):
        return s * k(o).inv()

    def __eq__(s, o):
        o = k(o); return s.a == o.a and s.b == o.b

    def __hash__(s):
        return hash((s.a, s.b))

    def val(s):
        return float(s.a) + float(s.b) * S5

    def sval(s):
        return float(s.a) - float(s.b) * S5

    def is_int(s):
        """Membership in Z[phi] = {a + b sqrt5 : 2a, 2b in Z, 2a = 2b mod 2}."""
        A, B = 2 * s.a, 2 * s.b
        return A.denominator == 1 and B.denominator == 1 and (A - B) % 2 == 0

    def __repr__(s):
        # write in the basis 1, phi: a + b sqrt5 = (a - b) + 2b phi
        return f"({s.a - s.b}+{2 * s.b}φ)"


def k(x):
    return x if isinstance(x, K) else K(x)


PHI = K(F(1, 2), F(1, 2))
ZERO, ONE = K(0), K(1)
SQRT5 = K(0, 1)


def qmul(p, q):
    a0, a1, a2, a3 = p
    b0, b1, b2, b3 = q
    ph = PHI
    # i^2=-1, j^2=phi, k^2=phi, ij=k, ji=-k, ik=-j, ki=j, jk=-phi i, kj=phi i
    c0 = a0 * b0 - a1 * b1 + ph * a2 * b2 + ph * a3 * b3
    c1 = a0 * b1 + a1 * b0 - ph * a2 * b3 + ph * a3 * b2
    c2 = a0 * b2 + a2 * b0 - a1 * b3 + a3 * b1
    c3 = a0 * b3 + a3 * b0 + a1 * b2 - a2 * b1
    return (c0, c1, c2, c3)


def qconj(p):
    return (p[0], -p[1], -p[2], -p[3])


def nrd(p):
    return p[0] * p[0] + p[1] * p[1] - PHI * p[2] * p[2] - PHI * p[3] * p[3]


def trd(p):
    return 2 * p[0]


def qadd(p, q):
    return tuple(x + y for x, y in zip(p, q))


def qsub(p, q):
    return tuple(x - y for x, y in zip(p, q))


def qscale(c, p):
    return tuple(k(c) * x for x in p)


def qkey(p):
    return tuple((x.a, x.b) for x in p)


Q1 = (ONE, ZERO, ZERO, ZERO)
