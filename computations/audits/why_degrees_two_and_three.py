"""Checks for docs/audits/2027-01-02-why-degrees-two-and-three.md. Exact, no measured value."""
from itertools import combinations, product
from math import prod


def data(total, least=2):
    """Lists of strand degrees d >= 2 with the sum of (d - 1) equal to `total`."""
    if total == 0:
        yield ()
    for d in range(least, total + 2):
        for rest in data(total - d + 1, d):
            yield (d,) + rest


# 1. One condition for the line (degree 1) and one of degree d for each strand
for ds in data(3):
    N, degrees = sum(ds), (1,) + ds
    assert N - 1 - len(degrees) == 1 and sum(degrees) - N == 1
    print("degrees", ds, " values", N, " genus", 1 + prod(ds) // 2)
assert sorted(data(3)) == [(2, 2, 2), (2, 3), (4,)]

# 2. The closings taken literally: x1+...+x5 = 0, x1 x2 = 0, x3 x4 x5 = 0. Points over F_7.
p = 7
points = {x for x in product(range(p), repeat=5) if any(x) and next(c for c in x if c) == 1
          and sum(x) % p == 0 and x[0] * x[1] % p == 0 and x[2] * x[3] * x[4] % p == 0}
lines = {(v, w): {x for x in points if x[v] == x[w] == 0} for v in (0, 1) for w in (2, 3, 4)}
assert all(len(L) == p + 1 for L in lines.values()) and set().union(*lines.values()) == points
joints = {(k, l): lines[k] & lines[l] for k, l in combinations(lines, 2) if lines[k] & lines[l]}
assert all(len(j) == 1 for j in joints.values())
assert all(sum(x in L for L in lines.values()) <= 2 for x in points)
same_v = sum(k[0] == l[0] for k, l in joints)
print("lines", len(lines), " joints", len(joints), " of them with the same letter of V", same_v,
      " of W", len(joints) - same_v, " loops", len(joints) - len(lines) + 1)
assert (len(lines), len(joints), same_v) == (6, 9, 6)
assert all(sum(k in pair for pair in joints) == 3 for k in lines)

# 3. A charge of both strands does not meet the conditions of degree 2 and 3
F = (3, 3, -2, -2, -2)
print("joint traces of the charge:", [sum(x ** k for x in F) for k in (1, 2, 3)])
print("all checks pass")
