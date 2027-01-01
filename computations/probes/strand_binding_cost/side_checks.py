#!/usr/bin/env python3
"""Exact checks of the side statements of the strand binding cost audit (sympy; no float64).
Written after strand_binding_cost_probe.py was run; these are checks of hand arguments, not new readings."""
import sys
from pathlib import Path

import sympy as sp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import strand_binding_cost_probe as P  # noqa: E402

q = P.q
qn = P.qn
zero = lambda e: sp.cancel(sp.together(e)) == 0

# 1. one crossing on two strands (closes to the unknot): x_1 = q^(2k) / ([k]^2 + q^(2k) - 1)
for k in (2, 3, 4, 5):
    D2, D11 = P.qdim((2,), k), P.qdim((1, 1), k)
    num = (D2 * q - D11 / q) ** 2
    den = qn(k) ** 2 * (D2 * q ** 2 + D11 / q ** 2)
    assert zero(num / den - q ** (2 * k) / (qn(k) ** 2 + q ** (2 * k) - 1))
print("1 stabilised unknot: pass (k = 2..5)")

# 2. (2,2) on four strands: 1 at k = 2, qdim S^2 at k = 3
assert zero(P.qdim((2, 2), 2) - 1) and zero(P.qdim((2, 2), 3) - P.qdim((2,), 3))
assert zero(P.qdim((2, 2), 3) - qn(3) * qn(4) / qn(2))
print("2 shape (2,2): pass")

# 3. K1 at k = 2: weight of each V_j over all pieces of S^p (x) Lambda^r, read at level p + r
def w(mu, k=2):
    return P.qdim(mu, k) / qn(k) ** sum(mu)
NMAX = 7
coef, signed = {}, {}
for p in range(0, NMAX + 2):
    for r in range(0, 3):
        if p + r == 0:
            continue
        hooks = []
        if p >= 1 and r <= 1:
            hooks.append((p,) + (1,) * r)          # (p, 1^r), at most two rows
        if r >= 1:
            hooks.append((p + 1,) + (1,) * (r - 1))
        for mu in hooks:
            j = mu[0] - (mu[1] if len(mu) > 1 else 0)
            coef[j] = coef.get(j, 0) + w(mu)
            signed[mu] = signed.get(mu, 0) + (-1) ** r
for j in range(1, NMAX - 1):
    assert zero(coef[j] - 2 * (1 + qn(2) ** -2) * w((j,)))
assert all(v == 0 for mu, v in signed.items() if sum(mu) <= NMAX)
print("3 K1 factor 2(1 + [2]^-2), K2 signed count 0: pass (j = 1..%d)" % (NMAX - 2))

# 4. slot: levels of the Verma module M(-rho) graded by K_2rho, sl2 and sl3; coefficient of x^2
t = sp.symbols("t", positive=True)
c2 = {}
for name, heights, lead in (("sl2", (1,), 1), ("sl3", (1, 1, 2), 4)):
    # character at K^n: q^(-lead n) / prod (1 - q^(-2 ht n)); normalised so that the coefficient of x is 1
    ch = lambda n: q ** (-lead * n) / sp.prod([1 - q ** (-2 * ht * n) for ht in heights])
    c2[name] = sp.factor(sp.cancel(ch(2) / ch(1) / 2))
assert zero(c2["sl2"] - 1 / (2 * qn(2))) and zero(c2["sl3"] - 1 / (2 * qn(2) * qn(4)))
# Molien / Frobenius route: E(x) = sum_j (x/h)^j / P_(S_j)(q^2); log coefficient at x^2 times h
h = q - 1 / q
e1, e2 = 1 / h, 1 / h ** 2 / (1 + q ** 2)
assert zero(h * (e2 - e1 ** 2 / 2) + 1 / (2 * qn(2)))
print("4 slot routes: sl2 Verma = Molien, sl3 Verma differs by 1/[4] at x^2: pass")

# 5. truncated slot = exterior states of a degree-k strand with r = 1
x = sp.symbols("x")
for k in (1, 2, 3, 4, 5):
    lhs = sp.expand(sp.prod([1 + x * q ** -(2 * m + 1) for m in range(k)]))
    binom = lambda i: sp.prod([qn(k - a) for a in range(i)]) / sp.prod([qn(a + 1) for a in range(i)])
    for i in range(k + 1):
        assert zero(lhs.coeff(x, i) - q ** (-k * i) * binom(i))
print("5 truncated slot: pass (k = 1..5)")

# 6. total weight of the one-row tower
for k in (2, 3, 4):
    N = 6
    tot = sp.prod([qn(k) / (qn(k) - q ** (k - 1 - 2 * i)) for i in range(k)])
    gen = 1
    for i in range(k):
        gen = sp.expand(gen * sum((x * q ** (k - 1 - 2 * i)) ** a for a in range(N)))
    for j in range(N):
        assert zero(sp.expand(gen).coeff(x, j) - P.qdim((j,) if j else (), k))
print("6 generating function of the one-row dimensions: pass (k = 2..4, j < 6)")

# 7. the degree two and three charts of StrandBindingCostDegreeThree.lean against the exact x_1 of the probe
h = q - 1 / q
w = h ** 4 * (h ** 2 + 3)
for k, M in ((2, qn(2)), (3, qn(2) * qn(4))):
    N, xG, xE = qn(k) ** 3, P.x_one(P.WORDS["G"], k)["x1"], P.x_one(P.WORDS["E"], k)["x1"]
    assert zero(xG * N * (2 * N - w * (4 - w) * M) - 2 * (N - w * M) ** 2)
    if k == 2:
        assert zero(xE * N - qn(4))
    else:
        D = qn(4) * qn(5) / qn(2)
        assert zero(xE * N * (q ** 6 * D + q ** -6) - (q ** 3 * D - q ** -3) ** 2)
print("7 Lean charts of E and G at degrees two and three: pass")
