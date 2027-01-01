#!/usr/bin/env python3
"""Exact check of the effective-velocity map of the quantum Navier--Stokes literature
(bean qou-0nqs; owner card 2026-12-31 "a b c", step 2; memo
docs/audits/2026-11-30-qns-nu-q-derivation-options.md section 3c).

PRE-REGISTERED (written and committed before the first run).

One space dimension, density n = exp(phi), velocity u. Bohm force with coefficient kappa:
    kappa * d_x( (d_xx sqrt n) / sqrt n ) = kappa * d_x( phi_xx/2 + phi_x^2/4 ).
The Madelung value is kappa = hbar^2/(2 m^2) = 2 D^2 with Nelson's D = hbar/(2m).
System (n, u):
    d_t n + d_x(n u) = 0,
    d_t u + u u_x + d_x h(n) = kappa d_x(phi_xx/2 + phi_x^2/4) + V[u],
with h an arbitrary enthalpy and the viscous term V in one of three forms:
    form J (Juengel 2010):     V = (nu/n) d_x(n u_x)
    form S (symmetric stress): V = (2 nu/n) d_x(n u_x)        (1D reduction of 2 nu div(n D(u)))
    form L (Laplacian, as in def:q-navier-stokes): V = nu u_xx
Effective velocity w = u + a phi_x (that is u + a d_x log n). Target closed system (n, w):
    d_t n + d_x(n w) = a n_xx,
    d_t w + w w_x + d_x h(n) = kappa' d_x(phi_xx/2 + phi_x^2/4) + (nu'/n) d_x(n w_x).
Predictions:
Q1  Form J: the map closes exactly with a = nu, nu' = nu, kappa' = kappa - nu^2/2
    (Juengel's eps0^2 = eps^2 - nu^2/4 with kappa = 2 eps^2).
Q2  Form S: it closes exactly with a = 2 nu, nu' = 2 nu, kappa' = kappa - 2 nu^2.
Q3  With the Madelung value kappa = 2 D^2, kappa' = 0 (the Bohm term is removed and the (n, w)
    system is a viscous Euler system with a diffusive continuity equation) exactly at
    nu = 2 D = hbar/m in form J and at nu = D = hbar/(2m) in form S.
Q4  Form L: no constants a != 0, nu', kappa' close the map into the target shape (the residual
    keeps terms in phi_x that no choice removes), unless nu = 0.
Q5  a = 0 (no map) closes only with nu' = nu (form J) and kappa' = kappa: the map is what moves
    viscosity into the Bohm coefficient.
ANTI-FIT AUDIT (owner standing rule "if m=1 is result, warn me"): Q3 locates the special point; it
does not make the ratio nu/D forced. Which value is special depends on the form of the viscous
term (J or S), and in the literature kappa and nu are independent parameters. The probe reports
the special point for each form; it does not choose one.
Exact sympy, no floats.
"""
import sys
import sympy as sp

t, x = sp.symbols("t x", real=True)
kappa, nu, a, kp, nup, D = sp.symbols("kappa nu a kappa_p nu_p D")
phi = sp.Function("phi")(t, x)
w = sp.Function("w")(t, x)
h = sp.Function("h")
fails = 0


def report(n, ok, d=""):
    global fails
    print(("PASS" if ok else "FAIL"), n, d)
    fails += 0 if ok else 1


n = sp.exp(phi)
bohm = lambda k: k * sp.diff(sp.diff(phi, x, 2) / 2 + sp.diff(phi, x) ** 2 / 4, x)


def visc(form, nu_, vel):
    if form == "J":
        return nu_ / n * sp.diff(n * sp.diff(vel, x), x)
    if form == "S":
        return 2 * nu_ / n * sp.diff(n * sp.diff(vel, x), x)
    if form == "L":
        return nu_ * sp.diff(vel, x, 2)
    raise ValueError(form)


# Closed (n, w) system: time derivatives from the target equations.
phi_t = (-sp.diff(n * w, x) + a * sp.diff(n, x, 2)) / n          # d_t n = n phi_t
w_t = (-w * sp.diff(w, x) - sp.diff(h(n), x) + bohm(kp)
       + nup / n * sp.diff(n * sp.diff(w, x), x))


def residuals(form):
    """Residuals of the original (n, u) system under u = w - a phi_x, using the target system."""
    u = w - a * sp.diff(phi, x)
    # continuity: d_t n + d_x(n u) with d_t n = n phi_t
    r_cont = sp.simplify(n * phi_t + sp.diff(n * u, x))
    # momentum: d_t u = w_t - a d_x(phi_t)
    u_t = w_t - a * sp.diff(phi_t, x)
    r_mom = u_t + u * sp.diff(u, x) + sp.diff(h(n), x) - bohm(kappa) - visc(form, nu, u)
    return r_cont, sp.expand(sp.simplify(r_mom))


def jet_coeffs(expr):
    """Coefficients of expr as a polynomial in the x-derivatives of phi and w."""
    syms = {}
    for f, name in ((phi, "p"), (w, "w")):
        for k in range(5, 0, -1):
            s = sp.Symbol(f"{name}{k}")
            syms[s] = None
            expr = expr.subs(sp.diff(f, x, k), s)
        s0 = sp.Symbol(f"{name}0")
        expr = expr.subs(f, s0)
    expr = sp.expand(expr)
    gens = [s for s in expr.free_symbols if s.name[0] in "pw" and s.name[1:].isdigit()
            and s.name not in ("p0",)]
    poly = sp.Poly(expr, *sorted(gens, key=lambda s: s.name))
    return [sp.simplify(c) for c in poly.coeffs()]


def solve_form(form):
    r_cont, r_mom = residuals(form)
    eqs = jet_coeffs(r_mom)
    cont_zero = sp.simplify(r_cont) == 0
    sols = sp.solve(eqs, [a, nup, kp], dict=True)
    return cont_zero, sols


# Q1
cz, sols = solve_form("J")
want = {a: nu, nup: nu, kp: kappa - nu ** 2 / 2}
ok = cz and any(all(sp.simplify(s.get(k, k) - v) == 0 for k, v in want.items()) for s in sols)
report("Q1 form J closes with a=nu, nu'=nu, kappa'=kappa-nu^2/2", ok, f"solutions={sols}")
sols_J = sols

# Q2
cz, sols = solve_form("S")
want = {a: 2 * nu, nup: 2 * nu, kp: kappa - 2 * nu ** 2}
ok = cz and any(all(sp.simplify(s.get(k, k) - v) == 0 for k, v in want.items()) for s in sols)
report("Q2 form S closes with a=2nu, nu'=2nu, kappa'=kappa-2nu^2", ok, f"solutions={sols}")
sols_S = sols

# Q3
madelung = {kappa: 2 * D ** 2}
kJ = [sp.factor((s[kp]).subs(madelung)) for s in sols_J if kp in s and s.get(a) == nu]
kS = [sp.factor((s[kp]).subs(madelung)) for s in sols_S if kp in s and s.get(a) == 2 * nu]
rootsJ = sp.solve(kJ[0], nu) if kJ else []
rootsS = sp.solve(kS[0], nu) if kS else []
okJ = set(map(sp.simplify, rootsJ)) == {2 * D, -2 * D}
okS = set(map(sp.simplify, rootsS)) == {D, -D}
report("Q3 kappa'=0 at nu=2D (form J) and nu=D (form S)", okJ and okS,
       f"J: {rootsJ}, S: {rootsS}")

# Q4
cz, sols = solve_form("L")
nontriv = [s for s in sols if sp.simplify(s.get(a, a)) != 0]
report("Q4 form L does not close for a != 0 (nu != 0)", cz and not nontriv, f"solutions={sols}")

# Q5: a = 0
r_cont, r_mom = residuals("J")
eqs = jet_coeffs(r_mom.subs(a, 0))
sols0 = sp.solve(eqs, [nup, kp], dict=True)
ok = any(sp.simplify(s.get(nup) - nu) == 0 and sp.simplify(s.get(kp) - kappa) == 0 for s in sols0)
report("Q5 a=0 closes only with nu'=nu, kappa'=kappa", ok and len(sols0) == 1, f"solutions={sols0}")

print("ANTI-FIT: the special point kappa'=0 is nu=2D (form J) / nu=D (form S); kappa and nu are "
      "independent parameters in the literature, so this locates a point and forces no ratio.")
sys.exit(1 if fails else 0)
