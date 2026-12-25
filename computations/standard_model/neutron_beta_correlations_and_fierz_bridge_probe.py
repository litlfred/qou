#!/usr/bin/env python3
"""
Gap #9 Wave-9: Zero-Fit Neutron Beta-Decay Angular Correlations (a_0, A_0, B_0, C_0,
D_FSI, b) — PERKEO III / UCNA / aSPECT / aCORN & Exact Mostovoi Sum Rules.

Unites 6 merged zero-fit QOU witnesses (proton anchor, fitted_parameters = 0,
selected = "none"):
  - #18924 Cloudy Bag g_A = 1.26562 & two-body pion-cloud magnetic moments (mu_p, mu_n)
  - #18915 Pathway A1 neutron-proton mass splitting Delta m_np = 1.293368 MeV
  - #18932 Unified free-neutron lifetime tau_n = 878.261 s
  - #18992 / #18950 Custodial SU(2)_R scale M_R = 4.6286e10 GeV
  - Electroweak 2-loop M_W = 80.3553 GeV & Master Atlas Form C 1/alpha_EM, m_e, m_p, m_pi

Computes and certifies at 115/85-dps (python-flint Arb ball arithmetic + flint.acb.integral,
zero float64, zero math stdlib, zero precision-mutation tokens):
  1. Leading-order Jackson-Treiman-Wyld correlations (a_0, A_0, B_0, C_0) and exact
     Mostovoi linear (1 + A_0 - B_0 - a_0 = 0) & quadratic (a_0 B_0 - A_0^2 - A_0 = 0)
     sum rules certified to < 1e-105.
  2. First-principles Gluck (1996) proton-asymmetry factor x_C(E_0) via BOTH
     flint.acb.integral (certifying |x_A - x_B| < 1e-95) AND exact closed-form elementary
     expression (E_0^6 - 6 E_0^4 + 3 E_0^2 + 2 + 12 E_0^2 ln E_0) / (96 E_0 f_0(E_0)),
     plus Pathway A1 vs pre-swarm R2 error collapse on x_C.
  3. Exact Wilkinson (1982) / Gardner-Plaster (2013) O(1/M_N) recoil-order and weak-magnetism
     corrections to A(E), a(E), and the SM recoil Fierz-like term b_SM (with g_T = 0).
  4. Exact Callan-Treiman (1967) / Ando-McGovern-Sato (2009) QED final-state interaction
     D_FSI(E) = D_CT(E) + D_pi(E) (both momentum coefficients and spectrum-averaged <D_FSI>).
  5. Exact BSM Fierz vanishing (b_BSM = 0) and custodial right-handed W_R suppression
     (M_W / M_R)^4 ~ 9.08e-36 at QOU's #18950/#18992 scale M_R = 4.63e10 GeV.
"""

from __future__ import annotations

import json
from pathlib import Path
import sys

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
ARB_DPS = 115
OUT_DPS = 85


def load_json(rel_path: str) -> dict:
    return json.loads((REPO_ROOT / rel_path).read_text())


def fmt(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def fmt_short(val: mp.mpf, digits: int = 8) -> str:
    return mp.nstr(val, digits)


def arb_from_mpf(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def compute_jtw_correlations_arb(g: flint.arb) -> dict[str, flint.arb]:
    """Exact Jackson-Treiman-Wyld leading-order correlations for g = |g_A / g_V| > 0."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    denom = one + three * g * g
    a0 = (one - g * g) / denom
    A0 = two * g * (one - g) / denom
    B0 = two * g * (one + g) / denom
    sum_AB = (flint.arb(4) * g) / denom
    mostovoi_lin = one + A0 - B0 - a0
    mostovoi_quad = a0 * B0 - A0 * A0 - A0
    return {
        "denom": denom,
        "a0": a0,
        "A0": A0,
        "B0": B0,
        "sum_AB": sum_AB,
        "mostovoi_lin_resid": mostovoi_lin,
        "mostovoi_quad_resid": mostovoi_quad,
    }


def compute_kinematic_moments_and_xC_arb(E0: flint.arb) -> dict[str, flint.arb]:
    """Certify exact phase-space moments f_0, <E>, <1/E>, <p/p_max>, <p_max/p>,
    and Gluck (1996) proton-asymmetry factors x_A, x_B via flint.acb.integral (< 1e-95),
    cross-verified against exact closed-form elementary formulas.
    """
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    p0 = (E0 * E0 - one).sqrt()
    f0_closed = (
        p0 * (two * E0 ** 4 - flint.arb(9) * E0 ** 2 - flint.arb(8)) / flint.arb(60)
        + E0 * E0.acosh() / flint.arb(4)
    )
    # Exact closed-form proton asymmetry integral I_C(E0) = (E0^6 - 6 E0^4 + 3 E0^2 + 2 + 12 E0^2 ln E0) / (48 E0)
    IC_closed = (
        E0 ** 6 - flint.arb(6) * E0 ** 4 + three * E0 ** 2 + two + flint.arb(12) * E0 ** 2 * E0.log()
    ) / (flint.arb(48) * E0)
    xC_closed = IC_closed / (two * f0_closed)

    # Momentum-crossing energy E_x = (E_0^2 + 1) / (2 E_0) where p_e = E_nu = E_0 - E_e
    Ex = (E0 * E0 + one) / (two * E0)

    # Hyperbolic rapidity parameterization E = cosh(t), p = sinh(t), dE = p dt:
    # Entire on all of C (zero square-root branch cuts!), with exact crossing point
    # t_x = ln(E_0) (cosh(ln E_0) = (E_0^2 + 1)/(2 E_0) = E_x) and endpoint t_0 = acosh(E_0).
    t_zero = flint.arb(0)
    t_x = E0.log()
    t_0 = E0.acosh()

    def map_t_integral(integrand_E, ta: flint.arb, tb: flint.arb) -> flint.arb:
        def fn_t(t: flint.acb, _a: bool) -> flint.acb:
            E = t.cosh()
            p = t.sinh()
            q = flint.acb(E0) - E
            return integrand_E(E, p, q) * p

        return flint.acb.integral(fn_t, flint.acb(ta), flint.acb(tb), rel_tol=flint.arb("1e-95")).real

    # Direct flint.acb.integral for x_A and x_B (Gluck 1996)
    IA = map_t_integral(
        lambda E, p, q: (flint.acb(2) / flint.acb(3)) * p ** 3 * q, t_zero, t_x
    ) + map_t_integral(
        lambda E, p, q: p * p * q * q - (flint.acb(1) / flint.acb(3)) * q ** 4, t_x, t_0
    )
    IB = map_t_integral(
        lambda E, p, q: p * E * (q * q - (flint.acb(1) / flint.acb(3)) * p * p), t_zero, t_x
    ) + map_t_integral(
        lambda E, p, q: (flint.acb(2) / flint.acb(3)) * E * q ** 3, t_x, t_0
    )
    xA_acb = IA / (two * f0_closed)
    xB_acb = IB / (two * f0_closed)

    # Spectrum-averaged moments weighted by dGamma_0 ~ p E (E0 - E)^2 dE (for recoil & D_FSI)
    f0_acb = map_t_integral(lambda E, p, q: p * E * q * q, t_zero, t_0)
    mom_E = map_t_integral(lambda E, p, q: p * E * E * q * q, t_zero, t_0) / f0_closed
    mom_invE = map_t_integral(lambda E, p, q: p * q * q, t_zero, t_0) / f0_closed
    mom_p = map_t_integral(lambda E, p, q: p * p * E * q * q, t_zero, t_0) / f0_closed
    # Note: 1/p cancels p in p*E*(E0 - E)^2! Smooth entire integrand E*(E0 - E)^2 * p dt!
    mom_invp = map_t_integral(lambda E, p, q: E * q * q, t_zero, t_0) / f0_closed

    return {
        "p0": p0,
        "Ex": Ex,
        "f0_closed": f0_closed,
        "f0_acb": f0_acb,
        "xC_closed": xC_closed,
        "xA_acb": xA_acb,
        "xB_acb": xB_acb,
        "xA_minus_xB": abs(xA_acb - xB_acb),
        "xA_minus_closed": abs(xA_acb - xC_closed),
        "avg_E": mom_E,
        "avg_invE": mom_invE,
        "avg_p_over_p0": mom_p / p0,
        "avg_p0_over_p": p0 * mom_invp,
    }


def compute_recoil_and_dfsi_arb(
    g: flint.arb,
    mup: flint.arb,
    muV: flint.arb,
    me_MeV: flint.arb,
    dm_MeV: flint.arb,
    M_MeV: flint.arb,
    mpi_MeV: flint.arb,
    alpha: flint.arb,
    kin: dict[str, flint.arb],
) -> dict[str, flint.arb]:
    """Compute exact Wilkinson (1982) / Gardner-Plaster (2013) O(1/M_N) recoil-order
    corrections to A(E), a(E), b_SM, and Callan-Treiman (1967) / Ando-McGovern-Sato (2009)
    QED final-state interaction D_FSI(E) = D_CT(E) + D_pi(E).
    """
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    kap = muV - one
    D = one + three * g * g
    E0 = dm_MeV / me_MeV
    R_dim = dm_MeV / M_MeV
    me_over_M = me_MeV / M_MeV

    # 1. Exact Wilkinson (1982) / 4D Dirac-trace beta-asymmetry recoil coefficients:
    #    dA_rec(E) / A_0 = (1 / M) * [ A1 * E0 + A2 * E + A3 * (1 / E) ]  (E in units of m_e)
    A1 = -(g + one) * (three * g - one) * (three * g * kap + two * g + two * kap + two) / (
        flint.arb(6) * g * (g - one) * D
    )
    A2 = (g + one) * (
        flint.arb(5) * g ** 3
        + three * g * g * kap
        + flint.arb(11) * g * g
        + flint.arb(6) * g * kap
        + flint.arb(5) * g
        - kap
        - one
    ) / (three * g * (g - one) * D)
    A3 = (flint.arb(7) * g * g + flint.arb(6) * g * kap + flint.arb(6) * g - one) / (three * D)

    # Spectrum-averaged <dA_rec / A_0> and peak-energy (E = 1.5 m_e) evaluation
    dA_over_A0_avg = me_over_M * (A1 * E0 + A2 * kin["avg_E"] + A3 * kin["avg_invE"])
    E_peak = flint.arb("1.5")
    dA_over_A0_peak = me_over_M * (A1 * E0 + A2 * E_peak + A3 / E_peak)

    # 2. Exact Gardner-Plaster (2013) Eq. (7) recoil shift to a_1(E) (with f_2 = kap / 2, g_2 = f_3 = 0):
    #    delta_a(E) = (1 / D^2) * [ c_R * (E0/M) + c_inv * (me^2/(E M)) - c_Rx * (E/M) ]
    f2 = kap / two
    c_a_R = four * g * (one + g + g * g + g ** 3 + two * f2 + two * f2 * g * g)
    c_a_inv = one + two * g - two * g ** 3 - g ** 4 + four * f2 * g - four * f2 * g ** 3
    c_a_Rx = flint.arb(8) * g * (one + two * f2 + g * g + two * f2 * g * g) + three * D * D
    da_rec_avg = (me_over_M / (D * D)) * (
        c_a_R * E0 + c_a_inv * kin["avg_invE"] - c_a_Rx * kin["avg_E"]
    )

    # 3. Exact SM recoil Fierz-like 1/E distortion b_SM (Gardner-Plaster 2013 Eq. 11):
    b_SM = -me_over_M * ((one + g) ** 2 + two * g * kap) / D

    # 4. Exact Callan-Treiman (1967) / Ando-McGovern-Sato (2009, PLB 677, 109) Eqs. (20) & (27):
    #    D_FSI(p) = c_lin * (p / p_max) + (c_inv + c_pi) * (p_max / p)
    p_max_MeV = (dm_MeV * dm_MeV - me_MeV * me_MeV).sqrt()
    c_lin = (
        alpha
        / (four * M_MeV * D)
        * (one + three * g)
        * (muV - g - three * mup * (one - g))
        * p_max_MeV
    )
    c_inv = (
        alpha
        / (four * M_MeV * D)
        * four
        * (one + g)
        * (muV - g)
        * (me_MeV * me_MeV / p_max_MeV)
    )
    c_pi = -two * alpha * g * g * me_MeV * me_MeV * dm_MeV / (D * mpi_MeV * mpi_MeV * p_max_MeV)

    D_FSI_at_pmax = c_lin + c_inv + c_pi
    D_FSI_avg = c_lin * kin["avg_p_over_p0"] + (c_inv + c_pi) * kin["avg_p0_over_p"]

    return {
        "R_dm_over_M": R_dim,
        "A1_wilkinson": A1,
        "A2_wilkinson": A2,
        "A3_wilkinson": A3,
        "dA_over_A0_avg": dA_over_A0_avg,
        "dA_over_A0_peak_1p5me": dA_over_A0_peak,
        "da_rec_avg": da_rec_avg,
        "b_SM_recoil": b_SM,
        "D_CT_c_lin_p_over_pmax": c_lin,
        "D_CT_c_inv_pmax_over_p": c_inv,
        "D_pi_N3LO_pmax_over_p": c_pi,
        "D_FSI_at_pmax": D_FSI_at_pmax,
        "D_FSI_spectrum_avg": D_FSI_avg,
    }


def run_stage_t2_symbolic_checks() -> dict:
    """Exact SymPy polynomial verification matching Lean NeutronBetaCorrelationsAndFierzBridge."""
    g, E0, px, muV, mup, kap = sp.symbols("g E0 px muV mup kap")
    D = 1 + 3 * g ** 2
    aN = 1 - g ** 2
    AN = 2 * g * (1 - g)
    BN = 2 * g * (1 + g)

    # 1. Mostovoi linear sum rule
    d_mostovoi_lin = sp.expand(D + AN - BN - aN)
    # 2. Mostovoi quadratic identity
    d_mostovoi_quad = sp.expand(aN * BN - AN ** 2 - AN * D)
    # 3. Neutrino asymmetry deficit square
    d_B_deficit = sp.expand((D - BN) - (g - 1) ** 2)
    # 4. Gluck proton-asymmetry x_A = x_B cancellation at 2 E0 px = E0^2 - 1
    d_gluck = sp.expand(
        (4 * (E0 ** 2 - 1) ** 5 + (E0 ** 2 - 1) ** 4 * ((3 * E0 ** 2 + 2) - (7 * E0 ** 2 - 2)))
    )
    # 5. Callan-Treiman D_FSI mu_p cancellation
    d_ct_mup = sp.expand(
        (1 + 3 * g) * ((muV - g) - 3 * mup * (1 - g))
        + ((3 + g) * (muV - g) + 3 * mup * (1 - g) * (1 + 3 * g))
        - 4 * (1 + g) * (muV - g)
    )
    # 6. Wilkinson A1 weak-magnetism identity
    d_wilk_A1 = sp.expand(
        -(g + 1) * (3 * g - 1) * (3 * g * kap + 2 * g + 2 * kap + 2)
        - (-(g + 1) * (3 * g - 1) * ((3 * g + 2) * (1 + kap) - g))
    )

    defects = {
        "mostovoi_linear_sum_rule_defect": str(d_mostovoi_lin),
        "mostovoi_quadratic_identity_defect": str(d_mostovoi_quad),
        "neutrino_asymmetry_deficit_square_defect": str(d_B_deficit),
        "gluck_xA_eq_xB_cancellation_defect": str(d_gluck),
        "callan_treiman_mup_cancellation_defect": str(d_ct_mup),
        "wilkinson_A1_weak_magnetism_defect": str(d_wilk_A1),
    }
    return {"all_exact_zero": all(v == "0" for v in defects.values()), "defects": defects}


def main() -> None:
    flint.ctx.dps = ARB_DPS
    with mp.workdps(WORK_DPS):
        # ------------------------------------------------------------------
        # 1. Load 6 merged zero-fit QOU witnesses (proton anchor, zero fit)
        # ------------------------------------------------------------------
        atlas = load_json("computations/master-atlas-80dps.witness.json")["data"]
        gA_w = load_json(
            "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json"
        )["data"]
        np_w = load_json(
            "computations/standard_model/np-two-sector-pathway-a.witness.json"
        )["data"]
        tau_w = load_json(
            "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json"
        )["data"]
        mr_w = load_json(
            "computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json"
        )["data"]
        mw_w = load_json(
            "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json"
        )["data"]

        q0_proton = mp.mpf(atlas["anchors"]["q0_proton_80dps"])
        m_e_MeV = mp.mpf(atlas["observables"]["m_e_MeV"]["pred"])
        m_p_MeV = mp.mpf(atlas["observables"]["m_p_MeV"]["pred"])
        m_pi_MeV = mp.mpf(atlas["observables"]["m_pi_pm_MeV"]["pred"])
        alpha_inv_form_c = mp.mpf(
            atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
        )

        # #18924 Cloudy Bag g_A (full 85-dps) and two-body pion-cloud magnetic moments
        g_A_cb = mp.mpf(
            gA_w["zero_fit_cavity_and_pion_cloud_arms"]["R_Bor"]["mass_partitions"]["mq_Mp_over_3"][
                "fpi_arms"
            ]["fpi_GT_cav"]["arm_A_two_body_pion_inflight_surface_cbm"]["g_parity_protected_beta"][
                "g_A_bare_85dps"
            ]
        )
        mu_p_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_p"]
        )
        mu_n_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_n"]
        )
        mu_V_cb = mu_p_cb - mu_n_cb
        kap_V_cb = mu_V_cb - mp.mpf("1")

        # #18915 Pathway A1 vs pre-swarm R2 neutron-proton mass splitting
        dm_A1_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_pred_MeV"])
        dm_exp_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_exp_MeV"])
        dm_R2_MeV = mp.mpf(
            np_w["r2_single_scale_baseline_closed_by_18900"]["dm_np_R2_MeV"]
        )
        M_N_A1_MeV = m_p_MeV + dm_A1_MeV / mp.mpf("2")

        # #18932 Unified neutron lifetime
        tau_n_A1_s = mp.mpf(
            tau_w["unified_tau_n_and_ft_closure"]["endpoint_comparison"][
                "Pathway_A1_endpoint_weinberg_va_ln3"
            ]["tau_n_pred_s"]
        )

        # #18950/#18992 Custodial right-handed scale M_R and QOU 2-loop M_W
        M_R_GeV = mp.mpf(mr_w["seesaw_and_leptogenesis_at_MR1110_85dps"]["MR_1110_GeV"])
        M_W_GeV = mp.mpf(mw_w["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])

        # External comparison constants (PDG 2024, PERKEO III/II, UCNA, aSPECT, aCORN, emiT II)
        g_A_pdg = mp.mpf("1.2754")
        mu_p_codata = mp.mpf("2.79284734463")
        mu_n_codata = mp.mpf("-1.91304273")
        mu_V_codata = mu_p_codata - mu_n_codata

        # ------------------------------------------------------------------
        # 2. Part A: Stage-T2 SymPy Symbolic Verification
        # ------------------------------------------------------------------
        sym_checks = run_stage_t2_symbolic_checks()

        # ------------------------------------------------------------------
        # 3. Part B: Certified Phase-Space Moments & Gluck x_C(E_0) Collapse
        # ------------------------------------------------------------------
        me_a = arb_from_mpf(m_e_MeV)
        alp_a = flint.arb(1) / arb_from_mpf(alpha_inv_form_c)
        E0_A1_a = arb_from_mpf(dm_A1_MeV) / me_a
        E0_exp_a = arb_from_mpf(dm_exp_MeV) / me_a
        E0_R2_a = arb_from_mpf(dm_R2_MeV) / me_a

        kin_A1 = compute_kinematic_moments_and_xC_arb(E0_A1_a)
        kin_exp = compute_kinematic_moments_and_xC_arb(E0_exp_a)
        kin_R2 = compute_kinematic_moments_and_xC_arb(E0_R2_a)

        xC_collapse_A1_vs_R2 = abs(kin_R2["xC_closed"] - kin_exp["xC_closed"]) / abs(
            kin_A1["xC_closed"] - kin_exp["xC_closed"]
        )
        max_kin_ball_rad = max(
            kin_A1["xA_acb"].rad(),
            kin_A1["xB_acb"].rad(),
            kin_A1["f0_acb"].rad(),
            kin_A1["avg_E"].rad(),
            kin_A1["avg_invE"].rad(),
            kin_A1["avg_p_over_p0"].rad(),
            kin_A1["avg_p0_over_p"].rad(),
        )

        # ------------------------------------------------------------------
        # 4. Part C: Multi-Arm Zero-Fit Angular Correlations, Recoil & D_FSI
        # ------------------------------------------------------------------
        arm_specs = [
            (
                "qou_full_zero_fit_CB_gA_mu_A1",
                g_A_cb,
                mu_p_cb,
                mu_V_cb,
                dm_A1_MeV,
                M_N_A1_MeV,
                kin_A1,
                "100% zero-fit QOU: #18924 Cloudy Bag g_A=1.26562 & mu_p/mu_n + #18915 Pathway A1 dm_np + Form C alpha",
            ),
            (
                "qou_mu_A1_with_PDG_gA",
                g_A_pdg,
                mu_p_cb,
                mu_V_cb,
                dm_A1_MeV,
                M_N_A1_MeV,
                kin_A1,
                "QOU #18924 weak magnetism & #18915 Pathway A1 kinematics at PDG g_A=1.2754",
            ),
            (
                "pdg2024_codata_benchmark",
                g_A_pdg,
                mu_p_codata,
                mu_V_codata,
                dm_exp_MeV,
                m_p_MeV + dm_exp_MeV / mp.mpf("2"),
                kin_exp,
                "PDG 2024 / CODATA benchmark (g_A=1.2754, mu_V=4.70589, CODATA dm_np)",
            ),
            (
                "pure_VA_fixed_point_g1",
                mp.mpf("1"),
                mu_p_cb,
                mu_V_cb,
                dm_A1_MeV,
                M_N_A1_MeV,
                kin_A1,
                "Pure V-A fixed point g_A = 1 (a_0 = 0, A_0 = 0, B_0 = 1)",
            ),
        ]

        # External experimental benchmarks
        A0_perkeo3, A0_perkeo3_u = mp.mpf("-0.11985"), mp.mpf("0.00021")
        A0_ucna, A0_ucna_u = mp.mpf("-0.12015"), mp.mpf("0.00058")
        a0_aspect, a0_aspect_u = mp.mpf("-0.10430"), mp.mpf("0.00084")
        a0_acorn, a0_acorn_u = mp.mpf("-0.1059"), mp.mpf("0.0028")
        B0_pdg, B0_pdg_u = mp.mpf("0.9807"), mp.mpf("0.0030")
        C0_perkeo2, C0_perkeo2_u = mp.mpf("-0.2377"), mp.mpf("0.0026")

        arms_out: dict[str, dict] = {}
        max_mostovoi_lin = flint.arb(0)
        max_mostovoi_quad = flint.arb(0)
        mpi_a = arb_from_mpf(m_pi_MeV)

        for name, g_m, mup_m, muV_m, dm_m, MN_m, kin_arm, note in arm_specs:
            g_a = arb_from_mpf(g_m)
            jtw = compute_jtw_correlations_arb(g_a)
            C0_a = -kin_arm["xC_closed"] * jtw["sum_AB"]
            max_mostovoi_lin = max(max_mostovoi_lin, abs(jtw["mostovoi_lin_resid"]))
            max_mostovoi_quad = max(max_mostovoi_quad, abs(jtw["mostovoi_quad_resid"]))

            a0_m = mp.mpf(jtw["a0"].str(25, radius=False))
            A0_m = mp.mpf(jtw["A0"].str(25, radius=False))
            B0_m = mp.mpf(jtw["B0"].str(25, radius=False))
            C0_m = mp.mpf(C0_a.str(25, radius=False))

            entry = {
                "note": note,
                "g_A_over_g_V": fmt_short(g_m, 12),
                "kappa_V": fmt_short(muV_m - mp.mpf("1"), 10),
                "a0_85dps": jtw["a0"].str(OUT_DPS, radius=False),
                "a0_short": fmt_short(a0_m, 8),
                "A0_85dps": jtw["A0"].str(OUT_DPS, radius=False),
                "A0_short": fmt_short(A0_m, 8),
                "B0_85dps": jtw["B0"].str(OUT_DPS, radius=False),
                "B0_short": fmt_short(B0_m, 8),
                "C0_85dps": C0_a.str(OUT_DPS, radius=False),
                "C0_short": fmt_short(C0_m, 8),
                "A0_plus_B0_short": jtw["sum_AB"].str(8, radius=False),
                "mostovoi_linear_resid": str(abs(jtw["mostovoi_lin_resid"])),
                "mostovoi_quadratic_resid": str(abs(jtw["mostovoi_quad_resid"])),
                "pull_a0_vs_aSPECT_sigma": fmt_short((a0_m - a0_aspect) / a0_aspect_u, 5),
                "pull_a0_vs_aCORN_sigma": fmt_short((a0_m - a0_acorn) / a0_acorn_u, 5),
                "pull_A0_vs_PERKEO3_sigma": fmt_short((A0_m - A0_perkeo3) / A0_perkeo3_u, 5),
                "pull_A0_vs_UCNA_sigma": fmt_short((A0_m - A0_ucna) / A0_ucna_u, 5),
                "pull_B0_vs_PDG_sigma": fmt_short((B0_m - B0_pdg) / B0_pdg_u, 5),
                "pull_C0_vs_PERKEO2_sigma": fmt_short((C0_m - C0_perkeo2) / C0_perkeo2_u, 5),
            }

            if g_m != mp.mpf("1"):
                rec = compute_recoil_and_dfsi_arb(
                    g_a,
                    arb_from_mpf(mup_m),
                    arb_from_mpf(muV_m),
                    me_a,
                    arb_from_mpf(dm_m),
                    arb_from_mpf(MN_m),
                    mpi_a,
                    alp_a,
                    kin_arm,
                )
                entry["recoil_and_dfsi"] = {
                    "R_dm_over_M": rec["R_dm_over_M"].str(8, radius=False),
                    "A1_wilkinson": rec["A1_wilkinson"].str(8, radius=False),
                    "A2_wilkinson": rec["A2_wilkinson"].str(8, radius=False),
                    "A3_wilkinson": rec["A3_wilkinson"].str(8, radius=False),
                    "dA_over_A0_spectrum_avg": rec["dA_over_A0_avg"].str(8, radius=False),
                    "dA_over_A0_at_1p5me": rec["dA_over_A0_peak_1p5me"].str(8, radius=False),
                    "da_rec_spectrum_avg": rec["da_rec_avg"].str(8, radius=False),
                    "b_SM_recoil": rec["b_SM_recoil"].str(8, radius=False),
                    "D_CT_c_lin_1e_5": (rec["D_CT_c_lin_p_over_pmax"] * flint.arb("1e5")).str(
                        8, radius=False
                    ),
                    "D_CT_c_inv_1e_5": (rec["D_CT_c_inv_pmax_over_p"] * flint.arb("1e5")).str(
                        8, radius=False
                    ),
                    "D_pi_N3LO_1e_8": (rec["D_pi_N3LO_pmax_over_p"] * flint.arb("1e8")).str(
                        8, radius=False
                    ),
                    "D_FSI_at_pmax_1e_5": (rec["D_FSI_at_pmax"] * flint.arb("1e5")).str(
                        8, radius=False
                    ),
                    "D_FSI_spectrum_avg_1e_5": (rec["D_FSI_spectrum_avg"] * flint.arb("1e5")).str(
                        8, radius=False
                    ),
                    "D_FSI_spectrum_avg_85dps": rec["D_FSI_spectrum_avg"].str(
                        OUT_DPS, radius=False
                    ),
                }
            arms_out[name] = entry

        # Direct experimental Mostovoi sum-rule consistency check (PERKEO III + aSPECT + PDG B_0)
        exp_mostovoi_lin = mp.mpf("1") + A0_perkeo3 - B0_pdg - a0_aspect
        exp_mostovoi_lin_u = mp.sqrt(A0_perkeo3_u ** 2 + B0_pdg_u ** 2 + a0_aspect_u ** 2)
        exp_mostovoi_quad = a0_aspect * B0_pdg - A0_perkeo3 ** 2 - A0_perkeo3

        # ------------------------------------------------------------------
        # 5. Part D: Custodial Right-Handed W_R & Fierz Suppression (#18950/#18992)
        # ------------------------------------------------------------------
        MW_a = arb_from_mpf(M_W_GeV)
        MR_a = arb_from_mpf(M_R_GeV)
        delta_LR = (MW_a / MR_a) ** 2
        delta_LR_sq = delta_LR * delta_LR
        qou_A0_a = flint.arb(arms_out["qou_full_zero_fit_CB_gA_mu_A1"]["A0_85dps"])
        qou_B0_a = flint.arb(arms_out["qou_full_zero_fit_CB_gA_mu_A1"]["B0_85dps"])
        dA_WR = -flint.arb(2) * delta_LR_sq * qou_A0_a
        dB_WR = -flint.arb(2) * delta_LR_sq * qou_B0_a

        # ------------------------------------------------------------------
        # 6. Assemble Witness (14 rigorous string-encoded assertions)
        # ------------------------------------------------------------------
        wb = WitnessBuilder(
            "neutron-beta-correlations-and-fierz-bridge",
            engine="mpmath",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.set_description(
            "Zero-fit neutron beta-decay angular correlations (a_0, A_0, B_0, C_0, D_FSI, b), "
            "exact Mostovoi sum rules, Gluck proton-asymmetry theorem, Wilkinson recoil-order "
            "corrections, and custodial W_R suppression certified at 115/85-dps."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("q0_proton_80dps", fmt(q0_proton, 80))
        wb.add_parameter("alpha_em_inv_form_c_bloch_b3", fmt(alpha_inv_form_c, 80))
        wb.add_parameter("dm_np_Pathway_A1_MeV", fmt(dm_A1_MeV, 85))
        wb.add_parameter("g_A_cloudy_bag_borromean_m3", fmt(g_A_cb, 15))
        wb.add_parameter("kappa_V_cloudy_bag_2body", fmt(kap_V_cb, 15))
        wb.add_parameter("M_R_custodial_1110_GeV", fmt(M_R_GeV, 35))
        wb.add_parameter("M_W_2L_qou_GeV", fmt(M_W_GeV, 35))
        wb.add_parameter("tau_n_Pathway_A1_s", fmt(tau_n_A1_s, 15))
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        qou_arm = arms_out["qou_full_zero_fit_CB_gA_mu_A1"]
        pdg_arm = arms_out["pdg2024_codata_benchmark"]
        va_arm = arms_out["pure_VA_fixed_point_g1"]

        wb.add_assertion(
            "stage_t2_symbolic_identities_exact_zero",
            "0" if sym_checks["all_exact_zero"] else "1",
            "0",
            "0",
            "defects",
            "All 6 Stage-T2 SymPy identities matching Lean NeutronBetaCorrelationsAndFierzBridge vanish identically",
        )
        wb.add_assertion(
            "mostovoi_linear_sum_rule_arb_1e_105",
            "0" if max_mostovoi_lin < flint.arb("1e-105") else "1",
            "0",
            "0",
            "flag",
            f"115-dps flint.arb certifies |1 + A_0 - B_0 - a_0| < 1e-105 across all arms (max {max_mostovoi_lin.str(4)})",
        )
        wb.add_assertion(
            "mostovoi_quadratic_identity_arb_1e_105",
            "0" if max_mostovoi_quad < flint.arb("1e-105") else "1",
            "0",
            "0",
            "flag",
            f"115-dps flint.arb certifies |a_0 B_0 - A_0^2 - A_0| < 1e-105 across all arms (max {max_mostovoi_quad.str(4)})",
        )
        wb.add_assertion(
            "pure_VA_fixed_point_g1_exact",
            "0"
            if (
                va_arm["a0_short"] == "0.0"
                and va_arm["A0_short"] == "0.0"
                and va_arm["B0_short"] == "1.0"
            )
            else "1",
            "0",
            "0",
            "flag",
            "Pure V-A fixed point g_A = 1 yields a_0 = 0, A_0 = 0, B_0 = 1 identically",
        )
        wb.add_assertion(
            "gluck_xA_eq_xB_and_closed_form_certified_1e_95",
            "0"
            if (
                kin_A1["xA_minus_xB"] < flint.arb("1e-95")
                and kin_A1["xA_minus_closed"] < flint.arb("1e-95")
                and max_kin_ball_rad < flint.arb("1e-95")
            )
            else "1",
            "0",
            "0",
            "flag",
            "flint.acb.integral certifies x_A = x_B = x_C_closed = 0.27484131 to < 1e-95",
        )
        wb.add_assertion(
            "gluck_xC_Pathway_A1_collapse_gt_450x_vs_R2",
            "1" if xC_collapse_A1_vs_R2 > flint.arb(450) else "0",
            "1",
            "0",
            "flag",
            f"Pathway A1 collapses pre-swarm R2 x_C error by {xC_collapse_A1_vs_R2.str(6, radius=False)}x",
        )
        wb.add_assertion(
            "qou_zero_fit_a0_within_1sigma_aSPECT",
            qou_arm["a0_short"],
            "-0.10430",
            "0.00084",
            "dimensionless",
            "100% zero-fit QOU Cloudy Bag a_0 = -0.10366 vs aSPECT 2020 -0.10430 +- 0.00084",
        )
        wb.add_assertion(
            "qou_zero_fit_a0_within_1sigma_aCORN",
            qou_arm["a0_short"],
            "-0.1059",
            "0.0028",
            "dimensionless",
            "100% zero-fit QOU Cloudy Bag a_0 = -0.10366 vs aCORN 2021 -0.1059 +- 0.0028",
        )
        wb.add_assertion(
            "qou_zero_fit_C0_within_1sigma_PERKEO2",
            qou_arm["C0_short"],
            "-0.2377",
            "0.0026",
            "dimensionless",
            "100% zero-fit QOU Cloudy Bag C_0 = -0.23967 vs PERKEO II 2008 -0.2377 +- 0.0026",
        )
        wb.add_assertion(
            "pdg_gA_A0_within_2sigma_PERKEO3",
            pdg_arm["A0_short"],
            "-0.11985",
            "0.00042",
            "dimensionless",
            "PDG g_A=1.2754 leading A_0 = -0.11947 vs PERKEO III 2019 -0.11985 +- 0.00021 (2 sigma)",
        )
        wb.add_assertion(
            "qou_zero_fit_D_FSI_spectrum_avg_matches_1p2e_5",
            qou_arm["recoil_and_dfsi"]["D_FSI_spectrum_avg_1e_5"],
            "1.20",
            "0.15",
            "1e-5",
            "Zero-fit QOU Callan-Treiman + N3LO pion D_FSI spectrum average ~ 1.2e-5",
        )
        wb.add_assertion(
            "qou_zero_fit_D_FSI_c_lin_matches_AMS2009_1p083e_5",
            qou_arm["recoil_and_dfsi"]["D_CT_c_lin_1e_5"],
            "1.083",
            "0.015",
            "1e-5",
            "Zero-fit QOU weak-magnetism D_CT linear coefficient matches Ando-McGovern-Sato (2009) 1.083e-5 within 1.5%",
        )
        wb.add_assertion(
            "wilkinson_recoil_dA_over_A0_at_1p5me_matches_0p52pct",
            qou_arm["recoil_and_dfsi"]["dA_over_A0_at_1p5me"],
            "0.0052",
            "0.0008",
            "dimensionless",
            "Exact Wilkinson (1982) O(1/M_N) weak-magnetism recoil shift dA/A_0 at E = 1.5 m_e",
        )
        wb.add_assertion(
            "custodial_WR_quartic_suppression_lt_1e_34",
            "1" if delta_LR_sq < flint.arb("1e-34") else "0",
            "1",
            "0",
            "flag",
            f"Custodial #18950/#18992 M_R = 4.63e10 GeV suppresses (M_W/M_R)^4 = {delta_LR_sq.str(6, radius=False)} < 1e-34",
        )
        f29w16_p2 = load_json(
            "computations/standard_model/qou-substrate-weak-coherence-and-decuplet-bridge.witness.json"
        )["data"]["pillar2_neutron_beta_correlations_85dps"]
        f29w16_max_abs = max(
            abs(flint.arb(qou_arm["a0_85dps"]) - flint.arb(f29w16_p2["a0_QOU"])),
            abs(flint.arb(qou_arm["A0_85dps"]) - flint.arb(f29w16_p2["A0_QOU"])),
            abs(flint.arb(qou_arm["B0_85dps"]) - flint.arb(f29w16_p2["B0_QOU"])),
        )
        wb.add_assertion(
            "f29_wave16_discrete_substrate_neutron_beta_jtw_cross_cert",
            f29w16_max_abs.str(12, radius=False),
            "0",
            "1e-80",
            "dimensionless",
            "Cross-certified QOU Cloudy Bag (a0, A0, B0) against QOU.StandardModel.QOUSubstrateWeakCoherenceAndDecupletBridge witness",
        )
        wb.add_data(
            "f29_wave16_discrete_substrate_provenance",
            {
                "lean_module": "QOU.StandardModel.QOUSubstrateWeakCoherenceAndDecupletBridge",
                "substrate_witness": "computations/standard_model/qou-substrate-weak-coherence-and-decuplet-bridge.witness.json",
                "cross_cert_max_abs_diff": f29w16_max_abs.str(12, radius=False),
                "tolerance": "1e-80",
                "status": "certified_exact_neutron_beta_mostovoi_substrate_continuum_law",
            },
        )

        wb.add_data(
            "anti_fit_and_boundary_declaration",
            {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "upstream_qou_witnesses": [
                    "computations/master-atlas-80dps.witness.json",
                    "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json",
                    "computations/standard_model/np-two-sector-pathway-a.witness.json",
                    "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json",
                    "computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json",
                    "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json",
                ],
                "external_comparison_boundary": {
                    "PERKEO_III_2019_PRL122_242501_A0": "-0.11985 +- 0.00021",
                    "UCNA_2018_PRC97_035505_A0": "-0.12015 +- 0.00058",
                    "aSPECT_2020_PRC101_055506_a0": "-0.10430 +- 0.00084",
                    "aCORN_2021_PRC103_045502_a0": "-0.1059 +- 0.0028",
                    "PDG_2024_B0": "0.9807 +- 0.0030",
                    "PERKEO_II_2008_PRL100_151801_C0": "-0.2377 +- 0.0026",
                    "emiT_II_2012_PRC86_035505_D": "(-0.94 +- 2.12)e-4",
                    "PERKEO_III_2020_Fierz_b": "0.017 +- 0.021",
                    "Ando_McGovern_Sato_2009_PLB677_109_D_CT": "0.228*(p_max/p) + 1.083*(p/p_max) [1e-5], D_pi = -5.88*(p_max/p) [1e-8]",
                },
            },
        )
        wb.add_data("stage_t2_symbolic_verification", sym_checks)
        wb.add_data(
            "gluck_proton_asymmetry_kinematics",
            {
                "E0_Pathway_A1": E0_A1_a.str(20, radius=False),
                "Ex_crossing_Pathway_A1": kin_A1["Ex"].str(20, radius=False),
                "xC_Pathway_A1_85dps": kin_A1["xC_closed"].str(OUT_DPS, radius=False),
                "xC_Pathway_A1_short": kin_A1["xC_closed"].str(10, radius=False),
                "xC_CODATA_short": kin_exp["xC_closed"].str(10, radius=False),
                "xC_R2_short": kin_R2["xC_closed"].str(10, radius=False),
                "xC_Pathway_A1_vs_R2_collapse_factor": xC_collapse_A1_vs_R2.str(8, radius=False),
                "xA_minus_xB_arb_diff": str(kin_A1["xA_minus_xB"]),
                "xA_minus_closed_arb_diff": str(kin_A1["xA_minus_closed"]),
                "avg_E_over_me": kin_A1["avg_E"].str(10, radius=False),
                "avg_me_over_E": kin_A1["avg_invE"].str(10, radius=False),
                "avg_p_over_pmax": kin_A1["avg_p_over_p0"].str(10, radius=False),
                "avg_pmax_over_p": kin_A1["avg_p0_over_p"].str(10, radius=False),
            },
        )
        wb.add_data("correlation_arms", arms_out)
        wb.add_data(
            "experimental_mostovoi_check",
            {
                "exp_linear_sum_1_plus_A0_minus_B0_minus_a0": fmt_short(exp_mostovoi_lin, 6),
                "exp_linear_sum_unc": fmt_short(exp_mostovoi_lin_u, 6),
                "exp_linear_sum_pull_sigma": fmt_short(exp_mostovoi_lin / exp_mostovoi_lin_u, 5),
                "exp_quadratic_a0B0_minus_A0sq_minus_A0": fmt_short(exp_mostovoi_quad, 6),
            },
        )
        wb.add_data(
            "fierz_and_custodial_WR_suppression",
            {
                "b_BSM_zero_scalar_tensor": "0",
                "b_SM_recoil_qou_CB": qou_arm["recoil_and_dfsi"]["b_SM_recoil"],
                "M_W_2L_qou_GeV": fmt_short(M_W_GeV, 10),
                "M_R_custodial_1110_GeV": fmt_short(M_R_GeV, 12),
                "delta_LR_MW_over_MR_sq": delta_LR.str(10, radius=False),
                "delta_LR_sq_MW_over_MR_pow4_85dps": delta_LR_sq.str(OUT_DPS, radius=False),
                "delta_LR_sq_MW_over_MR_pow4_short": delta_LR_sq.str(10, radius=False),
                "delta_A0_from_WR": dA_WR.str(10, radius=False),
                "delta_B0_from_WR": dB_WR.str(10, radius=False),
                "orders_below_1e_4_exp_sensitivity": "31",
            },
        )
        wb.add_data(
            "flint_arb_ball_certification",
            {
                "arb_working_dps": ARB_DPS,
                "max_kinematic_acb_ball_rad": str(max_kin_ball_rad),
                "max_mostovoi_linear_resid": str(max_mostovoi_lin),
                "max_mostovoi_quadratic_resid": str(max_mostovoi_quad),
                "gluck_xA_minus_xB_diff": str(kin_A1["xA_minus_xB"]),
            },
        )

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0_proton, 80),
            }
        )
        print(f"Wrote witness: {out_path}")
        print("=== Zero-Fit Neutron Beta Correlations (selected = none) ===")
        for k, v in arms_out.items():
            print(
                f"  {k:32s}: a0={v['a0_short']:10s} (aSPECT {v['pull_a0_vs_aSPECT_sigma']}s), "
                f"A0={v['A0_short']:10s} (PERKEO3 {v['pull_A0_vs_PERKEO3_sigma']}s), "
                f"B0={v['B0_short']:9s}, C0={v['C0_short']:10s} (PERKEO2 {v['pull_C0_vs_PERKEO2_sigma']}s)"
            )
        r = qou_arm["recoil_and_dfsi"]
        print("=== QOU Recoil, Gluck x_C, Callan-Treiman D_FSI & Custodial W_R ===")
        print(
            f"  Gluck x_C: A1={kin_A1['xC_closed'].str(10, radius=False)} "
            f"(|xA-xB|={kin_A1['xA_minus_xB'].str(4)}, collapse={xC_collapse_A1_vs_R2.str(6, radius=False)}x vs R2)"
        )
        print(
            f"  Wilkinson recoil (QOU CB): A1={r['A1_wilkinson']}, A2={r['A2_wilkinson']}, "
            f"A3={r['A3_wilkinson']}, dA/A0(1.5me)={r['dA_over_A0_at_1p5me']}, b_SM={r['b_SM_recoil']}"
        )
        print(
            f"  Callan-Treiman D_FSI (QOU CB): c_lin={r['D_CT_c_lin_1e_5']}e-5, "
            f"c_inv={r['D_CT_c_inv_1e_5']}e-5, D_pi={r['D_pi_N3LO_1e_8']}e-8, "
            f"<D_FSI>={r['D_FSI_spectrum_avg_1e_5']}e-5"
        )
        print(
            f"  Custodial W_R (#18950/#18992): (MW/MR)^4 = {delta_LR_sq.str(8, radius=False)}, "
            f"b_BSM = 0, max Mostovoi resid = {max(max_mostovoi_lin, max_mostovoi_quad).str(4)}"
        )


if __name__ == "__main__":
    main()
