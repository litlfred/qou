"""Humbert's formula for the Bianchi orbifold H^3/PSL(2, Z[omega]) and its volume ratios, exactly.

Classical identity check only (Riley 1975; Humbert). No measured value, no mass law. Exact and symbolic:
with L = L(2, chi_{-3}) kept as a symbol,
  * L = (2/sqrt 3) Cl_2(2 pi/3)            (chi_{-3}(n) = (2/sqrt 3) sin(2 pi n/3)),
  * v3 = (3/2) Cl_2(2 pi/3) = (3 sqrt 3/4) L  (regular ideal tetrahedron, Lobachevsky),
  * u  = |d|^{3/2} zeta(2) L / (4 pi^2) with d = -3, zeta(2) = pi^2/6   (Humbert),
so every ratio below is an exact rational.
"""
import sympy as sp

L, pi = sp.symbols("L", positive=True), sp.pi
Cl = sp.sqrt(3) / 2 * L
v3 = sp.Rational(3, 2) * Cl
u = 3 ** sp.Rational(3, 2) * (pi ** 2 / 6) * L / (4 * pi ** 2)
print("Vol(O3)            =", sp.simplify(u), "  (L = L(2, chi_-3))")
for name, num in [("Vol(4_1)", 2 * v3), ("v3", v3), ("Vol(M_V)", 4 * v3), ("Vol(M_V^3)", 12 * v3)]:
    print(f"{name}/Vol(O3) =", sp.simplify(num / u))
