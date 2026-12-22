"""Spacing-principle probe (bean qou-djv9). Exact sympy; preregistration in PREREGISTRATION.md."""
import json
import sympy as sp

r, a, d = sp.symbols("r a d", positive=True)
pi = sp.pi
rho1 = sp.exp(-r / a) / (4 * pi * a**2 * r)
rho2 = sp.exp(-r / a) / (8 * pi * a**3)
vol = lambda f: sp.integrate(f * 4 * pi * r**2, (r, 0, sp.oo))

assert sp.simplify(vol(rho1) - 1) == 0 and sp.simplify(vol(rho2) - 1) == 0
m1 = sp.simplify(vol(r * rho1))          # <r> of rho1
m2 = sp.simplify(vol(r * rho2))          # <r> of rho2
ipr1 = sp.simplify(vol(rho1**2))
ipr2 = sp.simplify(vol(rho2**2))
cell = d**3 / sp.sqrt(2)
rws = (3 * cell / (4 * pi)) ** sp.Rational(1, 3)

def solve_d(eq):
    sol = [s for s in sp.solve(eq, d) if s.is_positive]
    assert len(sol) == 1, sol
    return sp.simplify(sol[0] / a)

out = {}
out["P1"] = solve_d(sp.Eq(cell, 1 / ipr1))
out["P2"] = solve_d(sp.Eq(cell, 1 / ipr2))
out["P3"] = solve_d(sp.Eq(d / 2, m1))
out["P4"] = solve_d(sp.Eq(rws, m1))
out["P5"] = solve_d(sp.Eq(rws, m2))
out["P7"] = solve_d(sp.Eq(d, m2))

U = (1 / r) * (1 - sp.exp(-r / a) * (1 + r / (2 * a)))
x = sp.symbols("x", positive=True)
dU = sp.simplify(sp.diff(U, r).subs(r, x * a) * a**2)   # dimensionless
# sign: dU<0 for all x>0 iff g(x) = e^x - 1 - x - x^2/2 - x^3/4 ... check numerator
num = sp.simplify(sp.numer(sp.together(dU * sp.exp(x))))
out["P6_dU_numerator"] = num

res = {}
for k in ["P1", "P2", "P3", "P4", "P5", "P7"]:
    v = out[k]
    res[k] = {"d_over_a": str(v), "rational": bool(v.is_rational), "equals_3": bool(sp.simplify(v - 3) == 0),
              "display": str(sp.N(v, 15))}
# P6: series of numerator to show sign
ser = sp.series(num, x, 0, 6).removeO()
res["P6"] = {"dU_numerator_times_e^x": str(num), "series": str(ser)}
res["moments"] = {"<r>_1": str(m1), "<r>_2": str(m2), "int rho1^2": str(ipr1), "int rho2^2": str(ipr2)}
print(json.dumps(res, indent=1))
