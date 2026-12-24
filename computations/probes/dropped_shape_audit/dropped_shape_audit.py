"""Classical (q=1 Plancherel) weight of Young shapes with >= 3 rows, n = 3A. Exact Fractions, no measured value."""
from fractions import Fraction as F
from math import factorial

def partitions(n, m=None):
    m = n if m is None else m
    if n == 0:
        yield (); return
    for k in range(min(n, m), 0, -1):
        for p in partitions(n - k, k):
            yield (k,) + p

def f_lambda(sh):  # hook length formula
    n = sum(sh); cols = [sum(1 for r in sh if r > j) for j in range(sh[0])]
    prod = 1
    for i, r in enumerate(sh):
        for j in range(r):
            prod *= (r - j - 1) + (cols[j] - i - 1) + 1
    return factorial(n) // prod

rows = []
for A in range(1, 9):
    n = 3 * A
    tot = F(0); drop = F(0); nd = 0; nk = 0
    for sh in partitions(n):
        w = F(f_lambda(sh) ** 2, factorial(n))
        tot += w
        if len(sh) >= 3: drop += w; nd += 1
        else: nk += 1
    assert tot == 1
    rows.append((A, n, nk, nd, drop))
    print(f"A={A:2d} n={n:2d} kept shapes={nk:3d} dropped shapes={nd:4d} classical dropped weight D={float(drop):.6f}")
assert rows[0][4] == F(1, 6)
assert all(rows[i][4] < rows[i+1][4] for i in range(len(rows)-1))
print("P4 holds (n=3: 1/6); D(n) strictly increasing over A=1..8")
# n=3 detail
for sh in partitions(3):
    print(sh, "f=", f_lambda(sh), "kept" if len(sh) <= 2 else "DROPPED")
