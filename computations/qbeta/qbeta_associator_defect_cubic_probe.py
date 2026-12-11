#!/usr/bin/env python3
"""Associator-defect test (thread: Drinfeld/KZ associator as an accuracy-error source).

Preregistration: docs/audits/2026-12-06-associator-defect-accuracy-error-test.md
Exact arithmetic only (fractions.Fraction); the only floats are display-only mpmath.

T1  Braid relation sigma0 sigma1 sigma0 = sigma1 sigma0 sigma1 holds EXACTLY in the
    2-dim irreducible H_3(q) rep (the carrier of Q_beta); defect is the zero matrix.
T2  Trace of V^3=(sigma0 sigma1^-1)^3 and of other words is unchanged under a
    random rational gauge conjugation (what a change of associator does to the
    holonomy image, by Kohno-Drinfeld).
T3  Size table (DISPLAY ONLY, not evidence): zeta(3) h^3/(2 pi)^3 vs |c3| u^3.
"""
from fractions import Fraction as F
import random

q = F(11, 10)  # exact rational stand-in; identities are polynomial in q
qi = 1 / q

def mm(A, B): return [[sum(A[i][k]*B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def inv(A):
    d = A[0][0]*A[1][1]-A[0][1]*A[1][0]
    return [[A[1][1]/d, -A[0][1]/d], [-A[1][0]/d, A[0][0]/d]]
def tr(A): return A[0][0]+A[1][1]
I = [[F(1), F(0)], [F(0), F(1)]]

# 2-dim rep of H_3(q): s0 = diag(q, -1/q); s1 = conj of s0 (eigenvalues q, -1/q) with braid relation
P0 = [[F(1), F(0)], [F(0), F(0)]]
s0 = [[q, F(0)], [F(0), -qi]]
# s1 = [[a,b],[c,d]] with a+d = q-qi, det = -1, and braid relation; standard: c*b = fixed
# Use [2]_q = q+qi:  s1 = [[ -qi + q/(q+qi)... ]] solved below by the braid relation
n2 = q + qi
# Parametrise P = [[p, r],[t, 1-p]], p(1-p)=r t. Braid relation <=> P0 P1 P0 = P0/[2]^2, i.e. p = 1/[2]^2.
p = 1 / (n2*n2)  # TL: P0 P1 P0 = P0/[2]^2
r = F(1); t = p*(1-p)
P = [[p, r], [t, 1-p]]
s1 = [[q*P[i][j] + (-qi)*((1 if i == j else 0) - P[i][j]) for j in range(2)] for i in range(2)]

def sub(A, B): return [[A[i][j]-B[i][j] for j in range(2)] for i in range(2)]
lhs = mm(mm(s0, s1), s0); rhs = mm(mm(s1, s0), s1)
D = sub(lhs, rhs)
herm0 = sub(mm(s0, s0), [[(q-qi)*s0[i][j] + I[i][j] for j in range(2)] for i in range(2)])
herm1 = sub(mm(s1, s1), [[(q-qi)*s1[i][j] + I[i][j] for j in range(2)] for i in range(2)])
print("T1 hecke defects (must be zero):", herm0, herm1)
print("T1 braid defect:", D, "ZERO" if all(x == 0 for row in D for x in row) else "NONZERO")

s1i = inv(s1)
V = mm(s0, s1i); V3 = mm(mm(V, V), V)
W = {"V3": V3, "s0s1s0": mm(mm(s0, s1), s0), "s0^2 s1^-2": mm(mm(s0, s0), mm(s1i, s1i)), "(s0s1)^3": None}
x = mm(s0, s1); W["(s0s1)^3"] = mm(mm(x, x), x)
random.seed(7)
ok = True
for trial in range(5):
    g = [[F(random.randint(-9, 9) or 1), F(random.randint(-9, 9))], [F(random.randint(-9, 9)), F(random.randint(-9, 9) or 2)]]
    if g[0][0]*g[1][1]-g[0][1]*g[1][0] == 0: continue
    gi = inv(g)
    c0 = mm(mm(g, s0), gi); c1 = mm(mm(g, s1), gi)
    c1i = inv(c1); cV = mm(c0, c1i); cV3 = mm(mm(cV, cV), cV)
    for name, A, B in [("V3", V3, cV3), ("s0s1s0", W["s0s1s0"], mm(mm(c0, c1), c0))]:
        if tr(A) != tr(B): ok = False
print("T2 gauge-conjugation trace invariance (exact, 5 random gauges):", "PASS" if ok else "FAIL")
print("T2 tr V^3 exact at q=11/10:", tr(V3))

try:
    from mpmath import mp, mpf, zeta, pi, log, sqrt as mpsqrt
    from qou_substrate import set_compute_dps, q_at
    set_compute_dps()
    q0 = q_at(); h = log(q0)
    assoc = zeta(3)/(2*pi)**3*h**3
    import sys, pathlib
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    from qbeta_utils import c3_proton_extracted
    hh = q0 - 1/q0; u = mpsqrt((hh**2+3)/(hh**2+4))*((q0-1)/q0)**2   # u = b*hbar_q^2, b = sqrt((h^2+3)/(h^2+4))
    c3u3 = abs(c3_proton_extracted())*u**3
    print("T3 display only: zeta(3)h^3/(2pi)^3 =", mp.nstr(assoc, 6), " |c3|u^3 =", mp.nstr(c3u3, 6), " ratio", mp.nstr(assoc/c3u3, 4))
except ImportError:
    print("T3 skipped (no mpmath)")
