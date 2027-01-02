#!/usr/bin/env python3
"""Checks for docs/audits/2027-01-02-why-the-closings-vanish.md. Exact arithmetic, no float.

Quantities of F that do not depend on the frame: s = x1+x2, p = x1 x2 on V; t = x3+x4+x5, e, c on W.
"""
from fractions import Fraction as Q
from itertools import combinations, product


def quantities(V, W, mul, add):
    s, p = add(V), mul(V[0], V[1])
    e = add([mul(W[0], W[1]), mul(W[0], W[2]), mul(W[1], W[2])])
    return s, p, add(W), e, mul(mul(W[0], W[1]), W[2])


# 1. Bring's surface in these quantities: with trace 0, p2 = 2 (s^2 - e - p) and p3 = 3 (c - s p + s e)
for x in product(range(-3, 4), repeat=4):
    x += (-sum(x),)
    s, p, t, e, c = quantities(x[:2], x[2:], lambda a, b: a * b, sum)
    assert t == -s and sum(a**2 for a in x) == 2 * (s * s - e - p)
    assert sum(a**3 for a in x) == 3 * (c - s * p + s * e)
    if s * s - e - p == 0:
        assert c - s * p + s * e == c - (s**3 - 2 * s * e)
print("Bring: p = s^2 - e, c = s^3 - 2 s e")


# 2. All rational relations of degree 1, 2, 3 between the quantities at the clock: x = the five fifth roots of 1
def mul(a, b):                       # Q[z]/(1+z+z^2+z^3+z^4), four coordinates
    r = [Q(0)] * 5
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            r[(i + j) % 5] += u * v
    return tuple(r[i] - r[4] for i in range(4))


def add(l):
    return tuple(sum(c) for c in zip(*l))


def null_space(vectors):
    """Rational relations between the given vectors, as a reduced basis."""
    m = [list(r) for r in zip(*vectors)]
    n, r, piv = len(vectors), 0, []
    for col in range(n):
        k = next((k for k in range(r, len(m)) if m[k][col]), None)
        if k is None:
            continue
        m[r], m[k] = m[k], m[r]
        m[r] = [v / m[r][col] for v in m[r]]
        m = [row if i == r else [a - row[col] * b for a, b in zip(row, m[r])] for i, row in enumerate(m)]
        piv.append(col)
        r += 1
    out = []
    for free in (c for c in range(n) if c not in piv):
        v = [Q(0)] * n
        v[free] = Q(1)
        for i, col in enumerate(piv):
            v[col] = -m[i][free]
        out.append(tuple(map(int, v)) if all(x.denominator == 1 for x in v) else tuple(v))
    return out


tick = [tuple(Q(int(i == j)) for j in range(4)) for i in range(4)] + [(Q(-1),) * 4]
seen = set()
for V in combinations(range(5), 2):
    W = [i for i in range(5) if i not in V]
    s, p, t, e, c = quantities([tick[i] for i in V], [tick[i] for i in W], mul, add)
    s2 = mul(s, s)
    seen.add((tuple(null_space([s, t])), tuple(null_space([s2, p, e])),
              tuple(null_space([mul(s2, s), mul(s, p), mul(s, e), c]))))
assert len(seen) == 1                # the same for all ten ways to give two ticks to V
one, two, three = seen.pop()
print("degree 1 (s, t):", one)
print("degree 2 (s^2, p, e):", two)
print("degree 3 (s^3, s p, s e, c):", three)
assert one == ((1, 1),) or one == ((-1, 1),) or len(one) == 1
assert len(two) == 1 and len(three) == 2
rel = lambda r: [v * (1 if r[-1] > 0 else -1) for v in r]
assert rel(two[0]) == [-1, 1, 1]     # p = s^2 - e: Bring
# the cubics: c - s p + s e, and s times the quadric
span = lambda vs: len(vs) - len(null_space([tuple(map(Q, v)) for v in vs]))
assert span(list(three) + [(0, -1, 1, 1), (-1, 1, 1, 0)]) == 2
print("so the rational relations up to degree 3 at the clock are those of Bring's surface, and no others")
print("all checks pass")
