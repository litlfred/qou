"""Spectrum of a 5-cycle on H^0(B, K^N), exact and for every N >= 2, from the graded ring
k[x0..x4]/(e1,e2,e3).  Its trace series is (1-t)(1-t^2)(1-t^3)/(1-t^5), as the 5-cycle permutes the xi."""
import sympy as sp
t, z, k = sp.symbols('t z k')
# 1/det(1 - t*rho) on k[x0..x4] is 1/(1-t^5); e1, e2, e3 are invariant of degree 1, 2, 3
P = sp.Poly(sp.expand((1-t)*(1-t**2)*(1-t**3)), t)
p = {m[0]: c for m, c in P.terms()}
# coefficient of t^N in P/(1-t^5): the sum of p_i over i = N mod 5 with i <= N.
# For N >= 2 the bound i <= N removes nothing (deg P = 6, and 6 = 1 mod 5), so it depends on N mod 5 only.
assert P.degree() == 6
chi = {r: sum(c for i, c in p.items() if i % 5 == r) for r in range(5)}
print("trace of rho by N mod 5 (N >= 2):", chi)
# rho has trace chi and so has every power rho^a, a = 1..4 (conjugate in S5); invert the characters of Z/5
for r in range(5):
    dim = 6*(5*k+r)-3
    m0, mj = sp.expand((dim+4*chi[r])/sp.Integer(5)), sp.expand((dim-chi[r])/sp.Integer(5))
    assert sp.expand(m0+4*mj-dim) == 0 and all(c.is_integer for e in (m0, mj) for c in sp.Poly(e, k).coeffs())
    print(f"N = 5k+{r}: eigenvalue 1 occurs {m0} times, each other fifth root {mj}")
# tangent weights at the four fixed points P_a = (z^{aj})_j: tangent direction v_b, b not in {0, a, -a, -2a}
print("tangent weight at P_a:", {a: [(b-a) % 5 for b in range(1, 5) if b != a and (a+b) % 5 and (2*a+b) % 5] for a in range(1, 5)})
