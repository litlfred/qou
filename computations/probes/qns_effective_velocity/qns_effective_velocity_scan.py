#!/usr/bin/env python3
"""EXPLORATORY follow-up to qns_effective_velocity_probe.py (bean qou-0nqs, step 2).

PRE-REGISTERED (written and committed before the first run), after the main probe's Q1-Q3
failed: with the viscous term (nu/n) d_x(n u_x) the map w = u + a phi_x does not move viscosity
into the Bohm coefficient (hand check: the w-equation is w_t + w w_x + h_x = kappa B + nu phi_x w_x).
The main probe's target was written in velocity form; the literature writes it in conservative
form. This scan writes the target in conservative form and scans the viscous term on both sides.

Original (n, u): d_t n + d_x(n u) = 0, d_t(n u) + d_x(n u^2) + d_x p = kappa n B + nu * V_o[n, u].
Target  (n, w): d_t n + d_x(n w) = a n_xx, d_t(n w) + d_x(n w^2) + d_x p = kappa' n B + nu' * V_t[n, w].
B = d_x(phi_xx/2 + phi_x^2/4), n = exp(phi), w = u + a phi_x.
Viscous forms for V_o and V_t: F1 = d_x(n f_x), F2 = d_xx(n f), F3 = n f_xx.
Question: for which pairs (V_o, V_t) do constants a != 0, nu', kappa' exist that close the map, and
what is kappa' - kappa there?
Prediction S1: at least one pair closes with kappa' = kappa - c nu^2, c > 0 rational (the
literature's Bohm shift). Prediction S2: every closing pair has a = +/- nu or +/- 2 nu, and the
point kappa' = 0 at the Madelung value kappa = 2 D^2 is nu = D * sqrt(2/c); the scan reports c for
each pair. ANTI-FIT: reports every closing pair; chooses none.
Exact sympy, no floats.
"""
import itertools
import sys
import sympy as sp

t, x = sp.symbols("t x", real=True)
kappa, nu, a, kp, nup, D = sp.symbols("kappa nu a kappa_p nu_p D")
phi = sp.Function("phi")(t, x)
w = sp.Function("w")(t, x)
p = sp.Function("p")
n = sp.exp(phi)
B = sp.diff(sp.diff(phi, x, 2) / 2 + sp.diff(phi, x) ** 2 / 4, x)

FORMS = {
    "F1": lambda f: sp.diff(n * sp.diff(f, x), x),
    "F2": lambda f: sp.diff(n * f, x, 2),
    "F3": lambda f: n * sp.diff(f, x, 2),
}

phi_t = (-sp.diff(n * w, x) + a * sp.diff(n, x, 2)) / n


def jet_coeffs(expr):
    for f, name in ((phi, "p"), (w, "w")):
        for k in range(5, 0, -1):
            expr = expr.subs(sp.diff(f, x, k), sp.Symbol(f"{name}{k}"))
        expr = expr.subs(f, sp.Symbol(f"{name}0"))
    expr = sp.expand(expr)
    gens = sorted([s for s in expr.free_symbols if s.name[0] in "pw" and s.name[1:].isdigit()
                   and s.name != "p0"], key=lambda s: s.name)
    if not gens:
        return [sp.simplify(expr)]
    return [sp.simplify(c) for c in sp.Poly(expr, *gens).coeffs()]


results = []
for (ko, Vo), (kt, Vt) in itertools.product(FORMS.items(), FORMS.items()):
    u = w - a * sp.diff(phi, x)
    # target momentum gives d_t(n w); hence d_t w
    nw_t = (-sp.diff(n * w ** 2, x) - sp.diff(p(n), x) + kp * n * B + nup * Vt(w))
    n_t = n * phi_t
    w_t = (nw_t - w * n_t) / n
    u_t = w_t - a * sp.diff(phi_t, x)
    nu_t = n_t * u + n * u_t
    r = nu_t + sp.diff(n * u ** 2, x) + sp.diff(p(n), x) - kappa * n * B - nu * Vo(u)
    r = sp.expand(sp.simplify(r / n))
    sols = sp.solve(jet_coeffs(r), [a, nup, kp], dict=True)
    sols = [s for s in sols if sp.simplify(s.get(a, a)) != 0]
    for s in sols:
        shift = sp.simplify(s.get(kp, kp) - kappa)
        results.append((ko, kt, s, shift))
        print(f"CLOSES V_o={ko} V_t={kt}: {s}; kappa'-kappa = {shift}")
    if not sols:
        print(f"no closure V_o={ko} V_t={kt}")

s1 = any(sp.simplify(sh) != 0 for *_, sh in results)
print(("PASS" if s1 else "FAIL"), "S1 some pair closes with a nonzero Bohm shift")
s2 = all(sp.simplify(sp.Abs(r[2].get(a, a))) in (nu, 2 * nu, sp.Abs(nu), 2 * sp.Abs(nu))
         for r in results) if results else False
print(("PASS" if s2 else "FAIL"), "S2 every closing pair has a = +/- nu or +/- 2 nu")
for ko, kt, s, sh in results:
    if sp.simplify(sh) != 0:
        roots = sp.solve(sp.Eq(2 * D ** 2 + sh, 0), nu)
        print(f"  V_o={ko} V_t={kt}: kappa'=0 at Madelung kappa=2D^2 for nu in {roots}")
sys.exit(0 if (s1 and s2) else 1)
