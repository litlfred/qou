#!/usr/bin/env python3
# polynomial_q_not_applicable: exact Fraction arithmetic at the proton-pin q0 decimal string.
"""A1-A3 of PREREGISTRATION_ADDED_TERM.md."""
import io, os, sys, contextlib
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "tetra_stokes_pairing"))
with contextlib.redirect_stdout(io.StringIO()):
    from tetra_stokes_pairing_probe import y, q
from fractions import Fraction as F
def zN(N): return q ** (2 * N - 1) * (q * q - 1) / (q ** (2 * N) - 1)
def qn(n): return (q ** n - q ** (-n)) / (q - 1 / q)
def mm(A, B): return [[sum(A[i][k] * B[k][j] for k in range(2)) for j in range(2)] for i in range(2)]
def sub(A, B): return [[A[i][j] - B[i][j] for j in range(2)] for i in range(2)]
def sc(c, A): return [[c * A[i][j] for j in range(2)] for i in range(2)]
I2 = [[F(1), F(0)], [F(0), F(1)]]
d = qn(2); a = 1 / d ** 2
e0 = [[F(1), F(0)], [F(0), F(0)]]; e1 = [[a, F(1)], [a * (1 - a), 1 - a]]
s = lambda e: sub(sc(q, I2), sc(d, e))
s0, s1 = s(e0), s(e1)
assert mm(mm(s0, s1), s0) == mm(mm(s1, s0), s1)
i0 = sub(s0, sc(q - 1 / q, I2)); i1 = sub(s1, sc(q - 1 / q, I2))
assert mm(s1, i1) == I2
G = mm(mm(mm(s0, i1), mm(s0, i1)), mm(s0, i1))
# one-dim reps: sigma -> q on (3), -1/q on (1^3)
words = {"s0": (mm(I2, s0), q, -1 / q), "s0 s1": (mm(s0, s1), q * q, 1 / q ** 2),
         "s0 s1 s0": (mm(mm(s0, s1), s0), q ** 3, -1 / q ** 3), "G": (G, F(1), F(1)),
         "G^2": (mm(G, G), F(1), F(1))}
z2, z3 = zN(2), zN(3)
res = {}
for n, (M, c3, c111) in words.items():
    ch = {(3,): c3, (2, 1): M[0][0] + M[1][1], (1, 1, 1): c111}
    t2 = sum(y(sh, z2) * ch[sh] for sh in ch); t3 = sum(y(sh, z3) * ch[sh] for sh in ch)
    blk = y((1, 1, 1), z3) * ch[(1, 1, 1)]
    res[n] = (t2, t3, blk)
    print(f"{n:9s} tr_zD={float(t2):.10g} tr_z3={float(t3):.10g} rel diff={float((t3 - t2) / t2):.3e} (1^3)-block share of tr_z3={float(blk / t3):.3e}")
ok = {"A1 |rel diff(G)| < 1e-3": abs((res["G"][1] - res["G"][0]) / res["G"][0]) < F(1, 1000),
      "A2 (1^3) part positive and < 4% for all words": all(0 < b / t3 < F(4, 100) for t2, t3, b in res.values()),
      "A3 Delta nonzero for all words": all(t3 != t2 for t2, t3, b in res.values())}
for k, v in ok.items(): print(("HELD  " if v else "FAILED"), k)
