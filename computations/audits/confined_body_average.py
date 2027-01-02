#!/usr/bin/env python3
"""Exact checks for docs/audits/2027-01-02-average-inside-a-confined-body.md.

Rational numbers only, at q = 3/2, 2 and 5/3:
  colour    one contact crossing and a whole passing of two colour singlets
  label     one contact crossing between two nucleons, inner states averaged: a + b S
  ways      the number of independent ways to join six strands into two singlets

Run: python3 computations/audits/confined_body_average.py
"""
import itertools

import sympy as s


def hecke(k, q):
    h = q - 1 / q
    m = s.zeros(k * k)
    for a, b in itertools.product(range(k), repeat=2):
        m[b * k + a, a * k + b] += q if a == b else 1
        if a > b:
            m[a * k + b, a * k + b] += h
    return m


def act(c, k, i, v):
    out = {}
    for w, x in v.items():
        col = w[i] * k + w[i + 1]
        for a, b in itertools.product(range(k), repeat=2):
            y = c[a * k + b, col]
            if y:
                u = w[:i] + (a, b) + w[i + 2:]
                out[u] = out.get(u, 0) + x * y
    return {w: x for w, x in out.items() if x}


def tensor(*vs):
    out = {(): s.Integer(1)}
    for v in vs:
        out = {a + b: x * y for a, x in out.items() for b, y in v.items()}
    return out


def dot(v, w):
    return sum(x * w.get(a, 0) for a, x in v.items())


def singlet(k, q):
    """The antisymmetric state; the crossing matrix is symmetric, so it is its own dual vector."""
    c = hecke(k, q)
    for r in (-q, -1 / q):
        v = {p: r ** sum(p[i] > p[j] for i in range(k) for j in range(i + 1, k))
             for p in itertools.permutations(range(k))}
        if all(act(c, k, i, v) == {a: -x / q for a, x in v.items()} for i in range(k - 1)):
            return v
    raise AssertionError("no singlet")


NINE = [2, 3, 4, 1, 2, 3, 0, 1, 2]

for q in (s.Rational(3, 2), s.Integer(2), s.Rational(5, 3)):
    h, d, D = q - 1 / q, q + 1 / q, q**2 + 1 + q**-2
    w, f = hecke(3, q), hecke(2, q)
    wi, fi = w - h * s.eye(9), f - h * s.eye(4)
    assert w * wi == s.eye(9) and f * fi == s.eye(4)

    two = tensor(singlet(3, q), singlet(3, q))
    n = dot(two, two)
    up, down = dot(two, act(w, 3, 2, two)) / n, dot(two, act(wi, 3, 2, two)) / n
    assert (up, down) == (q**3 / D, q**-3 / D) and up - down == h
    over, under = two, two
    for i in NINE:
        over, under = act(w, 3, i, over), act(wi, 3, i, under)
    assert over == {a: x * q**3 for a, x in two.items()}
    assert under == {a: x * q**-3 for a, x in two.items()}

    pair, one = singlet(2, q), [{(x,): s.Integer(1)} for x in (0, 1)]
    copies = [[tensor(one[x], pair) for x in (0, 1)], [tensor(pair, one[x]) for x in (0, 1)]]
    g = s.Matrix(2, 2, lambda i, j: dot(copies[i][0], copies[j][0]))
    assert all(dot(copies[i][x], copies[j][y]) == (g[i, j] if x == y else 0)
               for i, j, x, y in itertools.product(range(2), repeat=4))
    gi = g.inv()

    def block(c, i, j, k, l):
        """Matrix of the contact crossing from inner states (j, l) to (i, k), on the two labels."""
        m = s.zeros(4)
        for x, y in itertools.product(range(2), repeat=2):
            v = act(c, 2, 2, tensor(copies[j][x], copies[l][y]))
            for a, b in itertools.product(range(2), repeat=2):
                m[2 * a + b, 2 * x + y] = dot(tensor(copies[i][a], copies[k][b]), v)
        return m

    def mean(c):
        m = s.zeros(4)
        for i, j, k, l in itertools.product(range(2), repeat=4):
            m += gi[j, i] * gi[l, k] * block(c, i, j, k, l)
        return m / 4

    def split(m):
        b = m[1, 2]
        a = m[1, 1]
        assert m == a * s.eye(4) + b * f
        return a, b

    a, b = split(mean(f))
    ai, bi = split(mean(fi))
    assert b == ((q**2 + q**-2) / (2 * D))**2 and bi == b and ai == a - h
    c, k = d / (2 * D), (D - 1) / (2 * D)
    assert a == q - c - k * c - k * k * q
    assert a * b * (a + b * h) != 0 and ai * b * (ai + b * h) != 0
    # single inner states give other numbers: both pairs 0 next to the contact, or both away from it
    near, far = split(block(f, 0, 0, 1, 1) / (g[0, 0] * g[1, 1])), split(block(f, 1, 1, 0, 0) / (g[0, 0] * g[1, 1]))
    assert far == (0, 1) and near[1] != 1
    print(f"q = {q}: colour {up}, {down}, gap h = {h}; label a = {a}, b = {b}; near {near}, far {far}")


def paths(shape):
    if sum(shape) == 0:
        return 1
    return sum(paths(shape[:i] + (r - 1,) + shape[i + 1:]) for i, r in enumerate(shape)
               if r > (shape[i + 1] if i + 1 < len(shape) else 0))


assert paths((2, 2, 2)) == 5
print("ways to join six strands into two singlets:", paths((2, 2, 2)))
