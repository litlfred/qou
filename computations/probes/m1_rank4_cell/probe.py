"""M1 rank-4 cell candidates, C1: Racah-Wigner q-6j {j j j; j j j} at the proton pin q0 (preregistered in PREREGISTRATION.md).
Racah formula (Kirillov-Reshetikhin) with [n] = (q^n - q^-n)/(q - q^-1), spins j (integer here). Unit: E0 with
E0 ln[2]_q0 = 2.953 MeV (PR 13472), i.e. the cell term is E0 * ln|6j|. Exact rational check at q = 1 (classical 1/6).
Run from computations/: python3 -I probes/m1_rank4_cell/probe.py"""
import os, sys
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "mtower"))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", ".."))
import mtower_colour_fidelity as MC  # noqa: E402
from mpmath import mp, mpf, sqrt, log, nstr  # noqa: E402
mp.dps = 50
q0 = mpf(MC.load_q_50dps()[0])


def qint(n, q):
    return mpf(n) if q == 1 else (q ** n - q ** (-n)) / (q - 1 / q)


def qfact(n, q):
    out = mpf(1)
    for i in range(1, n + 1):
        out *= qint(i, q)
    return out


def delta(a, b, c, q):
    return sqrt(qfact(a + b - c, q) * qfact(a - b + c, q) * qfact(-a + b + c, q) / qfact(a + b + c + 1, q))


def sixj(j1, j2, j3, j4, j5, j6, q):
    tri = [(j1, j2, j3), (j1, j5, j6), (j4, j2, j6), (j4, j5, j3)]
    pre = 1
    for t in tri:
        pre *= delta(*t, q)
    lo = max(sum(t) for t in tri)
    hi = min(j1 + j2 + j4 + j5, j2 + j3 + j5 + j6, j3 + j1 + j6 + j4)
    s = mpf(0)
    for z in range(lo, hi + 1):
        den = 1
        for t in tri:
            den *= qfact(z - sum(t), q)
        den *= qfact(j1 + j2 + j4 + j5 - z, q) * qfact(j2 + j3 + j5 + j6 - z, q) * qfact(j3 + j1 + j6 + j4 - z, q)
        s += (-1) ** z * qfact(z + 1, q) / den
    return pre * s


E0 = mpf("2.953") / log(qint(2, q0))
print(f"q0 = {nstr(q0, 20)}  [2] = {nstr(qint(2, q0), 15)}  E0 = 2.953/ln[2] = {nstr(E0, 10)} MeV")
print(f"classical check {{1 1 1;1 1 1}}_(q=1) = {nstr(sixj(1,1,1,1,1,1,1), 15)} (expect 1/6 = 0.1666...)")
for j in (0, 1):
    v = sixj(j, j, j, j, j, j, q0)
    print(f"C1 j={j}: 6j_RW = {nstr(v, 20)}   cell term E0*ln|6j| = {nstr(E0 * log(abs(v)), 10)} MeV   sign {'+' if v > 0 else '-'}")
