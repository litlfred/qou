"""Wigner SU(4) Casimir table for nucleon-level spin-isospin shapes; uses AME2020 only for (Z, N)."""
import json, statistics as st
from fractions import Fraction as F

# P1: exact polynomial identity checked on a grid (quadratic in a,S,T: 4x4x4 points exceed its degree)
def casimir_from_rows(A, Sx, Tx):
    a = F(A, 4); u = (Sx + Tx) / 2; v = (Tx - Sx) / 2
    rows = [a + u, a + v, a - v, a - u]
    return sum(l * (l + 5 - 2 * (i + 1)) for i, l in enumerate(rows)) - F(A * A, 4)
for A in (4, 8, 12, 16):
    for Sx in (F(0), F(1, 2), F(1), F(3, 2)):
        for Tx in (Sx, Sx + 1, Sx + F(5, 2), Sx + 4):
            assert casimir_from_rows(A, Sx, Tx) == Sx**2 + Tx**2 + 2*Sx + 4*Tx
print("C(S,T>=S) = S^2 + T^2 + 2S + 4T verified exactly on a 64-point grid")

def cas(Sx, Tx):
    hi, lo = max(Sx, Tx), min(Sx, Tx)
    return hi*hi + lo*lo + 4*hi + 2*lo
for t in range(1, 6):
    assert cas(F(0), F(t)) == t*t + 4*t
    print("S=0 T=%d  C=%s  T(T+1)=%d  ratio=%s" % (t, cas(F(0), F(t)), t*(t+1), F(cas(F(0), F(t)), t*(t+1))))

d = json.load(open("../../data/ame2020.json"))["entries"]
rat, ratH, n = [], [], 0
for e in d:
    A, Z, N = e["A"], e["Z"], e["N"]
    if A < 2: continue
    Tx = F(abs(N - Z), 2)
    if Tx < 1: continue
    Sx = F(0) if A % 2 == 0 else F(1, 2)
    r = float(cas(Sx, Tx) / (Tx * (Tx + 1)))
    rat.append(r); n += 1
    if A >= 60: ratH.append(r)
print("nuclides with T>=1:", n, " median ratio:", round(st.median(rat), 4), " mean:", round(st.mean(rat), 4))
print("A>=60:", len(ratH), " median ratio:", round(st.median(ratH), 4), " mean:", round(st.mean(ratH), 4))
for lo, hi in ((2, 16), (17, 59), (60, 149), (150, 300)):
    xs = [float(cas(F(0) if e["A"] % 2 == 0 else F(1, 2), F(abs(e["N"]-e["Z"]), 2)) / (F(abs(e["N"]-e["Z"]), 2) * (F(abs(e["N"]-e["Z"]), 2) + 1)))
          for e in d if lo <= e["A"] <= hi and abs(e["N"]-e["Z"]) >= 2]
    print(f"A {lo}-{hi}: n={len(xs)} median={st.median(xs):.3f}")
