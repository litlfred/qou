"""Level-6 rational associator: with Phi_5 as base, solve the degree-5 linearised inversion/hexagon/pentagon system exactly (Fraction). Result: consistent, particular solution 0, one-dimensional kernel; so Phi_6 = Phi_5 (KZLevelSix.lean)."""
import sys, time
import os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from rational_associator_level4_probe import *  # Alg, add, sc, nf, ev, exp_half, defects, solve, ONE
from fractions import Fraction as F

L = {'XY': F(1), 'YX': F(-1)}
A6 = Alg(6)
m = A6.mul
br = lambda p, q: add(m(p, q), sc(-1, m(q, p)))
X, Y = {'X': F(1)}, {'Y': F(1)}
q4 = add(sc(F(1, 1152), m(L, L)), sc(F(-1, 1440), br(X, br(X, L))),
         sc(F(-1, 5760), br(Y, br(X, L))), sc(F(-1, 1440), br(Y, br(Y, L))))
phi5 = add(ONE, sc(F(1, 24), L), q4)
t0 = time.time()
cons, rank, part, null = solve(A6, phi5, exp_half(6), 5)
print('alpha=0: consistent', cons, 'rank', rank, 'time', time.time() - t0, flush=True)
print('particular', part)
print('kernel', null)
# check: lower-degree defects of phi5 at level 6 vanish below degree 5
b = defects(A6, phi5, exp_half(6))
print('defect degrees present:', [sorted({len(k) for k in d}) for d in b])
