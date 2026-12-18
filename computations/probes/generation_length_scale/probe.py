#!/usr/bin/env python3
"""Preregistered probe (PREREG.md): a separate length scale per lepton generation. Exact sympy."""
import sympy as sp

INPUTS = {"q0_production": "1.109978582751380", "ratio_tau_mu": "16.8170", "m_tau_over_m_e": "3477.23"}
VOL = {2: sp.Rational("2.029883212819307"), 3: sp.Rational("2.989120282930")}  # census periods
q = sp.symbols("q", positive=True)


def hb(x):
    return 1 - 1 / x


ell = 2 * q**3 * (q**2 + 1) / ((q + 1) * (q**4 + 1))
rules = {
    "S1 Vol/hbar^g": {g: VOL[g] / hb(q) ** g for g in (2, 3)},
    "S2 Vol/hbar^(2g-2)": {g: VOL[g] / hb(q) ** (2 * g - 2) for g in (2, 3)},
    "S3 Vol/hbar_{q^(2g-3)}^2": {g: VOL[g] / hb(q ** (2 * g - 3)) ** 2 for g in (2, 3)},
    "S4+ Vol/hbar^2 * ell^(g-2)": {g: VOL[g] / hb(q) ** 2 * ell ** (g - 2) for g in (2, 3)},
    "S4- Vol/hbar^2 * ell^-(g-2)": {g: VOL[g] / hb(q) ** 2 * ell ** (-(g - 2)) for g in (2, 3)},
}
q0 = sp.Rational(INPUTS["q0_production"])
meas = sp.Rational(INPUTS["ratio_tau_mu"])
print(f"measured tau/mu = {sp.N(meas, 6)}; q0 = {sp.N(q0, 12)}; ell(q0) = {sp.N(ell.subs(q, q0), 8)}")
for name, m in rules.items():
    r = sp.simplify(m[3] / m[2])
    v0 = r.subs(q, q0)
    scan = [sp.N(r.subs(q, sp.Rational(x)), 4) for x in ("101/100", "21/20", "11/10", "6/5", "3/2", "2")]
    err = sp.N(v0 / meas - 1, 5)
    mu0, tau0 = sp.N(m[2].subs(q, q0), 7), sp.N(m[3].subs(q, q0), 7)
    print(f"{name}: tau/mu at q0 = {sp.N(v0, 7)} (err {err}); m_mu/m_e {mu0}, m_tau/m_e {tau0}; "
          f"scan q=1.01,1.05,1.1,1.2,1.5,2 -> {scan}; {'PASS' if abs(err) < 0.01 else 'fail'}")
# diagnostic only (a fit, never a result)
x = sp.symbols("x", positive=True)
target = sp.Rational(INPUTS["m_tau_over_m_e"])
sol = [s for s in sp.solve(sp.Eq(VOL[3], target * (1 - 1 / x) ** 2), x) if s > 1]
qt = sol[0]
print(f"diagnostic: q_tau needed by the volume rule = {sp.N(qt, 10)}; "
      f"log(q_tau)/log(q0) = {sp.N(sp.log(qt) / sp.log(q0), 8)}")
