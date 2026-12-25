"""Preregistered in docs/audits/2026-12-07-nu-q-which-half.md §11 (commit e3279163e3).

Exact sympy checks H1-H5: the Madelung / Hamilton-Jacobi blocks and def:q-heat-equation
against the charts K1, K2, K4, K5 of §7. No numerical values; q is a symbol.
"""
import sympy as sp

eps = sp.symbols("epsilon", positive=True)  # q = 1 + eps, q > 1
q = 1 + eps
hq = 1 - 1 / q
results = []


def check(name, cond):
    ok = bool(sp.simplify(cond))
    results.append((name, ok))
    print(("PASS " if ok else "FAIL ") + name)


# chart = (edge length a, step duration c); lattice eq: J hq d_s psi = (hq/2) Delta_q psi
charts = {"K1": (1, 1), "K2": (1, hq), "K4": (hq, hq), "K5": (1, 1 / hq)}


def chart_kappa(a, c):
    # d_s = c d_t, Delta_q(lattice) = a^2 Delta_q(chart):
    # J hq c d_t psi = (hq/2) a^2 Delta psi  ->  J hq d_t psi = (hq a^2 / (2c)) Delta psi
    return hq * a**2 / (2 * c)


hbar = hq
for k, (a, c) in charts.items():
    kap = chart_kappa(a, c)
    m = hbar**2 / (2 * kap)
    D = kap / hbar
    charts[k] = dict(kappa=sp.simplify(kap), m=sp.simplify(m), D=sp.simplify(D))

K4 = charts["K4"]
check("H1 K4 kappa = hq^2/2", sp.Eq(K4["kappa"], hq**2 / 2))
check("H1 K4 m = 1", sp.Eq(K4["m"], 1))
check("H1 K4 Bohm coeff hbar^2/(2m) = hq^2/2", sp.Eq(hbar**2 / (2 * K4["m"]), hq**2 / 2))
check("H2 K4 Nelson D = hq/2", sp.Eq(K4["D"], hq / 2))
K1 = charts["K1"]
check("H3 K1 m = hq", sp.Eq(K1["m"], hq))
check("H3 K1 Bohm coeff = hq/2", sp.Eq(hbar**2 / (2 * K1["m"]), hq / 2))
check("H3 K1 Bohm coeff != Madelung block's hq^2/2", sp.Ne(sp.simplify(hbar**2 / (2 * K1["m"]) - hq**2 / 2), 0))
expectD = {"K1": sp.Rational(1, 2), "K2": 1 / (2 * hq), "K4": hq / 2, "K5": hq / 2}
for k, v in expectD.items():
    check(f"H4 {k} D = {v}", sp.Eq(charts[k]["D"], v))
# H5: q-heat coefficient 1 vs Nelson coefficient in K2 and K5 readings of "units of t_P"
sol_K2 = [1 + e for e in sp.solve(sp.Eq(charts["K2"]["D"], 1), eps)]
sol_K5 = [1 + e for e in sp.solve(sp.Eq(charts["K5"]["D"], 1), eps)]
check("H5 K2 coefficient 1 only at q = 2", sp.Eq(sp.FiniteSet(*sol_K2), sp.FiniteSet(2)))
check("H5 K5 coefficient 1 for no q > 1", sp.Eq(len([s for s in sol_K5 if s > 1]), 0))
check("H5 K4 coefficient 1 for no q > 1", sp.Eq(len([s for s in [1 + e for e in sp.solve(sp.Eq(charts['K4']['D'], 1), eps)] if s > 1]), 0))

n = sum(ok for _, ok in results)
print(f"{n}/{len(results)} checks pass")
