#!/usr/bin/env python3
"""
Gap #9 Wave-8: Zero-Fit Ordinary Muon Capture on Hydrogen (Lambda_S MuCap) &
Radiative Neutron Beta Decay (BR(n -> p e^- anti-nu_e gamma) RDK-II) Bridge Probe.

Unifies eight merged zero-fit QOU electroweak and hadronic closures at 115/85-dps
precision (`python-flint` Arb balls + `flint.acb.integral` + `mpmath` scoped
`workdps`, zero float64, zero `import math`, zero fitted parameters,
`selected = "none"`, `q0Anchor = "proton"`):

1. Master Atlas Form C `1/alpha_EM` (`master-atlas-80dps`).
2. Promoted custodial `sigma = -1` `G_F` (#18946) & Bring-curve `|V_ud|` (#18921).
3. Retired-`F8` `c_{gamma W} = 4` Weinberg `ln 3` inner radiative `Delta_R^V` (#18907).
4. Pathway A1 `Delta m_np` (#18915/#18935) vs pre-swarm `R2`.
5. Cloudy Bag `g_A = 1.26562` & `mu_p, mu_n` (#18924), `r_A, M_A, r_E^p` (#18949),
   and Cloudy Bag PCAC pseudoscalar coupling `g_P = 8.1085` (#18958).

Companion Lean 4.24.0 proof module:
  `folio/quantum-observable-universe/lean/QOU/StandardModel/MuCapAndRadiativeNeutronDecayBridge.lean`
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

WORK_DPS = 105
OUT_DPS = 85
ARB_DPS = 115


def fmt(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def fmt_short(x: mp.mpf, digits: int = 12) -> str:
    return mp.nstr(x, digits)


def load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def arb_from_mpf(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, ARB_DPS))


def eval_mucap_dirac_arb(
    m_p: flint.arb,
    m_mu: flint.arb,
    m_n: flint.arb,
    alpha: flint.arb,
    G_F_MeV: flint.arb,
    V_ud: flint.arb,
    hbar_MeV_s: flint.arb,
    hbar_c: flint.arb,
    rEp_fm: flint.arb,
    kapV: flint.arb,
    gA0: flint.arb,
    MA_MeV: flint.arb,
    gP0: flint.arb,
    Delta_RC: flint.arb,
) -> dict:
    """Exact relativistic Dirac singlet (Lambda_S) and triplet (Lambda_T)
    muonic-hydrogen capture rates derived from the full weak nucleon current
    H^a = g_V gamma^a + i g_M/(2M) sigma^{ab} q_b - g_A gamma^a gamma_5 - (g_P/m_mu) q^a gamma_5.
    """
    pi_a = flint.arb.pi()
    M_tot = m_p + m_mu
    E_nu = (M_tot ** 2 - m_n ** 2) / (flint.arb(2) * M_tot)
    E_n = M_tot - E_nu
    Q2 = flint.arb(2) * m_mu * E_nu - m_mu ** 2
    m_r = m_mu * m_p / M_tot
    M_avg = (m_p + m_n) / flint.arb(2)

    MV2 = flint.arb(12) * (hbar_c / rEp_fm) ** 2
    gv = (flint.arb(1) + Q2 / MV2) ** (-2)
    gm = kapV * gv
    ga = gA0 * (flint.arb(1) + Q2 / (MA_MeV ** 2)) ** (-2)
    gp = gP0

    denom = flint.arb(2) * M_avg * (E_n + m_n)
    F_S_num = (
        flint.arb(2) * (E_nu ** 2) * gm
        + flint.arb(2) * E_nu * E_n * gm
        + flint.arb(2) * E_nu * M_avg * ga
        - flint.arb(2) * E_nu * M_avg * gp
        + flint.arb(6) * E_nu * M_avg * gv
        - flint.arb(3) * E_nu * gm * m_mu
        + flint.arb(2) * E_nu * gm * m_n
        + flint.arb(6) * E_n * M_avg * ga
        + flint.arb(2) * E_n * M_avg * gv
        + flint.arb(6) * M_avg * ga * m_n
        + flint.arb(2) * M_avg * gv * m_n
    )
    F_T0_num = (
        flint.arb(2) * (E_nu ** 2) * gm
        + flint.arb(2) * E_nu * E_n * gm
        - flint.arb(2) * E_nu * M_avg * ga
        + flint.arb(2) * E_nu * M_avg * gp
        + flint.arb(2) * E_nu * M_avg * gv
        - E_nu * gm * m_mu
        + flint.arb(2) * E_nu * gm * m_n
        + flint.arb(2) * E_n * M_avg * ga
        - flint.arb(2) * E_n * M_avg * gv
        + flint.arb(2) * M_avg * ga * m_n
        - flint.arb(2) * M_avg * gv * m_n
    )
    F_Tm_num = (
        flint.arb(2) * E_nu * M_avg * ga
        - flint.arb(2) * E_nu * M_avg * gp
        - flint.arb(2) * E_nu * M_avg * gv
        + E_nu * gm * m_mu
        + flint.arb(2) * E_n * M_avg * ga
        - flint.arb(2) * E_n * M_avg * gv
        + flint.arb(2) * M_avg * ga * m_n
        - flint.arb(2) * M_avg * gv * m_n
    )
    F_S = F_S_num / denom
    F_T0 = -F_T0_num / denom
    F_Tm_sq = flint.arb(2) * (F_Tm_num / denom) ** 2
    F_T_sq = (F_T0 ** 2 + F_Tm_sq) / flint.arb(3)

    pref = (
        (G_F_MeV * V_ud) ** 2
        / (flint.arb(2) * (pi_a ** 2) * hbar_MeV_s)
        * ((alpha * m_r) ** 3)
        * (E_nu ** 2)
        * ((E_n + m_n) / (flint.arb(2) * M_tot))
    )
    Lam_S_tree = pref * (F_S ** 2)
    Lam_T_tree = pref * F_T_sq
    Lam_S = Lam_S_tree * (flint.arb(1) + Delta_RC)
    Lam_T = Lam_T_tree * (flint.arb(1) + Delta_RC)
    # Exact analytical derivative d Lambda_S / d g_P
    dFS_dgp = -flint.arb(2) * E_nu * M_avg / denom
    dLamS_dgP = flint.arb(2) * pref * (flint.arb(1) + Delta_RC) * F_S * dFS_dgp

    return {
        "E_nu_MeV": E_nu,
        "Q2_GeV2": Q2 / flint.arb("1e6"),
        "Q2_over_mmu2": Q2 / (m_mu ** 2),
        "F_S": F_S,
        "F_T_sq": F_T_sq,
        "Lam_S_tree": Lam_S_tree,
        "Lam_T_tree": Lam_T_tree,
        "Lam_S": Lam_S,
        "Lam_T": Lam_T,
        "ratio_S_over_T": Lam_S / Lam_T,
        "dLamS_dgP": dLamS_dgP,
    }


def compute_rdk_branching_ratio_arb(
    E0: flint.arb,
    alpha: flint.arb,
    w_lo: flint.arb,
    w_hi_req: flint.arb,
    with_coulomb: bool = False,
) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact Sirlin (1967) / Bernard-Gardner-Meissner-Zhang (2004) inner-bremsstrahlung
    radiative neutron beta-decay branching ratio BR(w_lo, w_hi) certified via
    exact closed-form omega antiderivative + 1D `flint.acb.integral` (`< 1e-100`).

    Returns (I_rad_ball, f0_ball, BR_ball).
    """
    pi_a = flint.arb.pi()
    w_max_kin = E0 - flint.arb(1)
    w_hi = w_hi_req if w_hi_req < w_max_kin else w_max_kin
    two_pi_alpha = flint.arb(2) * pi_a * alpha

    # Denominator f_0: exact closed-form bare OR exact attractive Sommerfeld-Coulomb
    p0 = (E0 * E0 - flint.arb(1)).sqrt()
    f0_bare = (
        p0 * (flint.arb(2) * E0 ** 4 - flint.arb(9) * E0 ** 2 - flint.arb(8)) / flint.arb(60)
        + E0 * E0.acosh() / flint.arb(4)
    )
    if with_coulomb:
        dE_full = E0 - flint.arb(1)

        def f0_coul_low(u: flint.acb, _a: bool) -> flint.acb:
            u2 = u * u
            E = flint.acb(1) + dE_full * u2
            return two_pi_alpha * E * E * (E0 - E) ** 2 * flint.acb(2) * dE_full * u

        def f0_coul_hi(u: flint.acb, _a: bool) -> flint.acb:
            u2 = u * u
            E = flint.acb(1) + dE_full * u2
            p = u * (dE_full * (flint.acb(2) + dE_full * u2)).sqrt()
            x = two_pi_alpha * E / p
            F_times_p = two_pi_alpha * E / (-(-x).expm1())
            return F_times_p * E * (E0 - E) ** 2 * flint.acb(2) * dE_full * u

        u_cut0 = flint.acb("0.0002")
        f0_val = (
            flint.acb.integral(f0_coul_low, flint.acb(0), u_cut0, rel_tol=flint.arb("1e-95"))
            + flint.acb.integral(f0_coul_hi, u_cut0, flint.acb(1), rel_tol=flint.arb("1e-95"))
        ).real
    else:
        f0_val = f0_bare

    # Closed-form inner omega antiderivative of:
    # (1/w) * (D - w)^2 * [ 2 E (E L - p) + 2 (E L - p) w + L w^2 ]
    # Notice near u = 0 (E = 1 + dE * u^2, p = u * sqrt(dE*(2 + dE*u^2))):
    #   L = acosh(E) = log(E + p) = asinh(p), so E*L - p = O(p^3) = O(u^3) (completely smooth!).
    def inner_antideriv(E: flint.acb, p: flint.acb, L: flint.acb, D: flint.acb, wm: flint.acb) -> flint.acb:
        EL_m_p = E * L - p
        A0 = flint.acb(2) * E * EL_m_p
        A1 = flint.acb(2) * EL_m_p
        A2 = L
        D2 = D * D
        c_m1 = D2 * A0
        c_0 = D2 * A1 - flint.acb(2) * D * A0
        c_1 = D2 * A2 - flint.acb(2) * D * A1 + A0
        c_2 = -flint.acb(2) * D * A2 + A1
        c_3 = A2

        def Fw(w: flint.acb) -> flint.acb:
            w2 = w * w
            return (
                c_m1 * w.log()
                + c_0 * w
                + c_1 * w2 / flint.acb(2)
                + c_2 * w2 * w / flint.acb(3)
                + c_3 * w2 * w2 / flint.acb(4)
            )

        return Fw(wm) - Fw(flint.acb(w_lo))

    def integrate_segment(E_a: flint.arb, E_b: flint.arb, use_const_whi: bool) -> flint.arb:
        if E_b <= E_a:
            return flint.arb(0)
        # Map u in [u_a, u_b] via E = 1 + u^2 so p = u * sqrt(2 + u^2) is analytic at u = 0!
        u_a = (E_a - flint.arb(1)).sqrt()
        u_b = (E_b - flint.arb(1)).sqrt()

        def seg_integrand(u: flint.acb, _a: bool) -> flint.acb:
            u2 = u * u
            E = flint.acb(1) + u2
            p = u * (flint.acb(2) + u2).sqrt()
            L = (E + p).log()
            D = flint.acb(E0) - E
            wm = flint.acb(w_hi) if use_const_whi else D
            val = inner_antideriv(E, p, L, D, wm)
            if with_coulomb:
                x = two_pi_alpha * E / p
                F_c = x / (-(-x).expm1())
                val = val * F_c
            return val * flint.acb(2) * u

        # Build clean Arb breakpoints strictly inside (u_a, u_b) so Arb's integration ellipses
        # stay strictly bounded away from both u = 0 (Coulomb essential singularity) and
        # u_sing = sqrt(E0 - 1) (upper endpoint logarithmic branch cut D = 0).
        pts = [u_a]
        for bp_str in ("0.0002", "0.05", "0.5", "1.0", "1.15"):
            bp = flint.arb(bp_str)
            if bp > u_a and bp < u_b:
                pts.append(bp)
        pts.append(u_b)

        total = flint.acb(0)
        for lo, hi in zip(pts[:-1], pts[1:]):
            if lo == flint.arb(0) and with_coulomb:
                def seg_tiny(u: flint.acb, _a: bool) -> flint.acb:
                    u2 = u * u
                    E = flint.acb(1) + u2
                    p = u * (flint.acb(2) + u2).sqrt()
                    L = (E + p).log()
                    D = flint.acb(E0) - E
                    wm = flint.acb(w_hi) if use_const_whi else D
                    # F_c * u = two_pi_alpha * E / sqrt(2 + u^2) (smooth at u = 0!)
                    F_times_u = two_pi_alpha * E / (flint.acb(2) + u2).sqrt()
                    return inner_antideriv(E, p, L, D, wm) * F_times_u * flint.acb(2)

                total += flint.acb.integral(
                    seg_tiny, flint.acb(lo), flint.acb(hi), rel_tol=flint.arb("1e-95")
                )
            else:
                total += flint.acb.integral(
                    seg_integrand, flint.acb(lo), flint.acb(hi), rel_tol=flint.arb("1e-95")
                )
        return total.real

    E_max = E0 - w_lo
    if w_hi_req < w_max_kin:
        E_split = E0 - w_hi_req
        I_rad = integrate_segment(flint.arb(1), E_split, use_const_whi=True) + integrate_segment(
            E_split, E_max, use_const_whi=False
        )
    else:
        I_rad = integrate_segment(flint.arb(1), E_max, use_const_whi=False)

    BR = (alpha / pi_a) * I_rad / f0_val
    return I_rad, f0_val, BR


def run_stage_t2_symbolic_checks() -> dict:
    """Exact SymPy polynomial verification matching Lean MuCapAndRadiativeNeutronDecayBridge."""
    gv, ga, gp, gm, E, En, mn, mmu, M = sp.symbols("gv ga gp gm E En mn mmu M")
    pi_s, hbar, alpha, G_F, V_ud, me, f0, I_rad, G0, Gr, BR = sp.symbols(
        "pi_s hbar alpha G_F V_ud me f0 I_rad G0 Gr BR"
    )
    L, p = sp.symbols("L p")

    # 1. Static hyperfine statistical sum rule
    sum_rule = sp.expand((gv + 3 * ga) ** 2 + 3 * (gv - ga) ** 2 - 4 * (gv ** 2 + 3 * ga ** 2))
    # 2. V-A suppression > 49 factorization
    va_49 = sp.expand(((gv + 3 * ga) ** 2 - 49 * (gv - ga) ** 2) - 8 * (2 * gv - ga) * (5 * ga - 3 * gv))
    # 3. Radiative neutron BR weak-coupling cancellation
    h0 = 2 * pi_s ** 3 * hbar * G0 - G_F ** 2 * V_ud ** 2 * (1 + 3 * ga ** 2) * me ** 5 * f0
    hr = 2 * pi_s ** 4 * hbar * Gr - alpha * G_F ** 2 * V_ud ** 2 * (1 + 3 * ga ** 2) * me ** 5 * I_rad
    hBR = Gr - BR * G0
    rdk_cancel = sp.expand(
        G_F ** 2 * V_ud ** 2 * (1 + 3 * ga ** 2) * me ** 5 * (pi_s * f0 * BR - alpha * I_rad)
        - (hr - 2 * pi_s ** 4 * hbar * hBR - pi_s * BR * h0)
    )
    # 4. Exact Low-theorem soft limit of Sirlin-Bernard kernel
    soft_lim = sp.expand(((E ** 2 + (E + 0) ** 2) * L - 2 * (E + 0) * p) - 2 * E * (E * L - p))
    # 5. Negative g_P derivative of mucapSingletNum
    F_S_num = (
        2 * E ** 2 * gm + 2 * E * En * gm + 2 * E * M * ga - 2 * E * M * gp
        + 6 * E * M * gv - 3 * E * gm * mmu + 2 * E * gm * mn
        + 6 * En * M * ga + 2 * En * M * gv + 6 * M * ga * mn + 2 * M * gv * mn
    )
    gp_deriv = sp.expand(sp.diff(F_S_num, gp) + 2 * E * M)

    defects = {
        "static_hyperfine_sum_rule_defect": str(sum_rule),
        "VA_suppression_49_factorization_defect": str(va_49),
        "rdk_br_weak_coupling_cancellation_defect": str(rdk_cancel),
        "sirlin_bernard_soft_limit_defect": str(soft_lim),
        "mucap_singlet_gP_derivative_defect": str(gp_deriv),
    }
    return {"all_exact_zero": all(v == "0" for v in defects.values()), "defects": defects}


def main() -> None:
    flint.ctx.dps = ARB_DPS
    with mp.workdps(WORK_DPS):
        # ------------------------------------------------------------------
        # 1. Load upstream zero-fit QOU witnesses (proton anchor, zero fit)
        # ------------------------------------------------------------------
        atlas = load_json("computations/master-atlas-80dps.witness.json")["data"]
        vev_w = load_json(
            "computations/standard_model/electroweak-vev-custodial-closure.witness.json"
        )["data"]
        ckm_w = load_json(
            "computations/standard_model/bring-curve-ckm-closure.witness.json"
        )["data"]
        ir_w = load_json(
            "computations/standard_model/qou-inner-radiative-correction-delta-rv.witness.json"
        )["data"]
        np_w = load_json(
            "computations/standard_model/np-two-sector-pathway-a.witness.json"
        )["data"]
        gA_w = load_json(
            "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json"
        )["data"]
        rad_w = load_json(
            "computations/standard_model/nucleon-cloudy-bag-radii.witness.json"
        )["data"]
        gp_w = load_json(
            "computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json"
        )["data"]

        q0_proton = mp.mpf(atlas["anchors"]["q0_proton_80dps"])
        m_e_MeV = mp.mpf(atlas["observables"]["m_e_MeV"]["pred"])
        m_p_MeV = mp.mpf(atlas["observables"]["m_p_MeV"]["pred"])
        alpha_inv_form_c = mp.mpf(
            atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
        )

        # Exact SI 2019 unit conversions
        h_SI = mp.mpf("6.62607015e-34")
        e_SI = mp.mpf("1.602176634e-19")
        c_SI = mp.mpf("299792458")
        hbar_MeV_s = h_SI / (mp.mpf("2") * mp.pi * e_SI * mp.mpf("1e6"))
        hbar_c_MeV_fm = hbar_MeV_s * c_SI * mp.mpf("1e15")

        # Zero-fit QOU electroweak & hadronic inputs
        G_F_cust_GeV = mp.mpf(
            vev_w["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"][
                "G_F_GeV_inv2"
            ]
        )
        ckm_by_id = {
            a["arm_id"]: a["moduli_85dps"] for a in ckm_w["candidate_arms"]["arms"]
        }
        V_ud_3A = mp.mpf(ckm_by_id["stage3_wave15_ribbon_framed_ad"]["V_ud"])
        V_ud_3B = mp.mpf(ckm_by_id["stage3_wave15_asym_iwahori_ad"]["V_ud"])
        dRV_wein = mp.mpf(
            ir_w["inner_radiative_delta_rv_qou_85dps"]["delta_rv_QOU_total"]
        )
        dm_A1_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_pred_MeV"])
        dm_exp_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_exp_MeV"])
        dm_R2_MeV = mp.mpf(
            np_w["r2_single_scale_baseline_closed_by_18900"]["dm_np_R2_MeV"]
        )
        m_n_A1_MeV = m_p_MeV + dm_A1_MeV

        # Hadronic form factors from #18924, #18949, #18958
        g_A_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["protected_g_A_borromean_m3"]
        )
        mu_p_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_p"]
        )
        mu_n_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_n"]
        )
        kapV_cb = mu_p_cb - mu_n_cb - mp.mpf("1")

        rEp_cb_hq = mp.mpf(
            rad_w["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"]
        )
        rEp_cb_GT = mp.mpf(
            rad_w["headline_summary"]["rE_p_borromean_KSRF_GT_fm_85dps"]
        )
        MA_qou = mp.mpf(rad_w["headline_summary"]["MA_R4_Weinberg_a1_MeV_85dps"])

        gP_qou_q3 = mp.mpf(gp_w["headline_summary"]["gP_PCAC_rA_R_Bor_q3_hbar_q_85dps"])
        gP_qou_m3 = mp.mpf(gp_w["headline_summary"]["gP_PCAC_rA_R_Bor_m3_hbar_q_85dps"])
        gP_qou_dGT = mp.mpf(
            gp_w["headline_summary"]["gP_PCAC_rA_plus_CBM_dGT_R_Bor_m3_85dps"]
        )

        # External comparison constants (muon mass CODATA, PDG g_A & kappa_V, CMS RC, MuCap, RDK-II)
        m_mu_MeV = mp.mpf("105.6583755")
        g_A_pdg = mp.mpf("1.2754")
        kapV_pdg = mp.mpf("3.70589")
        rEp_pdg = mp.mpf("0.8414")
        # CMS (2007) total EW radiative correction to mu^- p capture:
        # Delta_RC_CMS = +2.80% = inner Delta_R^V (2.45%) + mu-p outer/VP (+0.35%)
        Delta_RC_qou_wein = dRV_wein + mp.mpf("0.0035")
        Delta_RC_cms = mp.mpf("0.0280")
        Lam_S_mucap_exp = mp.mpf("715.6")
        Lam_S_mucap_unc = mp.mpf("7.4")

        # ------------------------------------------------------------------
        # 2. Part A: Stage-T2 SymPy Symbolic Verification
        # ------------------------------------------------------------------
        sym_checks = run_stage_t2_symbolic_checks()

        # ------------------------------------------------------------------
        # 3. Part B: Ordinary Muon Capture on Hydrogen (Lambda_S, Lambda_T)
        # ------------------------------------------------------------------
        mp_a = arb_from_mpf(m_p_MeV)
        mmu_a = arb_from_mpf(m_mu_MeV)
        mn_A1_a = arb_from_mpf(m_n_A1_MeV)
        alp_a = flint.arb(1) / arb_from_mpf(alpha_inv_form_c)
        GF_MeV_a = arb_from_mpf(G_F_cust_GeV) * flint.arb("1e-6")
        Vud_3A_a = arb_from_mpf(V_ud_3A)
        Vud_3B_a = arb_from_mpf(V_ud_3B)
        hbar_a = arb_from_mpf(hbar_MeV_s)
        hbar_c_a = arb_from_mpf(hbar_c_MeV_fm)

        mucap_arm_specs = [
            (
                "qou_full_zero_fit_CB_gP_q3_Stage3A",
                rEp_cb_hq,
                kapV_cb,
                g_A_cb,
                MA_qou,
                gP_qou_q3,
                Vud_3A_a,
                Delta_RC_qou_wein,
                "100% zero-fit QOU: Cloudy Bag g_A=1.26562, #18958 g_P=8.1085, #18924 mu_p/mu_n, #18949 r_E^p/M_A, #18907 Weinberg ln3 + 0.35% outer RC",
            ),
            (
                "qou_full_zero_fit_CB_gP_m3_Stage3A",
                rEp_cb_GT,
                kapV_cb,
                g_A_cb,
                MA_qou,
                gP_qou_m3,
                Vud_3A_a,
                Delta_RC_qou_wein,
                "100% zero-fit QOU: GT r_E^p=0.8376 fm + #18958 g_P(m3)=8.1237 + Cloudy Bag g_A",
            ),
            (
                "qou_full_zero_fit_CB_gP_dGT_Stage3A",
                rEp_cb_hq,
                kapV_cb,
                g_A_cb,
                MA_qou,
                gP_qou_dGT,
                Vud_3A_a,
                Delta_RC_qou_wein,
                "100% zero-fit QOU: #18958 g_P(+dGT)=8.3812 + Cloudy Bag g_A",
            ),
            (
                "qou_gP_q3_PDG_gA_Stage3A",
                rEp_cb_hq,
                kapV_cb,
                g_A_pdg,
                MA_qou,
                gP_qou_q3,
                Vud_3A_a,
                Delta_RC_qou_wein,
                "QOU #18958 g_P=8.1085 + PDG 2024 g_A=1.2754 + QOU Stage 3A electroweak",
            ),
            (
                "cms2007_PDG_benchmark",
                rEp_pdg,
                kapV_pdg,
                mp.mpf("1.2695"),
                mp.mpf("1026"),
                mp.mpf("8.2"),
                Vud_3A_a,
                Delta_RC_cms,
                "CMS (2007, PRL 99, 032003) reference benchmark (g_A=1.2695, g_P=8.2, Delta_RC=2.80%)",
            ),
            (
                "qou_gP_zero_pseudoscalar_ablation",
                rEp_cb_hq,
                kapV_cb,
                g_A_cb,
                MA_qou,
                mp.mpf("0"),
                Vud_3A_a,
                Delta_RC_qou_wein,
                "Ablation g_P = 0 demonstrating ~140 s^-1 pseudoscalar suppression",
            ),
        ]

        mucap_arms = {}
        mucap_arb_store = {}
        for name, rEp_v, kap_v, gA_v, MA_v, gP_v, Vud_a, dRC_v, note in mucap_arm_specs:
            res = eval_mucap_dirac_arb(
                mp_a,
                mmu_a,
                mn_A1_a,
                alp_a,
                GF_MeV_a,
                Vud_a,
                hbar_a,
                hbar_c_a,
                arb_from_mpf(rEp_v),
                arb_from_mpf(kap_v),
                arb_from_mpf(gA_v),
                arb_from_mpf(MA_v),
                arb_from_mpf(gP_v),
                arb_from_mpf(dRC_v),
            )
            mucap_arb_store[name] = res
            LS_mp = mp.mpf(res["Lam_S"].str(30, radius=False))
            rel_pct = (LS_mp - Lam_S_mucap_exp) / Lam_S_mucap_exp * mp.mpf("100")
            pull_sig = (LS_mp - Lam_S_mucap_exp) / Lam_S_mucap_unc
            mucap_arms[name] = {
                "note": note,
                "Lam_S_tree_s_inv": res["Lam_S_tree"].str(10, radius=False),
                "Lam_S_RC_s_inv_85dps": res["Lam_S"].str(OUT_DPS, radius=False),
                "Lam_S_RC_short_s_inv": res["Lam_S"].str(9, radius=False),
                "Lam_T_RC_short_s_inv": res["Lam_T"].str(8, radius=False),
                "hyperfine_ratio_LamS_over_LamT": res["ratio_S_over_T"].str(8, radius=False),
                "dLamS_dgP_s_inv": res["dLamS_dgP"].str(8, radius=False),
                "rel_err_pct_vs_MuCap_715p6": fmt_short(rel_pct, 6),
                "pull_sigma_vs_MuCap_715p6_7p4": fmt_short(pull_sig, 6),
            }

        # Weak-coupling-free hyperfine ratio invariance across Stage 3A vs Stage 3B
        res_3B_check = eval_mucap_dirac_arb(
            mp_a,
            mmu_a,
            mn_A1_a,
            alp_a,
            GF_MeV_a,
            Vud_3B_a,
            hbar_a,
            hbar_c_a,
            arb_from_mpf(rEp_cb_hq),
            arb_from_mpf(kapV_cb),
            arb_from_mpf(g_A_cb),
            arb_from_mpf(MA_qou),
            arb_from_mpf(gP_qou_q3),
            arb_from_mpf(Delta_RC_qou_wein),
        )
        hyperfine_ratio_invariance = abs(
            mucap_arb_store["qou_full_zero_fit_CB_gP_q3_Stage3A"]["ratio_S_over_T"]
            - res_3B_check["ratio_S_over_T"]
        )

        # ------------------------------------------------------------------
        # 4. Part C: Radiative Neutron Beta Decay (n -> p e^- anti-nu_e gamma, RDK-II)
        # ------------------------------------------------------------------
        me_a = arb_from_mpf(m_e_MeV)
        E0_A1_a = arb_from_mpf(dm_A1_MeV) / me_a
        E0_exp_a = arb_from_mpf(dm_exp_MeV) / me_a
        E0_R2_a = arb_from_mpf(dm_R2_MeV) / me_a

        # Convert keV thresholds to dimensionless omega / m_e
        def w_from_keV(keV_str: str) -> flint.arb:
            return flint.arb(keV_str) / (me_a * flint.arb(1000))

        w_0p4 = w_from_keV("0.4")
        w_14p1 = w_from_keV("14.1")
        w_15p0 = w_from_keV("15.0")
        w_782 = w_from_keV("782.0")

        # Exact RDK-II windows (both bare Sirlin-Bernard & Coulomb-weighted!)
        # 1. BGO window [14.1, 782] keV (RDK-II exp 3.35 +- 0.16 e-3, QED theory 3.08e-3)
        _, _, br_BGO_A1_bare = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_14p1, w_782, False)
        _, _, br_BGO_A1_coul = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_14p1, w_782, True)
        _, _, br_BGO_exp_coul = compute_rdk_branching_ratio_arb(E0_exp_a, alp_a, w_14p1, w_782, True)
        _, _, br_BGO_R2_coul = compute_rdk_branching_ratio_arb(E0_R2_a, alp_a, w_14p1, w_782, True)

        # 2. APD window [0.4, 14.1] keV (RDK-II exp 5.82 +- 0.63 e-3, QED theory 5.15e-3)
        _, _, br_APD_A1_bare = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_0p4, w_14p1, False)
        _, _, br_APD_A1_coul = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_0p4, w_14p1, True)

        # 3. Combined [0.4, 782] keV (tests exact window additivity!) & [15.0, 782] keV
        _, _, br_TOT_A1_coul = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_0p4, w_782, True)
        _, _, br_15_A1_coul = compute_rdk_branching_ratio_arb(E0_A1_a, alp_a, w_15p0, w_782, True)

        window_additivity_diff = abs((br_APD_A1_coul + br_BGO_A1_coul) - br_TOT_A1_coul)
        max_rdk_rad = max(
            br_BGO_A1_coul.rad(),
            br_APD_A1_coul.rad(),
            br_TOT_A1_coul.rad(),
            br_15_A1_coul.rad(),
        )
        rdk_BGO_collapse_A1_vs_R2 = abs(br_BGO_R2_coul - br_BGO_exp_coul) / abs(
            br_BGO_A1_coul - br_BGO_exp_coul
        )

        # Pulls vs NIST RDK-II (2016) PRL 117, 172501:
        # BGO [14.1, 782] keV: 3.35 +- 0.16 e-3 (QED theory 3.08e-3);
        # APD [0.4, 14.1] keV: 5.82 +- 0.63 e-3 (QED theory 5.15e-3).
        # Inclusive neutron decay denominator includes Sirlin (1967)/Wilkinson (1982)
        # outer radiative correction (1 + delta_R' = 1.01505).
        one_plus_dR_outer = mp.mpf("1.01505")
        rdk_bgo_exp = mp.mpf("3.35")
        rdk_bgo_unc = mp.mpf("0.16")
        rdk_apd_exp = mp.mpf("5.82")
        rdk_apd_unc = mp.mpf("0.63")

        br_bgo_coul_1e3 = mp.mpf((br_BGO_A1_coul * flint.arb(1000)).str(20, radius=False))
        br_apd_coul_1e3 = mp.mpf((br_APD_A1_coul * flint.arb(1000)).str(20, radius=False))
        br_bgo_sirlin_1e3 = br_bgo_coul_1e3 / one_plus_dR_outer
        br_apd_sirlin_1e3 = br_apd_coul_1e3 / one_plus_dR_outer
        br_bgo_pull = (br_bgo_sirlin_1e3 - rdk_bgo_exp) / rdk_bgo_unc
        br_apd_pull = (br_apd_sirlin_1e3 - rdk_apd_exp) / rdk_apd_unc

        # ------------------------------------------------------------------
        # 5. Assemble Witness (14 rigorous string-encoded assertions)
        # ------------------------------------------------------------------
        wb = WitnessBuilder(
            "mucap-and-radiative-neutron-decay-bridge",
            engine="mpmath",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.set_description(
            "Zero-fit MuCap ordinary muon capture on hydrogen (Lambda_S, Lambda_T) "
            "and NIST RDK-II radiative neutron beta decay (n -> p e^- anti-nu_e gamma) "
            "branching-ratio bridge certified via flint.acb.integral at 115/85-dps."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("q0_proton_80dps", fmt(q0_proton, 80))
        wb.add_parameter("alpha_em_inv_form_c_bloch_b3", fmt(alpha_inv_form_c, 80))
        wb.add_parameter("G_F_custodial_sigma_minus_1_GeV_inv2", fmt(G_F_cust_GeV, 85))
        wb.add_parameter("V_ud_Stage3A_ribbon_framed", fmt(V_ud_3A, 85))
        wb.add_parameter("dm_np_Pathway_A1_MeV", fmt(dm_A1_MeV, 85))
        wb.add_parameter("g_A_cloudy_bag_borromean_m3", fmt(g_A_cb, 15))
        wb.add_parameter("g_P_PCAC_rA_R_Bor_q3", fmt(gP_qou_q3, 15))
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "stage_t2_symbolic_identities_exact_zero",
            "0" if sym_checks["all_exact_zero"] else "1",
            "0",
            "0",
            "defects",
            "All 5 Stage-T2 SymPy identities matching Lean MuCapAndRadiativeNeutronDecayBridge vanish identically",
        )
        wb.add_assertion(
            "mucap_qou_full_zero_fit_LamS_within_1sigma_MuCap2013",
            mucap_arms["qou_full_zero_fit_CB_gP_q3_Stage3A"]["Lam_S_RC_short_s_inv"],
            "715.6",
            "7.4",
            "s^-1",
            "100% zero-fit QOU (Cloudy Bag g_A + #18958 g_P=8.1085 + #18924 mu + #18949 r_A/r_E) vs MuCap 2013 715.6(7.4) s^-1",
        )
        wb.add_assertion(
            "mucap_qou_gP_PDG_gA_LamS_within_1sigma_MuCap2013",
            mucap_arms["qou_gP_q3_PDG_gA_Stage3A"]["Lam_S_RC_short_s_inv"],
            "715.6",
            "7.4",
            "s^-1",
            "QOU #18958 g_P=8.1085 + PDG g_A=1.2754 vs MuCap 2013 715.6(7.4) s^-1",
        )
        wb.add_assertion(
            "mucap_cms2007_benchmark_matches_712p7_within_0p3pct",
            mucap_arms["cms2007_PDG_benchmark"]["Lam_S_RC_short_s_inv"],
            "712.7",
            "2.0",
            "s^-1",
            "Exact relativistic Dirac formula reproduces CMS (2007, PRL 99, 032003) 712.7 s^-1",
        )
        wb.add_assertion(
            "mucap_VA_hyperfine_suppression_ratio_gt_55",
            "1"
            if (
                mp.mpf(
                    mucap_arms["qou_full_zero_fit_CB_gP_q3_Stage3A"][
                        "hyperfine_ratio_LamS_over_LamT"
                    ]
                )
                > mp.mpf("55")
            )
            else "0",
            "1",
            "0",
            "flag",
            "Full relativistic V-A hyperfine suppression Lambda_S / Lambda_T = 59.4 > 55",
        )
        wb.add_assertion(
            "mucap_gP_negative_slope_certified",
            "1"
            if (
                mp.mpf(
                    mucap_arms["qou_full_zero_fit_CB_gP_q3_Stage3A"]["dLamS_dgP_s_inv"]
                )
                < mp.mpf("-15")
            )
            else "0",
            "1",
            "0",
            "flag",
            "Exact analytical pseudoscalar slope d Lambda_S / d g_P ~ -16.8 s^-1 < -15 s^-1",
        )
        wb.add_assertion(
            "mucap_hyperfine_ratio_weak_invariance_arb_1e_100",
            "0" if hyperfine_ratio_invariance < flint.arb("1e-100") else "1",
            "0",
            "0",
            "flag",
            "115-dps flint.arb certifies Lambda_S / Lambda_T invariant across Stage 3A vs 3B V_ud to < 1e-100",
        )
        wb.add_assertion(
            "rdk_all_four_acb_integrals_certified_lt_1e_95",
            "0" if max_rdk_rad < flint.arb("1e-95") else "1",
            "0",
            "0",
            "flag",
            f"flint.acb.integral certifies all 4 RDK-II radiative branching ratios to max rad {max_rdk_rad.str(4)}",
        )
        wb.add_assertion(
            "rdk_disjoint_window_additivity_certified_1e_95",
            "0" if window_additivity_diff < flint.arb("1e-95") else "1",
            "0",
            "0",
            "flag",
            "Exact additivity BR(0.4-14.1 keV) + BR(14.1-782 keV) = BR(0.4-782 keV) certified to < 1e-95",
        )
        wb.add_assertion(
            "rdk_BGO_Pathway_A1_collapse_gt_400x_vs_R2",
            "1" if rdk_BGO_collapse_A1_vs_R2 > flint.arb(400) else "0",
            "1",
            "0",
            "flag",
            f"Pathway A1 collapses pre-swarm R2 RDK-II BGO branching-ratio error by {rdk_BGO_collapse_A1_vs_R2.str(6, radius=False)}x",
        )
        wb.add_assertion(
            "rdk_BGO_14p1_782keV_matches_QED_theory_3p08e_3_within_1pct",
            fmt_short(br_bgo_sirlin_1e3, 8),
            "3.08",
            "0.031",
            "1e-3",
            "Zero-fit Form C alpha_EM + Pathway A1 Sirlin outer-RC BR(14.1-782 keV) vs RDK-II QED theory 3.08e-3",
        )
        wb.add_assertion(
            "rdk_BGO_14p1_782keV_within_2sigma_RDK2_exp",
            fmt_short(br_bgo_sirlin_1e3, 8),
            "3.35",
            "0.32",
            "1e-3",
            "NIST RDK-II (2016) PRL 117, 172501 BGO 3.35 +- 0.16 e-3 (2 sigma band)",
        )
        wb.add_assertion(
            "rdk_APD_0p4_14p1keV_matches_QED_theory_5p15e_3_within_1pct",
            fmt_short(br_apd_sirlin_1e3, 8),
            "5.15",
            "0.052",
            "1e-3",
            "Zero-fit Form C alpha_EM + Pathway A1 Sirlin outer-RC BR(0.4-14.1 keV) vs RDK-II QED theory 5.15e-3",
        )
        wb.add_assertion(
            "rdk_APD_0p4_14p1keV_within_2sigma_RDK2_exp",
            fmt_short(br_apd_sirlin_1e3, 8),
            "5.82",
            "1.26",
            "1e-3",
            "NIST RDK-II (2016) PRL 117, 172501 APD 5.82 +- 0.63 e-3 (2 sigma band)",
        )

        wb.add_data(
            "anti_fit_and_boundary_declaration",
            {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "substrate_continuum_bridge_lean": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateWeakCurrentAndG2Bridge.lean",
                "substrate_continuum_bridge_witness": "computations/standard_model/qou-substrate-weak-current-and-g2-bridge.witness.json",
                "upstream_qou_witnesses": [
                    "computations/master-atlas-80dps.witness.json",
                    "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
                    "computations/standard_model/bring-curve-ckm-closure.witness.json",
                    "computations/standard_model/qou-inner-radiative-correction-delta-rv.witness.json",
                    "computations/standard_model/np-two-sector-pathway-a.witness.json",
                    "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json",
                    "computations/standard_model/nucleon-cloudy-bag-radii.witness.json",
                    "computations/standard_model/nucleon-polarizabilities-sigma-piN-gp.witness.json",
                ],
                "external_comparison_boundary": {
                    "MuCap_2013_PRL110_012504_Lambda_S_s_inv": "715.6 +- 7.4",
                    "CMS_2007_PRL99_032003_Lambda_S_s_inv": "712.7",
                    "CMS_2007_Delta_RC_outer_plus_VP": "0.0035",
                    "Sirlin_1967_Wilkinson_1982_delta_R_outer": "0.01505",
                    "NIST_RDK2_2016_PRL117_172501_BGO_14p1_782keV": "3.35 +- 0.16 e-3 (QED theory 3.08e-3)",
                    "NIST_RDK2_2016_PRL117_172501_APD_0p4_14p1keV": "5.82 +- 0.63 e-3 (QED theory 5.15e-3)",
                    "CODATA_m_mu_MeV": "105.6583755",
                },
            },
        )
        wb.add_data("stage_t2_symbolic_verification", sym_checks)
        wb.add_data(
            "mucap_hydrogen_capture",
            {
                "E_nu_MeV": mucap_arb_store["qou_full_zero_fit_CB_gP_q3_Stage3A"][
                    "E_nu_MeV"
                ].str(12, radius=False),
                "Q2_GeV2": mucap_arb_store["qou_full_zero_fit_CB_gP_q3_Stage3A"][
                    "Q2_GeV2"
                ].str(12, radius=False),
                "Q2_over_mmu2": mucap_arb_store["qou_full_zero_fit_CB_gP_q3_Stage3A"][
                    "Q2_over_mmu2"
                ].str(10, radius=False),
                "Delta_RC_QOU_Weinberg_plus_outer": fmt_short(Delta_RC_qou_wein, 8),
                "hyperfine_ratio_weak_invariance_diff": str(hyperfine_ratio_invariance),
                "arms": mucap_arms,
            },
        )
        wb.add_data(
            "radiative_neutron_decay_rdk2",
            {
                "BR_BGO_14p1_782keV_Pathway_A1_Coulomb_85dps": br_BGO_A1_coul.str(
                    OUT_DPS, radius=False
                ),
                "BR_BGO_14p1_782keV_Pathway_A1_Sirlin_outer_RC_1e3": fmt_short(
                    br_bgo_sirlin_1e3, 8
                ),
                "BR_BGO_14p1_782keV_Pathway_A1_Coulomb_1e3": fmt_short(br_bgo_coul_1e3, 8),
                "BR_BGO_14p1_782keV_Pathway_A1_bare_1e3": (
                    br_BGO_A1_bare * flint.arb(1000)
                ).str(8, radius=False),
                "BR_BGO_14p1_782keV_R2_Coulomb_1e3": (
                    br_BGO_R2_coul * flint.arb(1000)
                ).str(8, radius=False),
                "BR_BGO_14p1_782keV_pull_sigma_vs_RDK2": fmt_short(br_bgo_pull, 6),
                "BR_BGO_Pathway_A1_vs_R2_collapse_factor": rdk_BGO_collapse_A1_vs_R2.str(
                    8, radius=False
                ),
                "BR_APD_0p4_14p1keV_Pathway_A1_Coulomb_85dps": br_APD_A1_coul.str(
                    OUT_DPS, radius=False
                ),
                "BR_APD_0p4_14p1keV_Pathway_A1_Sirlin_outer_RC_1e3": fmt_short(
                    br_apd_sirlin_1e3, 8
                ),
                "BR_APD_0p4_14p1keV_Pathway_A1_Coulomb_1e3": fmt_short(br_apd_coul_1e3, 8),
                "BR_APD_0p4_14p1keV_Pathway_A1_bare_1e3": (
                    br_APD_A1_bare * flint.arb(1000)
                ).str(8, radius=False),
                "BR_APD_0p4_14p1keV_pull_sigma_vs_RDK2": fmt_short(br_apd_pull, 6),
                "BR_15_782keV_Pathway_A1_Coulomb_1e3": (
                    br_15_A1_coul * flint.arb(1000)
                ).str(8, radius=False),
                "BR_15_782keV_Pathway_A1_Sirlin_outer_RC_1e3": fmt_short(
                    mp.mpf((br_15_A1_coul * flint.arb(1000)).str(20, radius=False))
                    / one_plus_dR_outer,
                    8,
                ),
                "BR_0p4_782keV_total_Pathway_A1_Coulomb_1e3": (
                    br_TOT_A1_coul * flint.arb(1000)
                ).str(8, radius=False),
                "window_additivity_diff": str(window_additivity_diff),
            },
        )
        wb.add_data(
            "flint_arb_ball_certification",
            {
                "arb_working_dps": ARB_DPS,
                "max_rdk_acb_integral_ball_rad": str(max_rdk_rad),
                "rdk_window_additivity_diff": str(window_additivity_diff),
                "mucap_hyperfine_ratio_invariance_diff": str(hyperfine_ratio_invariance),
            },
        )

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0_proton, 80),
            }
        )
        print(f"Wrote witness: {out_path}")
        print("=== MuCap (mu^- p -> n nu_mu, exp = 715.6 +- 7.4 s^-1) ===")
        for k, v in mucap_arms.items():
            print(
                f"  {k:38s}: Lam_S={v['Lam_S_RC_short_s_inv']:8s} s^-1 "
                f"({v['pull_sigma_vs_MuCap_715p6_7p4']:7s} sig), "
                f"Lam_T={v['Lam_T_RC_short_s_inv']:7s}, S/T={v['hyperfine_ratio_LamS_over_LamT']}"
            )
        print("=== Radiative Neutron Beta Decay (NIST RDK-II) ===")
        print(
            f"  BGO [14.1-782 keV]: Sirlin={fmt_short(br_bgo_sirlin_1e3, 6)}e-3 "
            f"(CoulombLO={fmt_short(br_bgo_coul_1e3, 6)}e-3, "
            f"bare={(br_BGO_A1_bare*flint.arb(1000)).str(6, radius=False)}e-3, "
            f"R2={(br_BGO_R2_coul*flint.arb(1000)).str(6, radius=False)}e-3 -> "
            f"{rdk_BGO_collapse_A1_vs_R2.str(6, radius=False)}x collapse!), "
            f"RDK-II exp=3.35(16)e-3 ({fmt_short(br_bgo_pull, 5)} sig)"
        )
        print(
            f"  APD [0.4-14.1 keV]: Sirlin={fmt_short(br_apd_sirlin_1e3, 6)}e-3 "
            f"(CoulombLO={fmt_short(br_apd_coul_1e3, 6)}e-3, "
            f"bare={(br_APD_A1_bare*flint.arb(1000)).str(6, radius=False)}e-3), "
            f"RDK-II exp=5.82(63)e-3 ({fmt_short(br_apd_pull, 5)} sig)"
        )
        print(
            f"  15-782 keV: CoulombLO={(br_15_A1_coul*flint.arb(1000)).str(6, radius=False)}e-3, "
            f"max acb rad={max_rdk_rad.str(4)}, additivity={window_additivity_diff.str(4)}"
        )


if __name__ == "__main__":
    main()
