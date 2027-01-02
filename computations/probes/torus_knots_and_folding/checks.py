"""Exact checks for docs/audits/2027-01-02-torus-knots-and-tetrahedral-folding.md (integers only)."""
from itertools import combinations
from collections import Counter, defaultdict
from fractions import Fraction
V, W = ["v1", "v2"], ["w1", "w2", "w3"]
ALL = V + W
E10 = [frozenset(p) for p in combinations(ALL, 2)]
E9 = [e for e in E10 if e != frozenset(V)]
two = [set(ALL) - {v} for v in V]
three = [set(ALL) - {w} for w in W]
for name, E, T in (("two", E9, two), ("three", E10, three)):
    inc = Counter(sum(e <= t for t in T) for e in E)
    print(name, "tetrahedra: edges", len(E), "| number of tetrahedra at an edge -> edges", dict(inc), "| sum", sum(k * v for k, v in inc.items()))

def walks(E, start):
    adj = defaultdict(list)
    for i, e in enumerate(E):
        a, b = tuple(e); adj[a].append((b, i)); adj[b].append((a, i))
    ends = Counter()
    def go(x, used, n):
        if n == len(E): ends[x] += 1; return
        for y, i in adj[x]:
            if not used >> i & 1: go(y, used | 1 << i, n + 1)
    go(start, 0, 0); return dict(ends)
for s in ("v1", "w1"): print("walks from", s, "9 edges:", walks(E9, s), "10 edges:", walks(E10, s))

def trees(E):
    n = len(ALL); L = [[Fraction(0)] * n for _ in ALL]
    for e in E:
        a, b = (ALL.index(x) for x in e)
        L[a][a] += 1; L[b][b] += 1; L[a][b] -= 1; L[b][a] -= 1
    M = [r[1:] for r in L[1:]]; d = Fraction(1)
    for i in range(n - 1):
        d *= M[i][i]
        for j in range(i + 1, n - 1):
            f = M[j][i] / M[i][i]; M[j] = [x - f * y for x, y in zip(M[j], M[i])]
    return d
print("spanning trees, 9 edges:", trees(E9), "(determinant of T(2,9): 9)")

def medial_components(n, rot):  # rot: planar rotation system, vertex -> cyclic neighbours
    # straight-ahead walks of the medial graph: alternate left and right turns
    darts = {(a, b) for a in rot for b in rot[a]}; todo = {(d, s) for d in darts for s in (1, -1)}; c = 0
    while todo:
        st = cur = next(iter(todo)); c += 1
        while True:
            todo.discard(cur); (a, b), s = cur
            r = rot[b]; nxt = ((b, r[(r.index(a) + s) % len(r)]), -s); cur = nxt
            if cur == st: break
    return c
rot = {"v1": ["w1", "w2", "w3"], "v2": ["w3", "w2", "w1"], "w1": ["v1", "w3", "v2", "w2"], "w2": ["v1", "w1", "v2", "w3"], "w3": ["v1", "w2", "v2", "w1"]}
faces = 0; D = {(a, b) for a in rot for b in rot[a]}
while D:
    d = s = next(iter(D)); faces += 1
    while True:
        D.discard(d); a, b = d; r = rot[b]; d = (b, r[(r.index(a) + 1) % len(r)])
        if d == s: break
print("planar check, faces:", faces, "(6 needed) | directed components of the medial link:", medial_components(5, rot))

# degrees d, e: facets omitting a letter of V (d of them) or of W (e of them)
print("degrees with edges = crossings on both sides:", [(d, e) for d in range(2, 30) for e in range(2, 30) if
      len([1 for p in combinations(range(d + e), 2) if any(not(k in p) for k in range(d))]) == (d - 1) * e * e
      and len([1 for p in combinations(range(d + e), 2) if any(not(k in p) for k in range(d, d + e))]) == (e - 1) * (d + e)])
print("self-crossing of L^n equal to q: n*n = 30 ->", [n for n in range(40) if n * n == 30], "; electric k/3: k*k = 12 ->", [k for k in range(40) if k * k == 12])

# strand = corner: permutations of five strands in which every pair (or all but one) crosses once
from itertools import permutations
def cyc(p):
    left, n = set(range(len(p))), 0
    while left:
        x = s = left.pop(); n += 1
        while p[x] != s: x = p[x]; left.discard(x)
    return n
for c in (10, 9):
    P = [p for p in permutations(range(5)) if sum(p[i] > p[j] for i, j in combinations(range(5), 2)) == c]
    print("strand = corner,", c, "crossings:", len(P), "permutation(s), components of the closure", sorted({cyc(p) for p in P}))

# pentagon of the tetrahedron index, exact series in h = q^(1/2)
O = 24
def mul(a, b):
    r = defaultdict(int)
    for i, x in a.items():
        for j, y in b.items():
            if i + j <= O: r[i + j] += x * y
    return r
inv = [{0: 1}]
for n in range(1, 40):
    g = {2 * n * k: 1 for k in range(0, O // n + 40)}
    r = defaultdict(int)
    for i, x in inv[-1].items():
        for j, y in g.items():
            if i + j <= 90: r[i + j] += x * y
    inv.append(dict(r))
def I(m, e):
    r = defaultdict(int)
    for n in range(max(0, -e), 30):
        s = n * (n + 1) - (2 * n + e) * m
        if s > 90: continue
        for i, x in inv[n].items():
            for j, y in inv[n + e].items():
                if s + i + j <= 60: r[s + i + j] += (-1) ** n * x * y
    return {k: v for k, v in r.items() if v}
def clean(a): return {k: v for k, v in a.items() if v and k <= 12}
ok = 0
for m1 in range(-1, 2):
    for m2 in range(-1, 2):
        for e1 in range(-1, 2):
            for e2 in range(-1, 2):
                l = clean(mul(I(m1 - e2, e1), I(m2 - e1, e2))); r = defaultdict(int)
                for e3 in range(-14, 15):
                    for k, v in mul(mul(I(m1, e1 + e3), I(m2, e2 + e3)), I(m1 + m2, e3)).items(): r[k + 2 * e3] += v
                assert l == clean(r), (m1, m2, e1, e2, l, clean(r)); ok += 1
print("pentagon of the tetrahedron index, through q^6:", ok, "cases agree; I(0,0) starts", sorted(I(0, 0).items())[:5])
