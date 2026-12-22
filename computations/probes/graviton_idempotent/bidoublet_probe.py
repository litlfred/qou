"""Bidoublet probe: X = End V (V rank 2) with vacuum = id_V (coev) and copoint = tr.
Exact (sympy Rationals). Checks: e = (1/2) id tr is the vacuum idempotent; residual = traceless
matrices (rank 3); the trace form on the residual is symmetric nondegenerate; graviton
g = P_+(r(x)r) - P_0 with P_0 from the inverse trace form satisfies def:graviton and has rank 5
(spin 2); g commutes with conjugation by sample invertible matrices (custodial SU(2)_V).
q-dimensions: [2]^2 - 1 = [3]_q, and Sym^2 V_1 minus trace = [5]_q at the level of dims."""
import sympy as sp
from itertools import product

basis = []
for i, j in product(range(2), range(2)):
    m = sp.zeros(2); m[i, j] = 1; basis.append(m)
vec = lambda m: sp.Matrix([m[i, j] for i, j in product(range(2), range(2))])
mat = lambda v: sp.Matrix(2, 2, list(v))
N = 4
# vacuum point id, copoint tr, t = 2
pt = vec(sp.eye(2)); cop = sp.Matrix([[ (b.trace()) for b in basis]])
t = (cop * pt)[0]
e = pt * cop / t
r = sp.eye(N) - e
assert e * e == e and t == 2
# trace form G_ab = tr(B_a B_b), restricted to residual via r
G = sp.Matrix(N, N, lambda a, b: (basis[a] * basis[b]).trace())
# coevaluation of trace form on the residual: eta = sum (r G^{-1} r^T)_{ab} B_a (x) B_b
Ginv = G.inv()
C = r * Ginv * r.T
eta = sp.Matrix([C[a, b] for a in range(N) for b in range(N)])
eps = sp.Matrix([[ (r.T * G * r)[a, b] for a in range(N) for b in range(N)]])
d = (eps * eta)[0]
swap = sp.zeros(N * N)
for a in range(N):
    for b in range(N):
        swap[a * N + b, b * N + a] = 1
Pp = (sp.eye(N * N) + swap) / 2
rr = sp.kronecker_product(r, r)
E = sp.kronecker_product(e, e)
s = Pp * rr
P0 = eta * eps / d
g = s - P0
checks = [g * g == g, g * s == g, s * g == g, (g * E).is_zero_matrix, (E * g).is_zero_matrix,
          (g * P0).is_zero_matrix, (P0 * g).is_zero_matrix, s * eta == eta, eps * s == eps]
print("rank r =", r.rank(), " d = eps.eta =", d, " def:graviton equations:", all(checks))
print("rank g =", g.rank(), "(spin 2 predicts 5)")
for A in [sp.Matrix([[1, 1], [0, 1]]), sp.Matrix([[2, 0], [1, 3]])]:
    Ad = sp.zeros(N)
    for b in range(N):
        Ad[:, b] = vec(A * basis[b] * A.inv())
    T = sp.kronecker_product(Ad, Ad)
    print("g commutes with conjugation by", A.tolist(), ":", T * g == g * T)
q = sp.symbols('q', positive=True)
qi = lambda n: (q**n - q**-n) / (q - 1 / q)
print("[2]^2 - 1 - [3] =", sp.simplify(qi(2)**2 - 1 - qi(3)))
print("[3]^2 - ([5]+[3]+1) =", sp.simplify(qi(3)**2 - qi(5) - qi(3) - 1))
