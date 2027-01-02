#!/usr/bin/env python3
"""mu-p residual: which way must each slot move, and can a positive dressing do it?

Beans qou-6gf9, qou-2002. Lean: QOU/BraidsAndKnots/MuPPositiveDressingNoGo.lean.
Audit: docs/audits/2026-12-05-mu-p-positive-dressing-no-go.md.

Pair of identities (no fitting; q0 stays the proton pin):
    M(q) = Vol(4_1)/hbar_q^2,          hbar_q = 1 - 1/q
    P(q) = 2*(M(q)*F_Bor(q) - S),      S = 6 = |S_3|
Measured ratios enter only this diagnostic, never a proof.
Output: computations/probes/mu-p-positive-dressing-probe.witness.json
"""
import json, os, sys
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default, WitnessBuilder as _WB
from qou_substrate.witness import q0_stamped  # noqa: E402
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(HERE))
sys.path.insert(0, os.path.join(os.path.dirname(os.path.dirname(HERE)), "tools/qou-substrate/python"))
from mpmath import mp, mpf, clsin, pi, findroot, nstr  # measured-inverse: import of the solver used for the measured-mass inversions below
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(60)
from qou_substrate.constants import MASS_RATIO_P_E_STR, MASS_RATIO_MU_E_STR
from m_p_substrate_identity_50dps import F_Bor

VOL = 2 * clsin(2, pi / 3)
P_EXP = mpf(MASS_RATIO_P_E_STR)
M_EXP = mpf(MASS_RATIO_MU_E_STR)
hb = lambda q: 1 - 1 / q
M = lambda q: VOL / hb(q) ** 2

q_p = findroot(lambda q: 2 * (M(q) * F_Bor(q) - 6) - P_EXP, mpf("1.10998"))  # measured-inverse: pin q from the measured proton mass (comparison only)
q_mu = findroot(lambda q: M(q) - M_EXP, mpf("1.10998"))  # measured-inverse: pin q from the measured muon mass (comparison only)
w = lambda q: q + 1 / q - 2

t_M = M(q_p) / M_EXP - 1                          # muon factor must go DOWN by t_M
S_need = M(q_mu) * F_Bor(q_mu) - P_EXP / 2         # S at the muon pin
g_F = (P_EXP / 2 + 6) / (M(q_mu) * F_Bor(q_mu))    # F_Bor dressing at the muon pin
rho_max = 2 * (g_F - 1) / w(q_mu)                  # Lean offConstant_weight_le
# shared dressing: M -> g*M in BOTH identities; both pins then agree at q_star
F_need = (P_EXP / 2 + 6) / M_EXP
q_star = findroot(lambda q: F_Bor(q) - F_need, mpf("1.10998"))  # measured-inverse: q at which the dressing meets the measured masses (comparison only)
g_shared = M_EXP / M(q_star)
rho_max_half = 2 * (g_F - 1) / (q_mu ** mpf("0.5") + q_mu ** mpf("-0.5") - 2)

out = {
    "q0_proton_pin": nstr(q_p, 30),
    "q_muon_pin_diagnostic": nstr(q_mu, 30),
    "pin_separation_ppb": nstr((q_p / q_mu - 1) * 10**9, 12),
    "w_at_proton_pin": nstr(w(q_p), 20),
    "slot_M": {"needed_relative_change": nstr(-t_M, 15), "direction": "down"},
    "slot_S": {"needed_value_at_muon_pin": nstr(S_need, 20),
               "needed_change": nstr(S_need - 6, 15), "direction": "down",
               "over_w2": nstr((S_need - 6) / w(q_mu) ** 2, 8)},
    "slot_M_shared_both_identities": {"needed_relative_change": nstr(g_shared - 1, 15),
                                      "direction": "down", "q_star": nstr(q_star, 25)},
    "slot_F_Bor": {"needed_relative_change": nstr(g_F - 1, 15), "direction": "up",
                   "rho_max_integer_exponents": nstr(rho_max, 6),
                   "rho_max_half_integer_exponents": nstr(rho_max_half, 6)},
    "verdict": "positive bar-even dressings: wrong direction on M and S; "
               "on F_Bor off-constant weight <= rho_max (Lean offConstant_weight_le)",
    "inputs": {"m_p_over_m_e": MASS_RATIO_P_E_STR, "m_mu_over_m_e": MASS_RATIO_MU_E_STR,
               "Vol41": "2*Cl2(pi/3)"},
    "dps": mp.dps,
}
assert t_M > 0 and S_need < 6 and g_F > 1 and g_shared < 1
with open(os.path.join(HERE, "mu-p-positive-dressing-probe.witness.json"), "w") as f:
    json.dump(_WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine="mpmath", q0_anchor="proton"), f, indent=2, ensure_ascii=False, default=_mpf_json_default)
print(json.dumps(out, indent=2, ensure_ascii=False, default=_mpf_json_default))
