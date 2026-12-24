"""Exact spectrum of the discrete Laplacian on Bring's {5,4} map (level 0 of the tower).

Same map as Lean QOU.BringRegularMap: darts = S5, vertex rotation S = (1 2 3 4),
edge involution A = (0 1). Vertices = cosets g<S> (30), edges = {g, gA} (60), faces = g<SA> (24).
Computes the vertex (graph) Laplacian L0 = 4 I - Adj and the face (dual) Laplacian exactly,
their characteristic polynomials, and the S5-isotypic split via the permutation character.
Run: python3 -I level0.py
"""
from itertools import permutations
from sympy import Matrix, symbols, factor, Rational, eye
P = list(permutations(range(5)))
def mul(a, b): return tuple(a[b[i]] for i in range(5))  # (a*b)(i) = a(b(i))
def cyc(*c):
    p = list(range(5))
    for i in range(len(c)): p[c[i]] = c[(i + 1) % len(c)]
    return tuple(p)
S = cyc(1, 2, 3, 4); A = cyc(0, 1); SA = mul(S, A)
def coset(g, h):
    out, x = set(), g
    while True:
        out.add(x); x = mul(x, h)
        if x == g: return frozenset(out)
V = sorted({coset(g, S) for g in P}, key=sorted); F = sorted({coset(g, SA) for g in P}, key=sorted)
vi = {c: i for i, c in enumerate(V)}; fi = {c: i for i, c in enumerate(F)}
def vof(g): return vi[coset(g, S)]
def fof(g): return fi[coset(g, SA)]
assert (len(V), len(F)) == (30, 24)
n = len(V); Adj = [[0]*n for _ in range(n)]
for g in P: Adj[vof(g)][vof(mul(g, A))] += 1
L0 = Matrix(n, n, lambda i, j: (4 if i == j else 0) - Adj[i][j])
# dual graph: faces adjacent across edges (dart g and gA lie in faces of g and gA)
m = len(F); Ad = [[0]*m for _ in range(m)]
for g in P: Ad[fof(g)][fof(mul(g, A))] += 1
L2 = Matrix(m, m, lambda i, j: (5 if i == j else 0) - Ad[i][j])
x = symbols('x')
print("vertex Laplacian (30x30), degree 4, char poly:", factor(L0.charpoly(x).as_expr()))
print("face (dual) Laplacian (24x24), degree 5, char poly:", factor(L2.charpoly(x).as_expr()))
# S5 isotypic split of C^V: permutation character on vertices, by conjugacy class
from collections import Counter
def ctype(p):
    seen, t = set(), []
    for i in range(5):
        if i in seen: continue
        l, j = 0, i
        while j not in seen: seen.add(j); j = p[j]; l += 1
        t.append(l)
    return tuple(sorted(t, reverse=True))
fixV = Counter(); cls = Counter()
for g in P:
    t = ctype(g); cls[t] += 1
    fixV[t] += sum(1 for c in V if frozenset(mul(g, y) for y in c) == c)
print("class sizes:", dict(cls)); print("perm-char on vertices (sum over class):", {k: fixV[k]//cls[k] for k in cls})

# ---- export adjacency lists for the Lean certificate ----
if __name__ == "__main__":
    import json, sys
    nbrV = [sorted(j for j in range(n) for _ in range(Adj[i][j])) for i in range(n)]
    nbrF = [sorted(j for j in range(m) for _ in range(Ad[i][j])) for i in range(m)]
    json.dump({"vertex_neighbours": nbrV, "face_neighbours": nbrF}, open("level0-adjacency.json", "w"))
    tr = lambda M, k: (M**k).trace()
    print("tr L0^k, k=0..6:", [tr(L0, k) for k in range(7)])
    print("tr L2^k, k=0..6:", [tr(L2, k) for k in range(7)])
