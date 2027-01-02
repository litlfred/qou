"""Exact gauge/gravitational anomaly sums over the even half (one chiral generation) of Lambda(V + W*).

Independent of character_completeness_table.py: rebuilds the 16 even states from subsets,
reads (SU(2) dim, SU(3) rep, Y) off occupation numbers, and checks the standard sums with Fraction.
Y here is the table's Y (Q = T3 + Y). No measured value enters. Output is deterministic.
Convention: even half = left-handed Weyl fermions (Q, u^c, d^c, L, e^c, nu^c).
"""
from fractions import Fraction as F
from itertools import combinations

yV, yW = F(1, 2), F(-1, 3)
assert 2 * yV + 3 * yW == 0

def comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - k + i
        den *= i
    return num // den
# Each subset is ONE weight state. Group by (nv, nw) to recover multiplets.
mult = []   # (SU2 dim, SU3 label, Y, number of multiplets)
for nv in range(3):
    for nw in range(4):
        if (nv + nw) % 2:
            continue
        d2 = {0: 1, 1: 2, 2: 1}[nv]
        d3 = {0: 1, 1: 3, 2: 3, 3: 1}[nw]
        c3 = {0: 'sing', 1: '3', 2: '3b', 3: 'sing'}[nw]
        n_weights = comb(2, nv) * comb(3, nw)
        assert n_weights % (d2 * d3) == 0
        mult.append((d2, d3, c3, nv * yV + nw * yW, n_weights // (d2 * d3)))
assert sum(m[0] * m[1] * m[4] for m in mult) == 16
I2 = lambda d: F(1, 2) if d == 2 else F(0)
I3 = lambda c: F(1, 2) if c in ('3', '3b') else F(0)
res = {
    "grav  sum Y": sum(m[0]*m[1]*m[4]*m[3] for m in mult),
    "U(1)^3 sum Y^3": sum(m[0]*m[1]*m[4]*m[3]**3 for m in mult),
    "SU(2)^2 U(1): sum I2*dim3*Y": sum(I2(m[0])*m[1]*m[4]*m[3] for m in mult),
    "SU(3)^2 U(1): sum I3*dim2*Y": sum(I3(m[2])*m[0]*m[4]*m[3] for m in mult),
    "SU(3)^3 (3 minus 3b, times dim2)": sum(m[0]*m[4]*(1 if m[2]=='3' else -1 if m[2]=='3b' else 0) for m in mult),
}
W = sum(m[1]*m[4] for m in mult if m[0] == 2)
for k, v in res.items():
    print(f"{k}: {v}")
print("Witten: SU(2) doublets (counting colour):", W)
assert all(v == 0 for v in res.values()) and W % 2 == 0
print("multiplets (SU2 dim, SU3, Y) x count")
for m in mult:
    print((m[0], m[2], str(m[3])), m[4])
print("ALL ANOMALY SUMS ZERO")
