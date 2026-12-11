"""Exact-rational check of the signs of the triple products h(p_k p_m p_n) for the
little q-Jacobi eigenpolynomials of L on the Cartan block K[zeta] of O_q(SU(2)).

Moments: h(zeta^m) = (-q)^m / [m+1]_{q^2} (haarState_zetaB_pow,
OqSU2BudgetLittleQJacobi.lean). Polynomials are built by Gram-Schmidt on monomials,
monic in zeta (normalisation Z) or monic in x = -zeta (normalisation X).
All arithmetic is in fractions.Fraction: no floating point enters any sign.
This is evidence only; it is not a proof and enters no proof.
"""
from fractions import Fraction as F
import sys


def polys(q, N, variable):
    qq = q * q
    br = lambda m: sum(qq ** j for j in range(m))
    s = -1 if variable == "zeta" else 1
    mu = [(s * q) ** m / br(m + 1) for m in range(2 * N + 3)]
    ip = lambda a, b: sum(a[i] * b[j] * mu[i + j] for i in range(len(a)) for j in range(len(b)))
    P = []
    for n in range(N + 1):
        v = [F(0)] * n + [F(1)]
        for p in P:
            c = ip(v, p) / ip(p, p)
            v = [v[i] - c * (p[i] if i < len(p) else 0) for i in range(len(v))]
        P.append(v)
    return P, ip


def mul(x, y):
    r = [F(0)] * (len(x) + len(y) - 1)
    for i, xi in enumerate(x):
        for j, yj in enumerate(y):
            r[i + j] += xi * yj
    return r


def count(q, N, variable):
    P, ip = polys(q, N, variable)
    neg = zero = tot = 0
    for m in range(N // 2 + 1):
        for n in range(N // 2 + 1):
            pr = mul(P[m], P[n])
            for k in range(abs(m - n), m + n + 1):
                t = ip(pr, P[k])
                tot += 1
                neg += t < 0
                zero += t == 0
    return neg, zero, tot


if __name__ == "__main__":
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 10
    for q in [F(3, 2), F(11, 10), F(9, 10), F(1, 2)]:
        for var in ["zeta", "x"]:
            neg, zero, tot = count(q, N, var)
            print(f"q={q} monic in {var}: {tot} triangle triples, {neg} negative, {zero} zero")
