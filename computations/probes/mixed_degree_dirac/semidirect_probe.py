"""Semidirect-product test (owner 2026-12-06 03:15Z). Exact sympy, no measured value. Scope (a).
theta: sigma_i -> -sigma_i^-1 (linear automorphism of H_n(q); sigma^-1 alone satisfies the relation with h -> -h, so the bare swap is not an automorphism)."""
import sympy as sp, itertools
q = sp.symbols("q", positive=True); h = q - 1/q
# (0) theta is an automorphism: (-s^-1)^2 = h(-s^-1) + 1
s = sp.symbols("s"); inv = s - h
assert sp.simplify(sp.expand((-inv)**2 - h*(-inv) - 1).subs(s**2, h*s + 1)) == 0 or sp.simplify(sp.rem(sp.expand((-inv)**2 - h*(-inv) - 1), s**2 - h*s - 1, s)) == 0
print("theta respects the Hecke relation; bare swap sigma<->sigma^-1 sends the relation to x^2 = -h x + 1 (needs q -> 1/q)")
# (1) explicit 2-dim irrep of H_3 (shape (2,1)): s0 diagonal, s1 from braid relation
a, b, c, d = sp.symbols("a b c d")
S0 = sp.diag(q, -1/q); S1 = sp.Matrix([[a, 1], [c, d]])
eqs = [S1.trace() - h, S1.det() + 1] + list(sp.simplify(S0*S1*S0 - S1*S0*S1))
sol = sp.solve(eqs, [a, c, d], dict=True); print("solutions:", sol)
sol = sol[0]; S0 = sp.simplify(S0); S1 = sp.simplify(S1.subs(sol)); print("s0 =", S0.tolist(), "s1 =", S1.tolist())
assert sp.simplify(S0*S0 - h*S0 - sp.eye(2)) == sp.zeros(2) and sp.simplify(S1*S1 - h*S1 - sp.eye(2)) == sp.zeros(2)
assert sp.simplify(S0*S1*S0 - S1*S0*S1) == sp.zeros(2)
T0 = sp.simplify(-S0.inv()); T1 = sp.simplify(-S1.inv())
# (2) is theta inner in the 2-dim block? solve J S_i = T_i J
j = sp.symbols("j0:4"); J = sp.Matrix(2, 2, j)
lin = list(J*S0 - T0*J) + list(J*S1 - T1*J)
sols = sp.solve(lin, j, dict=True); print("J family:", sols)
Jm = sp.simplify(J.subs(sols[0])); free = list(Jm.free_symbols - {q}); print("free params:", free)
Jm = sp.simplify(Jm.subs({f: 1 for f in free[:1]})); print("J =", Jm.tolist(), " det =", sp.simplify(Jm.det()))
print("J^2 =", sp.simplify(Jm*Jm).tolist())
cc = sp.simplify(S0*S1)   # rotation c = sigma0 sigma1
c3 = sp.simplify(cc**3); print("c^3 =", c3.tolist(), "(scalar = full twist on this block)")
Jc = sp.simplify(Jm*cc*Jm.inv()); print("J c J^-1 =", Jc.tolist())
print("(sigma1 sigma0)^-1 =", sp.simplify((S1*S0).inv()).tolist(), " theta(c)=T0*T1 =", sp.simplify(T0*T1).tolist())
c_inv = sp.simplify(cc.inv()); ratio = sp.simplify(Jc * cc)   # J c J^-1 = scalar * c^-1 ?  <=> Jc*c scalar
print("J c J^-1 * c =", ratio.tolist())
# (3) action on the irreps of H_3: characters of s_i on (3), (1^3), (2,1)
print("theta on 1-dim irreps: s -> q (trivial) maps to -1/q^-1 ... theta(s)=-s^-1 acts as", sp.simplify(-1/q), "on the rep where s=q; and as", sp.simplify(q), "where s=-1/q: swaps (3) <-> (1^3); (2,1) is theta-stable")
# (4) reflection K = sigma0 J inverts the rotation; K^2 scalar -> projective S3 = Z3 x| Z2
K = sp.simplify(S0*Jm)
print("K c K^-1 - c^-1 =", sp.simplify(K*cc*K.inv() - cc.inv()).tolist(), " K^2 =", sp.simplify(K*K).tolist())
# (5) D = s0+s0^-1 acts on the block; J anticommutes with D (D is theta-odd), D^2 scalar -> Clifford pair
Dd = sp.simplify(S0 + S0.inv()); print("J D + D J =", sp.simplify(Jm*Dd + Dd*Jm).tolist(), " (zero => D theta-odd on the block)")
Dd2 = sp.simplify(Dd*Dd); print("D^2 =", Dd2.tolist())
# (6) action on D+, D-: theta(D+) = -D-, theta(D-) = -D+ (from theta(s^-1) = -s); D+ - D- = n h invariant, D+ + D- odd
print("OK")
