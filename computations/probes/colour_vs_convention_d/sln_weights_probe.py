#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""Is the Ocneanu weight y_lambda(z_N) the sl_N quantum dimension? See PREREGISTRATION_SLN_WEIGHTS.md."""
from qou_substrate.constants import Q_50_DIGIT_STR
from fractions import Fraction
q = Fraction(Q_50_DIGIT_STR)

def qn(k): return (q**k - q**(-k)) / (q - 1/q)
def z_N(N): return q**(2*N-1) * (q*q-1) / (q**(2*N) - 1)
def partitions(n, mx=None):
    mx = n if mx is None else mx
    if n == 0: yield (); return
    for k in range(min(n, mx), 0, -1):
        for p in partitions(n-k, k): yield (k,)+p
def hooks(s):
    cols = [sum(1 for r in s if r > j) for j in range(s[0])]
    return [(s[i]-j-1)+(cols[j]-i-1)+1 for i in range(len(s)) for j in range(s[i])]
def y(s, z):
    num = Fraction(1); den = Fraction(1)
    for i, r in enumerate(s):
        for j in range(r):
            num *= q**(2*i)*(q*q-1-q*z) + q**(2*j+1)*z
    for h in hooks(s): den *= q**(2*h)-1
    return num/den
def dimq(s, N):
    v = Fraction(1)
    for i, r in enumerate(s):
        for j in range(r): v *= qn(N + j - i)
    for h in hooks(s): v /= qn(h)
    return v

ok = True
for N in (2, 3):
    for n in range(1, 7):
        rats = set(); bad = 0
        for s in partitions(n):
            d = dimq(s, N) if len(s) <= N else Fraction(0)
            w = y(s, z_N(N))
            if (d == 0) != (w == 0): bad += 1
            if d != 0: rats.add(w * qn(N)**n / d)
        const = len(rats) == 1
        print(f"N={N} n={n}: ratio constant over lambda: {const} ({len(rats)} distinct); zero-pattern mismatches: {bad}")
        ok &= const and bad == 0
print("P1:", ok)
# P2: two-row, N=2, dim_q = [l1-l2+1]
print("P2:", all(dimq(s, 2) == qn(s[0]-(s[1] if len(s) > 1 else 0)+1) for n in range(1, 7) for s in partitions(n) if len(s) <= 2))
# P3: three-row weights at z_3 positive, incl (k,k,k)
print("P3:", all(y(s, z_N(3)) > 0 for n in range(3, 7) for s in partitions(n) if len(s) <= 3), "singlet (2,2,2):", float(y((2,2,2), z_N(3))))
