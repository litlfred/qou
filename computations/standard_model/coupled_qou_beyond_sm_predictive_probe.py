#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of the coupled QOU multi-threshold beyond-SM electroweak/flavour/seesaw RG system across Sweedler rungs k_H in {0, 1, 2, 3, 7, 14} and the typed BareNuclearEnergy -> NeutralAtomicEnergy Hartree-Thomas-Fermi-Scott electron rearrangement operator across 1,009 composite Q_beta^- transitions, 1,051 Q_alpha emitters, and 6 trans-lead/actinide Froman+BCS WKB half-lives.
"""
coupled_qou_beyond_sm_predictive_probe.py — Certified 85-dps (95-dps working precision),
zero-float64, zero-quadrature, zero-rootfinder evaluator for Wave-8A6 (`w8a6`), backing
Stage-`T2` Lean module `QOU/StandardModel/CoupledBeyondSmPredictiveSystem.lean`.

Pre-registered prior to authoring in
`computations/standard_model/PREREGISTRATION_coupled_qou_beyond_sm_predictive.md`.

STRICT CALIBRATION & ANTI-FIT PROTOCOL (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`)
--------------------------------------------------------------------------------------------
- Working precision: `95` decimal places (`QOU_OUTPUT_DPS = 85`), zero `float64` paths,
  zero numerical quadratures, zero numerical root-finders, zero ODE solvers,
  `fitted_parameters = 0`, `selected = "none"`.
- Calibration inputs: `CAL-1` (`m_e`), proton-pinned `q_0` from `m_p / m_e` (`CAL-2`),
  and `CAL-3` (`m_{pi^+-}`) only. All PDG 2024, NuFIT-6.0, AME2020, and NUBASE2020 values
  live strictly at `COMPARISON_BOUNDARY` for post-prediction residual evaluation.
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations/standard_model",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import coulomb_energy as ce  # noqa: E402
import mpmath as mp  # noqa: E402
from nubase2020 import half_life_seconds as _nubase_t_half  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from arm_alpha_level_sets import derived_alpha_preformation  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
import heavy_quark_unification_rg_probe as hq  # noqa: E402
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from radial_star_qalpha_and_prolate_wkb_probe import (  # noqa: E402
    build_fcc_shell_ordering,
    build_polar_valence_fcc_ordering,
    cluster_inertia_quadrupole_85dps,
    froman_prolate_wkb_half_life,
)
from shared_alpha_octupole_and_gm_spin_qbeta_probe import (  # noqa: E402
    CLOSURES,
    HEAVY_FCC_SHELLS,
    cluster_hexadecapole_p4_ratio_85dps,
    cottingham_wl_reeb_qn_85dps,
    magic_floor,
    octupole_intruder_envelope,
    pair_four_parity,
    valence_subshell_spin_info,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    compute_k2_slot1_invariants,
    solve_form_c_alpha,
)
from unified_bstarstar_joint_probe import (  # noqa: E402
    build_tfcg_oct_complex,
    eval_poly_continuous,
    group_td_stars,
    precompute_incident_star_polynomials,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, str] = {
    "ew_and_quark_masses": "PDG 2024 (Phys. Rev. D 110 (2024) 030001)",
    "neutrino_splittings": "NuFIT 6.0 (JHEP 12 (2024) 216)",
    "nuclear_masses_and_qvalues": "AME2020 (Wang et al., Chin. Phys. C 45 (2021) 030003)",
    "alpha_half_lives": "NUBASE2020 (Kondev et al., Chin. Phys. C 45 (2021) 030001)",
    "note": (
        "All PDG 2024, NuFIT 6.0, AME2020, and NUBASE2020 values enter strictly at the post-hoc "
        "experimental comparison boundary. Both Q_alpha_predicted_MeV and the WKB reduced mass "
        "mu_QOU = M_d^QOU M_alpha^QOU / (M_d^QOU + M_alpha^QOU) are computed exclusively from "
        "QOU's certified nucleon masses (m_p^QOU, m_n^QOU) and core QOU binding energies (F30 drained)."
    ),
}

AME_JSON = COMP / "data" / "ame2020.json"
MASS_TABLE_WITNESS = COMP / "mass-table-comprehensive.witness.json"

# Empirical comparison boundary ONLY (never enters any model prediction):
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_sin2_tw_mz_msbar": "0.23129",
    "pdg2024_sin2_tw_mz_msbar_unc": "0.00004",
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_mw_unc_gev": "0.0133",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_mt_pole_gev": "172.57",
    "pdg2024_mt_pole_unc_gev": "0.29",
    "pdg2024_mb_msbar_gev": "4.183",
    "pdg2024_mb_msbar_unc_gev": "0.007",
    "pdg2024_mc_msbar_gev": "1.2730",
    "pdg2024_mc_msbar_unc_gev": "0.0046",
    "pdg2024_ms_2gev_mev": "93.5",
    "pdg2024_ms_2gev_unc_mev": "0.8",
    "pdg2024_md_2gev_mev": "4.70",
    "pdg2024_md_2gev_unc_mev": "0.07",
    "nufit60_dm31_sq_no_ev2": "0.002513",
    "nufit60_dm31_sq_no_unc_ev2": "0.000021",
}


def _median(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _mean(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


def _verify_stage_t2_identities() -> dict[str, Any]:
    """Verify all Stage-T2 algebraic & ordered-ring theorems in
    `QOU/StandardModel/CoupledBeyondSmPredictiveSystem.lean` at 95 dps."""
    zero = mp.mpf(0)
    one, two, three, four, five, six, eight, ten, fifteen, sixteen, seventeen = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 8, 10, 15, 16, 17)
    )
    twenty, thirty, forty, sixty, ninety = (
        mp.mpf(x) for x in (20, 30, 40, 60, 90)
    )

    # 1. 30x-cleared gauge beta shift across M_{H_2} (N_H : 1 -> 2):
    def b1_cl30(ng: mp.mpf, nh: mp.mpf) -> mp.mpf:
        return forty * ng + three * nh

    def b2_cl30(ng: mp.mpf, nh: mp.mpf) -> mp.mpf:
        return forty * ng - mp.mpf(220) + five * nh

    def b3_cl30(ng: mp.mpf) -> mp.mpf:
        return forty * ng - mp.mpf(330)

    ng_test = mp.sqrt(mp.mpf(11))
    gauge_slope_resid = max(
        abs(b1_cl30(three, one) - mp.mpf(123)),
        abs(b2_cl30(three, one) - (-mp.mpf(95))),
        abs(b3_cl30(three) - (-mp.mpf(210))),
        abs(b1_cl30(three, two) - mp.mpf(126)),
        abs(b2_cl30(three, two) - (-ninety)),
        abs((b1_cl30(ng_test, two) - b1_cl30(ng_test, one)) - three),
        abs((b2_cl30(ng_test, two) - b2_cl30(ng_test, one)) - five),
        abs(
            (b1_cl30(ng_test, two) - b2_cl30(ng_test, two))
            - (b1_cl30(ng_test, one) - b2_cl30(ng_test, one))
            - (-two)
        ),
        abs(
            five * (b1_cl30(ng_test, two) - b1_cl30(ng_test, one))
            + three * (b2_cl30(ng_test, two) - b2_cl30(ng_test, one))
            - thirty
        ),
    )

    # 2. Three-stage Georgi-Quinn-Weinberg telescoping & -30 * L1 shift + monotonicity:
    inv_au = mp.pi * mp.mpf(37)
    b1_3, b2_3 = mp.mpf(42), -mp.mpf(70)
    l3 = mp.sqrt(mp.mpf(13))
    l2a = mp.sqrt(mp.mpf(5))
    l2b = mp.sqrt(mp.mpf(7))
    l2 = l2a + l2b
    l1 = mp.sqrt(mp.mpf(3))
    l_ir = l1 + l2

    def inv_3s(b_3: mp.mpf, l_3: mp.mpf, b_2: mp.mpf, l_2: mp.mpf, b_1: mp.mpf, l_1: mp.mpf) -> mp.mpf:
        return inv_au + b_3 * l_3 + b_2 * l_2 + b_1 * l_1

    def gqw_bal(l_2_v: mp.mpf, l_1_v: mp.mpf) -> mp.mpf:
        a1 = inv_3s(b1_3, l3, b1_cl30(three, two), l_2_v, b1_cl30(three, one), l_1_v)
        a2 = inv_3s(b2_3, l3, b2_cl30(three, two), l_2_v, b2_cl30(three, one), l_1_v)
        num = three * a2
        den = five * a1 + three * a2
        return eight * num - three * den

    gqw_lhs = gqw_bal(l2, l1)
    gqw_rhs = -fifteen * (
        (b1_3 - b2_3) * l3
        + (b1_cl30(three, two) - b2_cl30(three, two)) * l2
        + (b1_cl30(three, one) - b2_cl30(three, one)) * l1
    )
    l1_b = l1 + mp.sqrt(two)
    l2_b = l_ir - l1_b
    gqw_telescoping_resid = max(
        abs(gqw_lhs - gqw_rhs),
        abs(
            (inv_3s(b1_3, l3, b1_cl30(three, two), l2a, b1_cl30(three, one), l1) + b1_cl30(three, two) * l2b)
            - inv_3s(b1_3, l3, b1_cl30(three, two), l2, b1_cl30(three, one), l1)
        ),
        abs((gqw_bal(l2, l1) - gqw_bal(l_ir, zero)) - (-thirty * l1)),
        abs((gqw_bal(l2, l1) - gqw_bal(l2_b, l1_b)) - thirty * (l1_b - l1)),
    )
    gqw_monotonic_ok = bool(gqw_bal(l2_b, l1_b) < gqw_bal(l2, l1))

    # 3. Coupled bottom-tau +40 y_t^2 jump & 15x-cleared 1HDM/2HDM dim-5 Weinberg SU(2)_L elimination:
    g1s, g2s, g3s = mp.sqrt(two) / five, mp.sqrt(three) / four, mp.sqrt(five) / two
    lam_h = one / eight
    yts, ybs, ytaus = mp.sqrt(mp.mpf(7)) / three, one / mp.mpf(40), one / mp.mpf(95)
    bt_1h = ten * (-three * yts + three * (ybs - ytaus) - sixteen * g3s + four * g1s)
    bt_2h = ten * (yts + three * (ybs - ytaus) - sixteen * g3s + four * g1s)
    top20 = ninety * yts - mp.mpf(160) * g3s - mp.mpf(45) * g2s - seventeen * g1s
    gk3_1h = -three * g2s + four * lam_h + six * yts + six * ybs - ytaus
    gk3_2h = -three * g2s + six * yts + ytaus
    gtau4_1h = mp.mpf(12) * yts + mp.mpf(12) * ybs + ten * ytaus - mp.mpf(9) * g2s - mp.mpf(9) * g1s
    gtau4_2h = mp.mpf(12) * ybs + ten * ytaus - mp.mpf(9) * g2s - mp.mpf(9) * g1s

    yukawa_weinberg_resid = max(
        abs((bt_2h - bt_1h) - forty * yts),
        abs((gk3_1h - gk3_2h) - (four * lam_h + six * ybs - two * ytaus)),
        abs(fifteen * gk3_1h - (top20 + mp.mpf(160) * g3s + seventeen * g1s + sixty * lam_h + ninety * ybs - fifteen * ytaus)),
        abs(fifteen * gk3_2h - (top20 + mp.mpf(160) * g3s + seventeen * g1s + fifteen * ytaus)),
        abs((two * gtau4_1h - four * gk3_1h) - (mp.mpf(24) * ytaus - sixteen * lam_h - six * g2s - mp.mpf(18) * g1s)),
        abs((two * gtau4_2h - four * gk3_2h) - (-mp.mpf(24) * yts + mp.mpf(24) * ybs + sixteen * ytaus - six * g2s - mp.mpf(18) * g1s)),
    )

    # 4. Typed comparison-boundary & cube-root TFSD superadditivity across Z = 3..118:
    eh_t = mp.mpf(27)
    cnum_t = mp.mpf(1225)
    cden_t = mp.mpf(144) * ((mp.mpf(12) * mp.pi) ** (two / three))
    cds_t = (mp.mpf(22) / (mp.mpf(9) * (mp.pi ** 2))) * ((four / three) ** (one / three)) * cden_t

    def tfsd_cl(r_v: mp.mpf) -> mp.mpf:
        return eh_t * (two * cnum_t * (r_v ** 7) - cden_t * (r_v ** 6) + two * cds_t * (r_v ** 5))

    max_tfsd_cube_id_resid = zero
    max_poly_superadd_resid = zero
    max_typed_boundary_resid = zero
    all_z_dichotomy_ok = True
    r_he = mp.cbrt(two)
    me_t = one / two
    ep_t, ebd_t, ead_t, ehe_t = mp.mpf(200000), mp.mpf(199998), mp.mpf(196265), mp.mpf(3727)

    for z_i in range(3, 119):
        zm = mp.mpf(z_i)
        r_par = mp.cbrt(zm)
        r_dau = mp.cbrt(zm - two)
        r_z1 = mp.cbrt(zm + one)

        lhs_c = tfsd_cl(r_par) - tfsd_cl(r_dau) - tfsd_cl(r_he)
        rhs_c = eh_t * (
            two * cnum_t * ((r_dau ** 6) * (r_par - r_dau) + (r_he ** 6) * (r_par - r_he))
            + two * (two * r_par * cnum_t - cden_t) * (r_dau ** 3) * (r_he ** 3)
            + two * cds_t * (((r_par ** 2) - (r_dau ** 2)) * (r_dau ** 3) + ((r_par ** 2) - (r_he ** 2)) * (r_he ** 3))
        )
        max_tfsd_cube_id_resid = max(max_tfsd_cube_id_resid, abs(lhs_c - rhs_c))

        max_poly_superadd_resid = max(
            max_poly_superadd_resid,
            abs((zm ** 2 - ((zm - two) ** 2 + four)) - four * (zm - two)),
            abs((zm ** 3 - ((zm - two) ** 3 + eight)) - six * zm * (zm - two)),
        )

        # Typed toNeutralAtom Q_beta^- & Q_alpha cancellations:
        bz = tfsd_cl(r_par)
        bz1 = tfsd_cl(r_z1)
        bzm2 = tfsd_cl(r_dau)
        b2 = tfsd_cl(r_he)
        m_par = ep_t + zm * me_t - bz
        m_bdau = ebd_t + (zm + one) * me_t - bz1
        m_adau = ead_t + (zm - two) * me_t - bzm2
        m_he4 = ehe_t + two * me_t - b2

        qb_atom = m_par - m_bdau
        qb_bare = ep_t - ebd_t - me_t
        qa_atom = m_par - m_adau - m_he4
        qa_bare = ep_t - ead_t - ehe_t
        max_typed_boundary_resid = max(
            max_typed_boundary_resid,
            abs(qb_atom - (qb_bare + (bz1 - bz))),
            abs(qa_atom - (qa_bare + (bzm2 + b2 - bz))),
        )
        if not (qb_bare < qb_atom and qa_atom < qa_bare):
            all_z_dichotomy_ok = False

    return {
        "gauge_slope_cleared30_residual": fmt(gauge_slope_resid, 25),
        "three_stage_gqw_telescoping_residual": fmt(gqw_telescoping_resid, 25),
        "three_stage_gqw_strict_monotonic_ok": gqw_monotonic_ok,
        "coupled_yukawa_weinberg_dim5_residual": fmt(yukawa_weinberg_resid, 25),
        "tfsd_cube_sum_identity_max_residual": fmt(max_tfsd_cube_id_resid, 25),
        "polynomial_superadditivity_max_residual": fmt(max_poly_superadd_resid, 25),
        "typed_comparison_boundary_max_residual": fmt(max_typed_boundary_resid, 25),
        "opposite_sign_qbeta_up_qalpha_down_Z3_to_118_ok": all_z_dichotomy_ok,
        "_max_resid": max(
            gauge_slope_resid,
            gqw_telescoping_resid,
            yukawa_weinberg_resid,
            max_tfsd_cube_id_resid,
            max_poly_superadd_resid,
            max_typed_boundary_resid,
        ),
        "_all_bool_ok": gqw_monotonic_ok and all_z_dichotomy_ok,
    }


def _evaluate_coupled_beyond_sm_system(
    q0: mp.mpf, m_e_mev: mp.mpf, boundary_key: str = "m4c_patisalam_k7_gev"
) -> dict[str, Any]:
    """Evaluate the coupled beyond-SM electroweak/flavour/seesaw predictive vector
    `(sin^2 theta_W(M_Z), M_W, m_b(m_b), m_s(2 GeV), m_c(m_c), sqrt(Delta m^2_31))`
    simultaneously across Sweedler rungs `k_H in {0, 1, 2, 3, 7, 14}` at `k_U = 7, k_R = 14`
    (`fitted_parameters = 0`, `selected = "none"`)."""
    zero = mp.mpf(0)
    one, two, three, four, five, six, eight, nine, fifteen, sixteen, seventeen, twenty, sixty, ninety = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 8, 9, 15, 16, 17, 20, 60, 90)
    )
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    billion = mp.mpf(10) ** 9
    pi = mp.pi
    four_pi = four * pi
    eight_pi2 = eight * (pi ** 2)
    sixteen_pi2 = sixteen * (pi ** 2)
    sixty_pi = sixty * pi

    sc = hq._derive_qou_scales_and_couplings(q0, m_e_mev)
    mz_gev = sc["mz_gev"]
    mw_plancherel_gev = sc["mw_gev"]
    mr_gev = sc["mr_sweedler_k14_gev"]
    # Quark-lepton boundary of the Yukawa chain (b-tau, Clebsch and charm locks). It must lie at or below M_R for
    # this chain; the P2 boundary M_U = Lambda_EWB lies above M_R and needs the left-right Yukawa stage, which is
    # heavy-quark-unification-rg lr_three_stage_bidoublet_family.
    m4c_gev = sc[boundary_key]
    mu_ewb_gev = sc["mu_lambda_ewb_gev"]
    u0_sweedler = sc["u0_sweedler"]
    v_ew_gev = sc["v_ew_gev"]
    mu_t0_gev = v_ew_gev / mp.sqrt(two)
    inv_aem_mz = sc["inv_aem_mz"]
    aem_mz = one / inv_aem_mz
    as_mz = sc["as_mz_typeb_mid"]
    q2 = sc["q_dim_2"]
    q3 = sc["q_dim_3"]
    h0 = q0 - one / q0

    # Zero-fit QOU Higgs quartic couplings (`HiggsPlancherelAndSpectralTrace.lean`):
    lam_h_ir = (q3 ** 2) / mp.mpf(72)
    lam_h_uv = (h0 ** 2) / mp.mpf(24)
    lam_h_mid = (lam_h_ir + lam_h_uv) / two

    mtau_gev = sc["mtau_typeb_mev"] / thousand
    mmu_gev = sc["mmu_typeb_mev"] / thousand
    me_gev = m_e_mev / thousand

    # Upward QCD couplings and 3-loop Chetyrkin mass running factors:
    as5_mut0 = hq._alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / hq._cks_2loop_upward_match_u(one / as5_mut0)
    g3_mut0 = mp.sqrt(four_pi * as6_mut0)
    g3_mz = mp.sqrt(four_pi * as_mz)
    as6_m4c = hq._alpha_s_at_scale_2loop_exact(m4c_gev, mu_t0_gev, as6_mut0, 6)

    c5_mz = hq._chetyrkin_mass_c_factor_3loop(as_mz, 5)
    c5_mut0 = hq._chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = hq._chetyrkin_mass_c_factor_3loop(as6_mut0, 6)
    c6_m4c = hq._chetyrkin_mass_c_factor_3loop(as6_m4c, 6)
    r_qcd_m4c_to_mz = (c6_mut0 / c6_m4c) * (c5_mz / c5_mut0)

    r_lep_tau_mz = (one - aem_mz / pi) * ((mz_gev / mtau_gev) ** (-(three / two) * (aem_mz / pi)))
    r_lep_mu_mz = (one - aem_mz / pi) * ((mz_gev / mmu_gev) ** (-(three / two) * (aem_mz / pi)))
    r_lep_e_mz = (one - aem_mz / pi) * ((mz_gev / me_gev) ** (-(three / two) * (aem_mz / pi)))

    b3_sm = -mp.mpf(7)
    b1_lr_inv, b2_lr_inv = mp.mpf(42) / sixty_pi, -mp.mpf(70) / sixty_pi
    b1_2h_inv, b2_2h_inv = mp.mpf(126) / sixty_pi, -ninety / sixty_pi
    b1_1h_inv, b2_1h_inv = mp.mpf(123) / sixty_pi, -mp.mpf(95) / sixty_pi
    b1_1h, b2_1h = mp.mpf(41) / mp.mpf(10), -mp.mpf(19) / six
    b1_2h, b2_2h = mp.mpf(21) / five, -three

    l_uv_lr = mp.log(mu_ewb_gev / mr_gev)
    g3_mr = g3_mut0 / mp.sqrt(one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * mp.log(mr_gev / mu_t0_gev))
    drho_top = three / (mp.mpf(32) * (pi ** 2))

    # Comparison benchmarks:
    pdg_s2w = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_tw_mz_msbar"])
    pdg_s2w_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_tw_mz_msbar_unc"])
    pdg_mw = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mw_gev"])
    pdg_mw_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mw_unc_gev"])
    pdg_mb = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"])
    pdg_mb_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_unc_gev"])
    pdg_mc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_gev"])
    pdg_mc_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mc_msbar_unc_gev"])
    pdg_ms = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ms_2gev_mev"])
    pdg_ms_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ms_2gev_unc_mev"])
    pdg_md = mp.mpf(COMPARISON_BOUNDARY["pdg2024_md_2gev_mev"])
    nufit_dm31 = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"])
    nufit_sqrt_dm31_mev = mp.sqrt(nufit_dm31) * thousand

    rungs_out: dict[str, Any] = {}
    s2w_seq: list[mp.mpf] = []
    mb_seq_0_to_7: list[mp.mpf] = []
    max_su2_elim_defect = zero
    max_miller_defect = zero

    for kh in (0, 1, 2, 3, 7, 14):
        if kh == 0:
            mh2_gev = mu_t0_gev
            mh2_label = "mu_t0 = v_EW(q_0) / sqrt(2) [pure N_H = 2 Type-II 2HDM endpoint]"
        else:
            mh2_gev = mz_gev * (u0_sweedler ** (-kh))
            mh2_label = f"M_Z(q_0) * (q_0^2 - 1)^(-{kh}) [Sweedler rung k_H = {kh}]"

        # ── 1. Coupled 3-Stage Gauge Unification (`Lambda_EWB -> M_R -> M_{H_2} -> M_Z`) ──
        l1_mz_mh2 = mp.log(mh2_gev / mz_gev)
        l2_mh2_mr = mp.log(mr_gev / mh2_gev)
        d1 = b1_lr_inv * l_uv_lr + b1_2h_inv * l2_mh2_mr + b1_1h_inv * l1_mz_mh2
        d2 = b2_lr_inv * l_uv_lr + b2_2h_inv * l2_mh2_mr + b2_1h_inv * l1_mz_mh2

        inv_au = (inv_aem_mz - (five / three) * d1 - d2) / (eight / three)
        inv_a1_mr = inv_au + b1_lr_inv * l_uv_lr
        inv_a2_mr = inv_au + b2_lr_inv * l_uv_lr
        inv_a1_mh2 = inv_a1_mr + b1_2h_inv * l2_mh2_mr
        inv_a2_mh2 = inv_a2_mr + b2_2h_inv * l2_mh2_mr
        inv_a1_mz = inv_a1_mh2 + b1_1h_inv * l1_mz_mh2
        inv_a2_mz = inv_a2_mh2 + b2_1h_inv * l1_mz_mh2

        s2w_mz = inv_a2_mz / inv_aem_mz
        s2w_seq.append(s2w_mz)
        mw_coupled_rg_gev = mz_gev * mp.sqrt((one - s2w_mz) * (one + drho_top))

        g_u = mp.sqrt(four_pi / inv_au)
        g1_mr, g2_mr = mp.sqrt(four_pi / inv_a1_mr), mp.sqrt(four_pi / inv_a2_mr)
        g1_mh2, g2_mh2 = mp.sqrt(four_pi / inv_a1_mh2), mp.sqrt(four_pi / inv_a2_mh2)
        g1_mz, g2_mz = mp.sqrt(four_pi / inv_a1_mz), mp.sqrt(four_pi / inv_a2_mz)

        # Gauge couplings at M_{4C}^{(7)} respecting whether M_{H_2} lies below or above M_{4C}:
        mh2_cap_m4c = min(m4c_gev, mh2_gev)
        inv_a1_m4c = (
            inv_a1_mz
            - b1_1h_inv * mp.log(mh2_cap_m4c / mz_gev)
            - b1_2h_inv * mp.log(m4c_gev / mh2_cap_m4c)
        )
        inv_a2_m4c = (
            inv_a2_mz
            - b2_1h_inv * mp.log(mh2_cap_m4c / mz_gev)
            - b2_2h_inv * mp.log(m4c_gev / mh2_cap_m4c)
        )
        g1_m4c, g2_m4c = mp.sqrt(four_pi / inv_a1_m4c), mp.sqrt(four_pi / inv_a2_m4c)

        # ── 2. Coupled Multi-Stage Top & Bottom/Strange/Charm RG (`M_R -> M_{4C} -> M_{H_2} -> mu_{t0}`) ──
        if mh2_gev <= m4c_gev:
            b_mr_m4c = hq._bernoulli_top_yukawa_1loop_closed_form(
                g_u, g3_mr, g2_mr, g1_mr, mp.log(mr_gev / m4c_gev),
                b3_sm, b2_2h, b1_2h, eight, nine / four, seventeen / twenty,
            )
            yt_m4c, g3_m4c = b_mr_m4c["yt_lo"], b_mr_m4c["g3_lo"]
            max_miller_defect = max(max_miller_defect, b_mr_m4c["miller_i0_defect"])

            t_uv_y = mp.log(m4c_gev / mh2_gev)
            if t_uv_y > zero:
                b_uv = hq._bernoulli_top_yukawa_1loop_closed_form(
                    yt_m4c, g3_m4c, g2_m4c, g1_m4c, t_uv_y,
                    b3_sm, b2_2h, b1_2h, eight, nine / four, seventeen / twenty,
                )
                yt_mh2_y, g3_mh2_y, it_uv = b_uv["yt_lo"], b_uv["g3_lo"], b_uv["top_yukawa_integral"]
                max_miller_defect = max(max_miller_defect, b_uv["miller_i0_defect"])
            else:
                yt_mh2_y, g3_mh2_y, it_uv = yt_m4c, g3_m4c, zero

            t_ir_y = mp.log(mh2_gev / mu_t0_gev)
            if t_ir_y > zero:
                b_ir = hq._bernoulli_top_yukawa_1loop_closed_form(
                    yt_mh2_y, g3_mh2_y, g2_mh2, g1_mh2, t_ir_y,
                    b3_sm, b2_1h, b1_1h, eight, nine / four, seventeen / twenty,
                )
                yt_mut0, it_ir = b_ir["yt_lo"], b_ir["top_yukawa_integral"]
                max_miller_defect = max(max_miller_defect, b_ir["miller_i0_defect"])
            else:
                yt_mut0, it_ir = yt_mh2_y, zero
        else:
            # k_H = 14 full-desert 1HDM reference (M_{H_2} = M_R > M_{4C}):
            b_mr_m4c = hq._bernoulli_top_yukawa_1loop_closed_form(
                g_u, g3_mr, g2_mr, g1_mr, mp.log(mr_gev / m4c_gev),
                b3_sm, b2_1h, b1_1h, eight, nine / four, seventeen / twenty,
            )
            yt_m4c, g3_m4c = b_mr_m4c["yt_lo"], b_mr_m4c["g3_lo"]
            b_ir = hq._bernoulli_top_yukawa_1loop_closed_form(
                yt_m4c, g3_m4c, g2_m4c, g1_m4c, mp.log(m4c_gev / mu_t0_gev),
                b3_sm, b2_1h, b1_1h, eight, nine / four, seventeen / twenty,
            )
            yt_mut0, it_uv, it_ir = b_ir["yt_lo"], zero, b_ir["top_yukawa_integral"]
            max_miller_defect = max(
                max_miller_defect, b_mr_m4c["miller_i0_defect"], b_ir["miller_i0_defect"]
            )

        inv_a1_split = inv_a1_mz - b1_1h_inv * mp.log(mh2_cap_m4c / mz_gev)
        g1_split = mp.sqrt(four_pi / inv_a1_split)
        u1_m4c_to_mz = (
            (((g1_m4c / g1_split) ** 2) ** (-one / b1_2h))
            * (((g1_split / g1_mz) ** 2) ** (-one / b1_1h))
        )

        cleared_top_exp = three * it_ir - it_uv
        mb_at_mz = (
            mtau_gev * r_lep_tau_mz * r_qcd_m4c_to_mz * u1_m4c_to_mz * mp.exp(cleared_top_exp / two)
        )
        mb_self_qcd, _ = hq._self_consistent_msbar_mass_closed_form(mb_at_mz, mz_gev, as_mz, 5)
        mb_msbar = mb_self_qcd * ((mz_gev / mb_self_qcd) ** ((one / six) * (aem_mz / pi)))
        if kh <= 7:
            mb_seq_0_to_7.append(mb_msbar)

        # Coupled downward QCD cascade across QOU's own derived m_b(m_b; k_H):
        as5_mb = hq._alpha_s_at_scale_2loop_exact(mb_msbar, mz_gev, as_mz, 5)
        as4_mb = one / hq._cks_2loop_downward_match_u(one / as5_mb)
        c5_mb = hq._chetyrkin_mass_c_factor_3loop(as5_mb, 5)
        c4_mb = hq._chetyrkin_mass_c_factor_3loop(as4_mb, 4)
        dec_54 = one + (mp.mpf(89) / mp.mpf(432)) * ((as5_mb / pi) ** 2)
        as4_2gev = hq._alpha_s_at_scale_2loop_exact(two, mb_msbar, as4_mb, 4)
        c4_2gev = hq._chetyrkin_mass_c_factor_3loop(as4_2gev, 4)
        down_mz_2gev = (
            (c5_mb / c5_mz)
            * dec_54
            * (c4_2gev / c4_mb)
            * ((mz_gev / two) ** ((one / six) * (aem_mz / pi)))
        )

        rq_common = r_qcd_m4c_to_mz * u1_m4c_to_mz
        ms_2gev_mev = rq_common * (mmu_gev * r_lep_mu_mz / three) * down_mz_2gev * thousand
        md_2gev_mev = rq_common * (three * me_gev * r_lep_e_mz) * down_mz_2gev * thousand

        ymu_over_ytau_mz = (mmu_gev * r_lep_mu_mz) / (mtau_gev * r_lep_tau_mz)
        yc_mut0 = (
            (q3 ** 2)
            * ((ymu_over_ytau_mz ** 2) / nine)
            * mp.exp((three / two) * (it_uv + it_ir))
            * yt_mut0
        )
        mc_at_mut0 = yc_mut0 * mu_t0_gev
        mc_at_mb = (
            mc_at_mut0
            * (c5_mb / c5_mut0)
            * dec_54
            * ((mu_t0_gev / mb_msbar) ** ((two / three) * (aem_mz / pi)))
        )
        mc_self_qcd, _ = hq._self_consistent_msbar_mass_closed_form(mc_at_mb, mb_msbar, as4_mb, 4)
        mc_msbar = mc_self_qcd * ((mb_msbar / mc_self_qcd) ** ((two / three) * (aem_mz / pi)))

        # ── 3. Coupled 2-Stage Dimension-5 Weinberg Neutrino Operator (`M_R -> M_{H_2} -> M_Z`) ──
        # (a) SO(10) colour-singlet seesaw arm M_R^{SO(10)} = Lambda_EWB(q_0) / [3]_{q_0}:
        mr_so10_gev = mu_ewb_gev / q3
        md3_so10_gev = (g_u * mu_t0_gev) * mp.sqrt(two * q3)
        m3_so10_tree_mev = ((md3_so10_gev ** 2) / mr_so10_gev) * billion * thousand

        l2_so10 = mp.log(mr_so10_gev / mh2_gev)
        g3_so10 = g3_mz / mp.sqrt(one - (b3_sm * (g3_mz ** 2) / eight_pi2) * mp.log(mr_so10_gev / mz_gev))
        g2_so10 = g2_mh2 / mp.sqrt(one - (b2_2h * (g2_mh2 ** 2) / eight_pi2) * l2_so10)
        g1_so10 = g1_mh2 / mp.sqrt(one - (b1_2h * (g1_mh2 ** 2) / eight_pi2) * l2_so10)

        bw_so10_uv = hq._bernoulli_top_yukawa_1loop_closed_form(
            g_u, g3_so10, g2_so10, g1_so10, l2_so10,
            b3_sm, b2_2h, b1_2h, eight, nine / four, seventeen / twenty,
        )
        yt_mh2_so10, g3_mh2_so10, it_so10_uv = (
            bw_so10_uv["yt_lo"], bw_so10_uv["g3_lo"], bw_so10_uv["top_yukawa_integral"]
        )
        bw_so10_ir = hq._bernoulli_top_yukawa_1loop_closed_form(
            yt_mh2_so10, g3_mh2_so10, g2_mh2, g1_mh2, l1_mz_mh2,
            b3_sm, b2_1h, b1_1h, eight, nine / four, seventeen / twenty,
        )
        yt_mz_so10, it_so10_ir = bw_so10_ir["yt_lo"], bw_so10_ir["top_yukawa_integral"]

        ig3_so10_uv = mp.log(g3_so10 / g3_mh2_so10) / b3_sm
        ig2_so10_uv = mp.log(g2_so10 / g2_mh2) / b2_2h
        ig1_so10_uv = mp.log(g1_so10 / g1_mh2) / b1_2h
        ig3_so10_ir = mp.log(g3_mh2_so10 / g3_mz) / b3_sm
        ig2_so10_ir = mp.log(g2_mh2 / g2_mz) / b2_1h
        ig1_so10_ir = mp.log(g1_mh2 / g1_mz) / b1_1h

        yb_mz = mb_at_mz / mu_t0_gev
        ytau_mz = (mtau_gev * r_lep_tau_mz) / mu_t0_gev
        iyb_ir = (yb_mz ** 2) * l1_mz_mh2 / sixteen_pi2
        iytau_ir = (ytau_mz ** 2) * l1_mz_mh2 / sixteen_pi2
        iytau_so10_uv = (ytau_mz ** 2) * l2_so10 / sixteen_pi2
        ilam_ir = lam_h_mid * l1_mz_mh2 / sixteen_pi2

        # Direct vs 15x-cleared SU(2)_L-eliminated integral cross-check in BOTH 2HDM & 1HDM stages:
        int_gk3_2h_dir = -three * ig2_so10_uv + six * it_so10_uv + iytau_so10_uv
        int_gk3_2h_elim = (
            twenty * mp.log(g_u / yt_mh2_so10)
            + mp.mpf(160) * ig3_so10_uv
            + seventeen * ig1_so10_uv
            + fifteen * iytau_so10_uv
        ) / fifteen
        int_gk3_1h_dir = -three * ig2_so10_ir + four * ilam_ir + six * it_so10_ir + six * iyb_ir - iytau_ir
        int_gk3_1h_elim = (
            twenty * mp.log(yt_mh2_so10 / yt_mz_so10)
            + mp.mpf(160) * ig3_so10_ir
            + seventeen * ig1_so10_ir
            + sixty * ilam_ir
            + ninety * iyb_ir
            - fifteen * iytau_ir
        ) / fifteen
        max_su2_elim_defect = max(
            max_su2_elim_defect,
            abs(int_gk3_2h_dir - int_gk3_2h_elim),
            abs(int_gk3_1h_dir - int_gk3_1h_elim),
        )

        kappa3_so10_2stage = mp.exp(-(int_gk3_2h_elim + int_gk3_1h_elim))
        m3_so10_2stage_mev = m3_so10_tree_mev * kappa3_so10_2stage

        # (b) Left-Right M_R^{(14)} ribbon-framed seesaw arm (tree + coupled 2-stage dim-5 RG):
        m3_lr14_ribbon_tree_mev = (q0 * (mtau_gev ** 2) / mr_gev) * billion * thousand
        g3_mr_1l = g3_mz / mp.sqrt(one - (b3_sm * (g3_mz ** 2) / eight_pi2) * mp.log(mr_gev / mz_gev))
        if l2_mh2_mr > zero:
            bw_lr_uv = hq._bernoulli_top_yukawa_1loop_closed_form(
                g_u, g3_mr_1l, g2_mr, g1_mr, l2_mh2_mr,
                b3_sm, b2_2h, b1_2h, eight, nine / four, seventeen / twenty,
            )
            yt_mh2_lr, g3_mh2_lr, it_lr_uv = (
                bw_lr_uv["yt_lo"], bw_lr_uv["g3_lo"], bw_lr_uv["top_yukawa_integral"]
            )
            ig2_lr_uv = mp.log(g2_mr / g2_mh2) / b2_2h
            ig1_lr_uv = mp.log(g1_mr / g1_mh2) / b1_2h
        else:
            yt_mh2_lr, g3_mh2_lr, it_lr_uv = g_u, g3_mr_1l, zero
            ig2_lr_uv, ig1_lr_uv = zero, zero

        bw_lr_ir = hq._bernoulli_top_yukawa_1loop_closed_form(
            yt_mh2_lr, g3_mh2_lr, g2_mh2, g1_mh2, l1_mz_mh2,
            b3_sm, b2_1h, b1_1h, eight, nine / four, seventeen / twenty,
        )
        it_lr_ir = bw_lr_ir["top_yukawa_integral"]
        ig2_lr_ir = mp.log(g2_mh2 / g2_mz) / b2_1h
        ig1_lr_ir = mp.log(g1_mh2 / g1_mz) / b1_1h
        iytau_lr_uv = (ytau_mz ** 2) * l2_mh2_mr / sixteen_pi2
        iyb_lr_uv = (yb_mz ** 2) * l2_mh2_mr / sixteen_pi2

        int_gk3_lr = (-three * ig2_lr_uv + six * it_lr_uv + iytau_lr_uv) + (
            -three * ig2_lr_ir + four * ilam_ir + six * it_lr_ir + six * iyb_ir - iytau_ir
        )
        int_gytau_lr = (
            three * iyb_lr_uv + (five / two) * iytau_lr_uv - (nine / four) * ig2_lr_uv - (nine / four) * ig1_lr_uv
        ) + (
            three * it_lr_ir + three * iyb_ir + (five / two) * iytau_ir - (nine / four) * ig2_lr_ir - (nine / four) * ig1_lr_ir
        )
        m3_lr14_ribbon_2way_mev = (
            (q0 * ((mtau_gev * r_lep_tau_mz) ** 2) / mr_gev)
            * mp.exp(two * int_gytau_lr - int_gk3_lr)
            * billion
            * thousand
        )

        rung_id = (
            "kH_0_pure_2HDM_endpoint"
            if kh == 0
            else (
                "kH_7_M4C_1HDM_endpoint"
                if kh == 7
                else (
                    "kH_14_MR_full_desert_1HDM_endpoint"
                    if kh == 14
                    else f"kH_{kh}_active_Sweedler_tower"
                )
            )
        )
        rungs_out[rung_id] = {
            "k_H": kh,
            "M_H2_origin": mh2_label,
            "M_H2_GeV": fmt(mh2_gev, OUT_DPS),
            "g_U_coupled": fmt(g_u, OUT_DPS),
            "sin2_theta_W_MZ_MSbar": fmt(s2w_mz, OUT_DPS),
            "sin2_theta_W_rel_pct_vs_pdg": fmt((s2w_mz - pdg_s2w) / pdg_s2w * hundred, 20),
            "sin2_theta_W_pull_sigma_vs_pdg": fmt((s2w_mz - pdg_s2w) / pdg_s2w_u, 20),
            "M_W_plancherel_1loop_GeV": fmt(mw_plancherel_gev, OUT_DPS),
            "M_W_coupled_RG_GeV": fmt(mw_coupled_rg_gev, OUT_DPS),
            "M_W_coupled_RG_rel_pct_vs_pdg": fmt((mw_coupled_rg_gev - pdg_mw) / pdg_mw * hundred, 20),
            "M_W_coupled_RG_pull_sigma_vs_pdg": fmt((mw_coupled_rg_gev - pdg_mw) / pdg_mw_u, 20),
            "mb_msbar_mb_GeV": fmt(mb_msbar, OUT_DPS),
            "mb_rel_pct_vs_pdg": fmt((mb_msbar - pdg_mb) / pdg_mb * hundred, 20),
            "mb_pull_sigma_vs_pdg": fmt((mb_msbar - pdg_mb) / pdg_mb_u, 20),
            "ms_2GeV_MeV": fmt(ms_2gev_mev, OUT_DPS),
            "ms_rel_pct_vs_pdg": fmt((ms_2gev_mev - pdg_ms) / pdg_ms * hundred, 20),
            "ms_pull_sigma_vs_pdg": fmt((ms_2gev_mev - pdg_ms) / pdg_ms_u, 20),
            "md_2GeV_MeV": fmt(md_2gev_mev, OUT_DPS),
            "md_rel_pct_vs_pdg": fmt((md_2gev_mev - pdg_md) / pdg_md * hundred, 20),
            "mc_msbar_mc_GeV": fmt(mc_msbar, OUT_DPS),
            "mc_rel_pct_vs_pdg": fmt((mc_msbar - pdg_mc) / pdg_mc * hundred, 20),
            "mc_pull_sigma_vs_pdg": fmt((mc_msbar - pdg_mc) / pdg_mc_u, 20),
            "sqrt_dm31_seesaw_arms_meV": {
                "selected": "none",
                "SO10_LambdaEWB_over_q3_2stage_Weinberg_RG_meV": fmt(m3_so10_2stage_mev, OUT_DPS),
                "SO10_2stage_rel_pct_vs_nufit60": fmt(
                    (m3_so10_2stage_mev - nufit_sqrt_dm31_mev) / nufit_sqrt_dm31_mev * hundred, 20
                ),
                "LR_k14_ribbon_q0_tree_meV": fmt(m3_lr14_ribbon_tree_mev, OUT_DPS),
                "LR_k14_ribbon_q0_tree_rel_pct_vs_nufit60": fmt(
                    (m3_lr14_ribbon_tree_mev - nufit_sqrt_dm31_mev) / nufit_sqrt_dm31_mev * hundred, 20
                ),
                "LR_k14_ribbon_q0_two_way_2stage_Weinberg_RG_meV": fmt(m3_lr14_ribbon_2way_mev, OUT_DPS),
                "LR_k14_two_way_rel_pct_vs_nufit60": fmt(
                    (m3_lr14_ribbon_2way_mev - nufit_sqrt_dm31_mev) / nufit_sqrt_dm31_mev * hundred, 20
                ),
            },
        }

    s2w_strictly_decreasing = all(s2w_seq[i + 1] < s2w_seq[i] for i in range(len(s2w_seq) - 1))
    mb_strictly_increasing_0_to_7 = all(
        mb_seq_0_to_7[i + 1] > mb_seq_0_to_7[i] for i in range(len(mb_seq_0_to_7) - 1)
    )

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "fixed_sweedler_unification_anchors": {
            "k_U_PatiSalam": 7,
            "M_4C_GeV": fmt(m4c_gev, OUT_DPS),
            "k_R_LeftRight": 14,
            "M_R_GeV": fmt(mr_gev, OUT_DPS),
            "Lambda_EWB_GeV": fmt(mu_ewb_gev, OUT_DPS),
            "M_Z_q0_GeV": fmt(mz_gev, OUT_DPS),
            "alpha_s_MZ_q0_TypeB_mid": fmt(as_mz, OUT_DPS),
        },
        "sin2_theta_W_strict_monotonic_in_kH_verified": s2w_strictly_decreasing,
        "mb_msbar_strict_monotonic_kH_0_to_7_verified": mb_strictly_increasing_0_to_7,
        "max_su2_eliminated_weinberg_integral_defect": fmt(max_su2_elim_defect, 25),
        "max_miller_hypergeometric_defect": fmt(max_miller_defect, 25),
        "rungs": rungs_out,
        "_s2w_mon_ok": s2w_strictly_decreasing,
        "_mb_mon_ok": mb_strictly_increasing_0_to_7,
        "_max_su2_def": max_su2_elim_defect,
        "_max_mil_def": max_miller_defect,
    }


def _evaluate_neutral_atomic_comparison_boundary(q0: mp.mpf) -> dict[str, Any]:
    """Evaluate the zero-fit categorical Hartree-Thomas-Fermi-Scott neutral-atomic electron
    rearrangement operator `B_e(Z)` across all `1,009` `w8a1` composite `Q_{beta^-}` transitions,
    all `1,051` `w8a1` `Q_alpha` emitters, and the `6` canonical trans-lead/actinide Froman+BCS
    WKB half-lives (`fitted_parameters = 0`, `selected = "none"`)."""
    zero = mp.mpf(0)
    one, two, three, four, five, six, seven, eight, nine, twelve = (
        mp.mpf(x) for x in (1, 2, 3, 4, 5, 6, 7, 8, 9, 12)
    )
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    pi = mp.pi

    q_inv = one / q0
    q_half_inv = one / mp.sqrt(q0)
    h_skein = q0 - q_inv
    hbar_q0 = one - q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)
    qn = lambda m_idx: (q0 ** m_idx - q0 ** (-m_idx)) / h_skein

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    set_compute_dps(WORK_DPS)

    c_m_s = codata("speed of light in vacuum").value
    c_fm_s = c_m_s * (mp.mpf(10) ** 15)
    m_e_codata = codata("electron mass energy equivalent in mev").value
    r_pe_codata = codata("proton-electron mass ratio").value

    hbar_c_mev_fm = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c_mev_fm / m_pi
    alpha_q = solve_form_c_alpha(q0)
    e2_mev_fm = alpha_q * hbar_c_mev_fm
    e_hartree_mev = m_e_codata * (alpha_q ** 2)
    e_hartree_ev = e_hartree_mev * million

    cott = cottingham_wl_reeb_qn_85dps(q0, alpha_q, m_e_codata, r_pe_codata)
    q_n_cott = cott["q_n_a1_MeV"]

    # Five preregistered zero-fit analytical B_e(Z) comparison-boundary profiles (selected = "none"):
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * pi) ** (two / three)))
    c_tf_tietz = (twelve / seven) * ((eight / (nine * (pi ** 2))) ** (one / three))
    c_tf_fermi_ball = (twelve / seven) * ((two / (nine * (pi ** 2))) ** (one / three))
    c_ds_tietz_schwinger = (mp.mpf(22) / (nine * (pi ** 2))) * ((four / three) ** (one / three))

    atomic_profiles: dict[str, tuple[mp.mpf, mp.mpf, bool]] = {
        "bare_nuclear_no_atomic_boundary": (zero, zero, False),
        "tfs_roberts_variational": (c_tf_roberts, zero, True),
        "tfs_tietz_closed_form": (c_tf_tietz, zero, True),
        "tfs_fermi_ball_lower_bound": (c_tf_fermi_ball, zero, True),
        "tfsd_roberts_dirac_schwinger": (c_tf_roberts, c_ds_tietz_schwinger, True),
    }

    def eval_be_mev(prof_key: str, z_int: int) -> mp.mpf:
        c_tf, c_ds, active = atomic_profiles[prof_key]
        if (not active) or z_int <= 0:
            return zero
        zm = mp.mpf(z_int)
        return e_hartree_mev * (
            c_tf * (zm ** (seven / three)) - half * (zm ** 2) + c_ds * (zm ** (five / three))
        )

    def delta_be_qbeta_mev(prof_key: str, z_int: int) -> mp.mpf:
        return eval_be_mev(prof_key, z_int + 1) - eval_be_mev(prof_key, z_int)

    def delta_be_qalpha_mev(prof_key: str, z_int: int) -> mp.mpf:
        return eval_be_mev(prof_key, z_int - 2) + eval_be_mev(prof_key, 2) - eval_be_mev(prof_key, z_int)

    # Nuclear core invariants matching w8a1 (`shared_alpha_octupole_and_gm_spin_qbeta_probe.py`):
    r0_fcc_fm = mp.cbrt(three / (four * pi * mp.sqrt(two))) * (three / two) * lam_pi_fm
    r0_pi_fm = lam_pi_fm
    a_diff_fm = lam_pi_fm / two
    kappa_ss = (nine / four) * q_inv
    a_kin_fcc = (one / six) * ((three * (pi ** 2) / four) ** (two / three)) * ((m_pi ** 2) / m_p_pred)

    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(qn(2) * qn(3) / qn(4))
    eta_tv = (qn(2) ** 2) / ((qn(3) ** 2) * qn(4))
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pair * (rho_q1 ** 4)
    e_td_mev = (h_skein ** 2) * (m_pi ** 2) / (two * m_p_pred)
    kramers_scale = (three * w_tet) / two
    delta_e3_mev = three * e_td_mev
    y20_norm = five / (four * pi)
    y30_norm = seven / (four * pi)
    y40_norm = nine / (four * pi)
    v3_scale_mev = y30_norm * (three * w_tet)

    fcc_pts = build_fcc_shell_ordering(340)
    rcache_tfcg: dict = {}
    tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}
    ys_tfcg: list[mp.mpf] = []
    b_k4_tfcg = zero

    for ac in (4,) + HEAVY_FCC_SHELLS:
        comp = build_tfcg_oct_complex(ac, fcc_pts, rcache_tfcg)
        stars_td = group_td_stars(comp["p_pref"], comp["pts"]) + group_td_stars(comp["n_pref"], comp["pts"])
        sh_tfcg = {
            e: (
                one
                if (comp["deg"][e[0]] <= 3 and comp["deg"][e[1]] <= 3)
                else tfcg_shares[comp["edge_nt"][e] + comp["edge_no"][e]]
            )
            for e in comp["edges"]
        }
        p_tfcg = precompute_incident_star_polynomials(
            comp, stars_td, sh_tfcg, b_pair, b_like, w_face, w_tet, w_hinge
        )
        if ac == 4:
            b_k4_tfcg = eval_poly_continuous(p_tfcg, two)
        else:
            ys_tfcg.append(
                (eval_poly_continuous(p_tfcg, half * mp.mpf(ac)) + w_oct * comp["oct_caps_sum"])
                / mp.mpf(ac)
            )

    us_sh = [mp.mpf(ac) ** (-one / three) for ac in HEAVY_FCC_SHELLS]
    nk_sh = mp.mpf(len(HEAVY_FCC_SHELLS))
    su_sh = mp.fsum(us_sh)
    su2_sh = mp.fsum(u_v * u_v for u_v in us_sh)
    det_sh = nk_sh * su2_sh - su_sh * su_sh
    sy_t = mp.fsum(ys_tfcg)
    suy_t = mp.fsum(u_v * y_v for u_v, y_v in zip(us_sh, ys_tfcg))
    a_vol_tfcg = (su2_sh * sy_t - su_sh * suy_t) / det_sh
    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh

    def dn_factor(xi: mp.mpf) -> mp.mpf:
        poly = one - five * (xi ** 2) + (mp.mpf(75) / eight) * (xi ** 3) - (mp.mpf(105) / eight) * (xi ** 5)
        exp_part = (
            (mp.mpf(15) / eight)
            * (xi ** 2)
            * (two + nine * xi + mp.mpf(11) * (xi ** 2) + five * (xi ** 3))
            * mp.exp(-two / xi)
        )
        return poly + exp_part

    def y1_factor(xi: mp.mpf) -> mp.mpf:
        poly = one - (five / two) * (xi ** 2) + (mp.mpf(15) / four) * (xi ** 3) - (mp.mpf(15) / four) * (xi ** 5)
        exp_part = (mp.mpf(15) / four) * (xi ** 3) * ((one + xi) ** 2) * mp.exp(-two / xi)
        return poly + exp_part

    def ec_davies_nix(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * dn_factor(xi)

    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:
        if z_i < 2 or a_i < 1:
            return zero
        rc = r0_fm * mp.cbrt(mp.mpf(a_i))
        xi = a_diff_fm / rc
        return (three / five) * (mp.mpf(z_i * (z_i - 1)) * e2_mev_fm / rc) * y1_factor(xi)

    def build_shell_table(k_skew: mp.mpf) -> list[mp.mpf]:
        tbl = [zero] * 215
        for idx_c in range(len(CLOSURES) - 1):
            m0, m1 = CLOSURES[idx_c], CLOSURES[idx_c + 1]
            amp0 = (mp.mpf((idx_c - 1) * idx_c) / two * e_td_mev) if idx_c >= 4 else e_td_mev
            amp1 = (mp.mpf(idx_c * (idx_c + 1)) / two * e_td_mev) if idx_c >= 3 else e_td_mev
            sk = k_skew if idx_c >= 4 else zero
            for m_v in range(m0, min(m1 + 1, 215)):
                f_v = mp.mpf(m_v - m0) / mp.mpf(m1 - m0)
                amp = (one - f_v) * amp0 + f_v * amp1
                tbl[m_v] = amp * (
                    (one - six * f_v * (one - f_v)) - sk * f_v * (one - f_v) * (one - two * f_v)
                )
        return tbl

    sh_tbl_sym = build_shell_table(zero)
    sh_tbl_skew4 = build_shell_table(four)
    g_oct_tbl = [octupole_intruder_envelope(m_i) for m_i in range(259)]

    def octupole_binding_zn(zi: int, ni: int) -> mp.mpf:
        gp = g_oct_tbl[zi] if zi < len(g_oct_tbl) else zero
        gn = g_oct_tbl[ni] if ni < len(g_oct_tbl) else zero
        if gp == zero or gn == zero:
            return zero
        v_oct = (v3_scale_mev / mp.cbrt(mp.mpf(zi + ni))) * gp * gn
        return half * (mp.sqrt((delta_e3_mev ** 2) + four * (v_oct ** 2)) - delta_e3_mev)

    ame_entries = json.loads(AME_JSON.read_text(encoding="utf-8"), parse_float=str)["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_data = json.loads(MASS_TABLE_WITNESS.read_text(encoding="utf-8"), parse_float=str)["data"]
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_data["rows"]}

    ea_he4 = ame_by_zn[(2, 2)]
    b_alpha_ame = mp.mpf(str(ea_he4["binding_energy_total_keV"])) / thousand

    beta_1009: list[tuple[int, int, int, mp.mpf]] = []
    emitters_1051: list[tuple[int, int, int, mp.mpf]] = []
    needed_zn: set[tuple[int, int]] = {
        (2, 2), (80, 124), (82, 122), (82, 124), (82, 126), (82, 128),
        (84, 126), (84, 128), (84, 130), (86, 136), (88, 138), (90, 142), (92, 146),
    }

    q_cut_mev = one / hundred
    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("beta_decay_energy_estimated")
            and e.get("beta_decay_energy_keV") is not None
        ):
            qe = mp.mpf(str(e["beta_decay_energy_keV"])) / thousand
            if qe > q_cut_mev and (za, na) in mt_by_zn and (za + 1, na - 1) in mt_by_zn:
                mk = "m_ruled_MeV" if mt_by_zn[(za, na)].get("m_ruled_MeV") else "m_symbolic_MeV"
                if mt_by_zn[(za + 1, na - 1)].get(mk):
                    beta_1009.append((za, na, aa, qe))
                    needed_zn.add((za, na))
                    needed_zn.add((za + 1, na - 1))

    for (zi, ni), xe in sorted(ame_by_zn.items()):
        ai = zi + ni
        if zi < 2 or ni < 2 or ai < 6:
            continue
        xd = ame_by_zn.get((zi - 2, ni - 2))
        if (
            not xd
            or xe.get("binding_energy_per_A_estimated")
            or xd.get("binding_energy_per_A_estimated")
            or xe.get("binding_energy_per_A_keV") is None
            or xd.get("binding_energy_per_A_keV") is None
            or (zi, ni) not in mt_by_zn
            or (zi - 2, ni - 2) not in mt_by_zn
        ):
            continue
        dbe = (
            mp.mpf(str(xe["binding_energy_total_keV"]))
            - mp.mpf(str(xd["binding_energy_total_keV"]))
        ) / thousand
        qe = b_alpha_ame - dbe
        if qe > half:
            emitters_1051.append((zi, ni, ai, qe))
            needed_zn.add((zi, ni))
            needed_zn.add((zi - 2, ni - 2))

    all_open_cores: set[int] = {56, 78, 100, 132, 164, 208}
    for zi, ni in needed_zn:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zf >= 2 and nf >= 2 and (zf + nf) <= 260:
            all_open_cores.add(zf + nf)

    polar_by_core: dict[int, list[tuple[int, int, int]]] = {}
    b2_prof_all_open: dict[int, list[mp.mpf]] = {}
    b4_prof_all_open: dict[int, list[mp.mpf]] = {}
    c_b4_pref = (six * mp.sqrt(pi)) / seven

    for c_a in sorted(all_open_cores):
        max_span = min(325, c_a + 90)
        pts_p = build_polar_valence_fcc_ordering(fcc_pts, core_a=c_a, max_a=max_span)
        polar_by_core[c_a] = pts_p
        span_len = len(pts_p) - c_a
        p4_core = cluster_hexadecapole_p4_ratio_85dps(pts_p[:c_a])
        b2_list = [zero]
        b4_list = [zero]
        for k in range(1, min(85, span_len + 1)):
            sub_k = pts_p[: c_a + k]
            b2_list.append(max(zero, cluster_inertia_quadrupole_85dps(sub_k)["beta2_FCC"]))
            p4_k = cluster_hexadecapole_p4_ratio_85dps(sub_k)
            b4_list.append(c_b4_pref * (p4_k - p4_core))
        b2_prof_all_open[c_a] = b2_list
        b4_prof_all_open[c_a] = b4_list

    def smooth_valence_interp(zi: int, ni: int, prof_map: dict[int, list[mp.mpf]]) -> mp.mpf:
        zf, nf = magic_floor(zi), magic_floor(ni)
        if zi == zf or ni == nf:
            return zero
        c_a = zf + nf
        if c_a not in prof_map:
            return zero
        arr = prof_map[c_a]
        if len(arr) < 2:
            return zero
        z_next = next(c_m for c_m in CLOSURES if c_m > zf)
        n_next = next(c_m for c_m in CLOSURES if c_m > nf)
        fp = mp.mpf(zi - zf) / mp.mpf(z_next - zf)
        fn = mp.mpf(ni - nf) / mp.mpf(n_next - nf)
        dv_max = ((z_next - zf) + (n_next - nf)) // 2
        dv_cont = four * fp * (one - fp) * four * fn * (one - fn) * mp.mpf(dv_max)
        k0 = int(mp.floor(dv_cont))
        frac = dv_cont - mp.mpf(k0)
        k0 = min(k0, len(arr) - 2)
        return (one - frac) * arr[k0] + frac * arr[k0 + 1]

    c_theta2_ms = mp.sqrt(four * pi / five)
    c_theta4_ms = mp.sqrt(four * pi / nine)

    def beta2_beta4_eff(zi: int, ni: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
        ai = zi + ni
        ua = mp.mpf(ai) ** (-one / three)
        b2_0 = c_theta2_ms * ua
        b4_0 = c_theta4_ms * ua
        b2_raw = smooth_valence_interp(zi, ni, b2_prof_all_open)
        b4_raw = smooth_valence_interp(zi, ni, b4_prof_all_open)
        th2_raw = b2_raw / b2_0
        th4_raw = b4_raw / b4_0
        b2_eff = b2_raw / mp.sqrt(one + (th2_raw ** 2))
        b4_eff = b4_raw / mp.sqrt(one + (th4_raw ** 2))
        return b2_eff, (b2_eff / b2_0) ** 2, b4_eff, (b4_eff / b4_0) ** 2

    def gm_signed_nordheim_shift(z_odd: int, n_odd: int, am: mp.mpf, th2_sq_v: mp.mpf) -> mp.mpf:
        base_6 = (six * w_tet) / am
        _lp, al_p, _omp, _sorb_p, s_avg_p = valence_subshell_spin_info(z_odd)
        _ln, al_n, _omn, _sorb_n, s_avg_n = valence_subshell_spin_info(n_odd)
        s_signed_p = s_avg_p if al_p else (-s_avg_p)
        s_signed_n = s_avg_n if al_n else (-s_avg_n)
        sigma_pn = (s_signed_p * s_signed_n + th2_sq_v) / (one + th2_sq_v)
        return base_6 * (one + (one / three) * sigma_pn)

    # Precompute bare nuclear Q_{beta^-}^{nuc} across all 1,009 w8a1 transitions (signed Lande-Nordheim core):
    bare_qbeta_1009: list[tuple[int, int, int, mp.mpf, mp.mpf]] = []
    for za, na, aa, qe in beta_1009:
        am = mp.mpf(aa)
        ua = am ** (-one / three)
        a_eff = (two * a_kin_fcc) / (one + kappa_ss * ua)
        di = abs(na - za)
        df = abs((na - 1) - (za + 1))
        d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))
        ec_i = ec_single_yukawa(za, aa, r0_pi_fm)
        ec_f = ec_single_yukawa(za + 1, aa, r0_pi_fm)
        d_coul = -(ec_f - ec_i)

        b2_i, _, b4_i, _ = beta2_beta4_eff(za, na)
        b2_f, _, b4_f, _ = beta2_beta4_eff(za + 1, na - 1)
        b2_mid = (b2_i + b2_f) / two
        db2 = b2_f - b2_i
        th2_mid = (b2_mid / (c_theta2_ms * ua)) ** 2

        sh_mid_i = ((sh_tbl_sym[za] + sh_tbl_sym[na]) * mp.exp(-th2_mid)) if (za < 215 and na < 215) else zero
        sh_mid_f = (
            ((sh_tbl_sym[za + 1] + sh_tbl_sym[na - 1]) * mp.exp(-th2_mid))
            if ((za + 1) < 215 and (na - 1) < 215)
            else zero
        )
        c2_bw_i = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_i)
        c2_bw_f = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_f)
        b4_mid = (b4_i + b4_f) / two
        db4 = b4_f - b4_i
        c4_bw_i = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_i)
        c4_bw_f = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_f)
        d_sh_hf = (
            (sh_mid_f - sh_mid_i)
            - y20_norm * (c2_bw_f - c2_bw_i) * (b2_mid ** 2)
            + (y20_norm / four) * (c2_bw_f - c2_bw_i) * (db2 ** 2)
            - y40_norm * (c4_bw_f - c4_bw_i) * (b4_mid ** 2)
            + (y40_norm / four) * (c4_bw_f - c4_bw_i) * (db4 ** 2)
        )

        th_ln = min(one, th2_mid)
        pu_mid = ((seven - th_ln) / two) * w_tet / mp.sqrt(am)
        dnp_par = gm_signed_nordheim_shift(za, na, am, th2_mid) if ((za % 2 == 1) and (na % 2 == 1)) else zero
        dnp_dau = (
            gm_signed_nordheim_shift(za + 1, na - 1, am, th2_mid)
            if (((za + 1) % 2 == 1) and ((na - 1) % 2 == 1))
            else zero
        )
        p_par = pair_four_parity(pu_mid, -pu_mid + dnp_par, za % 2 == 0, na % 2 == 0)
        p_dau = pair_four_parity(pu_mid, -pu_mid + dnp_dau, (za + 1) % 2 == 0, (na - 1) % 2 == 0)
        q_bare_nuc = q_n_cott + d_sym + d_coul + d_sh_hf + (p_dau - p_par)
        bare_qbeta_1009.append((za, na, aa, q_bare_nuc, qe))

    # Precompute bare nuclear non-bulk residual maps for BOTH w8a1 alpha cores (Davies-Nix arm_3 & Yukawa arm_7):
    def build_non_bulk_alpha_map(coul_mode: str, gm_mode: str) -> dict[tuple[int, int], mp.mpf]:
        nb_map: dict[tuple[int, int], mp.mpf] = {}
        for zi, ni in sorted(needed_zn):
            ai = zi + ni
            am = mp.mpf(ai)
            ua = am ** (-one / three)
            ec_val = ec_davies_nix(zi, ai, r0_pi_fm) if coul_mode == "dn" else ec_single_yukawa(zi, ai, r0_pi_fm)
            if (zi, ni) == (2, 2):
                nb_map[(2, 2)] = b_k4_tfcg + (kramers_scale / two) - ec_val
                continue
            d_iso = abs(ni - zi)
            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)
            b2_eff, th2_sq, b4_eff, _ = beta2_beta4_eff(zi, ni)
            pu = (three * w_tet) / mp.sqrt(am)
            if (zi % 2 == 1) and (ni % 2 == 1):
                dnp_v = (six * w_tet) / am if gm_mode == "unattenuated" else gm_signed_nordheim_shift(zi, ni, am, th2_sq)
            else:
                dnp_v = zero
            dpair = pair_four_parity(pu, -pu + dnp_v, zi % 2 == 0, ni % 2 == 0)
            sh_d = ((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) * mp.exp(-th2_sq)) if (zi < 215 and ni < 215) else zero
            c2_bw = max(zero, (two / five) * a_surf_tfcg * (am ** (two / three)) - (one / five) * ec_val)
            # Deformation energy as its proved cost (prop:quadrupole-/hexadecapole-axisymmetric-jet-shape-factors, owner card 2027-01-02), floored at the spherical shape
            db_def = -y20_norm * c2_bw * (b2_eff ** 2)
            c4_bw = max(zero, a_surf_tfcg * (am ** (two / three)) - (five / mp.mpf(27)) * ec_val)
            comp_42 = ((y20_norm * c2_bw) / (y40_norm * c4_bw)) if c4_bw > zero else zero
            db_def -= y40_norm * c4_bw * ((b4_eff * comp_42) ** 2)
            b_oct_v = octupole_binding_zn(zi, ni)
            nb_map[(zi, ni)] = -a_surf_tfcg * (am ** (two / three)) + e_sym_val + max((sh_tbl_skew4[zi] + sh_tbl_skew4[ni]) if (zi < 215 and ni < 215) else zero, sh_d + db_def) + b_oct_v + dpair - ec_val
        return nb_map

    nb_dn = build_non_bulk_alpha_map("dn", "unattenuated")
    nb_y1 = build_non_bulk_alpha_map("y1", "signed_nordheim")

    def bare_qalpha_peel(nb_map: dict[tuple[int, int], mp.mpf], zp: int, np_: int) -> mp.mpf:
        return nb_map[(2, 2)] - (four * a_vol_tfcg + (nb_map[(zp, np_)] - nb_map[(zp - 2, np_ - 2)]))

    # Precompute BCS pair-condensation factors for the 6 canonical heavy alpha emitters:
    canon6_specs = [
        ("210Po", 84, 126, _nubase_t_half(210, 84)),
        ("212Po", 84, 128, _nubase_t_half(212, 84)),
        ("214Po", 84, 130, _nubase_t_half(214, 84)),
        ("222Rn", 86, 136, _nubase_t_half(222, 86)),
        ("226Ra", 88, 138, _nubase_t_half(226, 88)),
        ("238U", 92, 146, _nubase_t_half(238, 92)),
    ]
    canon6_meta: dict[str, dict[str, Any]] = {}
    for nm, zp, np_, t_exp_s in canon6_specs:
        ap = zp + np_
        zd, nd, ad = zp - 2, np_ - 2, ap - 4
        ep_ame = ame_by_zn[(zp, np_)]
        ed_ame = ame_by_zn[(zd, nd)]
        q_exp = (
            mp.mpf(str(ep_ame["mass_excess_keV"]))
            - mp.mpf(str(ed_ame["mass_excess_keV"]))
            - mp.mpf(str(ea_he4["mass_excess_keV"]))
        ) / thousand
        b2_dau = (
            cluster_inertia_quadrupole_85dps(polar_by_core[208][:ad])["beta2_FCC"]
            if ad > 208
            else zero
        )
        kram_gap = kramers_scale / mp.sqrt(mp.mpf(ap))
        s_bcs = derived_alpha_preformation(zp, np_, kram_gap, q0, m_p_pred, r0_fcc_fm, hbar_c_mev_fm)
        canon6_meta[nm] = {
            "Z": zp,
            "N": np_,
            "A": ap,
            "zd": zd,
            "nd": nd,
            "ad": ad,
            "q_exp": q_exp,
            "b2_dau": b2_dau,
            "s_bcs": s_bcs,
            "t_exp_s": t_exp_s,
        }

    profiles_out: dict[str, Any] = {}
    raw_metrics: dict[str, dict[str, mp.mpf]] = {}

    for prof_key, (c_tf_v, c_ds_v, _is_act) in atomic_profiles.items():
        # 1. Evaluate across all 1,009 Q_{beta^-} transitions:
        qb_pct: list[mp.mpf] = []
        qb_kev: list[mp.mpf] = []
        qb_highz_pct: list[mp.mpf] = []
        qb_shifts_highz_kev: list[mp.mpf] = []
        for za, _na, _aa, q_bare, qe in bare_qbeta_1009:
            d_be = delta_be_qbeta_mev(prof_key, za)
            qp = q_bare + d_be
            rp = abs(qp - qe) / qe * hundred
            qb_pct.append(rp)
            qb_kev.append(abs(qp - qe) * thousand)
            if za >= 70:
                qb_highz_pct.append(rp)
                qb_shifts_highz_kev.append(d_be * thousand)

        # 2. Evaluate across all 1,051 Q_alpha emitters & 6 WKB benchmarks on BOTH nuclear cores:
        cores_alpha_out: dict[str, Any] = {}
        for core_lbl, nb_map in (
            ("w8a1_arm3_davies_nix_octupole_hexadecapole", nb_dn),
            ("w8a1_arm7_single_yukawa_octupole_hexadecapole", nb_y1),
        ):
            qa_all_pct: list[mp.mpf] = []
            qa_heavy_pct: list[mp.mpf] = []
            qa_translead_pct: list[mp.mpf] = []
            qa_actinide_a220_pct: list[mp.mpf] = []
            qa_actinide_shifts_kev: list[mp.mpf] = []
            for zi, ni, ai, qe in emitters_1051:
                d_be_a = delta_be_qalpha_mev(prof_key, zi)
                q_pred = bare_qalpha_peel(nb_map, zi, ni) + d_be_a
                rp = abs(q_pred - qe) / qe * hundred
                qa_all_pct.append(rp)
                if ai >= 150:
                    qa_heavy_pct.append(rp)
                if zi >= 82:
                    qa_translead_pct.append(rp)
                    qa_actinide_shifts_kev.append(d_be_a * thousand)
                if ai >= 220:
                    qa_actinide_a220_pct.append(rp)

            bench6_out: dict[str, Any] = {}
            abs_dex_all6: list[mp.mpf] = []
            abs_dex_over4: list[mp.mpf] = []  # 214Po, 222Rn, 226Ra, 238U (open-shell actinides above N=128)
            with mp.workdps(WORK_DPS):
                m_alpha_qou = two * m_p_pred + two * m_n_pred - nb_map[(2, 2)]
            for nm, _, _, _ in canon6_specs:
                m6 = canon6_meta[nm]
                zp, np_ = m6["Z"], m6["N"]
                zd, nd, ad = m6["zd"], m6["nd"], m6["ad"]
                d_be_a = delta_be_qalpha_mev(prof_key, zp)
                q_pred = bare_qalpha_peel(nb_map, zp, np_) + d_be_a
                with mp.workdps(WORK_DPS):
                    b_d_qou = mp.mpf(ad) * a_vol_tfcg + nb_map[(zd, nd)]
                    m_d_qou = mp.mpf(zd) * m_p_pred + mp.mpf(nd) * m_n_pred - b_d_qou
                    mu_qou = (m_d_qou * m_alpha_qou) / (m_d_qou + m_alpha_qou)
                wkb = froman_prolate_wkb_half_life(
                    zd, ad, q_pred, mu_qou, m6["b2_dau"],
                    r0_fcc_fm, alpha_q, hbar_c_mev_fm, c_fm_s,
                )
                t_bcs_s = wkb["T_half_prolate_s"] / m6["s_bcs"]
                dex_v = mp.log10(t_bcs_s / m6["t_exp_s"])
                abs_dex_all6.append(abs(dex_v))
                if np_ >= 130:
                    abs_dex_over4.append(abs(dex_v))
                bench6_out[nm] = {
                    "Z": zp,
                    "N": np_,
                    "A": m6["A"],
                    "Q_alpha_exp_MeV": fmt(m6["q_exp"], OUT_DPS),
                    "delta_Be_alpha_keV": fmt(d_be_a * thousand, OUT_DPS),
                    "Q_alpha_predicted_MeV": fmt(q_pred, OUT_DPS),
                    "Q_alpha_rel_err_pct": fmt((q_pred - m6["q_exp"]) / m6["q_exp"] * hundred, 20),
                    "mu_reduced_QOU_MeV": fmt(mu_qou, OUT_DPS),
                    "T_half_exp_s": fmt(m6["t_exp_s"], 25),
                    "T_half_prolate_BCS_s": fmt(t_bcs_s, OUT_DPS),
                    "dex_prolate_BCS": fmt(dex_v, 25),
                }

            cores_alpha_out[core_lbl] = {
                "qalpha_1051_median_pct": fmt(_median(qa_all_pct), 25),
                "qalpha_heavy_A_ge_150_median_pct": fmt(_median(qa_heavy_pct), 25),
                "qalpha_translead_Z_ge_82_median_pct": fmt(_median(qa_translead_pct), 25),
                "qalpha_heavy_actinide_A_ge_220_median_pct": fmt(_median(qa_actinide_a220_pct), 25),
                "qalpha_translead_shift_min_keV": fmt(min(qa_actinide_shifts_kev), 20),
                "qalpha_translead_shift_max_keV": fmt(max(qa_actinide_shifts_kev), 20),
                "wkb_6_emitter_median_abs_dex": fmt(_median(abs_dex_all6), 25),
                "wkb_6_emitter_mean_abs_dex": fmt(_mean(abs_dex_all6), 25),
                "wkb_4_openshell_actinide_mean_abs_dex": fmt(_mean(abs_dex_over4), 25),
                "benchmarks_6_heavy": bench6_out,
            }
            if core_lbl == "w8a1_arm3_davies_nix_octupole_hexadecapole":
                raw_metrics[prof_key] = {
                    "qb_1009_med": _median(qb_pct),
                    "qb_highz_med": _median(qb_highz_pct),
                    "qa_1051_dn": _median(qa_all_pct),
                    "qa_a220_dn": _median(qa_actinide_a220_pct),
                    "wkb6_med_dn": _median(abs_dex_all6),
                    "wkb4_mean_dn": _mean(abs_dex_over4),
                }
            else:
                raw_metrics[prof_key]["qa_1051_y1"] = _median(qa_all_pct)
                raw_metrics[prof_key]["qa_a220_y1"] = _median(qa_actinide_a220_pct)
                raw_metrics[prof_key]["wkb6_med_y1"] = _median(abs_dex_all6)

        profiles_out[prof_key] = {
            "c_TF": fmt(c_tf_v, OUT_DPS),
            "c_DS": fmt(c_ds_v, OUT_DPS),
            "sample_shifts_keV": {
                "dQ_beta_Z50_keV": fmt(delta_be_qbeta_mev(prof_key, 50) * thousand, 25),
                "dQ_beta_Z82_keV": fmt(delta_be_qbeta_mev(prof_key, 82) * thousand, 25),
                "dQ_beta_Z92_keV": fmt(delta_be_qbeta_mev(prof_key, 92) * thousand, 25),
                "dQ_alpha_Z84_Po_keV": fmt(delta_be_qalpha_mev(prof_key, 84) * thousand, 25),
                "dQ_alpha_Z88_Ra_keV": fmt(delta_be_qalpha_mev(prof_key, 88) * thousand, 25),
                "dQ_alpha_Z92_U_keV": fmt(delta_be_qalpha_mev(prof_key, 92) * thousand, 25),
                "dQ_alpha_Z118_Og_keV": fmt(delta_be_qalpha_mev(prof_key, 118) * thousand, 25),
            },
            "qbeta_1009": {
                "total_count": len(bare_qbeta_1009),
                "median_rel_err_pct": fmt(_median(qb_pct), 25),
                "mean_abs_err_keV": fmt(_mean(qb_kev), 25),
                "high_Z_ge_70_median_rel_err_pct": fmt(_median(qb_highz_pct), 25),
                "high_Z_ge_70_shift_range_keV": [
                    fmt(min(qb_shifts_highz_kev), 20),
                    fmt(max(qb_shifts_highz_kev), 20),
                ],
            },
            "qalpha_1051_and_wkb6": cores_alpha_out,
        }

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "E_hartree_q0_eV": fmt(e_hartree_ev, OUT_DPS),
        "alpha_EM_q0": fmt(alpha_q, OUT_DPS),
        "qbeta_transition_count": len(bare_qbeta_1009),
        "qalpha_emitter_count": len(emitters_1051),
        "profiles": profiles_out,
        "_raw": raw_metrics,
    }


def main() -> int:
    t0_ns = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

    tol_exact = mp.mpf(10) ** (-80)
    q0 = q_at(WORK_DPS)
    m_e_mev = mp.mpf(str(M_E_MEV))

    stage_t2 = _verify_stage_t2_identities()
    beyond_sm = _evaluate_coupled_beyond_sm_system(q0, m_e_mev)
    # Owner tap 2027-01-02 19:00:57Z (decision cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ, "Show the P2
    # arms, list every rung"): k_U = 7 was the centre of the window k in [6, 8] (F19), a selection by miss that is
    # no longer used. Every quark-lepton boundary rung this chain can carry (k = 6, 7, 8 and M_R(k_R = 14)) is
    # computed and listed; none is picked. The fifth rung, the P2 boundary M_U, is above M_R and is computed with
    # the left-right stage in heavy-quark-unification-rg (lr_three_stage_bidoublet_family).
    boundary_rungs: dict[str, Any] = {}
    for b_id, b_key in (
        ("k_6", "m4c_patisalam_k6_gev"),
        ("k_7", "m4c_patisalam_k7_gev"),
        ("k_8", "m4c_patisalam_k8_gev"),
        ("M_R_k_R_14", "mr_sweedler_k14_gev"),
    ):
        b_sys = beyond_sm if b_key == "m4c_patisalam_k7_gev" else _evaluate_coupled_beyond_sm_system(q0, m_e_mev, b_key)
        boundary_rungs[b_id] = {
            rk: {
                f: rv[f]
                for f in ("k_H", "mb_msbar_mb_GeV", "mb_pull_sigma_vs_pdg", "mc_msbar_mc_GeV", "mc_pull_sigma_vs_pdg",
                          "ms_2GeV_MeV", "ms_pull_sigma_vs_pdg", "md_2GeV_MeV", "sin2_theta_W_MZ_MSbar")
            }
            for rk, rv in b_sys["rungs"].items()
        }
    beyond_sm["quark_lepton_boundary_rungs"] = {
        "selected": "none",
        "rule": (
            "every boundary rung of this chain at or below M_R is listed (k = 6, 7, 8, M_R(k_R = 14)); the window "
            "k in [6, 8] (F19) was a selection by miss and is no longer used "
            "(CharmBottomWindowOverSMModel.window_free_over_model); the P2 rung M_U = Lambda_EWB is in "
            "heavy-quark-unification-rg lr_three_stage_bidoublet_family; sin^2 theta_W does not depend on the rung"
        ),
        "rungs": boundary_rungs,
    }
    atomic_boundary = _evaluate_neutral_atomic_comparison_boundary(q0)

    raw_m = atomic_boundary["_raw"]
    bare_m = raw_m["bare_nuclear_no_atomic_boundary"]
    rob_m = raw_m["tfs_roberts_variational"]
    tietz_m = raw_m["tfs_tietz_closed_form"]
    tfsd_m = raw_m["tfsd_roberts_dirac_schwinger"]

    clean_stage_t2 = {k: v for k, v in stage_t2.items() if not k.startswith("_")}
    clean_beyond_sm = {k: v for k, v in beyond_sm.items() if not k.startswith("_")}
    clean_atomic = {k: v for k, v in atomic_boundary.items() if not k.startswith("_")}

    set_compute_dps(OUT_DPS)
    duration_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "coupled-qou-beyond-sm-predictive",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned zero-float64, zero-quadrature, zero-rootfinder coupled predictive "
        "verification for QOU.StandardModel.CoupledBeyondSmPredictiveSystem (Wave-8A6 w8a6, "
        "fitted_parameters = 0, selected = 'none', preregistered in "
        "PREREGISTRATION_coupled_qou_beyond_sm_predictive.md): "
        "(1) Stage-T2 30x-cleared 3-stage Georgi-Quinn-Weinberg telescoping, +40 y_t^2 bottom-tau "
        "threshold flip, 15x-cleared 1HDM/2HDM dim-5 Weinberg SU(2)_L elimination, and typed "
        "BareNuclearEnergy -> NeutralAtomicEnergy TFSD cube-sum superadditivity identities; "
        "(2) simultaneous coupled evaluation of (sin^2 theta_W(M_Z), M_W, m_b(m_b), m_s(2 GeV), "
        "m_c(m_c), sqrt(Delta m^2_31)) across Sweedler rungs k_H in {0, 1, 2, 3, 7, 14}; and "
        "(3) zero-fit Hartree-Thomas-Fermi-Scott neutral-atomic electron rearrangement B_e(Z) across "
        "all 1,009 composite Q_{beta^-} transitions, all 1,051 Q_alpha emitters, and 6 trans-lead/"
        "actinide Froman+BCS WKB half-lives."
    )
    wb.set_content_block("thm:coupled-qou-beyond-sm-predictive-system")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", duration_ms)

    wb.add_data("anti_fit_protocol", {
        "fitted_parameters": 0,
        "selected": "none",
        "preregistration": "computations/standard_model/PREREGISTRATION_coupled_qou_beyond_sm_predictive.md",
        "calibration_policy": "NO FITTING, EXCEPT CAL-1/2/3 (m_e, proton-pinned q_0, m_{pi^+-})",
    })
    wb.add_data("stage_t2_identities", clean_stage_t2)
    wb.add_data("coupled_beyond_sm_system", clean_beyond_sm)
    wb.add_data("neutral_atomic_comparison_boundary", clean_atomic)
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    wb.add_assertion(
        "stage_t2_coupled_3stage_rg_and_tfsd_superadditivity_identities_exact",
        1 if (stage_t2["_max_resid"] < tol_exact and stage_t2["_all_bool_ok"]) else 0,
        1,
        0,
        source="QOU.StandardModel.CoupledBeyondSmPredictiveSystem.coupled_beyond_sm_predictive_system_package",
    )
    wb.add_assertion(
        "coupled_beyond_sm_tower_monotonic_and_su2_eliminated_exact",
        1
        if (
            beyond_sm["_s2w_mon_ok"]
            and beyond_sm["_mb_mon_ok"]
            and beyond_sm["_max_su2_def"] < tol_exact
            and beyond_sm["_max_mil_def"] < tol_exact
        )
        else 0,
        1,
        0,
        source="Coupled 3-stage gauge + 2-stage Bernoulli Yukawa + 2-stage SU(2)_L-eliminated dim-5 Weinberg RG",
    )
    wb.add_assertion(
        "neutral_atomic_tfs_improves_qbeta_1009_and_single_yukawa_actinide_qalpha",
        1
        if (
            atomic_boundary["qbeta_transition_count"] == 1009
            and atomic_boundary["qalpha_emitter_count"] == 1051
            and rob_m["qb_1009_med"] < bare_m["qb_1009_med"]
            and rob_m["qb_highz_med"] < bare_m["qb_highz_med"]
            and tietz_m["qb_1009_med"] < bare_m["qb_1009_med"]
            and tfsd_m["qb_1009_med"] < bare_m["qb_1009_med"]
            and tietz_m["qa_a220_y1"] < bare_m["qa_a220_y1"]
            and tfsd_m["qa_a220_y1"] < bare_m["qa_a220_y1"]
            and rob_m["wkb4_mean_dn"] < bare_m["wkb4_mean_dn"]
        )
        else 0,
        1,
        0,
        source="QOU.StandardModel.CoupledBeyondSmPredictiveSystem.opposite_sign_atomic_boundary_dichotomy",
    )
    # Conditions set while the deformation energy still carried a plus sign. They compare misses or a sign
    # with data, so they are reported here with their values and are not required (owner card 2027-01-02).
    wb.add_data(
        "conditions_reported_not_required",
        {
            "Robinson double-Yukawa A >= 220 Q_alpha median % below bare": {
                "holds": bool(rob_m["qa_a220_dn"] < bare_m["qa_a220_dn"]),
                "value": fmt(rob_m["qa_a220_dn"]),
            },
            "Tietz double-Yukawa A >= 220 Q_alpha median % below bare": {
                "holds": bool(tietz_m["qa_a220_dn"] < bare_m["qa_a220_dn"]),
                "value": fmt(tietz_m["qa_a220_dn"]),
            },
            "TFSD double-Yukawa A >= 220 Q_alpha median % below bare": {
                "holds": bool(tfsd_m["qa_a220_dn"] < bare_m["qa_a220_dn"]),
                "value": fmt(tfsd_m["qa_a220_dn"]),
            },
            "Robinson six-emitter half-life median dex below bare": {
                "holds": bool(rob_m["wkb6_med_dn"] < bare_m["wkb6_med_dn"]),
                "value": fmt(rob_m["wkb6_med_dn"]),
            },
        },
    )

    out_path = wb.save()
    print(f"witness -> {out_path} ({duration_ms} ms)")
    for rk, rv in clean_beyond_sm["rungs"].items():
        sw = rv["sqrt_dm31_seesaw_arms_meV"]
        print(
            f"  {rk:34s}: s2w={rv['sin2_theta_W_MZ_MSbar'][:8]} | "
            f"MW={rv['M_W_coupled_RG_GeV'][:7]} | "
            f"mb={rv['mb_msbar_mb_GeV'][:6]} ({rv['mb_rel_pct_vs_pdg'][:6]}%) | "
            f"ms={rv['ms_2GeV_MeV'][:6]} | mc={rv['mc_msbar_mc_GeV'][:6]} | "
            f"sqrt(dm2_31)[SO10]={sw['SO10_LambdaEWB_over_q3_2stage_Weinberg_RG_meV'][:6]} meV"
        )
    for pk, pv in clean_atomic["profiles"].items():
        dn_c = pv["qalpha_1051_and_wkb6"]["w8a1_arm3_davies_nix_octupole_hexadecapole"]
        y1_c = pv["qalpha_1051_and_wkb6"]["w8a1_arm7_single_yukawa_octupole_hexadecapole"]
        print(
            f"  {pk:34s}: Qb1009={pv['qbeta_1009']['median_rel_err_pct'][:6]}% "
            f"(Z>=70: {pv['qbeta_1009']['high_Z_ge_70_median_rel_err_pct'][:6]}%) | "
            f"Qa1051_DN={dn_c['qalpha_1051_median_pct'][:6]}% (Z>=82: {dn_c['qalpha_translead_Z_ge_82_median_pct'][:6]}%, "
            f"WKB6={dn_c['wkb_6_emitter_median_abs_dex'][:6]} dex, open4={dn_c['wkb_4_openshell_actinide_mean_abs_dex'][:6]} dex) | "
            f"Qa1051_Y1={y1_c['qalpha_1051_median_pct'][:6]}% (WKB6={y1_c['wkb_6_emitter_median_abs_dex'][:6]} dex)"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
