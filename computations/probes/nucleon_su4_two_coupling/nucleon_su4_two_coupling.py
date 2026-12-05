"""Shape-only probe for the two-coupling SU(4) reading. Exact rationals, no float.
Inputs: w0, w1, E0 strings from the n14 result JSON. Label: Reading (mean-field), not Derived."""
import json, pathlib
from fractions import Fraction as F
from decimal import Decimal, getcontext
getcontext().prec = 40
d = json.load(open(pathlib.Path(__file__).parents[1] / "n14_isospin_gap_size/n14-isospin-gap-size.result.json"))
w10, w01, E0 = (F(Decimal(d[k])) for k in ("w1", "w0", "E0_MeV"))
W, D = w10 + w01, w10 - w01
rho = D / (W / 2)                      # (w1-w0)/wbar
kappa, mu = E0 * W / 32, -E0 * D / 16  # g = E0, s0 = 1
assert mu / kappa == -rho
lin_over_quad = (8 * kappa - 2 * mu) / (kappa - mu)
split = E0 * D
# P4/P5 checks
assert abs(float(rho) - 0.786081579858718) < 1e-12
res = {
 "label": "Reading, mean-field uniform pair scale; not Derived; no instance wired",
 "kappa_MeV": str(Decimal(kappa.numerator) / Decimal(kappa.denominator)),
 "mu_MeV": str(Decimal(mu.numerator) / Decimal(mu.denominator)),
 "mu_over_kappa": str(Decimal((mu / kappa).numerator) / Decimal((mu / kappa).denominator)),
 "linear_over_quadratic_at_s0": str(Decimal(lin_over_quad.numerator) / Decimal(lin_over_quad.denominator)),
 "single_kappa_su4_ratio": 8,
 "pair_class_needs_mu_over_kappa": 4,
 "splitting_MeV_at_g_E0": str(Decimal(split.numerator) / Decimal(split.denominator)),
 "n14_gap_MeV_in_audit": d["gap_MeV"],
 "open": ["sign of D (which channel binds more: #11199)", "absolute scale g (h^3, 122x)", "contact P^r treatment"],
 "fitted_parameters": 0,
}
pathlib.Path(__file__).with_name("result.json").write_text(json.dumps(res, indent=1))
print(json.dumps(res, indent=1))
