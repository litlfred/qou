"""Exact check of  sum_n [n+1] J_n = q*C - P_0  on the sl2 half-line (see PREREGISTRATION_SOURCES.md)."""
from fractions import Fraction as F
import random, sympy as sp

def run(q, trials=200, N=8):
    t = 1 / q
    qi = lambda n: (q**n - t**n) / (q - t)
    G = lambda m, n: (t**abs(m - n) + t**(m + n + 1)) / (q - t)
    bad = 0
    for _ in range(trials):
        J = [F(random.randint(-9, 9)) for _ in range(N + 1)]
        P = lambda m: sum(G(m, n) * J[n] for n in range(N + 1))
        C = P(N + 3) * q**(N + 3)
        assert C == P(N + 5) * q**(N + 5)          # far field is C q^-n
        # operator check: (L+m2)P = J
        m2 = q + t - 2
        for n in range(N + 3):
            row = (P(0) - P(1) + m2 * P(0)) if n == 0 else (2 * P(n) - P(n - 1) - P(n + 1) + m2 * P(n))
            assert row == (J[n] if n <= N else 0)
        lhs = sum(qi(n + 1) * J[n] for n in range(N + 1))
        bad += (lhs != q * C - P(0))
    return bad

random.seed(20261207)
for q in (F(2), F(3), F(5, 2)):
    print("q =", q, "failures:", run(q))
# TL_M, x = 1: chi_j(1) = paths from V0 to Vj in M steps; check sum_j [j+1] chi_j = [2]^M
for q in (F(2), F(3)):
    t = 1 / q; qi = lambda n: (q**n - t**n) / (q - t)
    ok = True
    for M in range(7):
        v = [1] + [0] * (M + 1)
        for _ in range(M):
            v = [ (v[1] if len(v) > 1 else 0) ] + [ v[j - 1] + (v[j + 1] if j + 1 < len(v) else 0) for j in range(1, len(v)) ]
        ok &= sum(qi(j + 1) * v[j] for j in range(len(v))) == (q + t)**M
    print("q =", q, "TL trace of 1 =", "PASS" if ok else "FAIL")
# symbolic q
q = sp.symbols('q', positive=True); t = 1 / q
G = lambda m, n: (t**abs(m - n) + t**(m + n + 1)) / (q - t)
Js = sp.symbols('J0:4')
P = lambda m: sum(G(m, n) * Js[n] for n in range(4))
C = sp.simplify(P(6) * q**6)
qi = lambda n: (q**n - t**n) / (q - t)
print("symbolic difference:", sp.simplify(sum(qi(n + 1) * Js[n] for n in range(4)) - (q * C - P(0))))
