"""Uehling -1/5 Lamb piece: exact check of P2 and P3 (PREREGISTRATION.md).

Exact sympy rationals; m = 1 units; alpha/pi factored out. No measured value enters.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
import sympy as sp

b, x, s, u = sp.symbols("beta x s u", positive=True)

# P2a: dispersive moment, spinor weight rho = beta (3 - beta^2)/2, beta = sqrt(1 - 4/s)
rho_f = b * (3 - b**2) / 2
rho_s = b**3 / 4
# substitution s = 4/(1 - beta^2): ds/s^2 = 2 beta dbeta / 4
def moment(rho):
    return sp.integrate(rho * 2 * b / 4, (b, 0, 1))

mom_f_beta = moment(rho_f)
# the same moment directly in s, as a check of the substitution
rho_f_s = (1 + 2 / s) * sp.sqrt(1 - 4 / s)
mom_f_s = sp.integrate(rho_f_s / s**2, (s, 4, sp.oo))

slope_disp = sp.Rational(1, 3) * mom_f_beta          # Pi'(0) m^2 / (alpha/pi)
slope_feyn = 2 * sp.integrate(x**2 * (1 - x)**2, (x, 0, 1))

# certificates of S1, S2
F = 5 * b**3 - b**5
G = 6 * x**5 - 15 * x**4 + 10 * x**3
cert_S1 = (sp.expand(sp.diff(F, b) - 5 * b**2 * (3 - b**2)) == 0, F.subs(b, 1) - F.subs(b, 0))
cert_S2 = (sp.expand(sp.diff(G, x) - 30 * x**2 * (1 - x)**2) == 0, G.subs(x, 1) - G.subs(x, 0))

# Lamb bracket: delta V = -4 pi Z alpha * Pi'(0) delta^3(r); <delta^3> = (Z alpha m)^3/(pi n^3);
# Bethe unit 4 alpha (Z alpha)^4 m /(3 pi n^3). Ratio, alpha/pi and (Z alpha)^4 m/n^3 cancel:
def bracket(slope):
    # contact strength -4 pi (Z alpha) * (alpha/pi) slope / m^2; S-state density (Z alpha m)^3/(pi n^3)
    contact = -4 * sp.pi            # times (Z alpha)(alpha/pi) slope / m^2
    density = 1 / sp.pi             # times (Z alpha m)^3 / n^3
    dE = contact * slope * density  # in units alpha (Z alpha)^4 m / (pi n^3)
    unit = sp.Rational(4, 3)
    return sp.nsimplify(dE / unit)

out = {
    "q0Anchor": "independent",
    "moment_spinor_beta": str(mom_f_beta),
    "moment_spinor_s": str(sp.nsimplify(mom_f_s)),
    "slope_dispersive": str(slope_disp),
    "slope_feynman": str(slope_feyn),
    "routes_agree": bool(slope_disp == slope_feyn),
    "cert_S1": [bool(cert_S1[0]), str(cert_S1[1])],
    "cert_S2": [bool(cert_S2[0]), str(cert_S2[1])],
    "bracket_spinor": str(bracket(slope_disp)),
    "moment_scalar": str(moment(rho_s)),
    "scalar_over_spinor": str(moment(rho_s) / mom_f_beta),
    "bracket_scalar": str(bracket(sp.Rational(1, 3) * moment(rho_s))),
}
out["P2_held"] = (out["routes_agree"] and out["bracket_spinor"] == "-1/5"
                  and out["moment_spinor_s"] == out["moment_spinor_beta"]
                  and cert_S1 == (True, 4) and cert_S2 == (True, 1))
out["P3_held"] = out["scalar_over_spinor"] == "1/8" and out["bracket_scalar"] == "-1/40"
print(json.dumps(out, indent=2))
with open(__file__.replace("uehling_probe.py", "uehling.witness.json"), "w") as fh:
    json.dump(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False, q0_anchor_reason='exact sympy rationals in m=1 units with alpha/pi factored out; never reads q0'), fh, indent=2)
    fh.write("\n")
