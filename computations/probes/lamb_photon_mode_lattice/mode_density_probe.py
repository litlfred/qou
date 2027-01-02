#!/usr/bin/env python3
"""Bethe mode density on the aether lattice Z^3, exact series in omega (lattice units a = 1).

Preregistration: PREREGISTRATION.md (pushed before this file). Exact sympy rationals only.
G(omega)/G_0(omega) = < J(omega n) P_zz > / (2/3), with < > the average over the unit sphere of
lattice momenta K = omega n, J = prod_i (1 - K_i^2/4)^(-1/2) the Jacobian dk/dK, and
G_0(omega) = (2 alpha / 3 pi) omega the continuum density.
"""
import sys as _sys; from pathlib import Path as _Path
for _p in _Path(__file__).resolve().parents:
    if (_p / 'tools' / 'qou-substrate' / 'python').is_dir():
        if str(_p / 'tools' / 'qou-substrate' / 'python') not in _sys.path:
            _sys.path.insert(0, str(_p / 'tools' / 'qou-substrate' / 'python'))
        break
from qou_substrate.witness import WitnessBuilder as _WB  # noqa: E402
import json
from pathlib import Path

import sympy as sp

w = sp.symbols("omega", positive=True)
n = sp.symbols("n_x n_y n_z", real=True)
ORDER = 8  # keep terms through omega^6


def dfact(k):
    return sp.factorial2(k) if k > 0 else sp.Integer(1)


def sphere_avg(expr):
    """Exact average over the unit sphere of a polynomial in n_x, n_y, n_z."""
    poly = sp.Poly(sp.expand(expr), *n)
    total = sp.Integer(0)
    for (a, b, c), coeff in poly.terms():
        if a % 2 or b % 2 or c % 2:
            continue
        total += coeff * dfact(a - 1) * dfact(b - 1) * dfact(c - 1) / dfact(a + b + c + 1)
    return sp.nsimplify(total)


def series_coeffs(expr):
    s = sp.series(expr, w, 0, ORDER).removeO()
    return [sp.expand(s.coeff(w, k)) for k in range(ORDER)]


J = sp.Mul(*[(1 - (w * ni) ** 2 / 4) ** sp.Rational(-1, 2) for ni in n])
P_main = 1 - n[2] ** 2  # transverse to the lattice momentum K
x = sp.symbols("x")
g = sp.series((2 * sp.asin(x / 2) / x) ** 2, x, 0, ORDER).removeO()  # k_i^2 = K_i^2 g(K_i), g(0) = 1
gi = [g.subs(x, w * ni) for ni in n]
# k^2 / omega^2 = sum n_i^2 g_i = 1 + sum n_i^2 (g_i - 1), using sum n_i^2 = 1 on the sphere
k2_over_w2 = 1 + sum(ni ** 2 * (gk - 1) for ni, gk in zip(n, gi))
P_sec = 1 - n[2] ** 2 * gi[2] / k2_over_w2  # transverse to the continuum momentum k

out = {}
for label, P in [("main (projector from K)", P_main), ("secondary (projector from k)", P_sec)]:
    cs = series_coeffs(J * P)
    ratio = [sphere_avg(c) / sp.Rational(2, 3) for c in cs]
    out[label] = {f"omega^{i}": str(r) for i, r in enumerate(ratio) if r != 0}
    print(label, out[label])

# Isotropy check of the omega^4 term: express it through the cubic invariant S4 = sum n_i^4.
cs = series_coeffs(J * P_main)
print("main omega^4 integrand:", sp.factor(cs[4]))
out["leading_prefactor"] = "2/(3*pi): 4*pi*alpha * 4*pi/(2*pi)^3 * (1/2) * (2/3)"
# P4: relative correction to the high-energy Bethe integral int_0^m (1 + omega^2/8) d omega/omega-weighted
# reading: int_0^m omega^2/8 * d omega / int_0^m d omega ... reported as (m a)^2 / 16 per the preregistration
# only after checking against the exact c2 above.
c2 = sp.Rational(out["main (projector from K)"].get("omega^2", "0"))
out["P4_relative_correction_coefficient"] = str(c2 / 2)
out["P4_bound_one_over_a_in_me"] = str(sp.sqrt(c2 / 2 / sp.Rational(1, 10**6)))
out.update({"q0Anchor": "independent", "q0AnchorReason": "exact sympy series on the Z^3 lattice; no q0"})
Path(__file__).with_name("mode-density.witness.json").write_text(json.dumps(_WB.stamp_staleness_metadata(out, script_path=__file__, engine="sympy", q0_anchor=False), indent=1) + "\n")
print(out)
