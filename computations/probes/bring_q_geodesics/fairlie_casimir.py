"""Quantum traces of the three Farey curves of the one-holed torus (quantum_torus.py conventions,
with h = q^{1/2} as the variable) generate a cyclically symmetric q-commutator algebra
(Fairlie / U'_q(so3); Bullock-Przytycki, Proc. AMS 128 (2000), math/9902117, punctured torus).
Checks, exactly (Laurent polynomials in h):
  (R) h^{-1} T_ab T_bc - h T_bc T_ab = (h^{-2} - h^2) T_ca, and cyclically;
  (C) scans Omega = -h^k0 T_ab T_bc T_ca + h^k1 T_ab^2 + h^k2 T_bc^2 + h^k3 T_ca^2 (|k| <= 3) for
      central elements and reports one as a Laurent polynomial in the boundary monomial [2,2,2]."""
from collections import defaultdict
import sympy as sp

h = sp.symbols('h', positive=True)
OM = [[0, 1, -1], [-1, 0, 1], [1, -1, 0]]
def omega(m, n):
    return sum(OM[i][j] * m[i] * n[j] for i in range(3) for j in range(3))
def mul(P, Q):
    out = defaultdict(lambda: sp.Integer(0))
    for m, cm in P.items():
        for n, cn in Q.items():
            k = tuple(m[i] + n[i] for i in range(3))
            out[k] += cm * cn * h**omega(m, n)        # q^{omega/2} = h^{omega}
    return {k: sp.expand(v) for k, v in out.items() if sp.expand(v) != 0}
def add(*terms):
    out = defaultdict(lambda: sp.Integer(0))
    for c, P in terms:
        for m, v in P.items():
            out[m] += c * v
    return {m: sp.expand(v) for m, v in out.items() if sp.expand(v) != 0}
def T(e, f):
    def vec(se, sf):
        v = [0, 0, 0]; v[e] += se; v[f] += sf; return tuple(v)
    return {vec(1, 1): 1, vec(-1, -1): 1, vec(-1, 1): 1}

A, B, C = T(0, 1), T(1, 2), T(2, 0)
for X, Y, Z, nm in [(A, B, C, 'ab,bc->ca'), (B, C, A, 'bc,ca->ab'), (C, A, B, 'ca,ab->bc')]:
    print(f"(R) {nm}: residual =", add((1/h, mul(X, Y)), (-h, mul(Y, X)), (-(h**-2 - h**2), Z)))

import itertools
ABC = mul(mul(A, B), C); AA, BB, CC = mul(A, A), mul(B, B), mul(C, C)
gens = [{(1, 0, 0): 1}, {(0, 1, 0): 1}, {(0, 0, 1): 1}]
def central(P):
    return all(add((1, mul(P, g)), (-1, mul(g, P))) == {} for g in gens)
found = []
for k0, k1, k2, k3 in itertools.product(range(-3, 4), repeat=4):
    Om = add((-h**k0, ABC), (h**k1, AA), (h**k2, BB), (h**k3, CC))
    if central(Om):
        found.append(((k0, k1, k2, k3), Om))
print("(C) central Omega = -h^k0 ABC + h^k1 A^2 + h^k2 B^2 + h^k3 C^2, (k0..k3) found:", [f[0] for f in found])
for key, Om in found[:1]:
    print("(C) Omega =", {m: sp.factor(v) for m, v in Om.items()})
    print("(C) only boundary monomials (k,k,k):", all(m[0] == m[1] == m[2] for m in Om))
