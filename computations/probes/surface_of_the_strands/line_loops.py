"""The loops of Bring's surface that belong to the line, in exact arithmetic.

Bring's map: darts = S_5, a of order 2, b of order 4, a*b of order 5; S_5 acts on the other side.
H = H^1(B; Z) (the same lattice as the loops, by duality), with the S_5-invariant alternating
form of determinant 1. The line is the sublattice where S_3 x S_2 acts by the sign.
Then the quotient curve that belongs to it, from the normal form of the note (h = 1, s = v^2).
"""
from fractions import Fraction as F
from itertools import permutations, product
from math import gcd

G = list(permutations(range(5)))


def mul(x, y):
    return tuple(x[y[i]] for i in range(5))


E0 = tuple(range(5))


def order(x):
    n, y = 1, x
    while y != E0:
        y, n = mul(y, x), n + 1
    return n


def sgn(x):
    return (-1) ** sum(x[i] > x[j] for i in range(5) for j in range(i + 1, 5))


def generates(a, b):
    seen, todo = {E0}, [E0]
    while todo:
        x = todo.pop()
        for g in (a, b):
            y = mul(x, g)
            if y not in seen:
                seen.add(y)
                todo.append(y)
    return len(seen) == 120


a, b = next((a, b) for a, b in product(G, G)
            if order(a) == 2 and order(b) == 4 and order(mul(a, b)) == 5 and generates(a, b))


def orbit(x, g):
    o, y = [x], mul(x, g)
    while y != x:
        o.append(y)
        y = mul(y, g)
    return o


vertex = {}
for x in G:
    if x not in vertex:
        n = len(set(vertex.values()))
        for y in orbit(x, b):
            vertex[y] = n
edge = {}
for x in G:  # dart -> (edge number, direction)
    if x not in edge:
        n = len(edge) // 2
        edge[x], edge[mul(x, a)] = (n, 1), (n, -1)
NV, NE = 30, 60
tail, head = [0] * NE, [0] * NE
for x, (e, s) in edge.items():
    if s == 1:
        tail[e], head[e] = vertex[x], vertex[mul(x, a)]
faces, seen = [], set()
ab = mul(a, b)
for x in G:
    if x not in seen:
        o = orbit(x, ab)
        seen.update(o)
        row = [0] * NE
        for y in o:
            row[edge[y][0]] += edge[y][1]
        faces.append(row)
assert NV - NE + len(faces) == -6

# spanning tree
parent, seen_v, tree = {}, {0}, []
grew = True
while grew:
    grew = False
    for e in range(NE):
        if (tail[e] in seen_v) != (head[e] in seen_v):
            new = head[e] if tail[e] in seen_v else tail[e]
            seen_v.add(new)
            tree.append((e, new))
            grew = True


def kernel(rows, n):
    """Basis of the integer kernel (saturated), by column operations."""
    U = [[int(i == j) for j in range(n)] for i in range(n)]  # columns as rows
    R = [[r[j] for r in rows] for j in range(n)]
    done = 0
    for k in range(len(rows)):
        while True:
            nz = [j for j in range(done, n) if R[j][k]]
            if len(nz) <= 1:
                break
            p = min(nz, key=lambda j: abs(R[j][k]))
            for j in nz:
                if j != p:
                    q = R[j][k] // R[p][k]
                    R[j] = [u - q * v for u, v in zip(R[j], R[p])]
                    U[j] = [u - q * v for u, v in zip(U[j], U[p])]
        if nz:
            p = nz[0]
            R[done], R[p], U[done], U[p] = R[p], R[done], U[p], U[done]
            done += 1
    return U[done:]


unit = [[int(i == e) for i in range(NE)] for e, _ in tree]
H = kernel(faces + unit, NE)  # closed cochains that vanish on the tree
assert len(H) == 8


def solve(rows, rhs):
    """Unique solution of an overdetermined consistent system over Q."""
    n = len(rows[0])
    M = [[F(v) for v in r] + [F(t)] for r, t in zip(rows, rhs)]
    for c in range(n):
        p = next(i for i in range(c, len(M)) if M[i][c])
        M[c], M[p] = M[p], M[c]
        M[c] = [v / M[c][c] for v in M[c]]
        for i in range(len(M)):
            if i != c and M[i][c]:
                f = M[i][c]
                M[i] = [u - f * v for u, v in zip(M[i], M[c])]
    assert all(not r[n] for r in M[n:])
    return [M[i][n] for i in range(n)]


def act(g):
    """Matrix of the pull-back by g on H."""
    image = {}
    for x, (e, s) in edge.items():
        if s == 1:
            image[e] = edge[mul(g, x)]
    cols = []
    for w in H:
        z = [w[image[e][0]] * image[e][1] for e in range(NE)]
        pot = {0: 0}
        for e, new in tree:
            pot[new] = pot[tail[e]] + z[e] if new == head[e] else pot[head[e]] - z[e]
        z = [z[e] - pot[head[e]] + pot[tail[e]] for e in range(NE)]
        c = solve([[h[e] for h in H] for e in range(NE)], z)
        assert all(v.denominator == 1 for v in c)
        cols.append([int(v) for v in c])
    return [[cols[j][i] for j in range(8)] for i in range(8)]


pairs = [(i, j) for i in range(8) for j in range(i + 1, 8)]


def invariant_form(mats):
    eqs = []
    for A in mats:
        for i, j in pairs:
            eqs.append([A[p][i] * A[q][j] - A[q][i] * A[p][j] - int((p, q) == (i, j))
                        for p, q in pairs])
    K = kernel(eqs, len(pairs))
    assert len(K) == 1, "the invariant alternating form is unique up to a factor"
    Q = [[0] * 8 for _ in range(8)]
    for (i, j), v in zip(pairs, K[0]):
        Q[i][j], Q[j][i] = v, -v
    return Q


def det(M):
    M, d = [[F(v) for v in r] for r in M], F(1)
    for c in range(len(M)):
        p = next(i for i in range(c, len(M)) if M[i][c])
        if p != c:
            M[c], M[p], d = M[p], M[c], -d
        d *= M[c][c]
        for i in range(c + 1, len(M)):
            f = M[i][c] / M[c][c]
            M[i] = [u - f * v for u, v in zip(M[i], M[c])]
    return d


t01, t12, t34 = (1, 0, 2, 3, 4), (0, 2, 1, 3, 4), (0, 1, 2, 4, 3)
mats = {g: act(g) for g in (t01, t12, t34, (1, 2, 3, 4, 0))}
Q = invariant_form(list(mats.values()))
assert det(Q) == 1


def sector(w_sign, v_sign):
    rows = []
    for g, c in ((t01, w_sign), (t12, w_sign), (t34, v_sign)):
        rows += [[mats[g][i][j] - c * int(i == j) for j in range(8)] for i in range(8)]
    B = kernel(rows, 8)
    assert len(B) == 2
    u, v = B
    return abs(sum(u[i] * Q[i][j] * v[j] for i in range(8) for j in range(8)))


line, weak = sector(-1, -1), sector(-1, 1)
print("intersection of the two loops: line", line, " V", weak)

# The curve y^2 = s * disc(W cubic), s = v^2, h = 1, on p_1 = p_2 = p_3 = 0.
# e2 = s + 5/12, p3(W_0) = -(35/36 + 5 s), disc = -4 e2^3 - 3 p3^2
def poly_mul(p, q):
    r = [F(0)] * (len(p) + len(q) - 1)
    for i, x in enumerate(p):
        for j, y in enumerate(q):
            r[i + j] += x * y
    return r


e2, p3 = [F(5, 12), F(1)], [-F(35, 36), F(-5)]
c3 = poly_mul(e2, poly_mul(e2, e2))
d3 = poly_mul(p3, p3) + [F(0)]
disc = [-4 * x - 3 * y for x, y in zip(c3, d3)]
e, d, c, bb, aa = [F(0)] + disc  # aa s^4 + bb s^3 + c s^2 + d s + e
I = 12 * aa * e - 3 * bb * d + c * c
J = 72 * aa * c * e + 9 * bb * c * d - 27 * aa * d * d - 27 * e * bb * bb - 2 * c ** 3
j = 1728 * 4 * I ** 3 / (4 * I ** 3 - J * J)
print("j of the line's curve:", j)
assert j == F(-121945, 32)
