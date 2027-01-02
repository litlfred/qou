"""Model n-p magnetic polarizability and the full Cottingham subtraction on Pathway A1. See PREREGISTRATION.md.

Comparison only: CODATA and literature values never enter a derived quantity.
"""
import json
import sys
from fractions import Fraction
from pathlib import Path

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "tools/qou-substrate/python"))
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate._witness_io import _mpf_strict_json_default  # noqa: E402
from mpmath import mp, mpf  # noqa: E402

set_compute_dps(60)

W1 = json.loads((ROOT / "computations/eightfold_way/cottingham-type-b-np-split.witness.json").read_text())["data"]
W2 = json.loads((ROOT / "computations/standard_model/np-two-sector-pathway-a.witness.json").read_text())
W2 = W2.get("data", W2)
cal, pol, a1 = W1["calibration_inputs"], W1["polarizability_and_type_b_closure"], W2["pathway_A1_two_sector_components"]
obs = W2["pathway_A1_certified_observables"]

q0 = mpf(cal["q0_proton_85dps"])
alpha = mpf(cal["alpha_EM_FormB_85dps"])
m_p = mpf(cal["m_p_calibrated_MeV"])
HBARC = mpf("197.3269804")  # MeV fm, exact SI-derived conversion
TEN4 = mpf(10) ** 4

# 1. SU(6) quark charges: sum of squared charges, in ninths (exact).
e2_p = Fraction(4, 9) + Fraction(4, 9) + Fraction(1, 9)
e2_n = Fraction(4, 9) + Fraction(1, 9) + Fraction(1, 9)
assert e2_p - e2_n == Fraction(1, 3)
# N->Delta M1 element (SU(6)): mu_{N Delta} = (2 sqrt 2 / 3) mu_p for both p and n, so the Delta pole cancels in n-p.

# 2. Diamagnetic leading term with m_q = m_p/3 and <r^2> = r_p^2 = 12 q0^2 / m_p^2:
r2 = 12 * q0**2 / m_p**2  # MeV^-2
m_q = m_p / 3
beta_dia = alpha * r2 * (mpf((e2_p - e2_n).numerator) / (e2_p - e2_n).denominator) / (6 * m_q)  # MeV^-3, = beta^n - beta^p (n less negative)
assert abs(beta_dia - 2 * alpha * q0**2 / m_p**3) < mpf(10) ** -50
beta_dia_fm3 = beta_dia * HBARC**3 * TEN4

beta_chpt_fm3 = mpf(pol["beta_M_n_minus_p_1e4_fm3"])
s_inel_2rho_chpt = mpf(pol["dm_sub_inel_at_Lambda0_2mRho_MeV"])
s_inel_mdel_chpt = mpf(pol["dm_sub_inel_at_Lambda0_mDelta_MeV"])
ope = mpf(pol["dm_ope_high_Q2_counterterm_MeV"])

# 3. Elastic subtraction for the SU(6) moments: GL causal Born minus WL once-subtracted dispersive.
wl_disp = mpf(a1["dm_EM_WL_Reeb_SU6_MeV"])
s_el = mpf(a1["dm_EM_GL_Reeb_SU6_MeV"]) - wl_disp

fd = 1 - 1 / (96 * q0**2)  # A1's Foldy-Darwin factor multiplies the whole static split
a1_pred = mpf(obs["dm_np_pred_MeV"])
exp = mpf(obs["dm_np_exp_MeV"])

rows = {}
for beta_name, beta in (("HBchPT_corpus", beta_chpt_fm3), ("quark_diamagnetic", beta_dia_fm3)):
    for lam_name, s_ref in (("2m_rho", s_inel_2rho_chpt), ("m_Delta", s_inel_mdel_chpt)):
        s_inel = s_ref * beta / beta_chpt_fm3
        s_total = s_el + s_inel + ope
        pred = a1_pred + fd * s_total
        rows[f"{beta_name}@{lam_name}"] = {
            "S_inel_MeV": mp.nstr(s_inel, 8),
            "S_total_MeV": mp.nstr(s_total, 8),
            "dm_np_MeV": mp.nstr(pred, 9),
            "dm_np_rel_pct": mp.nstr(100 * (pred / exp - 1), 5),
        }

# beta that would make S_total vanish at each scale (comparison: what A1 implicitly assumes)
beta_zero = {
    lam: mp.nstr(-(s_el + ope) / (s_ref / beta_chpt_fm3), 6)
    for lam, s_ref in (("2m_rho", s_inel_2rho_chpt), ("m_Delta", s_inel_mdel_chpt))
}

out = {
    "beta_np_quark_diamagnetic_1e4_fm3": mp.nstr(beta_dia_fm3, 8),
    "beta_np_HBchPT_corpus_1e4_fm3": mp.nstr(beta_chpt_fm3, 8),
    "beta_np_for_S_zero_1e4_fm3": beta_zero,
    "S_el_SU6_MeV": mp.nstr(s_el, 8),
    "OPE_MeV": mp.nstr(ope, 6),
    "A1_dispersive_only_dm_np_MeV": mp.nstr(a1_pred, 10),
    "with_full_subtraction": rows,
    "comparison_only": {
        "dm_np_CODATA2022_MeV": mp.nstr(exp, 10),
        "beta_np_WLCM2012_1e4_fm3": "1.12 +- 0.40 (arXiv:1203.0254)",
    },
}
Path(__file__).with_name("result.json").write_text(json.dumps(out, indent=2, ensure_ascii=False, default=_mpf_strict_json_default) + "\n")
print(json.dumps(out, indent=2, ensure_ascii=False, default=_mpf_strict_json_default))
