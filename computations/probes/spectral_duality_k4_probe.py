"""Exact (Fraction) check of the weighted-K4 Laplacian spectrum, its c -> 1/c dual,
the spanning-tree weight, and the weighted-triangle quadratic. No floats, no data.

Assertions checked on random rational weights:
 A1  Lap(K4; opposite pairs a,b,c) has eigenpairs  0 | 2(b+c) | 2(a+c) | 2(a+b)
     (characters of Z2xZ2), verified as exact L v = lam v.
 A2  reduced-Laplacian determinant = 2(a+b)(a+c)(b+c)   (weighted tree count)
 A3  dual K4 (weights 1/a,1/b,1/c on the opposite edges): lam*_a = lam_a/(b c)
 A4  triangle (x,y,z): nonzero eigenvalues are the roots of
       t^2 - 2(x+y+z) t + 3(xy+yz+zx) = 0   (checked via charpoly coefficients)
"""
from fractions import Fraction as F
import random

def lap(n, w):
    L = [[F(0)] * n for _ in range(n)]
    for (i, j), x in w.items():
        L[i][i] += x; L[j][j] += x; L[i][j] -= x; L[j][i] -= x
    return L

def matvec(L, v):
    return [sum(L[i][j] * v[j] for j in range(len(v))) for i in range(len(L))]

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

def k4(a, b, c):
    return lap(4, {(0, 1): a, (2, 3): a, (0, 2): b, (1, 3): b, (0, 3): c, (1, 2): c})

random.seed(7)
for _ in range(50):
    a, b, c = (F(random.randint(1, 30), random.randint(1, 30)) for _ in range(3))
    L = k4(a, b, c)
    chars = {(1, 1, -1, -1): 2 * (b + c), (1, -1, 1, -1): 2 * (a + c), (1, -1, -1, 1): 2 * (a + b),
             (1, 1, 1, 1): F(0)}
    for v, lam in chars.items():
        assert matvec(L, list(map(F, v))) == [lam * x for x in v]            # A1
    assert det([r[1:] for r in L[1:]]) == 2 * (a + b) * (a + c) * (b + c)    # A2
    Ld = k4(1 / a, 1 / b, 1 / c)
    for v, lam in {(1, 1, -1, -1): b * c, (1, -1, 1, -1): a * c, (1, -1, -1, 1): a * b}.items():
        lamstar = {(1, 1, -1, -1): 2 * (1/b + 1/c), (1, -1, 1, -1): 2 * (1/a + 1/c),
                   (1, -1, -1, 1): 2 * (1/a + 1/b)}[v]
        assert matvec(Ld, list(map(F, v))) == [lamstar * x for x in v]       # A3 (eigenpair)
        assert lamstar * lam == chars[v]                                      # lam* = lam/(prod)
    x, y, z = a, b, c
    T = lap(3, {(0, 1): x, (1, 2): y, (0, 2): z})
    # charpoly t^3 - tr t^2 + e2 t ; tr = 2(x+y+z); e2 = sum of principal 2-minors = 3(xy+yz+zx)
    tr = sum(T[i][i] for i in range(3))
    e2 = sum(T[i][i] * T[j][j] - T[i][j] ** 2 for i in range(3) for j in range(i + 1, 3))
    assert tr == 2 * (x + y + z) and e2 == 3 * (x * y + y * z + z * x)        # A4

# worked peak examples (exact)
def quad_roots(S, tau):  # t^2 - 2S t + 3 tau = 0
    D = S * S - 3 * tau
    return S, tau, D
for name, w in {"unit triangle": (1, 1, 1), "hinge pleat (1,2,2)": (1, 2, 2), "fig-8 Tait (2,1,1)": (2, 1, 1)}.items():
    x, y, z = map(F, w); S = x + y + z; tau = x*y + y*z + z*x
    D = S * S - 3 * tau
    print(f"{name}: sum={2*S}, tree count={tau}, disc/4={D}; nonzero eigenvalues = {S} +- sqrt({D})")
print("all assertions A1-A4 hold (50 random rational weight triples)")
