"""B(4He)/B(2H) under the channel-split pair weights (bean qou-djv9). See docs/audits/2026-12-27-spin-isospin-pair-ratio.md.

Channel means (prop:wigner-coefficient-from-channel-split, unpolarised): w_like = V01; w_pn = (3 V10 + V01)/4.
b_pair, b_like as in computations/nuclear/surface_symmetry_skin_and_alpha_quartet_probe.py:349-351.
AME2020 binding energies enter only the comparison column.
"""
import json, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[3]
sys.path[:0] = [str(ROOT / "computations"), str(ROOT / "tools/qou-substrate/python")]
import _path_bridge  # noqa: F401
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps(30)
from q_parameter import q_at
from codata_constants import M_E_MEV, AME_B_DEUTERON_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION
from tetrahedral_3d_simplicial_binding import compute_k2_slot1_invariants
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

q0 = q_at(30); hbar = 1 - 1 / q0; m_e = mp.mpf(str(M_E_MEV))
s1 = compute_k2_slot1_invariants(q0, work_dps=95)
w_pn = m_e * ((1 + q0) / hbar ** 3) * s1["b1_k2_markov"]
w_like = w_pn * s1["w_like_over_pn"]
V01 = w_like
V10 = (4 * w_pn - V01) / 3
B2, B4 = V10, 3 * V10 + 3 * V01
# AME2020 total binding (comparison only), read from the AME table rather than typed
ame2, ame4 = mp.mpf(AME_B_DEUTERON_MEV_VALIDATION), mp.mpf(AME_B_HE4_MEV_VALIDATION)
r_ame = ame4 / ame2
out = {"w_pn": mp.nstr(w_pn, 10), "w_like": mp.nstr(w_like, 10), "V10": mp.nstr(V10, 10), "V01": mp.nstr(V01, 10),
       "B2_pairs": mp.nstr(B2, 8), "B4_pairs": mp.nstr(B4, 8), "ratio_pairs": mp.nstr(B4 / B2, 8),
       "B2_AME": str(ame2), "B4_AME": str(ame4), "ratio_AME": mp.nstr(r_ame, 8),
       "V01_over_V10_needed": mp.nstr((r_ame - 3) / 3, 8), "V01_over_V10_derived": mp.nstr(V01 / V10, 8)}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
json.dump(out, open(Path(__file__).with_name("probe.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
