"""Exact checks for docs/audits/2026-12-27-bring-base-divisor-directions.md (integers only)."""
from sympy import Poly, discriminant, expand, gcd, groebner, symbols

z, X, u, v, s = symbols("z X u v s")

# The colour cubic has six simple branch points; z = 0 and z = infinity are not among them.
F = X**3 + (z + 1) * X**2 + (z**2 + z + 1) * X + (z**3 + z**2 + z + 1)
D = Poly(discriminant(F, X), z)
assert D.degree() == 6 and D.eval(0) == -16
assert Poly(gcd(D, D.diff(z)), z).degree() == 0

# Blowing up the plane at a simple tangency u = v**2: the curve meets the new line once.
assert expand((u - v**2).subs(u, v * s) - v * (s - v)) == 0

# x0 and x1 have no common zero on Bring's curve, so x0/x1 has degree 6.
x = symbols("x0:5")
G = groebner([x[0], x[1], *(sum(t**k for t in x) for k in (1, 2, 3))], *x, order="grevlex")
assert G.is_zero_dimensional

# In the coordinates w_k the quadric is w1*w4 + w2*w3 = 0, a product of two lines, and the
# cubic restricts to it with bidegree (3, 3).
w = dict(zip(range(1, 5), symbols("w1:5")))
p3 = sum(w[i] * w[j] * w[k] for i in w for j in w for k in w if (i + j + k) % 5 == 0)
l0, l1, m0, m1 = symbols("l0 l1 m0 m1")
par = {w[1]: l0 * m0, w[4]: l1 * m1, w[2]: l0 * m1, w[3]: -l1 * m0}
assert expand((w[1] * w[4] + w[2] * w[3]).subs(par, simultaneous=True)) == 0
P = Poly(expand(p3.subs(par, simultaneous=True)), l0, l1, m0, m1)
assert {(a + b, c + d) for a, b, c, d in P.monoms()} == {(3, 3)}

# The degree-3 map has 12 branch points (one of them at m1 = 0, one at infinity).
B = Poly(discriminant(P.as_expr().subs({l1: 1, m0: 1}), l0), m1)
assert B.degree() == 11 and Poly(gcd(B, B.diff(m1)), m1).degree() == 0
print("all checks passed")
