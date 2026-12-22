"""Product form of braided gauge-commuting crossings on U = V ⊗ W (bean qou-ijqk).

Exact sympy over Q(p, q); no floats, no measured values. Method fixed in PREREGISTRATION.md.
"""
from functools import reduce
import sympy as sp

q, p, a, b, c, d, x, y, z = sp.symbols("q p a b c d x y z")
I2 = sp.eye(2)
K = sp.kronecker_product


def burau(t):
    """Reduced Burau representatives of the (2,1) block of H_3(t)."""
    return sp.Matrix([[t, 0], [1, -1 / t]]), sp.Matrix([[-1 / t, 1], [0, t]])


checks = []
for t in (q, p):
    g1, g2 = burau(t)
    checks.append(sp.simplify(g1 * g2 * g1 - g2 * g1 * g2) == sp.zeros(2))
    checks.append(sp.simplify((g1 - t * I2) * (g1 + I2 / t)) == sp.zeros(2))
print("S0 Burau reps satisfy braid + Hecke relations:", all(checks))

# S2: YB for x + y g in a 2-dim H_3(t) block factors as x*y*(t*x + (t^2 - 1)*y)
g1, g2 = burau(q)
T12, T23 = x * I2 + y * g1, x * I2 + y * g2
f = [sp.factor(sp.together(e)) for e in (T12 * T23 * T12 - T23 * T12 * T23) if sp.simplify(e) != 0]
gx = reduce(sp.gcd, [sp.numer(e) for e in f])
print("S2 2-dim block YB gcd of entries:", sp.factor(gx))

G1, G2 = burau(q)
H1, H2 = burau(p)


def S(g, h):
    return a * K(I2, I2) + b * K(g, I2) + c * K(I2, h) + d * K(g, h)


S12, S23 = S(G1, H1), S(G2, H2)
YB = S12 * S23 * S12 - S23 * S12 * S23
al, be = [q, -1 / q], [p, -1 / p]
qside, pside = [1, -q**-2, -q**2], [1, -p**-2, -p**2]
sat = p * q * (q**2 - 1) * (q**2 + 1) * (p**2 + 1) * (p**4 + p**2 + 1)
units = 0
for rp in qside:
    for rm in qside:
        if rp == rm:
            continue
        for tp in pside:
            s = {(0, 0): 1, (1, 0): rp, (0, 1): tp, (1, 1): tp * rm}
            eqs = [a + b * al[i] + c * be[j] + d * al[i] * be[j] - s[(i, j)]
                   for i in range(2) for j in range(2)]
            sol = sp.solve(eqs, [a, b, c, d], dict=True)[0]
            nums = [sp.numer(sp.together(sp.simplify(e))) for e in YB.subs(sol)]
            nums = [n for n in nums if n != 0]
            g = reduce(lambda u, v: sp.gcd(u, v), [sp.Poly(n, p, q) for n in nums])
            G = sp.groebner(nums + [z * sat - 1], z, p, q, order="lex")
            unit = [e for e in G.exprs if not e.has(z)] == [1]
            units += unit
            print(f"S4 ratios q-side ({rp}, {rm}), p-side {tp}: gcd = {sp.factor(g.as_expr())}; "
                  f"unit ideal after saturation = {unit}")
print(f"P1: {units}/18 unit ideals")
