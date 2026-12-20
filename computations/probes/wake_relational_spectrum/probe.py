"""Relational spectrum probe (see PREREGISTRATION.md). Exact Fraction charpoly; mpmath at the package compute precision; no measured values."""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "..", "..", "tools", "qou-substrate", "python"))
from fractions import Fraction
from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import q_at
q = q_at()  # proton pin, full precision (was a truncated literal)
cq = 1 / (q - 1)
two_c2 = 2 * cq * cq
comps = {"hbar_q": (q - 1) / q, "hbar_q^2": ((q - 1) / q) ** 2, "q-1": q - 1,
         "|Q|=(q-1)^2/q": (q - 1) ** 2 / q, "1/c_q^2": (q - 1) ** 2}

def charpoly(M):  # Faddeev-LeVerrier over Fractions -> integer-or-rational coefficients
    n = len(M); I = [[Fraction(int(i == j)) for j in range(n)] for i in range(n)]
    A = [[Fraction(x) for x in r] for r in M]; c = [Fraction(1)]; Mk = [[Fraction(0)] * n for _ in range(n)]
    for k in range(1, n + 1):
        Mk = [[sum(A[i][l] * Mk[l][j] for l in range(n)) + c[-1] * I[i][j] for j in range(n)] for i in range(n)]
        AM = [[sum(A[i][l] * Mk[l][j] for l in range(n)) for j in range(n)] for i in range(n)]
        c.append(-sum(AM[i][i] for i in range(n)) / k)
    return c

rows = []
for n in range(1, 7):
    N = n + 1
    L = [[0] * N for _ in range(N)]
    for i in range(N - 1):
        L[i][i] += 1; L[i + 1][i + 1] += 1; L[i][i + 1] -= 1; L[i + 1][i] -= 1
    cp = charpoly(L)
    lam = [2 - 2 * mp.cos(mp.pi * j / N) for j in range(N)]
    print(f"G1 n={n} charpoly(l)={[str(c) for c in cp]} lambda={[mp.nstr(l, 14) for l in lam]}")
    rows.append((f"G1 n={n} lam_1", lam[1])); rows.append((f"G1 n={n} lam_max", lam[-1]))
S = 2 * (1 + q + 1 / q); T = 3 * (q + 1 + 1 / q)
disc = mp.sqrt(S * S - 4 * T); l1 = (S - disc) / 2; l2 = (S + disc) / 2
print(f"G2 lambda^2 - S lambda + T, S=2(1+q+1/q), T=3(q+1+1/q): lambda_1={l1}, lambda_max={l2}")
rows.append(("G2 lam_1", l1)); rows.append(("G2 lam_max", l2))
print(f"2 c_q^2 = {two_c2}")
hits = 0; mx = 0
for name, lam in rows:
    r = lam / two_c2; mx = max(mx, r)
    for cn, cv in comps.items():
        if abs(r / cv - 1) < mpf("0.01"): hits += 1; print("HIT", name, cn, r, cv)
    print(f"{name}: lambda={mp.nstr(lam, 11)} r={mp.nstr(r, 7)}")
print("pair tests", len(rows) * len(comps), "hits", hits, "max r", mx)
