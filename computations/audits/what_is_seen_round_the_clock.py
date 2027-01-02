#!/usr/bin/env python3
"""Checks for docs/audits/2027-01-02-what-is-seen-round-the-clock.md. Exact arithmetic, no float."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import gcd, prod

D, E = 2, 3
N = D + E


# 1. Traces on the corners (i, j) and on the levels i + j, at the clock
def mul(a, b):                       # Z[z]/(1+z+z^2+z^3+z^4)
    r = [0] * N
    for i, u in enumerate(a):
        for j, v in enumerate(b):
            r[(i + j) % N] += u * v
    return tuple(r[i] - r[N - 1] for i in range(N - 1))


def tick(k):
    return tuple(int(k % N == i) - int(k % N == N - 1) for i in range(N - 1))


def level(ticks, k):                 # elementary symmetric polynomial of the ticks
    return tuple(map(sum, zip(*[tick(sum(c)) for c in combinations(ticks, k)])))


zero = (0,) * (N - 1)
for V in combinations(range(N), D):
    W = [i for i in range(N) if i not in V]
    corner = {(i, j): mul(level(V, i), level(W, j)) for i in range(D + 1) for j in range(E + 1)}
    assert all(c != zero for c in corner.values())
    total = [tuple(map(sum, zip(*[c for (i, j), c in corner.items() if i + j == k]))) for k in range(N + 1)]
    assert total[0] == total[N] == tick(0) and all(t == zero for t in total[1:N])
print("clock: every corner is seen, of the levels only 0 and", N)


# 2. What separates the corners: charge and twist. Exponents of q for one tick of the clock.
# The tick on Lambda^i of a strand of degree d is i (d-i) (d+1) / d, and the line adds h (charge)^2.
def casimir(n, k):                   # Lambda^k of the strand of degree n, determinant trivial
    return Q(k * (n - k) * (n + 1), n)


# h is fixed by the charged strands, which have d - 1/N and e - 1/N (note on the first common tick)
h = (D - Q(1, N) - casimir(D, 1)) / E**2
assert h == (E - Q(1, N) - casimir(E, 1)) / D**2 == Q(1, D * E * N)
classes = {}
for i, j in product(range(D + 1), range(E + 1)):
    c = E * i - D * j
    t = casimir(D, i) + casimir(E, j) + h * c * c
    k = i + j
    assert t == i * (D + 1 - i) + j * (E + 1 - j) - Q(k * k, N) and (c - E * k) % N == 0
    classes.setdefault((-t) % 1, []).append((k, (i, j), c, t))
for f, l in sorted(classes.items()):
    print("broken part of the tick", f, " levels", sorted({k for k, *_ in l}), " twists", [str(t) for *_, t in l])
assert {f: {k for k, *_ in l} for f, l in classes.items()} == {Q(0): {0, 5}, Q(1, 5): {1, 4}, Q(4, 5): {2, 3}}


# 3. Genus, if exactly one level besides the empty ones is seen
def genus(degrees, n=N):
    return 1 + prod(degrees) * (sum(degrees) - n) // 2


for free in range(1, N):
    d = [k for k in range(1, N) if k != free]
    print("seen level", free, " conditions", d, " arithmetic genus", genus(d))
assert [genus([k for k in range(1, N) if k != f]) for f in (4, 3, 2, 1)] == [4, 9, 19, 49]
# level 1: five points, each like six lines through a point, cut out by degrees 2 and 3 in space
delta = 2 * 3 * ((2 - 1) + (3 - 1)) // 2
assert delta == 9 and genus([2, 3, 4]) - 5 * delta == 4
# the same over F_p: all points with e2 = e3 = e4 = 0 and some x = 0 are the five corners
for p in (7, 11):
    e = lambda x, k: sum(prod(c) for c in combinations(x, k)) % p
    pts = [x for x in product(range(p), repeat=5) if any(x) and 0 in x and not (e(x, 2) or e(x, 3) or e(x, 4))]
    assert len(pts) == 5 * (p - 1) and all(sum(map(bool, x)) == 1 for x in pts)
# for a turn S1 says e5 = 1: five sheets over the surface, branched where one value is zero (30 points)
points = 5 * 6
g = 1 + (5 * (2 * 4 - 2) + points * 4) // 2
print("with e5 = 1:", g)
assert g == 76


# 4. The ladder of the first common tick: levels are q-binomials, positive for real q
def ladder(n, k):                    # e_k of 1, t, ..., t^(n-1), as {power: coefficient}
    out = {}
    for c in combinations(range(n), k):
        out[sum(c)] = out.get(sum(c), 0) + 1
    return out


for n in range(2, 9):
    for m in range(1, n + 1):        # t of order m: all levels 1..n-1 vanish only for m = n
        def at_root(poly):           # value is zero iff the folded coefficients are killed by the cyclotomic factor
            a = [0] * m
            for k, v in poly.items():
                a[k % m] += v
            for r in range(2, m + 1):        # multiply by the other cyclotomic factors: product of (1 - t^(m/r)), r prime
                if m % r == 0 and all(r % s for s in range(2, r)):
                    a = [a[k] - a[(k - m // r) % m] for k in range(m)]
            return not any(a)
        if m == 1:
            continue
        assert all(at_root(ladder(n, k)) for k in range(1, n)) == (m == n)
print("ladder of n: all levels between vanish exactly if the step is a primitive n-th root of one, n = 2..8")


# 5. Electric charge: the vacuum leaves one letter of V neutral. Charges times e: the other d-1 letters e, W -(d-1)
def neutral_levels(d, e):
    letters = [0] + [e] * (d - 1) + [-(d - 1)] * e
    assert sum(letters) == 0
    return {k for k in range(d + e + 1) if any(sum(c) == 0 for c in combinations(letters, k))}


print("levels with a neutral state, (2,3):", neutral_levels(2, 3), " (3,2):", neutral_levels(3, 2))
assert neutral_levels(2, 3) == {0, 1, 4, 5} and neutral_levels(3, 2) == {0, 1, 2, 3, 4, 5}
for d, e in product(range(2, 6), range(1, 7)):
    assert (neutral_levels(d, e) == {0, 1, d + e - 1, d + e}) == (gcd(d - 1, e) == 1)
# Nothing charged seen on any level: charged part = level minus its neutral states. Count points over F_13:
# x0 the neutral letter, x1 the charged one, x2..x4 on W. Six lines through (1,0,0,0,0), and with trace 0 six points
p = 13
e = lambda x, k: sum(prod(c) for c in combinations(x, k)) % p
found = [x for x in product(range(p), repeat=5)
         if not (x[1] + sum(x[2:])) % p and not e(x, 2) and not e(x, 3) and not (e(x, 4) - prod(x[1:])) % p]
assert len(found) == p + 6 * (p - 1) * p             # the line x1=..=x4=0, and six planes through it
assert len([x for x in found if sum(x) % p == 0 and any(x)]) == 6 * (p - 1)
print("nothing charged seen: six spheres through one point; with trace zero six points")
print("all checks pass")
