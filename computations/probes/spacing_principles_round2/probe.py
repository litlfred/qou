"""Round 2 of the d = 3a principles (bean qou-djv9). Exact sympy; see PREREGISTRATION.md."""
import json
import sympy as sp

a, D, s, r, d = sp.symbols("a D s r d", positive=True)
p = s**2 * sp.exp(-s / a) / (2 * a**3)  # radial law of rho_2, unit mass
out = {}

# T1  R1: argmin <(r-d)^2>
E = sp.integrate(p * (s - d) ** 2, (s, 0, sp.oo))
dstar = sp.solve(sp.diff(E, d), d)
out["T1_R1_minimiser_over_a"] = [str(sp.simplify(x / a)) for x in dstar]

# T2  R2: f(D) = E|D + y|, shell average of |D + y| at |y| = s
g_in = D + s**2 / (3 * D)   # s < D
g_out = s + D**2 / (3 * s)  # s > D
f = sp.integrate(p * g_in, (s, 0, D)) + sp.integrate(p * g_out, (s, D, sp.oo))
excess = sp.simplify(f - D)
x = sp.symbols("x", positive=True)
ex = sp.simplify((excess / a).subs(D, x * a))
out["T2_f_minus_D_over_a"] = str(ex)
out["T2_limit_x_to_0"] = str(sp.limit(ex, x, 0))
out["T2_limit_x_to_oo"] = str(sp.limit(ex, x, sp.oo))
der = sp.simplify(sp.diff(ex, x))
out["T2_derivative"] = str(der)
out["T2_positive_roots"] = str(sp.solve(sp.Eq(ex, 0), x))

# T3  R3: entropy volume
rho2 = sp.exp(-r / a) / (8 * sp.pi * a**3)
h = sp.simplify(-sp.integrate(4 * sp.pi * r**2 * rho2 * sp.log(rho2), (r, 0, sp.oo)))
vol = sp.simplify(sp.exp(h))
ratio3 = sp.simplify(sp.root(sp.sqrt(2) * vol, 3) / a)
out["T3_entropy"] = str(h)
out["T3_d_over_a"] = str(ratio3)
out["T3_d_over_a_cubed"] = str(sp.simplify(ratio3**3))
out["T3_display_d_over_a"] = str(sp.N(ratio3, 15))
out["T3_cube_minus_27_sign"] = str(sp.sign(sp.N(ratio3**3 - 27, 30)))

json.dump(out, open("probe.out.json", "w"), indent=1, ensure_ascii=False)
print(json.dumps(out, indent=1, ensure_ascii=False))
