"""Exact checks for docs/audits/2027-01-02-least-action-and-pairs-of-strands.md."""
from fractions import Fraction as F
from itertools import combinations, product

def least(N, skip=None):
    """Shortest positive words in which every pair of strands crosses (the pair `skip` of start places must not cross)."""
    need = {p for p in combinations(range(N), 2)} - ({skip} if skip else set())
    level = {(tuple(range(N)), frozenset()): 1}; n = 0
    while True:
        hit = [(s, c) for s, c in level.items() if s[1] == need]
        if hit: return n, len(hit), sum(c for _, c in hit)
        new = {}
        for (p, seen), c in level.items():
            for i in range(N - 1):
                pr = tuple(sorted(p[i:i + 2]))
                if pr == skip: continue
                r = p[:i] + (p[i + 1], p[i]) + p[i + 2:]; k = (r, seen | {pr}); new[k] = new.get(k, 0) + c
        level = new; n += 1
for N in (3, 4, 5): print("N", N, "all pairs: length, end states, words", least(N))
print("N 5, pair left out:", {p: least(5, p)[0] for p in combinations(range(5), 2)})

def rank(M):
    M = [list(map(F, r)) for r in M]; r = 0
    for c in range(len(M[0]) if M else 0):
        p = next((i for i in range(r, len(M)) if M[i][c]), None)
        if p is None: continue
        M[r], M[p] = M[p], M[r]
        for i in range(len(M)):
            if i != r and M[i][c]:
                f = M[i][c] / M[r][c]; M[i] = [x - f * y for x, y in zip(M[i], M[r])]
        r += 1
    return r

# weights of pairs: V, W traceless parts plus kappa * Y Y'
def pair(d, e, k):
    Y = [F(1, d)] * d + [F(-1, e)] * e
    w = lambda i, j: (-F(1, d) if i < d and j < d else -F(1, e) if i >= d and j >= d else 0) + k * Y[i] * Y[j]
    return {w(i, j) for i, j in combinations(range(d + e), 2)}
print("one scale gives one weight -1/N for all pairs:", all(pair(d, e, F(d * e, d + e)) == {-F(1, d + e)} for d in range(2, 9) for e in range(2, 9)))
print("(2,3), kappa = 6/5:", pair(2, 3, F(6, 5)), "| kappa = 1:", pair(2, 3, F(1)))

# tetrahedron index: numbers on edges with sum 0 at every corner
def space(E, n): return len(E) - rank([[int(v in e) for e in E] for v in range(n)])
K4 = list(combinations(range(4), 2)); K5 = list(combinations(range(5), 2)); B = [e for e in K5 if e != (0, 1)]
print("dimensions: tetrahedron", space(K4, 4), "| 9 edges", space(B, 5), "| 10 edges", space(K5, 5))
def tets(leave):
    rows = []
    for o in leave:
        c = [x for x in range(5) if x != o]
        for pr in (((0, 1), (2, 3)), ((0, 2), (1, 3))):       # two free directions: minus the third pair
            d = {tuple(sorted((c[a], c[b]))): 1 for a, b in pr}
            for a, b in ((0, 3), (1, 2)): d[tuple(sorted((c[a], c[b])))] = -1
            rows.append([d.get(e, 0) for e in K5])
    return rows
print("from 2 tetrahedra: rank", rank(tets((0, 1))), "of 4 | from 3: rank", rank(tets((2, 3, 4))), "of 6; with tip edge 0:", 6 - rank([list(r) for r in zip(*tets((2, 3, 4)))]), "free sum")
T = tets((2, 3, 4)); cols = list(zip(*T)); print("conditions 'every edge 0' have a kernel of dimension", 6 - rank(cols))
