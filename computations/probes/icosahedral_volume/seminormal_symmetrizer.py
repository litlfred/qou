"""Does a positive diagonal symmetrizer G exist for the square-root-free seminormal form?

Entry rules copied from HeckeTemperleyLieb/SeminormalRep.lean (genMat): column T, row T';
diagonal a(d) with d = axialDist T k = content(k+1) - content(k), a(d) = (q - 1/q)/(1 - q^(-2d));
off-diagonal at row swap(T) equal to offDiag(d) = 1 + a(d) a(-d) if d < 0 else 1.
Condition: G M_k = M_k^T G for every k, i.e. g[T'] M[T',T] = g[T] M[T,T'].
Exact rationals; shapes of n = 2..7; q in {3/2, 2, 5}. Also checks (M - q)(M + 1/q) = 0.
Run: python3 computations/probes/icosahedral_volume/seminormal_symmetrizer.py
"""
from fractions import Fraction as Fr
from itertools import permutations

def partitions(n, m=None):
    m = n if m is None else m
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k): yield (k,) + p

def syts(shape):
    n = sum(shape); cells = [(i, j) for i, r in enumerate(shape) for j in range(r)]
    out = []
    def rec(T, k):
        if k > n: out.append(dict(T)); return
        for (i, j) in cells:
            if (i, j) in T.values(): continue
            if j > 0 and (i, j - 1) not in T.values(): continue
            if i > 0 and (i - 1, j) not in T.values(): continue
            T[k] = (i, j); rec(T, k + 1); del T[k]
    rec({}, 1); return out

def a(q, d): return (q - 1 / q) / (1 - q ** (-2 * d))
def content(c): return c[1] - c[0]

def check(shape, q):
    Ts = syts(shape); idx = {tuple(sorted(T.items())): i for i, T in enumerate(Ts)}
    N = len(Ts); n = sum(shape); edges = []
    for k in range(1, n):
        M = [[Fr(0)] * N for _ in range(N)]
        for c, T in enumerate(Ts):
            d = content(T[k + 1]) - content(T[k]); M[c][c] = a(q, d)
            if T[k][0] != T[k + 1][0] and T[k][1] != T[k + 1][1]:
                S = dict(T); S[k], S[k + 1] = T[k + 1], T[k]
                r = idx[tuple(sorted(S.items()))]
                M[r][c] = 1 + a(q, d) * a(q, -d) if d < 0 else Fr(1)
        for i in range(N):  # quadratic relation
            for j in range(N):
                s = sum((M[i][l] - (q if i == l else 0)) * (M[l][j] + (1 / q if l == j else 0)) for l in range(N))
                assert s == 0, (shape, k)
        for i in range(N):
            for j in range(N):
                if i != j and M[i][j] != 0: edges.append((i, j, M[i][j], M[j][i]))
    g = {0: Fr(1)}; changed = True
    while changed:
        changed = False
        for i, j, mij, mji in edges:  # g_i M_ij = g_j M_ji
            if j in g and i not in g: g[i] = g[j] * mji / mij; changed = True
            if i in g and j not in g: g[j] = g[i] * mij / mji; changed = True
    assert len(g) == N
    ok = all(g[i] * mij == g[j] * mji for i, j, mij, mji in edges)
    return N, ok, all(v > 0 for v in g.values())

for q in [Fr(3, 2), Fr(2), Fr(5)]:
    bad = []
    for n in range(2, 8):
        for sh in partitions(n):
            N, ok, pos = check(sh, q)
            if not (ok and pos): bad.append((sh, ok, pos))
    print('q =', q, 'all shapes n<=7: consistent and positive' if not bad else bad)
