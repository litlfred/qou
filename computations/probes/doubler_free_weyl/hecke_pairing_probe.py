"""H3 of the preregistration addendum: the two-generator Hecke pairing g5 = E_2/c, eps = E_1/c in
H_3(q), exact and symbolic in q (sympy; no float). E_i = 2 sigma_i - h, h = q - 1/q, c = q + 1/q.

Blocks: trivial (sigma_i = q), sign (sigma_i = -1/q), and the 2-dim (2,1) block, built here by
solving the Hecke and braid relations rather than copied from a table.
"""
import sympy as sp

q = sp.symbols("q", positive=True)
h, c = q - 1 / q, q + 1 / q
a, d, b = sp.symbols("a d b")

s1 = sp.diag(q, -1 / q)
s2 = sp.Matrix([[a, b], [1, d]])
eqs = list(s2 * s2 - h * s2 - sp.eye(2)) + list(s1 * s2 * s1 - s2 * s1 * s2)
sols = [S for S in sp.solve(eqs, [a, b, d], dict=True) if sp.simplify(S[a] - S[d]) != 0]
assert sols, "no non-diagonal (2,1) solution"
S = sols[0]
s2 = s2.subs(S)
print("sigma_2 on (2,1):", sp.simplify(s2))
checks = []


def check(name, ok):
    checks.append(bool(ok))
    print(("PASS " if ok else "FAIL ") + name)


check("Hecke relation sigma_2^2 = h sigma_2 + 1",
      sp.simplify(s2 * s2 - h * s2 - sp.eye(2)) == sp.zeros(2))
check("braid relation", sp.simplify(s1 * s2 * s1 - s2 * s1 * s2) == sp.zeros(2))

E1, E2 = 2 * s1 - h * sp.eye(2), 2 * s2 - h * sp.eye(2)
g5, eps = E2 / c, E1 / c
check("g5^2 = 1, eps^2 = 1", sp.simplify(g5 * g5) == sp.eye(2) and sp.simplify(eps * eps) == sp.eye(2))
D = sp.eye(2) + g5 * eps
gw = sp.simplify(g5 * D + D * g5 - D * g5 * D)
check("Ginsparg-Wilson on the (2,1) block", gw == sp.zeros(2))

tr = sp.simplify((E2 * E1).trace())
check("tr(E_2 E_1) = -4 - 2 h^2", sp.simplify(tr - (-4 - 2 * h**2)) == 0)
detD = sp.factor(sp.simplify(D.det()))
print("det D on (2,1) =", detD)
check("det D = 4/c^2 (predicted |1 + e^{i theta}|^2)", sp.simplify(detD - 4 / c**2) == 0)
check("det D != 0 for every q > 0 (no zero mode on the (2,1) block)",
      sp.solve(sp.Eq(sp.numer(sp.together(detD)), 0), q) == [])
# one-dim blocks
for name, val in [("trivial", q), ("sign", -1 / q)]:
    e = (2 * val - h) / c
    Dv = sp.simplify(1 + e * e)
    check(f"{name} block: D = 2", Dv == 2)
print(f"\n{sum(checks)}/{len(checks)} checks pass")
