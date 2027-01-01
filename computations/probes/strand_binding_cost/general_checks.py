#!/usr/bin/env python3
"""Exact checks of the hand statements in docs/audits/2027-01-01-general-binding-cost.md (sympy; no float64).
Checks of identities, not readings: nothing is compared with a measured value."""
import sys
from itertools import product
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))
import strand_binding_cost_probe as P  # noqa: E402

q, qn = P.q, P.qn
zero = lambda e: sp.cancel(sp.together(e)) == 0
s = sp.symbols("s")
NMAX = 6


def shapes(n, rows):
    return [m for m in product(range(n, -1, -1), repeat=rows)
            if sum(m) == n and all(a >= b for a, b in zip(m, m[1:]))]


def coeffs(expr):
    """Coefficients of s^0..s^NMAX of a product of factors 1/(1 - a s^e), given as (a, e), or (1 - a s^e), (a, -e)."""
    c = [sp.Integer(1)] + [sp.Integer(0)] * NMAX
    for a, e in expr:
        if e > 0:
            for n in range(e, NMAX + 1):
                c[n] = sp.cancel(c[n] + a * c[n - e])
        else:
            for n in range(NMAX, -e - 1, -1):
                c[n] = sp.cancel(c[n] - a * c[n + e])
    return c


# 1. total weights, graded by the number of boxes: one row, and all shapes with at most k - 1 rows
for k in (2, 3):
    y = [q ** (k - 1 - 2 * i) for i in range(k)]
    one = coeffs([(a, 1) for a in y])
    allk = coeffs([(a, 1) for a in y] + [(y[i] * y[j], 2) for i in range(k) for j in range(i + 1, k)] + [(1, -k)])
    for n in range(NMAX + 1):
        assert zero(one[n] - P.qdim((n,) if n else (), k))
        tot = sum(P.qdim(tuple(r for r in m if r), k) for m in shapes(n, k - 1))
        assert zero(allk[n] - tot), (k, n)
print("1 generating functions of the two colour rules (k = 2, 3; up to %d boxes): pass" % NMAX)

# 2. the weight of the dual strand, read from Y and read from Y*: they agree only at [k] = 1 or k = 2
for k in (2, 3, 4):
    d = P.qdim((1,) * (k - 1), k)
    assert zero(d - qn(k))
    ratio = sp.cancel((d / qn(k) ** (k - 1)) / (d / qn(k)))
    assert zero(ratio - qn(k) ** (2 - k))
print("2 weight of the dual strand, [k]^(2-k) times its weight read from itself: pass")

# 3. first coefficient of the slot: 1 for the full slot, 1 - q^(-2k) for the slot cut after k levels
for k in (1, 2, 3, 4):
    assert zero((q - 1 / q) * sum(q ** -(2 * m + 1) for m in range(k)) - (1 - q ** (-2 * k)))
print("3 first slot coefficient of the cut slot, 1 - q^(-2k): pass")

# 4. degree three, two labels: D(a,b) from (1 - z1 z2) H(z1) H(z2); dimension of V_(a,b) is that of its dual V_(b,a)
dim3 = lambda *m: P.qdim(tuple(r for r in m if r), 3) if any(m) else sp.Integer(1)
S3 = dim3
for a in range(4):
    for b in range(4):
        d = dim3(a + b, b)
        assert zero(d - (S3(a) * S3(b) - (S3(a - 1) * S3(b - 1) if a and b else 0)))
        assert zero(d - dim3(a + b, a))
print("4 two labels at degree three, Pluecker term and duality: pass")

# 5. mirror: x_1(1/q) = x_1(q) for G = (s0 s1^-1)^3 at k = 2, 3; for E = s0 s1 s0 at k = 2 only
res = {(w, k): zero(x.subs(q, 1 / q) - x) for w in "GE" for k in (2, 3) for x in [P.x_one(P.WORDS[w], k)["x1"]]}
assert res == {("G", 2): True, ("G", 3): True, ("E", 2): True, ("E", 3): False}
print("5 mirror invariance of x_1:", res)

# 6. Verma slot of sl_k at -rho graded by K_2rho: level sum times prod over positive roots of (q^ht - q^-ht) is 1
for k in (2, 3, 4, 5):
    hts = [j - i for i in range(k) for j in range(i + 1, k)]
    lead = q ** -sum(hts)                          # (2 rho, rho) = sum of the heights
    levels = lead / sp.prod([1 - q ** (-2 * m) for m in hts])
    assert zero(levels * sp.prod([q ** m - q ** -m for m in hts]) - 1)
    c2 = lambda n: 1 / sp.prod([q ** (n * m) - q ** (-n * m) for m in hts])
    target = sp.prod([(q ** m + q ** -m) for m in hts])
    assert zero(c2(1) / c2(2) - target)
print("6 Verma slot, first coefficient 1 with the Weyl denominator as prefactor; second power sum 1/prod(q^ht + q^-ht): pass")

# 7. crossing of S^j Y with itself on V_(j+s, j-s): exponent of q is s(s+1) - j, so one column less is a factor -1/q
j, s = sp.symbols("j s")
content2 = lambda a, b: a * (a - 1) / 2 + b * (b - 1) / 2 - b
assert sp.expand(content2(j + s, j - s) - j * (j - 1) - (s * (s + 1) - j)) == 0
eig = lambda j_, s_: (-1) ** (j_ - s_) * q ** (s_ * (s_ + 1) - j_)
assert (eig(1, 1), eig(1, 0)) == (q, -1 / q)
assert all(zero(eig(a, b) + eig(a - 1, b) / q) for a in range(1, 6) for b in range(a))
print("7 crossing eigenvalues and column removal factor -1/q: pass")
