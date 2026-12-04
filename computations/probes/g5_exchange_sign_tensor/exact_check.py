"""Exact checks for issue #11216 (sympy, no floats, no measured input).

C1 s-wave exchange operators: on the Pauli-allowed s-wave pair space (4 spin x 4 isospin,
   antisymmetric in spin-isospin), P_sigma*P_tau = -1, and (S,T)=(1,0) vs (0,1) are split by
   Bartlett/Heisenberg only.
C2 One-pion central factor (s1.s2)(t1.t2) = -3 on both channels.
C3 A Hecke bond letter a + b*sigma on one strand label, tensored with the identity on a two-state
   spatial space {L=0, L=2}, has zero block between the spatial states.
C4 The tensor operator S12(z) kills the spin singlet and maps the triplet m=0 state to a nonzero
   vector (so S=1 has a partner coupling, S=0 has none).
"""
import sympy as sp
from sympy.physics.quantum import TensorProduct as TP

I2 = sp.eye(2)
sx = sp.Matrix([[0, 1], [1, 0]]); sy = sp.Matrix([[0, -sp.I], [sp.I, 0]]); sz = sp.Matrix([[1, 0], [0, -1]])
def dot(a):  # sigma1.sigma2 on 2 particles
    return sum((TP(s, s) for s in (sx, sy, sz)), sp.zeros(4))
SS = dot(None)
P = (sp.eye(4) + SS) / 2            # exchange operator on one label pair
sing = sp.Matrix([0, 1, -1, 0]); trip0 = sp.Matrix([0, 1, 1, 0])
ok = []
# C1/C2 on product states |S>|T>
for (vs, S), (vt, T) in [((trip0, 1), (sing, 0)), ((sing, 0), (trip0, 1))]:
    v = TP(vs, vt)
    Ps = TP(P, sp.eye(4)); Pt = TP(sp.eye(4), P)
    ok.append(sp.simplify(Ps * Pt * v + v) == sp.zeros(16, 1))           # P_sigma P_tau = -1
    ok.append(sp.simplify(TP(SS, SS) * v + 3 * v) == sp.zeros(16, 1))     # OPE central = -3
    ok.append(sp.simplify(Ps * v - (1 if S == 1 else -1) * v) == sp.zeros(16, 1))
# C3
q, a, b = sp.symbols('q a b')
sigma = sp.Matrix([[q, 0], [0, -1 / q]])     # Hecke generator in its eigenbasis (sym, antisym)
L = a * sp.eye(2) + b * sigma
M = TP(L, I2)                                # label (x) spatial {L=0, L=2}
off = [M[i, j] for i in range(4) for j in range(4) if i % 2 != j % 2]
ok.append(all(sp.simplify(e) == 0 for e in off))
# C4
S12 = 3 * TP(sz, sz) - SS
ok.append(sp.simplify(S12 * sing) == sp.zeros(4, 1))
ok.append(sp.simplify(S12 * trip0) != sp.zeros(4, 1))
print("checks:", ok)
print(f"{sum(ok)}/{len(ok)} pass")
assert all(ok)
