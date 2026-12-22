"""Muon premise instance, Direction 1 (PREREG.md, 2026-12-15): ring-mass carriers.

Exact: for each level n the proton pin r_pe = 2 X_n(q) F_Bor(q) - 12 is a polynomial equation
in Q[q] (r_pe is the rational CAL input below). Its real roots in (1, 3] are isolated exactly
(sympy real_roots, CRootOf); X_n is evaluated at each root only at the end, as a closed-form cut.
"""
from sympy import Rational, symbols, together, fraction, Poly, real_roots
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table (bean qou-q5pf)

# Labelled input table (CODATA 2022). r_pe is the CAL input; m_mu/m_e is used only to compare.
INPUTS = {
    "r_pe": Rational(_codata_value("proton-electron mass ratio")),
    "m_mu_over_m_e": Rational("206.7682827"),
}

q = symbols("q", positive=True)
h = q - 1 / q
hbar = 1 - 1 / q
tr_bor = (4 + h**2 - 3 * h**4 - h**6) / (h**2 + 4)
F_bor = tr_bor * (q + 1 / q) * (q**2 + 1 + q**-2) / q**3
R = (q**8 + q**4 - q**2 + 1) / (q**6 * (q**4 + 1))

for n in (0, 1, 2):
    X = R / hbar ** (2 * n)
    num, _ = fraction(together(2 * X * F_bor - 12 - INPUTS["r_pe"]))
    P = Poly(num, q)
    roots = [r for r in real_roots(P) if r > 1 and r <= 3]
    print(f"n={n} roots in (1,3]: {len(roots)}")
    for r in roots:
        x = X.subs(q, r)
        print(f"  q0={r.evalf(15)}  Fbor={F_bor.subs(q, r).evalf(10)}  mu/e={x.evalf(12)}"
              f"  rel={(x / INPUTS['m_mu_over_m_e'] - 1).evalf(6)}")
