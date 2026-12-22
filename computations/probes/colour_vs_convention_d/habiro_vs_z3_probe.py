#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""H1-H3 of PREREGISTRATION_HABIRO.md. Exact, no float in the tests."""
import io, os, sys, contextlib
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tetra_stokes_pairing"))
with contextlib.redirect_stdout(io.StringIO()):
    from tetra_stokes_pairing_probe import y, q
from fractions import Fraction as F


def zN(N): return q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)
def qn(n): return (q ** n - q ** (-n)) / (q - 1 / q)
def qf(n):
    r = F(1)
    for j in range(1, n + 1): r *= qn(j)
    return r

def mm(A, B): return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def sub(A, B): return [[A[i][j] - B[i][j] for j in range(2)] for i in range(2)]
def sc(c, A): return [[c * A[i][j] for j in range(2)] for i in range(2)]
I2 = [[F(1), F(0)], [F(0), F(1)]]
d = qn(2)
a = 1 / d ** 2
e0 = [[F(1), F(0)], [F(0), F(0)]]
e1 = [[a, F(1)], [a * (1 - a), 1 - a]]
s = lambda e: sub(sc(q, I2), sc(d, e))                  # sigma = q - [2] e, eigenvalues q, -1/q
s0, s1 = s(e0), s(e1)
assert mm(mm(s0, s1), s0) == mm(mm(s1, s0), s1), "braid relation fails"
inv = lambda S: sub(S, sc(q - 1 / q, I2))              # sigma^-1 = sigma - (q - q^-1)
assert mm(s0, inv(s0)) == I2
W = mm(s0, inv(s1)); G = mm(mm(W, W), W)
chi21 = G[0][0] + G[1][1]
chi = {(3,): F(1), (2, 1): chi21, (1, 1, 1): F(1)}       # sigma0 sigma1^-1 acts by (q)(1/q... ) 1 on both 1-dim reps
def tr(z): return sum(y(sh, z) * chi[sh] for sh in chi)
h = q - 1 / q
J1 = sum((-1) ** i * h ** (4 * i) * (qf(1 + i + 1) / qf(1 - i)) ** 3 * qf(i) ** 2 / qf(2 * i + 1) ** 2 for i in range(2))
t2, t3 = tr(zN(2)), tr(zN(3))
print("J_1(G) exact Habiro k=1 =", float(J1), "(PR 15731 output: 8.119784414161146322763042)")
print("[2]^3 tr_z2(G) =", float(qn(2) ** 3 * t2), "; [2]^3 tr_z3(G) =", float(qn(2) ** 3 * t3))
print("ratio J_1 / tr_z2 =", float(J1 / t2), " [2]^3 =", float(qn(2) ** 3))
ok = {"H1 J_1 == [2]^3 tr_z2(G)": J1 == qn(2) ** 3 * t2,
      "H2 tr_z3 != tr_z2": t3 != t2,
      "H3 J_1 != [2]^3 tr_z3": J1 != qn(2) ** 3 * t3}
for k, v in ok.items(): print(("HELD  " if v else "FAILED"), k)
raise SystemExit(0 if all(ok.values()) else 1)
