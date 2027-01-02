#!/usr/bin/env python3
"""Exact checks for docs/audits/2027-01-02-character-average-of-a-crossing.md.

Rational functions of q (sympy), no decimal number anywhere:
  pair      the crossing of a rank-two label, its blocks by weight, the mixed letter
  three     the symmetric average on the three shapes of H_3
  four      the average on four strands against h/2 + r [2]/2, at q = 3/2
  signs     which sign patterns satisfy the braid relation

Run: python3 computations/audits/character_average_of_crossing.py
"""
import itertools

import sympy as s

q = s.symbols("q", positive=True)
h, two = q - 1 / q, q + 1 / q
K = s.kronecker_product
F_CROSS = s.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])  # basis uu, ud, du, dd


def simp(m):
    return m.applyfunc(s.simplify)


def same(a, b) -> bool:
    return simp(a - b) == s.zeros(*a.shape)


def average(gens, x, one):
    """Sum of T_w X T_{w^-1} over the symmetric group, divided by its value at 1."""
    n = len(gens) + 1
    start = tuple(range(n))
    words, front = {start: []}, [start]
    while front:
        new = []
        for p in front:
            for i in range(n - 1):
                if p[i] < p[i + 1]:
                    r = list(p)
                    r[i], r[i + 1] = r[i + 1], r[i]
                    if tuple(r) not in words:
                        words[tuple(r)] = words[p] + [i]
                        new.append(tuple(r))
        front = new
    num, den = s.zeros(*one.shape), s.zeros(*one.shape)
    for w in words.values():
        left, right = one, one
        for i in w:
            left, right = left * gens[i], gens[i] * right
        num, den = num + left * x * right, den + left * right
    return simp(num * simp(den).inv())


def main() -> None:
    c, one = F_CROSS, s.eye(4)
    mixed = (c + c.inv()) / 2
    assert same(c * c, h * c + one)
    assert same(mixed * mixed, (two / 2) ** 2 * one)
    assert [c[i, i] for i in range(4)] == [q, 0, h, q]
    print("pair: equal labels q, mixed labels 0 and h with mean h/2; (mixed letter)^2 = ([2]/2)^2")
    assert same(average([c], c, one), c)
    print("two strands: the average of the crossing is the crossing")

    a = s.Matrix([[q, 1], [0, -1 / q]])
    b = s.Matrix([[-1 / q, 0], [1, q]])
    assert same(a * b * a, b * a * b)
    for x in (a, b):
        assert same(average([a, b], x, s.eye(2)), h / 2 * s.eye(2))
    for v in (q, -1 / q):
        m = s.Matrix([[v]])
        assert same(average([m, m], m, s.eye(1)), m)
    print("three strands: (3) -> q, (2,1) -> h/2, (1,1,1) -> -1/q")

    at = {q: s.Rational(3, 2)}
    c4, i2 = c.subs(at), s.eye(2)
    g = [K(c4, s.eye(4)), K(K(i2, c4), i2), K(s.eye(4), c4)]
    got = average(g, g[0], s.eye(16)).eigenvals()
    want = {(h / 2 + s.Rational(2 * k, 12) * two / 2).subs(at): d for k, d in ((6, 5), (2, 9), (0, 2))}
    assert got == want, (got, want)
    print("four strands, shapes (4), (3,1), (2,2): h/2 + r[2]/2 with r = 1, 1/3, 0")

    x, y = K(c, i2), K(i2, c)
    bad = []
    for e in itertools.product((1, -1), repeat=3):
        p = lambda m, k: m if k == 1 else m.inv()  # noqa: E731
        if not same(p(x, e[0]) * p(y, e[1]) * p(x, e[2]), p(y, e[2]) * p(x, e[1]) * p(y, e[0])):
            bad.append(e)
    assert bad == [(1, -1, 1), (-1, 1, -1)]
    print("signs: the braid relation fails only for + - + and - + -")


if __name__ == "__main__":
    main()
