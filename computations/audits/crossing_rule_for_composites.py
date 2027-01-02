#!/usr/bin/env python3
"""Exact checks for docs/audits/2027-01-02-one-crossing-rule.md (q = 3/2, rational numbers only).

  nucleon   nine crossings of two three-quark bodies, colour and label, against one crossing
  letters   a letter that is sigma on equal labels and sigma - k on unequal ones

Run: python3 computations/audits/crossing_rule_for_composites.py
"""
import itertools

import sympy as s

q = s.Rational(3, 2)
h = q - 1 / q
K = s.kronecker_product


def hecke(k):
    """The crossing of a strand of degree k: q on equal labels, h on one order of unequal ones."""
    m = s.zeros(k * k)
    for a, b in itertools.product(range(k), repeat=2):
        m[b * k + a, a * k + b] += q if a == b else 1
        if a > b:
            m[a * k + b, a * k + b] += h
    return m


def act(c, k, n, i, v):
    """Apply the crossing c at places i, i + 1 to the sparse vector v on n strands."""
    out = {}
    for w, x in v.items():
        col = w[i] * k + w[i + 1]
        for a, b in itertools.product(range(k), repeat=2):
            y = c[a * k + b, col]
            if y:
                u = w[:i] + (a, b) + w[i + 2:]
                out[u] = out.get(u, 0) + x * y
    return {w: x for w, x in out.items() if x}


def tensor(v, w):
    return {a + b: x * y for a, x in v.items() for b, y in w.items()}


def scale(v, c):
    return {a: x * c for a, x in v.items()}


def add(*vs):
    out = {}
    for v in vs:
        for a, x in v.items():
            out[a] = out.get(a, 0) + x
    return {a: x for a, x in out.items() if x}


NINE = [2, 3, 4, 1, 2, 3, 0, 1, 2]  # strands 0,1,2 pass strands 3,4,5


def body_crossing(c, k, v):
    for i in NINE:
        v = act(c, k, 6, i, v)
    return v


f, w = hecke(2), hecke(3)
for c, k in ((f, 2), (w, 3)):
    one = s.eye(k)
    assert c * c == h * c + s.eye(k * k)
    a, b = K(c, one), K(one, c)
    assert a * b * a == b * a * b

# label: the state x of a nucleon is x times the antisymmetric pair
pair = {(0, 1): s.Integer(1), (1, 0): -q}
if scale(pair, -1 / q) != act(f, 2, 2, 0, pair):
    pair = {(0, 1): s.Integer(1), (1, 0): -1 / q}
assert act(f, 2, 2, 0, pair) == scale(pair, -1 / q)
N = [tensor({(x,): s.Integer(1)}, pair) for x in (0, 1)]
for x, y in itertools.product(range(2), repeat=2):
    got = body_crossing(f, 2, tensor(N[x], N[y]))
    want = add(*[scale(tensor(N[a], N[b]), q**4 * f[2 * a + b, 2 * x + y])
                 for a, b in itertools.product(range(2), repeat=2)])
    assert got == want
print("label:  nine crossings of two nucleon states = q^4 * one crossing, for pp, pn, np, nn")

# colour: the antisymmetric state of three strands
for r in (-q, -1 / q):
    sing = {p: r ** sum(p[i] > p[j] for i in range(3) for j in range(i + 1, 3))
            for p in itertools.permutations(range(3))}
    if all(act(w, 3, 3, i, sing) == scale(sing, -1 / q) for i in (0, 1)):
        break
else:
    raise AssertionError("no antisymmetric state")
two = tensor(sing, sing)
assert body_crossing(w, 3, two) == scale(two, q**3)
print("colour: nine crossings of two singlets = the number q^3")

# letters that depend on the pair
k = s.symbols("k")
unlike, raising = s.diag(0, 1, 1, 0), s.Matrix([[0, 1], [0, 0]])
m = f - k * unlike
a, b = K(m, s.eye(2)), K(s.eye(2), m)
defect = (a * b * a - b * a * b).applyfunc(s.factor)
vals = [e for e in defect if e != 0]
roots = set.intersection(*[set(s.solve(e, k)) for e in vals])
assert roots == {0}
print("letter sigma - k on unequal labels: braid relation only for k = 0")
# the operator that turns label 1 into label 0, in the coproduct that commutes with the crossing
Kq = s.diag(q, 1 / q)
ok = [E for E in (K(raising, s.eye(2)) + K(Kq, raising), K(raising, s.eye(2)) + K(Kq**-1, raising),
                  K(raising, Kq) + K(s.eye(2), raising), K(raising, Kq**-1) + K(s.eye(2), raising))
      if E * f == f * E]
assert ok
for E in ok:
    bad = [e for e in (E * m - m * E).applyfunc(s.factor) if e != 0]
    assert bad and set.intersection(*[set(s.solve(e, k)) for e in bad]) == {0}
print("it commutes with turning a neutron into a proton only for k = 0")
