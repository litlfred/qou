#!/usr/bin/env python3
"""zf2b: sign of the spin-orbit constant from the radial Dirac pair.

Preregistration: PREREGISTRATION.md (committed before this script).
Exact sympy throughout; V(r) is an arbitrary symbolic function. No measured value.
"""
import json
import os
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

import sympy as sp

r, c, eps, kap, l = sp.symbols("r c epsilon kappa l", nonzero=True)
V = sp.Function("V")(r)
G = sp.Function("G")(r)
B = 1 + (eps - V) / (2 * c**2)
checks = {}

# Z1: eliminate F from  G' = -(k/r)G + 2cB F,  F' = (k/r)F - ((eps-V)/c) G
F = (sp.diff(G, r) + kap * G / r) / (2 * c * B)
second = sp.diff(F, r) - (kap / r) * F + ((eps - V) / c) * G          # = 0 on solutions
claimed = (sp.diff(G, r, 2) - kap * (kap + 1) * G / r**2
           + (sp.diff(V, r) / (2 * c**2 * B)) * (sp.diff(G, r) + kap * G / r)
           + 2 * B * (eps - V) * G)
# second * 2c * B should equal claimed
z1 = sp.simplify(sp.expand(second * 2 * c * B - claimed))
checks["Z1_elimination_identity_zero"] = (z1 == 0)

# Z2: L.S = j(j+1) - l(l+1) - 3/4 = -(kappa+1) for both kappa signs
half = sp.Rational(1, 2)
# j = l+1/2, kappa = -(l+1):  -(kappa+1) = l
z2a = sp.expand((l + half) * (l + 3 * half) - l * (l + 1) - sp.Rational(3, 4) - l)
# j = l-1/2, kappa = l:  -(kappa+1) = -(l+1)
z2b = sp.expand((l - half) * (l + half) - l * (l + 1) - sp.Rational(3, 4) + (l + 1))
# and kappa(kappa+1) = l(l+1) for both
z2c = sp.expand((-(l + 1)) * (-(l + 1) + 1) - l * (l + 1))
z2d = sp.expand(l * (l + 1) - l * (l + 1))
checks["Z2_LS_equals_minus_kappa_plus_1_both_signs"] = (z2a == 0 and z2b == 0)
checks["Z2_kappa_kappa_plus_1_equals_l_l_plus_1"] = (z2c == 0 and z2d == 0)

# Z3: split G' + kG/r = r (G/r)' + (k+1) G/r ; the kappa-dependent part
g = sp.Function("g")(r)
Gg = r * g
lhs = sp.diff(Gg, r) + kap * Gg / r
rhs = r * sp.diff(g, r) + (kap + 1) * g
checks["Z3_split_identity"] = (sp.simplify(lhs - rhs) == 0)
# effective-potential reading: G'' - l(l+1)G/r^2 + 2(eps - V - V_so)G + (spin-independent) = 0
# kappa-dependent term (V'/(2c^2 B))(kappa+1) G/r  =  -2 V_so G
LS = -(kap + 1) / 2
V_so = -(sp.diff(V, r) / (2 * c**2 * B)) * (kap + 1) / (2 * r)
coeff_of_LS = sp.simplify(V_so / LS)
lead = sp.limit(coeff_of_LS * c**2, c, sp.oo)      # order c^-2 coefficient
checks["Z3_coefficient_of_LS_is_plus_Vprime_over_2c2r"] = (
    sp.simplify(lead - sp.diff(V, r) / (2 * r)) == 0)

# Z4: hydrogenic ordering from N = n_r + nu, nu^2 = kappa^2 - alpha^2, E^2 = N^2/(N^2+alpha^2)
# j=l+1/2: kappa=-(l+1), n_r=n-l-1, nu_+ = sqrt((l+1)^2-a^2)
# j=l-1/2: kappa=l,      n_r=n-l,   nu_- = sqrt(l^2-a^2)
# N_+ - N_- = nu_+ - nu_- - 1 > 0  <=>  nu_- < l  (shown: (nu_-+1)^2 < (l+1)^2 - a^2 <=> 2 nu_- < 2 l)
a, nm = sp.symbols("alpha nu_minus", positive=True)
expr = sp.expand(((l + 1)**2 - a**2) - (nm + 1)**2)
# exact modulo the relation nu_-^2 = l^2 - a^2 (no substitution: subs would rewrite nu_- as a root)
checks["Z4_reduction_to_nu_minus_lt_l"] = (
    sp.expand(expr - 2 * (l - nm) + (nm**2 - (l**2 - a**2))) == 0)
# E^2 increasing in N: d/dN [N^2/(N^2+a^2)] = 2 a^2 N/(N^2+a^2)^2 > 0
N = sp.symbols("N", positive=True)
dE2 = sp.simplify(sp.diff(N**2 / (N**2 + a**2), N))
checks["Z4_E2_increasing_in_N"] = (sp.simplify(dE2 - 2 * a**2 * N / (N**2 + a**2)**2) == 0)
# sample exact checks with mpmath-free rationals: l=1..3, alpha^2 in {1/100, 1/18769}
samples = []
for L in (1, 2, 3):
    for A2 in (sp.Rational(1, 100), sp.Rational(1, 18769)):
        num = sp.sqrt((L + 1)**2 - A2) - sp.sqrt(L**2 - A2) - 1
        ok = bool(sp.N(num, 50) > 0)
        samples.append({"l": L, "alpha2": str(A2), "N_plus_minus_N_minus": str(sp.N(num, 30)), "positive": ok})
checks["Z4_samples_positive"] = all(s["positive"] for s in samples)

out = {
    "probe": "zeta_sign_dirac",
    "bean": "qou-zf2b",
    "preregistration": "computations/probes/zeta_sign_dirac/PREREGISTRATION.md",
    "inputs": "radial Dirac pair (PR 15896 H1'), Gauss V' > 0 (hund2_zeta_sign Q2); no measured value",
    "checks": {k: bool(v) for k, v in checks.items()},
    "z4_samples": samples,
    "outcome": "a" if all(checks.values()) else "b",
}
here = os.path.dirname(os.path.abspath(__file__))
with open(os.path.join(here, "zeta-sign-dirac.witness.json"), "w") as fh:
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "independent",
        reason="reads no value of q0: exact symbolic Dirac radial spin-orbit sign derivation"), script_path=__file__, engine="sympy", q0_anchor=False), fh, indent=2)
    fh.write("\n")
print(json.dumps(out["checks"], indent=2), out["outcome"])
