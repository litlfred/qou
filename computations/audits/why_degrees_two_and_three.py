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


# 4. The figure of six faces and nine edges: which joints does each closing open, if it gets a value?
V, W = (0, 1), (2, 3, 4)
faces = [(v, w) for v in V for w in W]                    # the values that vanish; the other three do not
edges = {(k, l): tuple(sorted(set(range(5)) - set(k) - set(l))) for k, l in joints}
assert sorted(edges.values()) == [c for c in combinations(range(5), 2) if c != (0, 1)]


def glue(opened):
    """Spheres glued along the opened joints: pieces with their genus, and the joints left."""
    piece = {f: {f} for f in faces}
    for k, l in opened:
        if piece[k] is not piece[l]:
            piece[k] |= piece[l]
            for f in piece[k]:
                piece[f] = piece[k]
    parts = {frozenset(c) for c in piece.values()}
    genera = sorted(sum(k in c for k, _ in opened) - len(c) + 1 for c in parts)
    left = len(joints) - len(opened)
    return genera, left, sum(genera) + left - len(parts) + 1


by_V = [e for e, pair in edges.items() if not set(pair) & set(V)]      # x1 and x2 vanish at this joint
by_W = [e for e in edges if e not in by_V]                             # two of x3, x4, x5 vanish
print("opened by the closing of V:", len(by_V), " pieces, joints left, genus:", glue(by_V))
print("opened by the closing of W:", len(by_W), " pieces, joints left, genus:", glue(by_W))
assert glue(by_V) == ([0, 0, 0], 6, 4) and glue(by_W) == ([1, 1], 3, 4) and glue(list(joints)) == ([4], 0, 4)

# a real point of the pinched surface, with V and W not zero
x = (0, 1, 0, 1, -2)
assert sum(x) == x[0] * x[1] == x[2] * x[3] * x[4] == 0

# 5. Four of the nine joints whose loops do not cut the surface apart: trees on the six faces
trees = 0
for left in combinations(joints, 5):
    genera, _, _ = glue(list(left))
    trees += genera == [0]
print("ways to choose four such joints:", trees)
assert trees == 75
# general degrees: faces, joints
count = lambda d, e: (d * e, d * (d - 1) // 2 * e + d * e * (e - 1) // 2)
assert count(3, 2) == (6, 9)
print("all checks pass")
