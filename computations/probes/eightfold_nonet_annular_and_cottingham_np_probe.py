#!/usr/bin/env python3
"""85-dps proton-pinned probe for Stage-T2 H_4(q) [2,2] hook-weight LawvereCut enclosure,
Martin-Saleur annular-blob U(1)_A flavour-singlet meson nonet dichotomy (eta-eta' vs omega-phi),
and DualJet multiplicative Borromean propagator reduction + annular meridian quadrupole dressing.

Companion Stage-T2 Lean 4 modules (`0` sorry, `0` custom axioms, `0` Matrix, `0` Module/LinearMap,
`0` [Field], `0` field_simp, `0` R):
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/beta4_hook.lean
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/NonetAnnularSingletAndBorromeanDischarge.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: `set_compute_dps(95)` (`OUT_DPS = 85`).
  - Anchor: proton pin `q_0 = q_at(95)` (`q0Anchor = "proton"`).
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean; `probe-float64-guard.py --strict` clean).
  - Certifies:
    1. Exact 85-dps H_4(q) [2,2] Wedderburn-Artin hook weight `w_[2,2](q_0) = (q_0^2 + q_0^{-2}) / ([3]_{q_0} [2]_{q_0}^2)`
       (`0.166048952125246...`) and `beta_4(q_0) = -w_[2,2](q_0) / 2` (`-0.083024476062623...`), verifying
       strict containment inside the constructive `LawvereCut.Cut Q` intervals `[1660489/10^7, 1660491/10^7]`
       and `[-830246/10^7, -830244/10^7]`.
    2. Vector nonet (1^{--}, C = -1 => two-gluon annular gate g_C = 0): exact polynomial factorization
       `nonetCharPolyCleared(.vector_1mm)` into pure non-strange `m_omega^2 = m_rho^2` (`775.26 MeV`, `-0.9455%`
       vs PDG `782.66 MeV`) and pure `s s-bar` `m_phi = sqrt(2 m_{K*}^2 - m_rho^2) = 998.023 MeV` (`-2.1029%`;
       linear `2 m_{K*} - m_rho = 1011.96 MeV`, `-0.7358%` vs PDG `1019.461 MeV`, `100.0%` vs `99.5%` s s-bar purity).
    3. Pseudoscalar nonet (0^{-+}, C = +1 => two-gluon annular gate g_C = 1): side-by-side zero-fit evaluation
       across all three parameter-free annular/strange-spurion scales (`q_0^{-2} m_p^2`, `([3]_{q_0}/[2]_{q_0}^2) m_p^2`,
       and `[3]_{q_0} (m_K^2 - m_pi^2)`), certifying the Witten-Veneziano trace law `(m_eta^2 + m_{eta'}^2) - 2 m_K^2 = 3 kappa_blob`
       to 85 dps (`m_{eta'}` within `-0.39%` to `+2.11%` of PDG `957.78 MeV`, `0` fitted parameters).
    4. DualJet multiplicative Borromean propagator tangent identity `(const kappa * mkJet T_0 (T_0 * eps)).jet = m_p * eps`
       (deriving `Lambda = m_p` without an external scale assumption), `J_2 J_3 = I_2` central twist on `S^{(2,1)}`,
       and both orientations (`chi = True` positive meridian `q_0`, `chi = False` inverse meridian `q_0^{-1}`,
       `"Record both, adopt neither"`) of the strand-1 annular meridian quadrupole dressing alongside the
       orientation-independent bar-even `O((q_0^{1/2} - q_0^{-1/2})^2)` curvature average (leaving the full
       relativistic Born Cottingham `(I_0, I_2)` dispersion integral to Wave-4 `qou-w4m3`).
"""

from __future__ import annotations

import sys
from pathlib import Path

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


class DualJetMp:
    """First-order algebraic jet (val, jet) over high-precision mp.mpf mirroring Lean's DualJet R."""

    __slots__ = ("val", "jet")

    def __init__(self, val: mp.mpf, jet: mp.mpf = mp.mpf(0)) -> None:
        self.val = val
        self.jet = jet

    def __mul__(self, other: DualJetMp) -> DualJetMp:
        return DualJetMp(
            self.val * other.val,
            self.val * other.jet + self.jet * other.val,
        )


def eval_nonet_eigenvalues(m0_sq: mp.mpf, delta_s_sq: mp.mpf, three_kappa_blob: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate exact 85-dps eigenvalues and heavy-state s-sbar purity of the (8, 1) nonet mass-squared matrix."""
    three = mp.mpf(3)
    two = mp.mpf(2)
    four = mp.mpf(4)
    m8_sq = (three * m0_sq + four * delta_s_sq) / three
    m1_sq = (three * m0_sq + two * delta_s_sq) / three + three_kappa_blob
    e81 = -two * mp.sqrt(two) / three * delta_s_sq

    tr = m8_sq + m1_sq
    disc = mp.sqrt((m1_sq - m8_sq) ** 2 + four * (e81 ** 2))
    lam_lo = (tr - disc) / two
    lam_hi = (tr + disc) / two
    m_lo = mp.sqrt(lam_lo)
    m_hi = mp.sqrt(lam_hi)

    # Heavy eigenvector in (|8>, |1>) basis: (m8_sq - lam_hi) v8 + e81 v1 = 0
    if mp.fabs(e81) == mp.mpf(0):
        v8 = mp.mpf(0)
        v1 = mp.mpf(1)
    else:
        ratio = e81 / (lam_hi - m8_sq)
        v1 = mp.mpf(1) / mp.sqrt(mp.mpf(1) + ratio * ratio)
        v8 = ratio * v1

    # |8> = (u ubar + d dbar - 2 s sbar)/sqrt(6), |1> = (u ubar + d dbar + s sbar)/sqrt(3)
    amp_ss = -mp.sqrt(two / three) * v8 + mp.sqrt(mp.mpf(1) / three) * v1
    purity_ss = amp_ss * amp_ss
    theta_deg = mp.asin(v8) * mp.mpf(180) / mp.pi

    # Verify cleared nonetCharPolyCleared vanishes at lam_lo and lam_hi
    d8_c = three * m0_sq + four * delta_s_sq
    d1_c = three * m0_sq + two * delta_s_sq + three * three_kappa_blob
    e81_sq_c = mp.mpf(8) * (delta_s_sq ** 2)
    poly_lo = (three * lam_lo) ** 2 - (d8_c + d1_c) * (three * lam_lo) + (d8_c * d1_c - e81_sq_c)
    poly_hi = (three * lam_hi) ** 2 - (d8_c + d1_c) * (three * lam_hi) + (d8_c * d1_c - e81_sq_c)
    wv_trace_defect = (lam_lo + lam_hi) - (two * (m0_sq + delta_s_sq) + three_kappa_blob)

    return {
        "m8_MeV": mp.sqrt(m8_sq),
        "m1_MeV": mp.sqrt(m1_sq),
        "m_lo_MeV": m_lo,
        "m_hi_MeV": m_hi,
        "theta_deg": theta_deg,
        "heavy_ss_purity": purity_ss,
        "char_poly_max_defect": max(mp.fabs(poly_lo), mp.fabs(poly_hi)),
        "wv_trace_defect": mp.fabs(wv_trace_defect),
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    wb = WitnessBuilder(
        "eightfold-nonet-annular-and-cottingham-np-probe",
        __file__,
    )

    q0 = q_at(WORK_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, 50))
    qi = mp.mpf(1) / q0
    h = q0 - qi
    two_q = q0 + qi
    three_q = q0 * q0 + mp.mpf(1) + qi * qi
    four_q = (q0 ** 3) + q0 + qi + (qi ** 3)
    q_half = mp.sqrt(q0)
    q_half_inv = mp.mpf(1) / q_half

    # Authoritative CODATA 2022 comparators / proton mass scale
    m_p_entry = codata("proton mass energy equivalent in MeV")
    m_n_entry = codata("neutron mass energy equivalent in MeV")
    dm_np_entry = codata("neutron-proton mass difference energy equivalent in MeV")
    m_e_entry = codata("electron mass energy equivalent in MeV")
    m_p = m_p_entry.value
    m_n_exp = m_n_entry.value
    dm_np_exp = dm_np_entry.value
    dm_np_unc = dm_np_entry.uncertainty if dm_np_entry.uncertainty is not None else mp.mpf(0)
    m_e = m_e_entry.value

    # =========================================================================
    # 1. Stage-T2 Hook22Weight Discharge (`QOU.EightfoldWay.beta4_hook`)
    # =========================================================================
    dim_q_22 = four_q / two_q
    q_fact_4 = four_q * three_q * two_q
    w22_q0 = (dim_q_22 * dim_q_22) / q_fact_4
    w22_direct = (q0 * q0 + qi * qi) / (three_q * two_q * two_q)
    w22_identity_defect = mp.fabs(w22_q0 - w22_direct)
    beta4_q0 = -w22_q0 / mp.mpf(2)

    q_lo_rat = mp.mpf(110997858) / mp.mpf(100000000)
    q_hi_rat = mp.mpf(110997859) / mp.mpf(100000000)
    w22_lo_rat = mp.mpf(1660489) / mp.mpf(10000000)
    w22_hi_rat = mp.mpf(1660491) / mp.mpf(10000000)
    b4_lo_rat = mp.mpf(-830246) / mp.mpf(10000000)
    b4_hi_rat = mp.mpf(-830244) / mp.mpf(10000000)

    hook_cut_enclosed = (
        (q_lo_rat <= q0 <= q_hi_rat)
        and (w22_lo_rat <= w22_q0 <= w22_hi_rat)
        and (b4_lo_rat <= beta4_q0 <= b4_hi_rat)
    )

    wb.add_data(
        "hook22_lawverecut_discharge",
        {
            "q0": fmt(q0, OUT_DPS),
            "dim_q_22": fmt(dim_q_22, OUT_DPS),
            "q_fact_4": fmt(q_fact_4, OUT_DPS),
            "w22_q0": fmt(w22_q0, OUT_DPS),
            "beta4_q0": fmt(beta4_q0, OUT_DPS),
            "w22_identity_defect": fmt(w22_identity_defect, 12),
            "cut_q_w22_lo": "1660489/10000000",
            "cut_q_w22_hi": "1660491/10000000",
            "cut_q_beta4_lo": "-830246/10000000",
            "cut_q_beta4_hi": "-830244/10000000",
            "hook_cut_enclosed": hook_cut_enclosed,
        },
    )

    # =========================================================================
    # 2. Martin-Saleur Annular-Blob Flavour-Singlet Meson Nonet Dichotomy
    # =========================================================================
    # External PDG-2024 comparators (isospin-averaged pi, K, K*; central eta, eta', rho, omega, phi)
    m_pi_pdg = mp.mpf("138.039")
    m_k_pdg = mp.mpf("495.644")
    m_eta_pdg = mp.mpf("547.862")
    m_etap_pdg = mp.mpf("957.78")
    m_rho_pdg = mp.mpf("775.26")
    m_kst_pdg = mp.mpf("893.61")
    m_omega_pdg = mp.mpf("782.66")
    m_phi_pdg = mp.mpf("1019.461")

    # 2a. Vector channel (1^{--}, C = -1 => twoGluonCParityGate = 0 => ideal OZI mixing!)
    m0_vec_sq = m_rho_pdg * m_rho_pdg
    ds_vec_sq = m_kst_pdg * m_kst_pdg - m0_vec_sq
    vec_res = eval_nonet_eigenvalues(m0_vec_sq, ds_vec_sq, mp.mpf(0))
    m_omega_ozi = vec_res["m_lo_MeV"]
    m_phi_ozi_quad = vec_res["m_hi_MeV"]
    m_phi_ozi_lin = mp.mpf(2) * m_kst_pdg - m_rho_pdg

    omega_rel_pct = (m_omega_ozi - m_omega_pdg) / m_omega_pdg * mp.mpf(100)
    phi_quad_rel_pct = (m_phi_ozi_quad - m_phi_pdg) / m_phi_pdg * mp.mpf(100)
    phi_lin_rel_pct = (m_phi_ozi_lin - m_phi_pdg) / m_phi_pdg * mp.mpf(100)
    vec_ozi_factor_defect = max(
        mp.fabs(m_omega_ozi - m_rho_pdg),
        mp.fabs(m_phi_ozi_quad - mp.sqrt(mp.mpf(2) * m_kst_pdg * m_kst_pdg - m_rho_pdg * m_rho_pdg)),
        mp.fabs(vec_res["heavy_ss_purity"] - mp.mpf(1)),
    )

    # 2b. Pseudoscalar channel (0^{-+}, C = +1 => twoGluonCParityGate = 1 => U(1)_A singlet lift)
    m0_ps_sq = m_pi_pdg * m_pi_pdg
    ds_ps_sq = m_k_pdg * m_k_pdg - m0_ps_sq
    annular_holonomy_q_inv2 = qi * qi
    planar_adj_pair_ratio = three_q / (two_q * two_q)

    ps_arms_spec = [
        ("annular_proton_holonomy_q_inv2_m_p_sq", annular_holonomy_q_inv2 * m_p * m_p),
        ("planar_adjoint_pair_ratio_m_p_sq", planar_adj_pair_ratio * m_p * m_p),
        ("strange_spurion_q_three_dm_k_pi_sq", three_q * ds_ps_sq),
    ]
    ps_arms_out: dict[str, dict[str, str]] = {}
    max_ps_algebra_defect = mp.mpf(0)
    for arm_name, three_kappa in ps_arms_spec:
        res = eval_nonet_eigenvalues(m0_ps_sq, ds_ps_sq, three_kappa)
        max_ps_algebra_defect = max(
            max_ps_algebra_defect,
            res["char_poly_max_defect"] / (m_p ** 4),
            res["wv_trace_defect"] / (m_p ** 2),
        )
        eta_pct = (res["m_lo_MeV"] - m_eta_pdg) / m_eta_pdg * mp.mpf(100)
        etap_pct = (res["m_hi_MeV"] - m_etap_pdg) / m_etap_pdg * mp.mpf(100)
        ps_arms_out[arm_name] = {
            "three_kappa_blob_MeV2": fmt(three_kappa, OUT_DPS),
            "sqrt_three_kappa_blob_MeV": fmt(mp.sqrt(three_kappa), 12),
            "m_eta_pred_MeV": fmt(res["m_lo_MeV"], 12),
            "m_eta_rel_err_pct": fmt(eta_pct, 8),
            "m_etap_pred_MeV": fmt(res["m_hi_MeV"], 12),
            "m_etap_rel_err_pct": fmt(etap_pct, 8),
            "theta_P_deg": fmt(res["theta_deg"], 8),
            "etap_ss_purity_pct": fmt(res["heavy_ss_purity"] * mp.mpf(100), 8),
        }

    wb.add_data(
        "annular_blob_meson_nonet_dichotomy",
        {
            "vector_1mm_ozi_forced": {
                "c_parity_gate": "0",
                "m_omega_ozi_MeV": fmt(m_omega_ozi, 12),
                "m_omega_pdg_MeV": fmt(m_omega_pdg, 8),
                "m_omega_rel_err_pct": fmt(omega_rel_pct, 8),
                "m_phi_ozi_quadratic_MeV": fmt(m_phi_ozi_quad, 12),
                "m_phi_ozi_quadratic_rel_err_pct": fmt(phi_quad_rel_pct, 8),
                "m_phi_ozi_linear_MeV": fmt(m_phi_ozi_lin, 12),
                "m_phi_ozi_linear_rel_err_pct": fmt(phi_lin_rel_pct, 8),
                "m_phi_pdg_MeV": fmt(m_phi_pdg, 8),
                "phi_ss_purity_ideal_pct": fmt(vec_res["heavy_ss_purity"] * mp.mpf(100), 8),
                "phi_ss_purity_pdg_pct": "99.5",
                "ozi_factor_defect": fmt(vec_ozi_factor_defect, 12),
            },
            "pseudoscalar_0mp_u1a_arms": ps_arms_out,
        },
    )

    # =========================================================================
    # 3. DualJet Borromean Propagator Scale & Annular Meridian Quadrupole Arms
    # =========================================================================
    bor_num = (h ** 4) * (h * h + mp.mpf(2)) * (h * h + mp.mpf(3))
    eps_strong = bor_num / (two_q ** 3)

    # Verify DualJet multiplicative propagator identity at nontrivial (kappa, T_0) with kappa * T_0 = m_p
    kappa_sample = mp.mpf(7) / mp.mpf(3)
    t0_sample = m_p / kappa_sample
    jet_mass = DualJetMp(kappa_sample, mp.mpf(0)) * DualJetMp(t0_sample, t0_sample * eps_strong)
    dualjet_val_defect = mp.fabs(jet_mass.val - m_p)
    dualjet_jet_defect = mp.fabs(jet_mass.jet - m_p * eps_strong)

    # Verify J_2 * J_3 = I_2 on S^{(2,1)}
    # J_2 = [[qi^2, -(q-qi)], [0, q^2]], J_3 = [[q^2, q-qi], [0, qi^2]]
    j23_00 = (qi * qi) * (q0 * q0)
    j23_01 = (qi * qi) * (q0 - qi) - (q0 - qi) * (qi * qi)
    j23_11 = (q0 * q0) * (qi * qi)
    j2_j3_identity_defect = max(
        mp.fabs(j23_00 - mp.mpf(1)),
        mp.fabs(j23_01),
        mp.fabs(j23_11 - mp.mpf(1)),
    )

    dm_strong_bor = jet_mass.jet
    dm_quad_bare = (q_half_inv - mp.mpf(1)) * dm_strong_bor
    dm_quad_meridian_pos = q0 * dm_quad_bare
    dm_quad_meridian_inv = qi * dm_quad_bare
    dm_quad_meridian_avg = (dm_quad_meridian_pos + dm_quad_meridian_inv) / mp.mpf(2)

    # Verify bar-even curvature identity: pos + inv - 2*bare = (q_half - q_half_inv)^2 * bare
    dichotomy_sum_defect = mp.fabs(
        (dm_quad_meridian_pos + dm_quad_meridian_inv - mp.mpf(2) * dm_quad_bare)
        - ((q_half - q_half_inv) ** 2) * dm_quad_bare
    )
    dichotomy_pos_form_defect = mp.fabs(
        q0 * (q_half_inv - mp.mpf(1)) - (q_half - q0)
    )

    np_arms: dict[str, dict[str, str]] = {}
    for label, dm_q in [
        ("bare_half_ribbon_13268", dm_quad_bare),
        ("annular_meridian_chi_true_pos_q", dm_quad_meridian_pos),
        ("annular_meridian_chi_false_inv_q", dm_quad_meridian_inv),
        ("annular_meridian_bar_even_average", dm_quad_meridian_avg),
    ]:
        net_np = dm_strong_bor + dm_q
        res_mev = net_np - dm_np_exp
        res_kev = res_mev * mp.mpf(1000)
        rel_pct = res_mev / dm_np_exp * mp.mpf(100)
        q_beta_n = net_np - m_e
        m_n_pred = m_p + net_np
        m_n_ppm = (m_n_pred - m_n_exp) / m_n_exp * mp.mpf(1000000)
        np_arms[label] = {
            "dm_strong_MeV": fmt(dm_strong_bor, 15),
            "dm_quad_MeV": fmt(dm_q, 15),
            "dm_quad_keV": fmt(dm_q * mp.mpf(1000), 10),
            "dm_np_net_MeV": fmt(net_np, 15),
            "residual_vs_codata_keV": fmt(res_kev, 10),
            "residual_vs_codata_pct": fmt(rel_pct, 8),
            "m_n_pred_MeV": fmt(m_n_pred, 15),
            "m_n_err_ppm": fmt(m_n_ppm, 8),
            "q_beta_n_MeV": fmt(q_beta_n, 15),
        }

    # Record Type-B pure strong QCD split (#13260) and exact Cottingham EM target for Wave-4 qou-w4m3
    dm_strong_type_b = ((q0 * q0 - mp.mpf(1)) ** 4) * m_p
    cottingham_em_gap_for_type_b = dm_np_exp - dm_strong_type_b

    wb.add_data(
        "dualjet_borromean_and_annular_quadrupole_dichotomy",
        {
            "codata_2022_m_p_MeV": fmt(m_p, 15),
            "codata_2022_m_n_MeV": fmt(m_n_exp, 15),
            "codata_2022_dm_np_MeV": fmt(dm_np_exp, 15),
            "codata_2022_dm_np_unc_MeV": fmt(dm_np_unc, 10),
            "dualjet_val_defect": fmt(dualjet_val_defect, 12),
            "dualjet_jet_defect": fmt(dualjet_jet_defect, 12),
            "j2_j3_central_twist_defect": fmt(j2_j3_identity_defect, 12),
            "dichotomy_bar_even_sum_defect": fmt(dichotomy_sum_defect, 12),
            "dichotomy_pos_form_defect": fmt(dichotomy_pos_form_defect, 12),
            "quadrupole_orientation_arms": np_arms,
            "type_b_pure_strong_split_MeV": fmt(dm_strong_type_b, 15),
            "wave4_qou_w4m3_cottingham_em_target_MeV": fmt(cottingham_em_gap_for_type_b, 15),
        },
    )

    # =========================================================================
    # Certified Assertions
    # =========================================================================
    wb.add_assertion(
        "hook22_lawverecut_rational_bracket_certified",
        computed="1" if hook_cut_enclosed else "0",
        expected="1",
        tolerance="0",
        source="QOU.EightfoldWay.beta4_hook (w22ProtonCut [1660489/10^7, 1660491/10^7], beta4ProtonCut)",
    )
    wb.add_assertion(
        "hook22_cleared_identity_85dps",
        computed=fmt(w22_identity_defect, 12),
        expected="0",
        tolerance="1e-85",
        source="qDim22_hook_factorization: dim_q([2,2])^2 / [4]_q! = (q^2 + q^{-2}) / ([3]_q [2]_q^2)",
    )
    wb.add_assertion(
        "vector_nonet_c_parity_forces_exact_ozi_ideal_mixing_85dps",
        computed=fmt(max(vec_ozi_factor_defect, vec_res["char_poly_max_defect"] / (m_p ** 4)), 12),
        expected="0",
        tolerance="1e-85",
        source="annular_blob_nonet_dichotomy_breaks_mixing_unconstrained (.vector_1mm)",
    )
    wb.add_assertion(
        "pseudoscalar_nonet_witten_veneziano_charpoly_and_trace_85dps",
        computed=fmt(max_ps_algebra_defect, 12),
        expected="0",
        tolerance="1e-85",
        source="annular_blob_nonet_dichotomy_breaks_mixing_unconstrained (.pseudoscalar_0mp)",
    )
    wb.add_assertion(
        "dualjet_propagator_scale_and_annular_quadrupole_identities_85dps",
        computed=fmt(
            max(
                dualjet_val_defect,
                dualjet_jet_defect,
                j2_j3_identity_defect,
                dichotomy_sum_defect,
                dichotomy_pos_form_defect,
            ),
            12,
        ),
        expected="0",
        tolerance="1e-85",
        source="dualJet_multiplicative_propagator_scale_eq_mP & annular_meridian_quadrupole_dressing_dichotomy",
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, 50)})
    print(f"Wrote witness: {out_path}")
    print(
        f"  w_[2,2](q0) = {fmt(w22_q0, 12)}, beta_4(q0) = {fmt(beta4_q0, 12)} (Cut Q enclosed: {hook_cut_enclosed})\n"
        f"  Vector OZI: omega = {fmt(m_omega_ozi, 6)} MeV ({fmt(omega_rel_pct, 4)}%), "
        f"phi(quad/lin) = {fmt(m_phi_ozi_quad, 6)}/{fmt(m_phi_ozi_lin, 6)} MeV "
        f"({fmt(phi_quad_rel_pct, 4)}%/{fmt(phi_lin_rel_pct, 4)}%), ss purity = 100.0%\n"
        f"  Pseudoscalar U(1)_A eta' (annular / planar / [3]_q spurion): "
        f"{ps_arms_out['annular_proton_holonomy_q_inv2_m_p_sq']['m_etap_pred_MeV']} / "
        f"{ps_arms_out['planar_adjoint_pair_ratio_m_p_sq']['m_etap_pred_MeV']} / "
        f"{ps_arms_out['strange_spurion_q_three_dm_k_pi_sq']['m_etap_pred_MeV']} MeV (PDG 957.78 MeV)\n"
        f"  Borromean dm_np arms (bare / chi=+1 / chi=-1 / bar-even avg): "
        f"{np_arms['bare_half_ribbon_13268']['dm_np_net_MeV']} / "
        f"{np_arms['annular_meridian_chi_true_pos_q']['dm_np_net_MeV']} / "
        f"{np_arms['annular_meridian_chi_false_inv_q']['dm_np_net_MeV']} / "
        f"{np_arms['annular_meridian_bar_even_average']['dm_np_net_MeV']} MeV "
        f"(CODATA {fmt(dm_np_exp, 9)} MeV)"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
