#!/usr/bin/env python3
"""q-6j cell weight vs production rho (PREREGISTRATION_Q6J.md). Exact Fractions at the proton-pin rational q."""
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from fractions import Fraction
from itertools import product

q = Fraction(Q_50_DIGIT_STR)
def qi(n): return (q**n - q**-n) / (q - 1 / q)
def qf(n):
    r = Fraction(1)
    for k in range(1, n + 1): r *= qi(k)
    return r
def adm(a, b, c): return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b
def theta(a, b, c):
    x, y, z = (a + b - c) // 2, (b + c - a) // 2, (a + c - b) // 2
    return (-1) ** (x + y + z) * qf(x + y + z + 1) * qf(x) * qf(y) * qf(z) / (qf(x + y) * qf(y + z) * qf(x + z))
def tet(A, B, C, D, E, F):
    a = [(A + D + E) // 2, (B + C + E) // 2, (A + B + F) // 2, (C + D + F) // 2]
    b = [(B + D + E + F) // 2, (A + C + E + F) // 2, (A + B + C + D) // 2]
    I = Fraction(1)
    for ai in a:
        for bj in b: I *= qf(bj - ai)
    Ef = qf(A) * qf(B) * qf(C) * qf(D) * qf(E) * qf(F)
    s_sum = Fraction(0)
    for s in range(max(a), min(b) + 1):
        t = (-1) ** s * qf(s + 1)
        for ai in a: t /= qf(s - ai)
        for bj in b: t /= qf(bj - s)
        s_sum += t
    return I / Ef * s_sum
rho2 = qi(2) * qi(3) / qi(4)
cols = [c for c in product((1, 2), repeat=6)
        if adm(c[0], c[3], c[4]) and adm(c[1], c[2], c[4]) and adm(c[0], c[1], c[5]) and adm(c[2], c[3], c[5])]
print(f"N admissible colourings (edge colours in {{1,2}}) = {len(cols)}")
best = None
exact = 0
for c in cols:
    A, B, C, D, E, F = c
    T = tet(*c) ** 2 / (theta(A, D, E) * theta(B, C, E) * theta(A, B, F) * theta(C, D, F))
    d = abs(T / rho2 - 1)
    exact += (T == rho2)
    if best is None or d < best[0]: best = (d, c, T)
    print(c, f"T={float(T):.8g}  T/rho^2={float(T / rho2):.8g}")
print(f"rho^2 = [2][3]/[4] = {float(rho2):.10g}; exact matches: {exact}; closest {best[1]} |T/rho2-1| = {float(best[0]):.6g}")
