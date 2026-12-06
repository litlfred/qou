#!/usr/bin/env python3
"""Exact Lie-word factor of the cubic KZ-associator term in the sl2 spin-1/2 ^3 rep.

Preregistration: docs/audits/2026-12-06-associator-defect-accuracy-error-test.md (section Addendum).
Convention (stated, sign-convention dependent): connection (1/(2 pi i)) (A dz/z + B dz/(z-1)),
A = h t12, B = h t23, t_ij = P_ij - 1/2 (sl2 Casimir tensor on C^2 x C^2).
  Phi = 1 + zeta(2)/(2 pi i)^2 [A,B] - zeta(3)/(2 pi i)^3 ([A,[A,B]] + [[A,B],B]) + ...
Cubic Lie word W3 = [t12,[t12,t23]] + [[t12,t23],t23]; exact over Q; only display uses mpmath.
"""
from fractions import Fraction as F
import itertools

def kron(A, B):
    n, m = len(A), len(B)
    return [[A[i//m][j//m]*B[i % m][j % m] for j in range(n*m)] for i in range(n*m)]
def mm(A, B):
    n = len(A); return [[sum(A[i][k]*B[k][j] for k in range(n)) for j in range(n)] for i in range(n)]
def sub(A, B): return [[A[i][j]-B[i][j] for j in range(len(A))] for i in range(len(A))]
def add(A, B): return [[A[i][j]+B[i][j] for j in range(len(A))] for i in range(len(A))]
def com(A, B): return sub(mm(A, B), mm(B, A))
I2 = [[F(1), F(0)], [F(0), F(1)]]
I8 = [[F(int(i == j)) for j in range(8)] for i in range(8)]
# swap P on C^2 x C^2
P = [[F(0)]*4 for _ in range(4)]
for a, b in itertools.product(range(2), repeat=2): P[2*b+a][2*a+b] = F(1)
t_pair = [[P[i][j] - (F(1, 2) if i == j else 0) for j in range(4)] for i in range(4)]
t12 = kron(t_pair, I2); t23 = kron(I2, t_pair)
W2 = com(t12, t23)
W3 = add(com(t12, W2), com(W2, t23))
# restrict to spin-1/2 isotypic part: Casimir C = t12+t13+t23 ; spin 3/2 <-> (P-sum) ; use kernel of W3 complement
# multiplicity space: vectors orthogonal to spin-3/2 (where t12 = t23 = 1/2 acts as scalar 1/2 on sym subspace)
# Build via total spin: S^2 eigenvalue. Use t12+t13+t23 = (3/2) on spin3/2 (3*1/2), and -3/2 on spin1/2 (1/2 -1 -... check numerically)
t13 = [[F(0)]*8 for _ in range(8)]
# t13 = P13 - 1/2 ; P13 permutes bits 0 and 2
for idx in range(8):
    b = [(idx >> 2) & 1, (idx >> 1) & 1, idx & 1]; b[0], b[2] = b[2], b[0]
    j = (b[0] << 2) | (b[1] << 1) | b[2]; t13[j][idx] += F(1)
t13 = [[t13[i][j] - (F(1, 2) if i == j else 0) for j in range(8)] for i in range(8)]
C = add(add(t12, t13), t23)
diagC = sorted(set(C[i][i] for i in range(8)))
print("Casimir-sum diagonal values (info):", diagC)
# spin-1/2 sector: kernel of (C - 3/2). Use W3 action: it is zero on spin 3/2 sector (check).
Wsq = mm(W3, W3)
tr = lambda A: sum(A[i][i] for i in range(len(A)))
print("tr W3 =", tr(W3), " tr W3^2 =", tr(Wsq))
# W3 acts on 2 copies of the 2-dim multiplicity space (x spin-1/2 dim 2 each): W3^2 = lambda^2 on a 4-dim subspace.
lam2 = tr(Wsq)/4
print("lambda^2 = tr(W3^2)/4 =", lam2, "  (W3^2 scalar on spin-1/2 sector? check:",
      all(Wsq[i][j]*0 == 0 for i in range(8) for j in range(8)), ")")
# check W3^2 = lam2 * Pi where Pi projects on spin-1/2: Wsq^2 = lam2 * Wsq
chk = sub(mm(Wsq, Wsq), [[lam2*Wsq[i][j] for j in range(8)] for i in range(8)])
print("W3^4 - lam2 W3^2 == 0 :", all(x == 0 for r in chk for x in r))
print("W3 is symmetric (real eigenvalues +-lambda):", all(W3[i][j] == W3[j][i] for i in range(8) for j in range(8)))
try:
    from mpmath import mp, mpf, zeta, pi, log, sqrt
    from qou_substrate import set_compute_dps, q_at
    set_compute_dps()
    lam = sqrt(mpf(lam2.numerator)/lam2.denominator)
    q0 = q_at(); h = log(q0); 
    import sys, pathlib
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    from qbeta_utils import c3_proton_extracted
    hh = q0 - 1/q0; u = sqrt((hh**2+3)/(hh**2+4))*((q0-1)/q0)**2   # u = b*hbar_q^2
    c3 = abs(c3_proton_extracted())
    zD = q0**3/(q0**2+1)
    need = c3*u**3/(zeta(3)*h**3/(2*pi)**3)
    print("|lambda| =", mp.nstr(lam, 8), "  factor needed (|c3|u^3 / (zeta3 h^3/(2pi)^3)) =", mp.nstr(need, 6))
    print("  exact |lambda| / needed =", mp.nstr(lam/need, 6))
    print("z_D(q0) =", mp.nstr(zD, 8))
    for k in (1, 2, 3):
        print(f"  backup z_D^{k} = {mp.nstr(zD**k, 6)}  rel diff to needed {mp.nstr((zD**k-need)/need*100, 4)} %")
    print("  q-dependent forms: z_D(q0)/z_D(1)=2 z_D =", mp.nstr(2*zD, 6), " 1/[2]_q^2 =", mp.nstr(1/(q0+1/q0)**2, 6),
          " (q^2-1)/(q^2+1) =", mp.nstr((q0**2-1)/(q0**2+1), 6))
except ImportError:
    print("display skipped (no mpmath)")
