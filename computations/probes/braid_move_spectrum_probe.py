"""Exact (Fraction) checks of how network moves act on the Laplacian spectrum. No floats.

 B1  rank-one edge change c -> c+d:  det(L'-t) = det(L-t)(1 + d b^T (L-t)^-1 b); trace shifts by 2d
 B2  eigenvalue interlacing for d>0 (counting function: N_L(t)-1 <= N_L'(t) <= N_L(t))
 B3  Y-Delta: tree weight tau(Y+H) = (a+b+c) tau(Delta+H), Delta weight = c_i c_j / (a+b+c)
 B4  series: tau(two edges c1,c2 in series + H) = (c1+c2) tau(single c1c2/(c1+c2) + H)
 B5  Schur interlacing on a grounded graph: N_L(t) >= N_S(t) >= N_L(t) - n_I  for all tested t
 (N_M(t) = number of eigenvalues of M below t, exact via LDL inertia.)
"""
from fractions import Fraction as F
import random

def lap(n, w):
    L = [[F(0)] * n for _ in range(n)]
    for (i, j), x in w.items():
        L[i][i] += x; L[j][j] += x; L[i][j] -= x; L[j][i] -= x
    return L

def det(M):
    M = [r[:] for r in M]; n = len(M); d = F(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return F(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            for k in range(c, n): M[r][k] -= f * M[c][k]
    return d

def solve(M, b):
    n = len(M); A = [M[i][:] + [b[i]] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[p] = A[p], A[c]
        for r in range(n):
            if r != c:
                f = A[r][c] / A[c][c]
                for k in range(c, n + 1): A[r][k] -= f * A[c][k]
    return [A[i][n] / A[i][i] for i in range(n)]

def shift(M, t): return [[M[i][j] - (t if i == j else 0) for j in range(len(M))] for i in range(len(M))]

def count_below(M, t):
    """# eigenvalues < t via LDL^T of M - tI; None if a zero pivot occurs."""
    A = shift(M, t); n = len(A); neg = 0
    for c in range(n):
        if A[c][c] == 0: return None
        if A[c][c] < 0: neg += 1
        for r in range(c + 1, n):
            f = A[r][c] / A[c][c]
            for k in range(c, n): A[r][k] -= f * A[c][k]
    return neg

def tau(n, w):  # weighted spanning-tree count = reduced determinant
    L = lap(n, w); return det([r[1:] for r in L[1:]])

random.seed(11)
rr = lambda: F(random.randint(1, 20), random.randint(1, 20))
for _ in range(30):
    # B1, B2 on a random 5-vertex graph (complete)
    n = 5; w = {(i, j): rr() for i in range(n) for j in range(i + 1, n)}
    L = lap(n, w); u, v = 1, 3; d = rr()
    w2 = dict(w); w2[(u, v)] += d; L2 = lap(n, w2)
    b = [F(0)] * n; b[u] = F(1); b[v] = F(-1)
    for t in (F(-1, 3), F(7, 5), F(-11, 2)):
        x = solve(shift(L, t), b)
        assert det(shift(L2, t)) == det(shift(L, t)) * (1 + d * sum(bi * xi for bi, xi in zip(b, x)))   # B1
    assert sum(L2[i][i] for i in range(n)) == sum(L[i][i] for i in range(n)) + 2 * d                   # B1 trace
    for k in range(-20, 80):
        t = F(k, 3) + F(1, 97)
        a0, a1 = count_below(L, t), count_below(L2, t)
        if a0 is None or a1 is None: continue
        assert a1 <= a0                                                                                  # B2: PSD increase, fewer below t
        assert a0 - a1 <= 1
    # B3 Y-Delta inside a host H on terminals 0,1,2 (+ star centre node 3)
    a, bb, c = rr(), rr(), rr(); S = a + bb + c
    H = {(0, 1): rr(), (1, 2): rr(), (0, 2): rr()}
    Y = dict(H); Y.update({(0, 3): a, (1, 3): bb, (2, 3): c})
    Dl = {k: x for k, x in H.items()}
    Dl[(0, 1)] += a * bb / S; Dl[(1, 2)] += bb * c / S; Dl[(0, 2)] += a * c / S
    assert tau(4, Y) == S * tau(3, Dl)                                                                  # B3
    # B4 series
    c1, c2 = rr(), rr(); H2 = {(0, 1): rr(), (1, 2): rr(), (0, 2): rr()}
    P = dict(H2); P.update({(0, 3): c1, (3, 1): c2}); P = {tuple(sorted(k)): x for k, x in P.items()}
    Q = dict(H2); Q[(0, 1)] += c1 * c2 / (c1 + c2)
    assert tau(4, P) == (c1 + c2) * tau(3, Q)                                                           # B4
    # B5 Schur interlacing, grounded 6-vertex graph, ground = vertex 0, I = last 2 of 5
    m = 6; wg = {(i, j): rr() for i in range(m) for j in range(i + 1, m)}
    Lg = lap(m, wg); G = [r[1:] for r in Lg[1:]]; nB, nI = 3, 2
    Lbb = [r[:nB] for r in G[:nB]]; Lbi = [r[nB:] for r in G[:nB]]; Lii = [r[nB:] for r in G[nB:]]
    cols = [solve(Lii, [Lbi[i][k] for i in range(nB)]) for k in range(nI)]   # Lii x = Lib col -> use symmetric
    # Schur = Lbb - Lbi Lii^-1 Lib ; compute Lii^-1 Lib column by column
    Lib = [[Lbi[i][k] for i in range(nB)] for k in range(nI)]
    X = [solve(Lii, [Lib[k][j] for k in range(nI)]) for j in range(nB)]    # X[j] = Lii^-1 Lib[:,j]
    Sch = [[Lbb[i][j] - sum(Lbi[i][k] * X[j][k] for k in range(nI)) for j in range(nB)] for i in range(nB)]
    for k in range(-5, 120):
        t = F(k, 2) + F(1, 89)
        aL, aS = count_below(G, t), count_below(Sch, t)
        if aL is None or aS is None: continue
        assert aL >= aS >= aL - nI                                                                       # B5
print("B1-B5 hold on 30 random rational instances")
# worked K4 example: raising one edge by d
a, b, c = F(2), F(3), F(5)
print("K4 (2,3,5): spectrum 0,", 2*(b+c), 2*(a+c), 2*(a+b), "; tau", 2*(a+b)*(a+c)*(b+c))

# ---------------------------------------------------------------------------
# C1  K4, raise the single edge 01 (weight a) by d: exact pole movement.
#     chi_a=(1,1,-1,-1) is orthogonal to e0-e1, so eigenvalue 2(b+c) is FIXED.
#     The other two poles 2(a+c), 2(a+b) move to  2a+b+c+d +- sqrt((b-c)^2+d^2);
#     checked as a polynomial identity at random rational t.
# C2  Gluing law: cells glued along a boundary set B have response matrices that ADD,
#     det(L-t) = det(L1_II - t) det(L2_II - t) det(Lam1(t)+Lam2(t)),
#     Lam_i(t) = L_i,BB - t*[shared once] - L_i,BI (L_i,II - t)^-1 L_i,IB.
# ---------------------------------------------------------------------------
def k4w(a, b, c): return lap(4, {(0,1):a,(2,3):a,(0,2):b,(1,3):b,(0,3):c,(1,2):c})
def inv_cols(M):
    n = len(M); return [solve(M, [F(int(i == j)) for i in range(n)]) for j in range(n)]
for _ in range(30):
    a, b, c, d = rr(), rr(), rr(), rr()
    L = k4w(a, b, c); L[0][0] += d; L[1][1] += d; L[0][1] -= d; L[1][0] -= d
    for t in (F(1, 7), F(-5, 3), F(13, 2)):
        m = 2 * a + b + c + d; n2 = (b - c) ** 2 + d ** 2
        assert det(shift(L, t)) == (-t) * (2 * (b + c) - t) * ((m - t) ** 2 - n2)                          # C1
    # C2: two K4 cells glued along vertices {0,1} (an edge) or vertex {0}
    for Bset in ([0], [0, 1]):
        w1 = [rr() for _ in range(3)]; w2 = [rr() for _ in range(3)]
        A, B = k4w(*w1), k4w(*w2)
        nB = len(Bset); Iidx = [i for i in range(4) if i not in Bset]
        N = nB + 2 * len(Iidx)                       # glued vertex order: B, I1, I2
        G = [[F(0)] * N for _ in range(N)]
        def put(M, I_off):
            idx = {v: (Bset.index(v) if v in Bset else nB + I_off + Iidx.index(v)) for v in range(4)}
            for i in range(4):
                for j in range(4): G[idx[i]][idx[j]] += M[i][j]
        put(A, 0); put(B, len(Iidx))
        t = F(3, 11)
        def lam(M):
            Lbb = [[M[i][j] for j in Bset] for i in Bset]
            Lbi = [[M[i][j] for j in Iidx] for i in Bset]
            Lii = shift([[M[i][j] for j in Iidx] for i in Iidx], t)
            X = [solve(Lii, [Lbi[i][j] for j in range(len(Iidx))]) for i in range(nB)]   # Lii^-1 Lib columns
            S = [[Lbb[i][k] - sum(Lbi[i][j] * X[k][j] for j in range(len(Iidx))) for k in range(nB)] for i in range(nB)]
            return S, det(Lii)
        S1, d1 = lam(A); S2, d2 = lam(B)
        tot = [[S1[i][k] + S2[i][k] - (t if i == k else 0) for k in range(nB)] for i in range(nB)]
        # t on the shared boundary is subtracted once overall; each cell's lam omitted it
        assert det(shift(G, t)) == d1 * d2 * det(tot)                                                    # C2
print("C1 (exact moved-pole formula) and C2 (response matrices add under gluing) hold")
