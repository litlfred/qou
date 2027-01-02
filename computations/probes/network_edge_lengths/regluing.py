"""Exact check (fractions only) of section 10, C1 and C2, of docs/audits/2027-01-02-where-a-length-enters.md.

Energy of a piecewise linear potential (p = 0) or of a field on the edges (p = 1, Whitney forms) on a
triangulated region: sum over simplices of volume times squared gradient / curvature. Inner unknowns are
eliminated. Question: does the energy, as a function of the outer values, change when the region is re-glued?
Volumes are left out by the common factor 1/d!. No measured value and no value of q enters.
"""
from fractions import Fraction as Fr
from itertools import combinations


def solve(A, B):
    """Solve A X = B with free unknowns set to 0. Raise if there is no solution."""
    n, m, k = len(A), len(A[0]), len(B[0])
    M = [list(map(Fr, A[i])) + list(map(Fr, B[i])) for i in range(n)]
    piv, r = [], 0
    for c in range(m):
        p = next((i for i in range(r, n) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        M[r] = [x / M[r][c] for x in M[r]]
        for i in range(n):
            if i != r and M[i][c] != 0:
                M[i] = [x - M[i][c] * y for x, y in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    if any(x != 0 for row in M[r:] for x in row):
        raise ValueError("no solution")
    X = [[Fr(0)] * k for _ in range(m)]
    for i, c in enumerate(piv):
        X[c] = M[i][m:]
    return X


def det(A):
    A, d = [list(map(Fr, r)) for r in A], Fr(1)
    for c in range(len(A)):
        p = next((i for i in range(c, len(A)) if A[i][c] != 0), None)
        if p is None:
            return Fr(0)
        if p != c:
            A[c], A[p], d = A[p], A[c], -d
        d *= A[c][c]
        for i in range(c + 1, len(A)):
            f = A[i][c] / A[c][c]
            A[i] = [x - f * y for x, y in zip(A[i], A[c])]
    return d


def grads(P, s):
    """Gradients of the barycentric coordinates of the simplex s, and its volume times d!."""
    d = len(s) - 1
    E = [[P[s[i]][j] - P[s[0]][j] for j in range(d)] for i in range(1, d + 1)]
    inv = solve(E, [[int(i == j) for j in range(d)] for i in range(d)])
    g = [[inv[j][i] for j in range(d)] for i in range(d)]
    return [[-sum(v[j] for v in g) for j in range(d)]] + g, abs(det(E))


def form(P, simplices, p, cells):
    """Gram matrix of the energy on the p-cochains, p = 0 or 1, indexed by `cells`."""
    ix = {c: i for i, c in enumerate(cells)}
    Q = [[Fr(0)] * len(cells) for _ in cells]
    for s in simplices:
        g, v = grads(P, s)
        dot = lambda a, b: sum(x * y for x, y in zip(g[a], g[b]))
        loc = list(combinations(range(len(s)), p + 1))
        for a in loc:
            for b in loc:
                w = dot(a[0], b[0]) if p == 0 else 4 * (
                    dot(a[0], b[0]) * dot(a[1], b[1]) - dot(a[0], b[1]) * dot(a[1], b[0]))
                Q[ix[tuple(s[i] for i in a)]][ix[tuple(s[i] for i in b)]] += v * w
    return Q


def reduced(P, simplices, p, outer):
    """Energy form on the outer cells after all inner cells are eliminated."""
    cells = sorted({c for s in simplices for c in combinations(s, p + 1)})
    inner = [c for c in cells if c not in outer]
    allc = list(outer) + inner
    Q, n = form(P, simplices, p, allc), len(outer)
    if not inner:
        return Q
    X = solve([r[n:] for r in Q[n:]], [r[:n] for r in Q[n:]])
    return [[Q[i][j] - sum(Q[i][n + k] * X[k][j] for k in range(len(inner))) for j in range(n)]
            for i in range(n)]


def rank(A):
    A, r = [list(a) for a in A], 0
    for c in range(len(A[0])):
        p = next((i for i in range(r, len(A)) if A[i][c] != 0), None)
        if p is None:
            continue
        A[r], A[p] = A[p], A[r]
        for i in range(r + 1, len(A)):
            f = A[i][c] / A[r][c]
            A[i] = [x - f * y for x, y in zip(A[i], A[r])]
        r += 1
    return r


def compare(name, P, one, two, p):
    c1 = {c for s in one for c in combinations(s, p + 1)}
    c2 = {c for s in two for c in combinations(s, p + 1)}
    outer = sorted(c1 & c2)
    vol = [sum(grads(P, s)[1] for s in t) for t in (one, two)]
    assert vol[0] == vol[1], "the two sides do not fill the same region"
    a, b = reduced(P, one, p, outer), reduced(P, two, p, outer)
    diff = [[x - y for x, y in zip(r, s)] for r, s in zip(a, b)]
    print(f"{name}: {'unchanged' if a == b else 'changed, rank of the difference ' + str(rank(diff))}")


if __name__ == "__main__":
    P3 = [(0, 0, 0), (5, 0, 1), (1, 6, 0), (1, 2, 7), (2, 2, 2)]
    compare("potential, 3 dim, one tetrahedron against four", P3, [(0, 1, 2, 3)],
            [t for t in combinations(range(5), 4) if 4 in t], 0)
    B3 = [(0, 0, 0), (6, 0, 0), (0, 7, 0), (1, 2, 5), (2, 1, -4)]
    compare("potential, 3 dim, two tetrahedra against three", B3, [(0, 1, 2, 3), (0, 1, 2, 4)],
            [(0, 1, 3, 4), (0, 2, 3, 4), (1, 2, 3, 4)], 0)
    P4 = [(0, 0, 0, 0), (7, 0, 1, 0), (0, 8, 0, 1), (1, 0, 9, 0), (0, 1, 1, 7), (1, 2, 2, 1)]
    compare("edge field, 4 dim, one 4-simplex against five", P4, [(0, 1, 2, 3, 4)],
            [s for s in combinations(range(6), 5) if 5 in s], 1)
    # two triangles through a common inner point: a + b + c and a' + b' + c' both proportional to it
    Q4 = [(6, 1, 0, 0), (-4, 5, 0, 1), (-1, -7, 1, 0), (0, 1, 5, 1), (1, 0, -4, 6), (0, 0, -2, -7)]
    left = [tuple(sorted((0, 1, 2) + t)) for t in combinations((3, 4, 5), 2)]
    right = [tuple(sorted((3, 4, 5) + t)) for t in combinations((0, 1, 2), 2)]
    compare("edge field, 4 dim, three 4-simplices against three", Q4, left, right, 1)
