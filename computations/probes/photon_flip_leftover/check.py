"""Symbolic check (exact, sympy): in the 2-dim irrep of H_3(q), when does the photon
gamma = 1 + phi0*s0 + phi1*s1 + phi01*s0*s1^-1 commute with a spoke generator?
Commuting is exactly when the flipped-fan leftover [h0, B] (RibbonFlipStokes.fan_leftover_eq_one_iff)
vanishes with B = gamma. Exact over Q(q); no measured input."""
import sympy as sp
q, a, b, c = sp.symbols('q phi0 phi1 phi01')
d = q + 1/q
E1 = sp.Matrix([[d, 1], [0, 0]]); E2 = sp.Matrix([[0, 0], [1, d]]); I = sp.eye(2)
s0, s1 = q*I - E1, q*I - E2
assert sp.simplify(s0*s0 - (q - 1/q)*s0 - I) == sp.zeros(2)
assert sp.simplify(s0*s1*s0 - s1*s0*s1) == sp.zeros(2)
g = I + a*s0 + b*s1 + c*s0*s1.inv()
for name, h, unk in [('s0', s0, [b, c]), ('s1', s1, [a, c])]:
    C = sp.simplify(g*h - h*g)
    print(name, sp.solve([e for e in C if e != 0], unk, dict=True))
