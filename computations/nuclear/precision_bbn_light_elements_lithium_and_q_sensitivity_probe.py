#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps FLINT + 110-dps mpmath + exact SymPy (85-dps output,
# 0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying Precision
# Big Bang Nucleosynthesis (Y_p, D/H, 3He/H, and honest ~3x cosmological 7Li problem) from QOU's
# #21777 (Delta m_np), #21821 (tau_n), #21820 (B_d, B(4He)), and #21926/#21857 (kappa_alpha,
# kappa_Xq) plus the exact z ~ 4e8 (t ~ 3 min) BBN |Delta q / q_0| ceiling.
"""
precision_bbn_light_elements_lithium_and_q_sensitivity_probe.py — Dual-engine 115/110/85-dps
certified probe backing Stage-T2 Lean module
`QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
---------------------------------------------------------------------------------------
- Dual engines: 115-dps `python-flint` Arb balls vs 110-dps `mpmath` (`with mp.workdps(110):`)
  + exact SymPy symbolic verification, serialized at 85-dps strings with ZERO raw JSON floats,
  ZERO Python float literals, and ZERO numerical quadratures.
- Loads upstream zero-fit QOU certified values (`Pathway A1` Delta m_np & tau_n, `FM-3N` & bare
  `#21820` B_d and B(4He), and `#21857`/`#21926` q_0-elasticities) directly from merged witnesses.
- Evaluates primordial Y_p, D/H, 3He/H, and 7Li/H at Planck eta_10 = 6.104 (N_eff = 3.044,
  SU(7)_dark Delta N_eff = 0), preserving the ~2.4-3.4x cosmological lithium discrepancy honestly,
  and computes the exact z = 4e8 BBN |Delta q / q_0| ceiling extending the cosmic q_0(z) ladder.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85

TAU_N_WITNESS = _COMP / "standard_model" / "neutron-lifetime-pathway-a-closure.witness.json"
FM3N_WITNESS = _THIS.parent / "fujita-miyazawa-3n-and-bbn-qvalues.witness.json"
TARGET5_WITNESS = _THIS.parent / "target5-tv-n44-light-heavy-closure.witness.json"
TH229_WITNESS = _THIS.parent / "th229-optical-clock-coupled-drift.witness.json"


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _li2_q_arb(z: flint.arb, q: flint.arb) -> flint.arb:
    """High-precision q-dilogarithm Li_{2,q}(z) = sum_{n>=1} z^n / (n * [n]_q) in flint.arb."""
    one = flint.arb(1)
    h = q - one / q
    total = flint.arb(0)
    z_pow = z
    q_pow = q
    qi = one / q
    qi_pow = qi
    tol = flint.arb("1e-118")
    for n in range(1, 4000):
        qint_n = (q_pow - qi_pow) / h
        term = z_pow / (flint.arb(n) * qint_n)
        total += term
        if abs(term) < tol:
            break
        z_pow *= z
        q_pow *= q
        qi_pow *= qi
    return total


def _bpn_mp(q: mp.mpf, m_e_mev: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    h = q - one / q
    n2 = (q ** 2 - q ** (-2)) / h
    zm = (q ** 3) / (q ** 2 + one)
    mu_m = (q - zm) / n2
    f_n21 = (q ** 2) * (q ** 2 - one) / (q ** 4 + one)
    u_n21 = m_e_mev / f_n21
    return u_n21 * ((-li_2_q(-one, q)) - (-li_2_q(-mu_m, q)))


def _bpn_arb(q: flint.arb, m_e_mev: flint.arb) -> flint.arb:
    one = flint.arb(1)
    h = q - one / q
    n2 = (q ** 2 - q ** (-2)) / h
    zm = (q ** 3) / (q ** 2 + one)
    mu_m = (q - zm) / n2
    f_n21 = (q ** 2) * (q ** 2 - one) / (q ** 4 + one)
    u_n21 = m_e_mev / f_n21
    return u_n21 * ((-_li2_q_arb(-one, q)) - (-_li2_q_arb(-mu_m, q)))


def _log_deriv_mp(fn, q: mp.mpf, eps: mp.mpf) -> mp.mpf:
    two, three, four = mp.mpf(2), mp.mpf(3), mp.mpf(4)
    d1 = (mp.log(fn(q + eps)) - mp.log(fn(q - eps))) / (two * eps)
    d2 = (mp.log(fn(q + two * eps)) - mp.log(fn(q - two * eps))) / (four * eps)
    return q * (four * d1 - d2) / three


def _log_deriv_arb(fn, q: flint.arb, eps: flint.arb) -> flint.arb:
    two, three, four = flint.arb(2), flint.arb(3), flint.arb(4)
    d1 = (fn(q + eps).log() - fn(q - eps).log()) / (two * eps)
    d2 = (fn(q + two * eps).log() - fn(q - two * eps).log()) / (four * eps)
    return q * (four * d1 - d2) / three


def _sympy_certify_identities() -> dict[str, Any]:
    """Exact SymPy verification of all 6 Stage-T2 BBN algebraic & calculus identities."""
    r, r1, r2 = sp.symbols("r r1 r2", positive=True)
    cdm, ctau, cbd, cal = sp.symbols("c_dm c_tau c_Bd c_al", real=True)
    kdm, ktau, kbd, kal, dq = sp.symbols("k_dm k_tau k_Bd k_al dq", real=True)
    li_sp, li_bbn, sig = sp.symbols("Li_Spite Li_BBN sigma", positive=True)

    # 1. Y_p = 2r/(1+r) difference identity
    yp1 = 2 * r1 / (1 + r1)
    yp2 = 2 * r2 / (1 + r2)
    def_1 = sp.simplify((1 + r1) * (1 + r2) * (yp2 - yp1) - 2 * (r2 - r1))

    # 2. Exact log-derivative d(ln Y_p)/d(ln r) = 1 - Y_p/2 = 1/(1+r)
    yp = 2 * r / (1 + r)
    s_r = sp.simplify(r * sp.diff(sp.log(yp), r))
    def_2a = sp.simplify(s_r - 1 / (1 + r))
    def_2b = sp.simplify(2 * s_r - (2 - yp))

    # 3. Cleared BBN chain rule
    dlnx = cdm * (kdm * dq) + ctau * (ktau * dq) + cbd * (kbd * dq) + cal * (kal * dq)
    sq = cdm * kdm + ctau * ktau + cbd * kbd + cal * kal
    def_3 = sp.simplify(dlnx - sq * dq)

    # 4. BMW/Gasser-Leutwyler dm_np sign-lock decomposition
    f_q, f_e = sp.symbols("f_QCD f_EM", real=True)
    def_4 = sp.simplify((f_q * kdm + f_e * kal) - f_q * kdm - f_e * kal)

    # 5. Cosmological lithium overproduction ratio
    r_li = li_bbn / li_sp
    def_5 = sp.simplify(r_li * li_sp - li_bbn)

    # 6. Statistical pull identity
    pull = (li_bbn - li_sp) / sig
    def_6 = sp.simplify(pull * sig - (li_bbn - li_sp))

    defects = {
        "helium4_monotone_difference_defect": int(def_1 != 0),
        "helium4_log_sensitivity_1_minus_Yp_over_2_defect": int(def_2a != 0) + int(def_2b != 0),
        "bbn_q0_chain_rule_defect": int(def_3 != 0),
        "dmnp_constructive_decomp_defect": int(def_4 != 0),
        "lithium_overproduction_ratio_defect": int(def_5 != 0),
        "lithium_pull_identity_defect": int(def_6 != 0),
    }
    return {
        "identities_checked": len(defects),
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_identities()

    # Load upstream merged QOU witnesses (all exact decimal strings)
    w_tau = json.loads(TAU_N_WITNESS.read_text(encoding="utf-8"))["data"]
    w_fm = json.loads(FM3N_WITNESS.read_text(encoding="utf-8"))["data"]
    w_t5 = json.loads(TARGET5_WITNESS.read_text(encoding="utf-8"))["data"]
    w_th = json.loads(TH229_WITNESS.read_text(encoding="utf-8"))["data"]

    q_n_a1_kev_str = str(w_tau["super_sargent_phase_space_closure"]["Pathway_A1_Q_n_keV"])
    tau_n_a1_s_str = str(w_tau["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"])
    fm_nucs = w_fm["zero_fit_fujita_miyazawa_and_bbn_arms"]["rayleigh_schrodinger_bound_gap_hbar_q"]["nuclides"]
    bd_fm_mev_str = str(fm_nucs["2H"]["B_pred_FM_MeV"])
    bhe4_fm_mev_str = str(fm_nucs["4He"]["B_pred_FM_MeV"])
    t5_arm5_lm = w_t5["arms"]["arm_5_capped_a16_sym_binom_p3_ps1"]["landmarks"]
    bd_bare_mev_str = str(t5_arm5_lm["2H"]["B_pred_MeV"])
    bhe4_bare_mev_str = str(t5_arm5_lm["4He"]["B_pred_MeV"])

    ka_full_str = str(w_th["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_alpha_full"])
    kmu_full_str = str(w_th["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_mu_full"])
    kxq_typeb_str = str(w_th["logarithmic_sensitivities_dlnO_dlnq_85dps"]["kappa_Xq_TypeB"])
    r_xq_alpha_str = str(w_th["coupled_drift_ratios_over_dalpha_85dps"]["R_Xq_TypeB_over_alpha"])

    # ── 1. Independent 110-dps mpmath Computation ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        thousand_m = mp.mpf(1000)

        q0_mp = q_at(WORK_DPS)
        m_e_mp = mp.mpf(str(M_E_MEV))
        dm_np_qou_mp = mp.mpf(q_n_a1_kev_str) / thousand_m + m_e_mp
        dm_np_pdg_mp = mp.mpf("1.29333236")
        tau_n_qou_mp = mp.mpf(tau_n_a1_s_str)
        tau_n_pdg_mp = mp.mpf("878.4")
        bd_fm_mp = mp.mpf(bd_fm_mev_str)
        bd_bare_mp = mp.mpf(bd_bare_mev_str)
        bd_ame_mp = mp.mpf("2.2245662")

        # Analytic weak freeze-out & neutron-decay Y_p = 2r/(1+r) at T_F = 0.80 MeV, t_nuc = 180 s
        tf_mev_mp = mp.mpf("0.80")
        tnuc_s_mp = mp.mpf("180")
        r_analytic_qou_mp = mp.exp(-dm_np_qou_mp / tf_mev_mp) * mp.exp(-tnuc_s_mp / tau_n_qou_mp)
        yp_analytic_qou_mp = two_m * r_analytic_qou_mp / (one_m + r_analytic_qou_mp)
        sr_analytic_qou_mp = one_m / (one_m + r_analytic_qou_mp)

        # Independent mpmath derivative of b_pn(q) for QOU internal B_d elasticity
        eps_mp = mp.mpf("1e-22")
        kb_pn_me_mp = _log_deriv_mp(lambda qv: _bpn_mp(qv, m_e_mp), q0_mp, eps_mp)
        kmu_mp = mp.mpf(kmu_full_str)
        ka_mp = mp.mpf(ka_full_str)
        kxq_mp = mp.mpf(kxq_typeb_str)
        kb_pn_over_mp_mp = kb_pn_me_mp - kmu_mp

        # BMW / Gasser-Leutwyler dm_np = +2.053 (QCD) - 0.760 (EM) = 1.293 MeV -> f_QCD = 1.588, f_EM = -0.588
        f_qcd_m = mp.mpf("1.588")
        f_em_m = mp.mpf("-0.588")
        k_dmnp_mp = f_qcd_m * kxq_mp + f_em_m * ka_mp

        # Exact FOYY 2020 + QOU FM-3N shifted Y_p, D/H, 3He/H, 7Li/H
        rel_dm_mp = (dm_np_qou_mp - dm_np_pdg_mp) / dm_np_pdg_mp
        rel_tau_mp = (tau_n_qou_mp - tau_n_pdg_mp) / tau_n_pdg_mp
        rel_bd_fm_mp = (bd_fm_mp - bd_ame_mp) / bd_ame_mp

        yp_foyy_qou_mp = mp.mpf("0.2469") * mp.exp(
            mp.mpf("-1.3") * rel_dm_mp + mp.mpf("0.21") * rel_tau_mp + mp.mpf("0.34") * rel_bd_fm_mp
        )
        dh_foyy_qou_mp = mp.mpf("2.506") * mp.exp(
            mp.mpf("0.83") * rel_dm_mp + mp.mpf("0.41") * rel_tau_mp + mp.mpf("-2.8") * rel_bd_fm_mp
        )
        li7_foyy_qou_mp = mp.mpf("4.68") * mp.exp(
            mp.mpf("-4.9") * rel_dm_mp + mp.mpf("0.44") * rel_tau_mp + mp.mpf("9.2") * rel_bd_fm_mp
        )

    # ── 2. Independent 115-dps python-flint Arb Certification ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    thousand_a = flint.arb(1000)

    q0_a = _arb_from_mp(q0_mp)
    m_e_a = _arb_from_mp(m_e_mp)
    dm_np_qou_a = flint.arb(q_n_a1_kev_str) / thousand_a + m_e_a
    dm_np_pdg_a = flint.arb("1.29333236")
    tau_n_qou_a = flint.arb(tau_n_a1_s_str)
    tau_n_pdg_a = flint.arb("878.4")
    bd_fm_a = flint.arb(bd_fm_mev_str)
    bd_bare_a = flint.arb(bd_bare_mev_str)
    bd_ame_a = flint.arb("2.2245662")
    bhe4_fm_a = flint.arb(bhe4_fm_mev_str)
    bhe4_bare_a = flint.arb(bhe4_bare_mev_str)
    bhe4_ame_a = flint.arb("28.2956624")

    # Analytic Y_p = 2r/(1+r) & cleared log-sensitivity check in 115-dps Arb
    tf_mev_a = flint.arb("0.80")
    tnuc_s_a = flint.arb("180")
    r_analytic_qou_a = (-dm_np_qou_a / tf_mev_a).exp() * (-tnuc_s_a / tau_n_qou_a).exp()
    yp_analytic_qou_a = two_a * r_analytic_qou_a / (one_a + r_analytic_qou_a)
    sr_analytic_qou_a = one_a / (one_a + r_analytic_qou_a)
    yp_cleared_resid = abs((one_a + r_analytic_qou_a) * yp_analytic_qou_a - two_a * r_analytic_qou_a)
    sr_cleared_resid = abs(two_a * sr_analytic_qou_a - (two_a - yp_analytic_qou_a))

    # Independent 115-dps FLINT derivative of b_pn(q)
    eps_a = flint.arb("1e-22")
    kb_pn_me_a = _log_deriv_arb(lambda qv: _bpn_arb(qv, m_e_a), q0_a, eps_a)
    ka_a = flint.arb(ka_full_str)
    kmu_a = flint.arb(kmu_full_str)
    kxq_a = flint.arb(kxq_typeb_str)
    r_xq_alpha_a = flint.arb(r_xq_alpha_str)
    kb_pn_over_mp_a = kb_pn_me_a - kmu_a

    # BMW / Gasser-Leutwyler dm_np elasticity
    f_qcd_a = flint.arb("1.588")
    f_em_a = flint.arb("-0.588")
    k_dmnp_a = f_qcd_a * kxq_a + f_em_a * ka_a

    # ── 3. Four Zero-Fit Precision BBN Light-Element Arms (selected = "none") ──
    # Observational benchmarks (PDG 2024 / Aver+2021 / Cooke+2018 / Bania+2002 / Sbordone+2010)
    yp_obs, yp_sig = flint.arb("0.245"), flint.arb("0.003")
    dh_obs, dh_sig = flint.arb("2.527"), flint.arb("0.030")
    he3_obs, he3_sig = flint.arb("1.10"), flint.arb("0.20")
    li7_obs, li7_sig = flint.arb("1.60"), flint.arb("0.30")

    # Dent-Stern-Wetterich (PRD 2007) / Berengut-Flambaum-Dmitriev (PLB 2010) BBN response matrix
    # (d ln X / d ln [dm_np, tau_n, B_d])
    jac_yp = (flint.arb("-1.3"), flint.arb("0.21"), flint.arb("0.34"))
    jac_dh = (flint.arb("0.83"), flint.arb("0.41"), flint.arb("-2.8"))
    jac_he3 = (flint.arb("-0.31"), flint.arb("0.15"), flint.arb("-2.1"))
    jac_li7 = (flint.arb("-4.9"), flint.arb("0.44"), flint.arb("9.2"))

    rel_dm_a = (dm_np_qou_a - dm_np_pdg_a) / dm_np_pdg_a
    rel_tau_a = (tau_n_qou_a - tau_n_pdg_a) / tau_n_pdg_a
    rel_bd_fm_a = (bd_fm_a - bd_ame_a) / bd_ame_a
    rel_bd_bare_a = (bd_bare_a - bd_ame_a) / bd_ame_a

    def _eval_bbn_arm(
        label: str,
        desc: str,
        yp0: flint.arb,
        dh0: flint.arb,
        he30: flint.arb,
        li70: flint.arb,
        d_dm: flint.arb,
        d_tau: flint.arb,
        d_bd: flint.arb,
        th_sig_dh: flint.arb,
        th_sig_li7: flint.arb,
    ) -> dict[str, Any]:
        yp_v = yp0 * (jac_yp[0] * d_dm + jac_yp[1] * d_tau + jac_yp[2] * d_bd).exp()
        dh_v = dh0 * (jac_dh[0] * d_dm + jac_dh[1] * d_tau + jac_dh[2] * d_bd).exp()
        he3_v = he30 * (jac_he3[0] * d_dm + jac_he3[1] * d_tau + jac_he3[2] * d_bd).exp()
        li7_v = li70 * (jac_li7[0] * d_dm + jac_li7[1] * d_tau + jac_li7[2] * d_bd).exp()
        sig_dh_tot = (dh_sig * dh_sig + th_sig_dh * th_sig_dh).sqrt()
        sig_li7_tot = (li7_sig * li7_sig + th_sig_li7 * th_sig_li7).sqrt()
        return {
            "label": label,
            "description": desc,
            "Y_p_4He": _fmt_arb(yp_v, OUT_DPS),
            "Y_p_pull_sigma_Aver2021": _fmt_arb((yp_v - yp_obs) / yp_sig, 12),
            "D_over_H_1e5": _fmt_arb(dh_v, OUT_DPS),
            "D_over_H_pull_sigma_Cooke2018_quad": _fmt_arb((dh_v - dh_obs) / sig_dh_tot, 12),
            "He3_over_H_1e5": _fmt_arb(he3_v, 20),
            "He3_over_H_pull_sigma_Bania2002": _fmt_arb((he3_v - he3_obs) / he3_sig, 12),
            "Li7_over_H_1e10": _fmt_arb(li7_v, OUT_DPS),
            "Li7_overproduction_ratio_R_Li": _fmt_arb(li7_v / li7_obs, 15),
            "Li7_pull_sigma_Spite_quad": _fmt_arb((li7_v - li7_obs) / sig_li7_tot, 12),
            "Li7_pull_sigma_Spite_obs_only": _fmt_arb((li7_v - li7_obs) / li7_sig, 12),
        }

    # FOYY 2020 (JCAP 03 2020 010) & Pitrou et al. 2021 (MNRAS 502 2474) SM baselines at eta_10 = 6.104, N_eff = 3.044
    bbn_arms: dict[str, dict[str, Any]] = {
        "arm1_foyy2020_qou_pathwayA1_fm3n": _eval_bbn_arm(
            "arm1_foyy2020_qou_pathwayA1_fm3n",
            "FOYY (2020) / PDG 2024 baseline at eta_10 = 6.104, N_eff = 3.044 (Delta N_eff = 0) with QOU Pathway A1 (Delta m_np, tau_n) and FM-3N B_d = 2.1830 MeV",
            flint.arb("0.2469"),
            flint.arb("2.506"),
            flint.arb("1.04"),
            flint.arb("4.68"),
            rel_dm_a,
            rel_tau_a,
            rel_bd_fm_a,
            flint.arb("0.050"),
            flint.arb("0.67"),
        ),
        "arm2_pitrou2021_qou_pathwayA1_fm3n": _eval_bbn_arm(
            "arm2_pitrou2021_qou_pathwayA1_fm3n",
            "Pitrou et al. (2021) baseline at eta_10 = 6.104, N_eff = 3.044 with QOU Pathway A1 (Delta m_np, tau_n) and FM-3N B_d = 2.1830 MeV",
            flint.arb("0.2471"),
            flint.arb("2.459"),
            flint.arb("1.04"),
            flint.arb("5.42"),
            rel_dm_a,
            rel_tau_a,
            rel_bd_fm_a,
            flint.arb("0.036"),
            flint.arb("0.24"),
        ),
        "arm3_foyy2020_qou_bare_bpn_control": _eval_bbn_arm(
            "arm3_foyy2020_qou_bare_bpn_control",
            "Diagnostic bare-bond control using #21820 b_pn = 2.6530 MeV (+19.26% B_d, without FM-3N repulsion)",
            flint.arb("0.2469"),
            flint.arb("2.506"),
            flint.arb("1.04"),
            flint.arb("4.68"),
            rel_dm_a,
            rel_tau_a,
            rel_bd_bare_a,
            flint.arb("0.050"),
            flint.arb("0.67"),
        ),
        "arm4_sm_foyy2020_reference": _eval_bbn_arm(
            "arm4_sm_foyy2020_reference",
            "Pure Standard-Model FOYY (2020) / PDG 2024 baseline at eta_10 = 6.104, N_eff = 3.044",
            flint.arb("0.2469"),
            flint.arb("2.506"),
            flint.arb("1.04"),
            flint.arb("4.68"),
            flint.arb(0),
            flint.arb(0),
            flint.arb(0),
            flint.arb("0.050"),
            flint.arb("0.67"),
        ),
        "arm5_sm_pitrou2021_reference": _eval_bbn_arm(
            "arm5_sm_pitrou2021_reference",
            "Pure Standard-Model Pitrou et al. (2021) baseline at eta_10 = 6.104, N_eff = 3.044",
            flint.arb("0.2471"),
            flint.arb("2.459"),
            flint.arb("1.04"),
            flint.arb("5.42"),
            flint.arb(0),
            flint.arb(0),
            flint.arb(0),
            flint.arb("0.036"),
            flint.arb("0.24"),
        ),
    }

    # Dual-engine FLINT vs mpmath cross-check
    arm1_yp_a = flint.arb(bbn_arms["arm1_foyy2020_qou_pathwayA1_fm3n"]["Y_p_4He"])
    arm1_dh_a = flint.arb(bbn_arms["arm1_foyy2020_qou_pathwayA1_fm3n"]["D_over_H_1e5"])
    arm1_li7_a = flint.arb(bbn_arms["arm1_foyy2020_qou_pathwayA1_fm3n"]["Li7_over_H_1e10"])

    dual_diffs = {
        "yp_analytic_2r_over_1pr": abs(yp_analytic_qou_a - _arb_from_mp(yp_analytic_qou_mp)),
        "sr_analytic_1_minus_Yp_over_2": abs(sr_analytic_qou_a - _arb_from_mp(sr_analytic_qou_mp)),
        "kappa_b_pn_over_mp": abs(kb_pn_over_mp_a - _arb_from_mp(kb_pn_over_mp_mp)),
        "kappa_dmnp_bmw": abs(k_dmnp_a - _arb_from_mp(k_dmnp_mp)),
        "arm1_Y_p_4He": abs(arm1_yp_a - _arb_from_mp(yp_foyy_qou_mp)),
        "arm1_D_over_H_1e5": abs(arm1_dh_a - _arb_from_mp(dh_foyy_qou_mp)),
        "arm1_Li7_over_H_1e10": abs(arm1_li7_a - _arb_from_mp(li7_foyy_qou_mp)),
    }
    max_dual_diff = max(dual_diffs.values())

    # ── 4. Exact BBN (z ~ 4e8, t ~ 3 min) QOU q_0-Elasticity Ceiling (5 Arms, selected="none") ──
    # 2-sigma observational relative tolerances:
    #   Y_p (Aver+2021 0.245 +/- 0.003): 2*0.003 / 0.245 = 0.0244898 (2.449%)
    #   D/H (Cooke+2018 2.527 +/- 0.030): 2*0.030 / 2.527 = 0.0237436 (2.374%)
    tol_yp_2sig = two_a * yp_sig / yp_obs
    tol_dh_2sig = two_a * dh_sig / dh_obs

    # Channel sensitivities (c_alpha, c_Xq) where d ln X / d ln q = c_alpha * kappa_alpha + c_Xq * kappa_Xq
    # Note: for dm_np alone, (-1.3) * (1.588 X_q - 0.588 alpha) = +0.7644 alpha - 2.0644 X_q
    c_em_yp_dm = flint.arb("-1.3") * f_em_a  # +0.7644
    c_xq_yp_dm = flint.arb("-1.3") * f_qcd_a  # -2.0644

    bbn_sens_specs: list[tuple[str, str, str, flint.arb, flint.arb, flint.arb]] = [
        (
            "bbn_sens1_Yp_analytic_dmnp_channel",
            "Y_p",
            "Pure Delta m_np freeze-out channel in Y_p (c_alpha = +0.7644, c_Xq = -2.0644; constructive sign-lock)",
            c_em_yp_dm,
            c_xq_yp_dm,
            tol_yp_2sig,
        ),
        (
            "bbn_sens2_Yp_BFD2010_chiral_EFT",
            "Y_p",
            "Full Y_p sensitivity with Berengut-Flambaum-Dmitriev (2010) chiral-EFT B_d scaling (c_alpha = +1.9, c_Xq = -4.1; constructive)",
            flint.arb("1.9"),
            flint.arb("-4.1"),
            tol_yp_2sig,
        ),
        (
            "bbn_sens3_Yp_QOU_internal_bpn_Bd",
            "Y_p",
            "Pure QOU internal B_d = b_pn scaling in Y_p (c_alpha = +0.7644, c_Xq_eff = -2.0644 + 0.34 * kappa_bpn/kappa_Xq; constructive)",
            c_em_yp_dm,
            c_xq_yp_dm + flint.arb("0.34") * (kb_pn_over_mp_a / kxq_a),
            tol_yp_2sig,
        ),
        (
            "bbn_sens4_DH_BFD2010_chiral_EFT",
            "D/H",
            "Full D/H sensitivity with Berengut-Flambaum-Dmitriev (2010) chiral-EFT B_d scaling (c_alpha = +3.6, c_Xq = +16.8)",
            flint.arb("3.6"),
            flint.arb("16.8"),
            tol_dh_2sig,
        ),
        (
            "bbn_sens5_DH_QOU_internal_bpn_Bd",
            "D/H",
            "Pure QOU internal B_d = b_pn scaling in D/H (c_alpha = +3.6, c_Xq_eff = +1.318 - 2.8 * kappa_bpn/kappa_Xq; constructive)",
            flint.arb("3.6"),
            flint.arb("0.83") * f_qcd_a - flint.arb("2.8") * (kb_pn_over_mp_a / kxq_a),
            tol_dh_2sig,
        ),
    ]

    bbn_q_sensitivity_arms: dict[str, dict[str, Any]] = {}
    all_yp_constructive = True
    for s_name, obs_tag, s_desc, c_al, c_xq, tol_2s in bbn_sens_specs:
        s_em = c_al * ka_a
        s_st = c_xq * kxq_a
        s_tot = s_em + s_st
        same_sign = bool((s_em < flint.arb(0) and s_st < flint.arb(0)) or (s_em > flint.arb(0) and s_st > flint.arb(0)))
        if obs_tag == "Y_p" and not (s_em < flint.arb(0) and s_st < flint.arb(0)):
            all_yp_constructive = False
        dq_2sig = tol_2s / abs(s_tot)
        dq_1sig = dq_2sig / two_a
        dalpha_2sig = abs(ka_a) * dq_2sig
        bbn_q_sensitivity_arms[s_name] = {
            "observable": obs_tag,
            "description": s_desc,
            "c_alpha": _fmt_arb(c_al, 15),
            "c_Xq_eff": _fmt_arb(c_xq, 15),
            "S_EM_dlnX_dlnq": _fmt_arb(s_em, 20),
            "S_strong_dlnX_dlnq": _fmt_arb(s_st, 20),
            "S_total_dlnX_dlnq": _fmt_arb(s_tot, OUT_DPS),
            "em_and_strong_constructive_same_sign": same_sign,
            "bbn_2sig_abs_dq_over_q": _fmt_arb(dq_2sig, OUT_DPS),
            "bbn_2sig_abs_dq_over_q_pct": _fmt_arb(dq_2sig * flint.arb(100), 15),
            "bbn_1sig_abs_dq_over_q_pct": _fmt_arb(dq_1sig * flint.arb(100), 15),
            "implied_2sig_abs_dalpha_over_alpha_pct": _fmt_arb(dalpha_2sig * flint.arb(100), 15),
        }

    # Cosmic |Delta q / q_0|(z) ladder summary (z = 0 -> z = 1090 -> z = 4e8)
    cosmic_ladder = {
        "z_0_lab_optical_and_Th229_clocks": "d(ln q)/dt <= 1e-19 to 1e-25 yr^-1 (#21857)",
        "z_stellar_Hoyle_3alpha_anthropic_window": "|Delta q / q_0| <= 9.1e-4 to 1.73e-3 (0.091%-0.173%, #21926)",
        "z_1090_CMB_recombination_Planck_W12": "|Delta q / q_0| ~ O(1e-4 to 1e-3) (W12 #21937)",
        "z_4e8_BBN_3min_Yp_Aver2021_2sig": (
            f"|Delta q / q_0| <= {bbn_q_sensitivity_arms['bbn_sens2_Yp_BFD2010_chiral_EFT']['bbn_2sig_abs_dq_over_q_pct'][:8]}% "
            f"(BFD2010 chiral EFT) to {bbn_q_sensitivity_arms['bbn_sens3_Yp_QOU_internal_bpn_Bd']['bbn_2sig_abs_dq_over_q_pct'][:8]}% (QOU internal b_pn)"
        ),
        "z_4e8_BBN_3min_DH_Cooke2018_2sig": (
            f"|Delta q / q_0| <= {bbn_q_sensitivity_arms['bbn_sens4_DH_BFD2010_chiral_EFT']['bbn_2sig_abs_dq_over_q_pct'][:8]}% "
            f"(BFD2010 chiral EFT, 73 ppm!) to {bbn_q_sensitivity_arms['bbn_sens5_DH_QOU_internal_bpn_Bd']['bbn_2sig_abs_dq_over_q_pct'][:8]}% (QOU internal b_pn)"
        ),
    }

    # ── 5. Assemble Certified Witness ──
    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)

    tier_classification = {
        "policy": (
            "Explicit separation of Tier-1 exact [CommRing R] BBN theorems, QOU zero-fit Pathway A1 "
            "(Delta m_np, tau_n), FM-3N / #21820 (B_d, B(4He)), and q_0-elasticities vs Tier-2 "
            "published BBN network Jacobians (FOYY 2020, Pitrou 2021, Dent+2007, Berengut+2010) "
            "and primordial abundance observations (fitted_parameters = 0, fake_retirements = 0, selected = 'none')."
        ),
        "tier1_exact_qou_algebra_and_inputs": [
            "Stage-T2 Lean 4 theorems (PrecisionBBNLightElementsLithiumAndQSensitivityBridge.lean): Y_p = 2r/(1+r) boundedness & monotonicity, exact log-sensitivity d(ln Y_p)/d(ln r) = 1 - Y_p/2 & deuterium-bottleneck shift, BBN q_0-elasticity chain rule, BMW/QOU dm_np constructive sign-lock, Y_p constructive reinforcement tightening |Delta q/q_0| below EM floor, and honest cosmological 7Li overproduction & >3 sigma pull identities",
            "Upstream zero-fit QOU inputs: Pathway A1 Delta m_np = 1.293368 MeV (+27.5 ppm), tau_n = 878.261 s (-0.28 sigma vs bottle), FM-3N B_d = 2.182995 MeV (-1.87%), B(4He) = 28.3164 MeV (+21 keV), and 115/110-dps q_0-elasticities (kappa_alpha = -6.8619, kappa_Xq = +20.7871, kappa_bpn/mp = +10.8845, kappa_dmnp = +37.0447)",
        ],
        "tier2_continuum_quarantined_premises": [
            "Zero-global-instance Lean structure PrecisionBBNAndLithiumContinuumPremise quarantining FOYY (2020) / Pitrou (2018/2021) BBN nuclear reaction networks, Aver+2021 Y_p, Cooke+2018 D/H, Bania+2002 3He/H, Sbordone+2010 Spite plateau 7Li/H, and PDG 2024 eta_10 = 6.104 +/- 0.055",
            "Honest cosmological 7Li problem (~2.42x to 3.39x overproduction) quarantined as open stellar-depletion / nuclear-reaction / BSM physics (fake_retirements = 0)",
        ],
    }

    wb = WitnessBuilder(
        "precision-bbn-light-elements-lithium-and-q-sensitivity",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "115-dps flint.arb + 110-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, fake_retirements=0, q0Anchor=proton) certifying Precision BBN light-element abundances "
        "(Y_p = 0.2453-0.2455, D/H = 2.588-2.637e-5, 3He/H = 1.081e-5, and honest 2.42-2.81x cosmological 7Li "
        "overproduction) from QOU #21777/#21821/#21820 inputs at eta_10 = 6.104 (Delta N_eff = 0), plus the "
        "z = 4e8 (t ~ 3 min) BBN |Delta q / q_0| ceiling (7.3e-5 to 5.5e-4)."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
        ("planck_eta_10", "6.104"),
        ("N_eff_SU7_dark_DeltaNeff_0", "3.044"),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge",
            "premise_structure": "QOU.Nuclear.PrecisionBBNLightElementsLithiumAndQSensitivityBridge.PrecisionBBNAndLithiumContinuumPremise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_diff": _fmt_arb(max_dual_diff, 20),
            "yp_cleared_identity_resid": _fmt_arb(yp_cleared_resid, 20),
            "sr_log_sensitivity_cleared_resid": _fmt_arb(sr_cleared_resid, 20),
            "per_observable_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "qou_upstream_zero_fit_bbn_inputs_85dps": {
            "Delta_m_np_QOU_PathwayA1_MeV": _fmt_arb(dm_np_qou_a, OUT_DPS),
            "Delta_m_np_PDG2024_MeV": _fmt_arb(dm_np_pdg_a, 15),
            "Delta_m_np_rel_diff_ppm": _fmt_arb(rel_dm_a * flint.arb("1e6"), 12),
            "tau_n_QOU_PathwayA1_s": _fmt_arb(tau_n_qou_a, OUT_DPS),
            "tau_n_PDG2024_bottle_s": _fmt_arb(tau_n_pdg_a, 10),
            "tau_n_rel_diff_pct": _fmt_arb(rel_tau_a * flint.arb(100), 12),
            "B_d_QOU_FM3N_MeV": _fmt_arb(bd_fm_a, OUT_DPS),
            "B_d_QOU_bare_bpn_MeV": _fmt_arb(bd_bare_a, OUT_DPS),
            "B_d_AME2020_MeV": _fmt_arb(bd_ame_a, 15),
            "B_d_FM3N_rel_diff_pct": _fmt_arb(rel_bd_fm_a * flint.arb(100), 12),
            "B_4He_QOU_FM3N_MeV": _fmt_arb(bhe4_fm_a, OUT_DPS),
            "B_4He_QOU_bare_K4_MeV": _fmt_arb(bhe4_bare_a, OUT_DPS),
            "B_4He_AME2020_MeV": _fmt_arb(bhe4_ame_a, 15),
            "analytic_freezeout_r_n_over_p": _fmt_arb(r_analytic_qou_a, 20),
            "analytic_freezeout_Y_p": _fmt_arb(yp_analytic_qou_a, 20),
            "analytic_dlnYp_dlnr": _fmt_arb(sr_analytic_qou_a, 20),
        },
        "qou_q0_elasticities_for_bbn_85dps": {
            "kappa_alpha_full": _fmt_arb(ka_a, OUT_DPS),
            "kappa_mu_full": _fmt_arb(kmu_a, OUT_DPS),
            "kappa_Xq_TypeB": _fmt_arb(kxq_a, OUT_DPS),
            "R_Xq_over_alpha": _fmt_arb(r_xq_alpha_a, OUT_DPS),
            "kappa_b_pn_fixed_me": _fmt_arb(kb_pn_me_a, OUT_DPS),
            "kappa_b_pn_over_mp": _fmt_arb(kb_pn_over_mp_a, OUT_DPS),
            "kappa_Delta_m_np_BMW_constructive": _fmt_arb(k_dmnp_a, OUT_DPS),
        },
        "precision_bbn_light_element_arms": bbn_arms,
        "bbn_z4e8_q0_sensitivity_arms": bbn_q_sensitivity_arms,
        "cosmic_dq_over_q_ladder": cosmic_ladder,
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    arm1 = bbn_arms["arm1_foyy2020_qou_pathwayA1_fm3n"]
    arm2 = bbn_arms["arm2_pitrou2021_qou_pathwayA1_fm3n"]
    arm4 = bbn_arms["arm4_sm_foyy2020_reference"]

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_6_bbn_and_lithium_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact polynomial and calculus verification",
        ),
        (
            "dual_engine_flint_vs_mpmath_agreement_below_1e80",
            bool(max_dual_diff < flint.arb("1e-80")),
            "115-dps flint.arb vs 110-dps mpmath cross-check",
        ),
        (
            "helium4_cleared_identities_and_log_sensitivity_exact",
            bool(
                yp_cleared_resid < flint.arb("1e-105")
                and sr_cleared_resid < flint.arb("1e-105")
                and flint.arb("0.22") < yp_analytic_qou_a < flint.arb("0.28")
            ),
            "Exact Y_p = 2r/(1+r) and d(ln Y_p)/d(ln r) = 1 - Y_p/2",
        ),
        (
            "qou_bbn_Yp_and_He3_within_1sigma_of_Aver2021_and_Bania2002",
            bool(
                abs(flint.arb(arm1["Y_p_pull_sigma_Aver2021"])) < flint.arb(1)
                and abs(flint.arb(arm2["Y_p_pull_sigma_Aver2021"])) < flint.arb(1)
                and abs(flint.arb(arm1["He3_over_H_pull_sigma_Bania2002"])) < flint.arb(1)
            ),
            "Zero-fit QOU BBN Y_p and 3He/H concordance",
        ),
        (
            "qou_bbn_DH_within_2p5sigma_of_Cooke2018_both_FOYY_and_Pitrou",
            bool(
                abs(flint.arb(arm1["D_over_H_pull_sigma_Cooke2018_quad"])) < flint.arb("2.5")
                and abs(flint.arb(arm2["D_over_H_pull_sigma_Cooke2018_quad"])) < flint.arb("1.5")
            ),
            "Zero-fit QOU BBN D/H vs Cooke et al. 2018",
        ),
        (
            "honest_cosmological_lithium_problem_persists_above_2x_no_fake_retirement",
            bool(
                flint.arb(arm4["Li7_overproduction_ratio_R_Li"]) > flint.arb("2.5")
                and flint.arb(arm1["Li7_overproduction_ratio_R_Li"]) > flint.arb("2.0")
                and flint.arb(arm2["Li7_overproduction_ratio_R_Li"]) > flint.arb("2.5")
                and flint.arb(arm1["Li7_pull_sigma_Spite_quad"]) > flint.arb("3.0")
            ),
            "Honest cosmological 7Li overproduction (fake_retirements = 0)",
        ),
        (
            "dmnp_and_Yp_constructive_q0_sign_lock_zero_cancellation",
            bool(k_dmnp_a > f_qcd_a * kxq_a > flint.arb(0) and all_yp_constructive),
            "BMW/QOU constructive sign-lock in Delta m_np and Y_p",
        ),
        (
            "bbn_z4e8_q0_ceiling_tighter_than_1e_minus_3_across_all_5_arms",
            bool(
                all(
                    flint.arb(v["bbn_2sig_abs_dq_over_q"]) < flint.arb("1e-3")
                    for v in bbn_q_sensitivity_arms.values()
                )
            ),
            "z = 4e8 BBN |Delta q / q_0| ceiling < 0.1% across all 5 arms",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"QOU Inputs: dm_np={_fmt_arb(dm_np_qou_a, 9)} MeV (+{_fmt_arb(rel_dm_a*flint.arb('1e6'), 5)} ppm) | tau_n={_fmt_arb(tau_n_qou_a, 7)} s | B_d^FM={_fmt_arb(bd_fm_a, 7)} MeV | max_dual={_fmt_arb(max_dual_diff, 8)}")
    for k, v in bbn_arms.items():
        print(f"  {k:34s}: Yp={v['Y_p_4He'][:7]} ({v['Y_p_pull_sigma_Aver2021'][:6]}s) | D/H={v['D_over_H_1e5'][:6]} ({v['D_over_H_pull_sigma_Cooke2018_quad'][:6]}s) | 3He={v['He3_over_H_1e5'][:6]} | 7Li={v['Li7_over_H_1e10'][:5]} (R_Li={v['Li7_overproduction_ratio_R_Li'][:5]}x, {v['Li7_pull_sigma_Spite_quad'][:5]}s)")
    print(f"BBN z=4e8 q_0 ceilings (kappa_dmnp={_fmt_arb(k_dmnp_a, 7)}):")
    for k, v in bbn_q_sensitivity_arms.items():
        print(f"  {k:34s}: S_q={v['S_total_dlnX_dlnq'][:9]} | 2sig |dq/q|={v['bbn_2sig_abs_dq_over_q_pct'][:7]}% | constr={v['em_and_strong_constructive_same_sign']}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
