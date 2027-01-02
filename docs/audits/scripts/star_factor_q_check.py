"""Exact check for §10 of docs/audits/2027-01-02-charged-dirac-on-the-sphere.md (sympy Rationals, no float).

Strand V: basis v+ (weight +1/2), v- (weight -1/2), orthonormal. E v- = x v+, F v+ = y v-, K v+- = q^(+-1) v+-,
with xy = 1 from [E, F] = (K - K^-1)/(q - 1/q). Tensor powers use the given coproduct; the product basis
is orthonormal, so the adjoint is the transpose (everything real).
"""
import sympy as sp
from functools import reduce

q = sp.Rational(3, 2)


def V(x):
    E = sp.Matrix([[0, x], [0, 0]]); F = sp.Matrix([[0, 0], [1 / x, 0]])
    K = sp.diag(q, 1 / q)
    return E, F, K


def kron(a, b):
    return sp.kronecker_product(a, b)


def tensor(ops1, ops2, cop):
    E1, F1, K1 = ops1; E2, F2, K2 = ops2
    I1 = sp.eye(E1.rows); I2 = sp.eye(E2.rows)
    if cop == "book":      # E@K + 1@E, F@1 + K^-1@F
        E = kron(E1, K2) + kron(I1, E2); F = kron(F1, I2) + kron(K1.inv(), F2)
    elif cop == "opp":     # E@1 + K@E, F@K^-1 + 1@F
        E = kron(E1, I2) + kron(K1, E2); F = kron(F1, K2.inv()) + kron(I1, F2)
    elif cop == "inv":     # E@K^-1 + 1@E, F@1 + K@F
        E = kron(E1, K2.inv()) + kron(I1, E2); F = kron(F1, I2) + kron(K1, F2)
    return E, F, kron(K1, K2)


def qint(n):
    return (q ** n - q ** (-n)) / (q - 1 / q)


for cop, form in (("book", "q^-1 x^2 F K"), ("opp", "q^-1 x^2 F K"), ("inv", "q x^2 F K^-1")):
    for x in (sp.Integer(1), sp.Integer(2)):
        ops = V(x)
        for n in (2, 3, 4):
            T = reduce(lambda a, b: tensor(a, b, cop), [ops] * n)
            E, F, K = T
            if cop == "inv":
                cand = q * x ** 2 * F * K.inv()
            else:
                cand = x ** 2 / q * F * K
            ok = (E.T - cand) == sp.zeros(*E.shape)
            # levels of E^T E on weight-0 vectors (n even)
            lv = ""
            if n % 2 == 0:
                idx = [i for i in range(K.rows) if K[i, i] == 1]
                M = (E.T * E).extract(idx, idx)
                ev = sorted(set(sp.nsimplify(e) for e in M.eigenvals()))
                lv = f"; E^T E eigenvalues on weight 0: {ev}"
            print(f"coproduct {cop}, x={x}, n={n}: E^T == {form}: {ok}{lv}")
print("q[1][2] =", q * qint(1) * qint(2), " q^-1[1][2] =", qint(1) * qint(2) / q, " [1][2] =", qint(1) * qint(2),
      " q[2][3] =", q * qint(2) * qint(3))
