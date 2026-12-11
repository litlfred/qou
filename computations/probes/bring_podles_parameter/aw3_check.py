"""Check, on the quantum torus of Bring's systole torus, that the Farey quantum traces satisfy
Koornwinder's two-generator AW(3) relations (SIGMA 3 (2007) 063, (2.1)-(2.2), (2.4)) with the
structure constants of the (sigma, tau)-spherical family at sigma = tau = 0:
  e4 = Q^2 (Q = AW base), B = D0 = D1 = 0, C0 = (Q - 1/Q)^2, C1 = Q (Q - 1/Q)^2.
K0 = alpha * T_bc, K1 = beta * T_ab; solves for alpha, beta and both AW bases Q = q, 1/q. Exact."""
import sys; sys.path.insert(0, '../bring_q_geodesics')
import sympy as sp
from collections import defaultdict
exec(open('../bring_q_geodesics/fairlie_casimir.py').read().split("xs = sp.symbols")[0].split("import itertools")[0].split("A, B, C = T(0, 1)")[0])
A, B = T(0, 1), T(1, 2)
al, be = sp.symbols('alpha beta', nonzero=True)
for Qn, Q in [('q', h**2), ('1/q', h**-2)]:
    C0 = (Q - 1/Q)**2; C1 = Q*(Q - 1/Q)**2
    K0 = {m: al*v for m, v in B.items()}; K1 = {m: be*v for m, v in A.items()}
    qq = Q + 1/Q
    r1 = add((qq, mul(mul(K1, K0), K1)), (-1, mul(mul(K1, K1), K0)), (-1, mul(K0, mul(K1, K1))), (-C0, K0))
    r2 = add((qq, mul(mul(K0, K1), K0)), (-1, mul(mul(K0, K0), K1)), (-1, mul(K1, mul(K0, K0))), (-C1, K1))
    eqs = [sp.numer(sp.together(v)) for v in list(r1.values()) + list(r2.values())]
    sol = sp.solve(eqs, [al, be], dict=True)
    print(f"AW base Q = {Qn}: alpha, beta solving (2.1)-(2.2) with B = D0 = D1 = 0:", sol)
