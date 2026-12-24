"""Graviton idempotent probe (preregistered, PREREGISTRATION.md). Exact arithmetic only.

G2: matrix model X = K + K^n (vacuum line + residual), e = projector on the vacuum line,
symmetric coevaluation eta = sum_i v_i (x) v_i of the residual, eps its transpose, d = eps.eta = n.
g = P_+ (r (x) r) - d^{-1} eta eps. Check the def:graviton equations and rank g = n(n+1)/2 - 1.
G3: symbolic identity (d-1)(d+2)/2 = |Q|(|Q|+3)/2 at d = [2]_q - 1, |Q| = [2]_q - 2 (Reading check only).
"""
import sympy as sp

def model(n):
    N = n + 1
    I = sp.eye(N)
    e = sp.zeros(N); e[0, 0] = 1
    r = I - e
    I2 = sp.eye(N * N)
    swap = sp.zeros(N * N)
    for i in range(N):
        for j in range(N):
            swap[i * N + j, j * N + i] = 1
    Pp = (I2 + swap) / 2
    rr = sp.kronecker_product(r, r)
    E = sp.kronecker_product(e, e)
    s = Pp * rr
    eta = sp.zeros(N * N, 1)
    for i in range(1, N):
        eta[i * N + i, 0] = 1
    eps = eta.T
    d = (eps * eta)[0, 0]
    P0 = eta * eps / d
    g = s - P0
    checks = {
        "g^2=g": g * g == g, "gs=g": g * s == g, "sg=g": s * g == g,
        "gE=0": (g * E).is_zero_matrix, "Eg=0": (E * g).is_zero_matrix,
        "gP0=0": (g * P0).is_zero_matrix, "P0g=0": (P0 * g).is_zero_matrix,
        "eta in Sym": s * eta == eta,
    }
    return d, g.rank(), checks

for n in range(1, 6):
    d, rk, ch = model(n)
    pred = n * (n + 1) // 2 - 1
    ok = all(ch.values()) and rk == pred
    print(f"n={n} d={d} rank(g)={rk} predicted={pred} equations={'all hold' if all(ch.values()) else ch} -> {'PASS' if ok else 'FAIL'}")

q = sp.symbols('q', positive=True)
two = q + 1 / q
d = two - 1
Q = two - 2
lhs = (d - 1) * (d + 2) / 2
rhs = Q * (Q + 3) / 2
print("G3 (d-1)(d+2)/2 - |Q|(|Q|+3)/2 simplifies to", sp.simplify(lhs - rhs))
print("G3 |Q| = (q-1)^2/q:", sp.simplify(Q - (q - 1) ** 2 / q) == 0)
print("G3 at q=1: tr g =", sp.simplify(lhs.subs(q, 1)), "(rank-one residual, no graviton)")
