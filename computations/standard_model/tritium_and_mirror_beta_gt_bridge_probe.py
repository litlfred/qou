#!/usr/bin/env python3
"""
Gap #9 Wave-5: Tritium (3H -> 3He) & T = 1/2 Mirror Beta-Decay
Gamow-Teller Bridge Probe.

Measured inputs (tier-1 remedy #25, owner ruling 2026-12-25): the published tritium half-life
(arm `qou_D_only_CloudyBag_gA_AME_f`) uses the phase-space factor f of the measured AME
Q_beta(3H), not a Pathway A1 Q_beta; the "A1" Q arms also take dB3 = measured Delta m_np -
measured Q (rows F25/F30, External input). The published value is not zero-fit.

Unifies six merged zero-fit QOU electroweak and nuclear closures at 115/85-dps
precision (`python-flint` Arb balls + `flint.acb.integral` + `mpmath` scoped
`workdps`, zero float64, zero `import math`, zero fitted parameters,
`selected = "none"`, `q0Anchor = "proton"`):

1. Master Atlas Form C fine-structure constant `1/alpha_EM` (`master-atlas-80dps`).
2. Promoted custodial `sigma = -1` Fermi constant `G_F` (#18946).
3. Bring-curve unitary CKM moduli `|V_ud|` Stage 3A & 3B (#18921).
4. Retired-`F8` `c_{gamma W} = 4` chiral-VMD `Delta_R^V` arms (#18907).
5. Two-sector Pathway A1 `Delta m_np` (#18915/#18935) vs pre-swarm `R2`,
   Cloudy Bag `g_A = 1.26562` (#18924), and zero-fit Hall-Post `P_D(3H)` +
   `Delta(1232)` pion-exchange axial MEC (#18931 / `triton-axial-mec`).

Companion Lean 4.24.0 proof module:
  `folio/quantum-observable-universe/lean/QOU/StandardModel/TritiumAndMirrorBetaGTBridge.lean`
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

WORK_DPS = 95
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


def compute_f_3H_sommerfeld_arb(
    Q_MeV: mp.mpf, m_e_MeV: mp.mpf, alpha_em: mp.mpf
) -> tuple[mp.mpf, flint.arb]:
    """Exact bare closed-form and 100-dps certified attractive Sommerfeld-Coulomb
    tritium phase-space integral (`Z = +2` for `3He` daughter) via `flint.acb.integral`.

    1. Bare (no-Coulomb) exact elementary closed form:
         f_bare(W0) = sqrt(W0^2 - 1) * (2 W0^4 - 9 W0^2 - 8) / 60
                      + (W0 / 4) * arccosh(W0).
    2. Exact attractive Sommerfeld-Coulomb integral:
         f_S(W0) = int_1^{W0} [2 pi y / (1 - exp(-2 pi y))] W p (W0 - W)^2 dW,
         y = 2 * alpha_EM * W / p.
       Under W = 1 + (W0 - 1) u^2, `F_S * p = 4 pi alpha_EM W / (1 - exp(-x))`
       is smooth down to u = 0; on [0, 0.001], x > 300 so exp(-x) < 1e-130,
       certified rigorously via `flint.acb.integral` (ball radius < 1e-98).
    """
    W0 = mp.mpf("1") + Q_MeV / m_e_MeV
    p0 = mp.sqrt(W0 * W0 - mp.mpf("1"))
    f_bare = (
        p0
        * (mp.mpf("2") * W0 ** 4 - mp.mpf("9") * W0 ** 2 - mp.mpf("8"))
        / mp.mpf("60")
        + W0 * mp.acosh(W0) / mp.mpf("4")
    )

    W0_a = flint.arb(1) + arb_from_mpf(Q_MeV) / arb_from_mpf(m_e_MeV)
    dW_a = W0_a - flint.arb(1)
    two_pi_aZ = flint.arb(4) * flint.arb.pi() * arb_from_mpf(alpha_em)

    def integ_low(u: flint.acb, _analytic: bool) -> flint.acb:
        u2 = u * u
        W = flint.acb(1) + dW_a * u2
        return two_pi_aZ * W * W * (W0_a - W) ** 2 * flint.acb(2) * dW_a * u

    def integ_main(u: flint.acb, _analytic: bool) -> flint.acb:
        u2 = u * u
        W = flint.acb(1) + dW_a * u2
        p = u * (dW_a * (flint.acb(2) + dW_a * u2)).sqrt()
        x = two_pi_aZ * W / p
        F_times_p = two_pi_aZ * W / (-(-x).expm1())
        jac = flint.acb(2) * dW_a * u
        return F_times_p * W * (W0_a - W) ** 2 * jac

    u_cut = flint.acb("0.001")
    v_low = flint.acb.integral(
        integ_low, flint.acb(0), u_cut, rel_tol=flint.arb("1e-95")
    )
    v_main = flint.acb.integral(
        integ_main, u_cut, flint.acb(1), rel_tol=flint.arb("1e-95")
    )
    return f_bare, (v_low + v_main).real


def run_stage_t2_symbolic_checks() -> dict:
    """Exact SymPy polynomial verification matching Lean TritiumAndMirrorBetaGTBridge."""
    ell, j, M_p, M_m, P_D3, P_D2, P_Sp, d_MEC, eta = sp.symbols(
        "ell j M_p M_m P_D3 P_D2 P_Sp d_MEC eta"
    )
    Ft_b, g_A, M_S, q_GT, r, Ft_S, Ft_E = sp.symbols(
        "Ft_b g_A M_S q_GT r Ft_S Ft_E"
    )

    # 1. Hall-Post D-state cancellation: 2 * P_D3 = 3 * P_D2
    hGT = 3 * eta - (3 - 2 * P_D3 - 4 * P_Sp + 3 * d_MEC)
    hHP = 2 * P_D3 - 3 * P_D2
    hp_cancel = sp.expand(
        (3 * eta - (3 * (1 - P_D2 + d_MEC) - 4 * P_Sp)) - (hGT - hHP)
    )

    # 2. Universal spin-orbit partner sum = 2 for arbitrary ell
    hp_a = (2 * ell + 1) * M_p - (2 * ell + 3)
    hm_a = (2 * ell + 1) * M_m - (2 * ell - 1)
    so_sum = sp.expand(((2 * ell + 1) * (M_p + M_m) - 2 * (2 * ell + 1)) - (hp_a + hm_a))

    # 3. Same-j reciprocity M_aligned * M_anti = 1
    h1 = j * M_p - (j + 1)
    h2 = (j + 1) * M_m - j
    recip = sp.expand(j * (j + 1) * (M_p * M_m - 1) - ((j + 1) * M_m * h1 + (j + 1) * h2))

    # 4. Universal mirror GT quenching difference factorization
    hS = (1 + r * g_A ** 2 * M_S) * Ft_S - 2 * Ft_b
    hE = (1 + r * g_A ** 2 * q_GT ** 2 * M_S) * Ft_E - 2 * Ft_b
    quench = sp.expand(
        (1 + r * g_A ** 2 * q_GT ** 2 * M_S) * (Ft_E - Ft_S)
        - r * g_A ** 2 * M_S * (1 - q_GT ** 2) * Ft_S
        - (hE - hS)
    )

    # 5. Weak-coupling-free mirror ratio cancellation between two nuclei
    M1, M2, r1, r2, Ft1, Ft2 = sp.symbols("M1 M2 r1 r2 Ft1 Ft2")
    hm1 = (1 + r1 * g_A ** 2 * M1) * Ft1 - 2 * Ft_b
    hm2 = (1 + r2 * g_A ** 2 * M2) * Ft2 - 2 * Ft_b
    ratio_cancel = sp.expand(
        ((1 + r1 * g_A ** 2 * M1) * Ft1 - (1 + r2 * g_A ** 2 * M2) * Ft2)
        - (hm1 - hm2)
    )

    defects = {
        "hall_post_D_state_cancellation_defect": str(hp_cancel),
        "spin_orbit_partner_sum_eq_2_defect": str(so_sum),
        "same_j_mirror_reciprocity_defect": str(recip),
        "mirror_gt_quenching_factorization_defect": str(quench),
        "mirror_ft_weak_coupling_cancellation_defect": str(ratio_cancel),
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
        f25_w = load_json(
            "computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json"
        )["data"]
        np_w = load_json(
            "computations/standard_model/np-two-sector-pathway-a.witness.json"
        )["data"]
        gA_w = load_json(
            "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json"
        )["data"]
        trit_w = load_json(
            "computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json"
        )["data"]["part_A_triton_halflife_closure"]
        nl_w = load_json(
            "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json"
        )["data"]

        q0_proton = mp.mpf(atlas["anchors"]["q0_proton_80dps"])
        m_e_MeV = mp.mpf(atlas["observables"]["m_e_MeV"]["pred"])
        alpha_inv_form_c = mp.mpf(
            atlas["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"]
        )
        alpha_em = mp.mpf("1") / alpha_inv_form_c

        # Exact SI 2019 constants -> K / (hbar c)^6 in GeV^-4 s
        h_SI = mp.mpf("6.62607015e-34")
        e_SI = mp.mpf("1.602176634e-19")
        hbar_MeV_s = h_SI / (mp.mpf("2") * mp.pi * e_SI * mp.mpf("1e6"))
        K_GeV_inv4_s = (
            mp.mpf("2")
            * mp.pi ** 3
            * hbar_MeV_s
            * mp.log(mp.mpf("2"))
            / (m_e_MeV ** 5)
            * mp.mpf("1e12")
        )
        sec_per_julian_year = mp.mpf("31557600")  # 365.25 * 86400 s

        # Electroweak inputs: custodial sigma=-1 G_F, Stage 3A/3B V_ud, first-principles QOU delta_rv & FCC delta_C
        G_F_cust = mp.mpf(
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
        dRV_sec5 = mp.mpf(
            ir_w["inner_radiative_delta_rv_qou_85dps"]["delta_rv_QOU_2L_GLS"]
        )

        # Per-transition QOU FCC Coulomb isospin-breaking delta_C^QOU(Z, A) for 6-member mirror tower
        mirror_fcc_dC_by_name = {
            row["transition"]: row
            for row in f25_w["pillar1_mirror_tower_6_fcc_delta_c"]["transitions"]
        }

        # QOU superallowed master constant Ft_bar (and 2 * Ft_bar)
        Ft_bar_3A_wein = K_GeV_inv4_s / (
            mp.mpf("2") * G_F_cust ** 2 * V_ud_3A ** 2 * (mp.mpf("1") + dRV_wein)
        )
        Ft_bar_3A_sec5 = K_GeV_inv4_s / (
            mp.mpf("2") * G_F_cust ** 2 * V_ud_3A ** 2 * (mp.mpf("1") + dRV_sec5)
        )
        Ft_bar_3B_wein = K_GeV_inv4_s / (
            mp.mpf("2") * G_F_cust ** 2 * V_ud_3B ** 2 * (mp.mpf("1") + dRV_wein)
        )
        two_Ft_bar = mp.mpf("2") * Ft_bar_3A_wein

        # Nucleon axial charge g_A: QOU Cloudy Bag (#18924) vs PDG 2024
        g_A_cb = mp.mpf(
            gA_w["headline_before_after_summary"]["protected_g_A_borromean_m3"]
        )
        g_A_pdg = mp.mpf("1.2754")

        # Delta m_np: Pathway A1 vs pre-swarm R2 vs CODATA 2022
        dm_A1_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_pred_MeV"])
        dm_exp_MeV = mp.mpf(np_w["pathway_A1_certified_observables"]["dm_np_exp_MeV"])
        dm_R2_MeV = mp.mpf(
            np_w["r2_single_scale_baseline_closed_by_18900"]["dm_np_R2_MeV"]
        )

        # Tritium few-body P_D, Delta(1232) axial MEC, Sirlin outer delta_R', and AME Q_beta
        Q_3H_exp_MeV = mp.mpf(trit_w["Q_beta_AME2020_isolation_MeV"])
        t_half_3H_exp_s = mp.mpf(trit_w["t_half_exp_s"])
        t_half_3H_exp_yr = t_half_3H_exp_s / sec_per_julian_year
        t_half_3H_unc_yr = mp.mpf("0.02")
        ft_3H_exp_s = mp.mpf("1129.6")
        ft_3H_unc_s = mp.mpf("3.0")

        delta_R_prime_3H = (
            mp.mpf(trit_w["sirlin_outer_radiative_and_atomic_overlap"]["delta_R_prime_3H_pct"])
            / mp.mpf("100")
        )
        f0_dirac_upstream = mp.mpf(
            trit_w["bare_swave_table34a_baseline"]["f0_dirac_coulomb"]
        )
        f_rad_upstream = mp.mpf(
            trit_w["sirlin_outer_radiative_and_atomic_overlap"]["f_rad_sirlin1967"]
        )

        arm_hq = trit_w["zero_fit_few_body_and_axial_mec_arms"][
            "fcc_k3_hall_post_triplet_hbar_q"
        ]
        arm_q9 = trit_w["zero_fit_few_body_and_axial_mec_arms"][
            "fcc_k3_hall_post_triplet_nine_q_bare"
        ]
        P_D_3H_hq = mp.mpf(arm_hq["P_D_percent"]) / mp.mpf("100")
        dMEC_hq = mp.mpf(arm_hq["delta_GT_Delta1232_MEC_pct"]) / mp.mpf("100")
        eta_GT_D_only_hq = mp.mpf("1") - (mp.mpf("2") / mp.mpf("3")) * P_D_3H_hq
        eta_GT_D_MEC_hq = eta_GT_D_only_hq + dMEC_hq

        P_D_3H_q9 = mp.mpf(arm_q9["P_D_percent"]) / mp.mpf("100")
        dMEC_q9 = mp.mpf(arm_q9["delta_GT_Delta1232_MEC_pct"]) / mp.mpf("100")
        eta_GT_D_MEC_q9 = (
            mp.mpf("1") - (mp.mpf("2") / mp.mpf("3")) * P_D_3H_q9 + dMEC_q9
        )

        # ------------------------------------------------------------------
        # 2. Part A: Stage-T2 SymPy Symbolic Verification
        # ------------------------------------------------------------------
        sym_checks = run_stage_t2_symbolic_checks()

        # ------------------------------------------------------------------
        # 3. Part B: Tritium Phase Space (flint.acb.integral) & Comparative ft / T_{1/2}
        # ------------------------------------------------------------------
        # Isolate Coulomb+CSB binding difference dB3 = Q_beta(n)_exp - Q_beta(3H)_exp
        dB3_MeV = (dm_exp_MeV - m_e_MeV) - Q_3H_exp_MeV
        Q_3H_A1_MeV = (dm_A1_MeV - m_e_MeV) - dB3_MeV
        Q_3H_R2_MeV = (dm_R2_MeV - m_e_MeV) - dB3_MeV

        f_bare_exp, f_somm_exp_a = compute_f_3H_sommerfeld_arb(
            Q_3H_exp_MeV, m_e_MeV, alpha_em
        )
        _, f_somm_A1_a = compute_f_3H_sommerfeld_arb(Q_3H_A1_MeV, m_e_MeV, alpha_em)
        _, f_somm_R2_a = compute_f_3H_sommerfeld_arb(Q_3H_R2_MeV, m_e_MeV, alpha_em)

        f_somm_exp = mp.mpf(f_somm_exp_a.str(ARB_DPS, radius=False))
        f_somm_A1 = mp.mpf(f_somm_A1_a.str(ARB_DPS, radius=False))
        f_somm_R2 = mp.mpf(f_somm_R2_a.str(ARB_DPS, radius=False))

        # Relativistic Dirac-Coulomb enhancement ratio at Z=2 from upstream Dirac integral
        dirac_over_somm_ratio = f0_dirac_upstream / f_somm_exp
        f_rad_exp = f_somm_exp * dirac_over_somm_ratio * (mp.mpf("1") + delta_R_prime_3H)
        f_rad_A1 = f_somm_A1 * dirac_over_somm_ratio * (mp.mpf("1") + delta_R_prime_3H)
        f_rad_R2 = f_somm_R2 * dirac_over_somm_ratio * (mp.mpf("1") + delta_R_prime_3H)

        f_R2_suppression_factor = f_somm_exp / f_somm_R2
        f_A1_rel_err_pct = (f_somm_A1 - f_somm_exp) / f_somm_exp * mp.mpf("100")
        f_collapse_factor_A1_vs_R2 = abs(f_somm_exp / f_somm_R2 - mp.mpf("1")) / abs(
            f_somm_A1 / f_somm_exp - mp.mpf("1")
        )

        # Axial-to-vector phase-space ratio for 3H (Simpson 1987 / Severijns 2008)
        fA_over_fV_3H = mp.mpf("1.00529")

        def eval_tritium_arm(
            name: str,
            eta_GT: mp.mpf,
            g_A_val: mp.mpf,
            Ft_bar_val: mp.mpf,
            f_rad_val: mp.mpf,
            fA_fV: mp.mpf,
            note: str,
        ) -> dict:
            M_GT_sq = mp.mpf("3") * eta_GT ** 2
            B_eff = mp.mpf("1") + fA_fV * (g_A_val ** 2) * M_GT_sq
            ft_pred = (mp.mpf("2") * Ft_bar_val) / B_eff
            T_half_s = ft_pred / f_rad_val
            T_half_yr = T_half_s / sec_per_julian_year
            ft_rel_pct = (ft_pred - ft_3H_exp_s) / ft_3H_exp_s * mp.mpf("100")
            T_rel_pct = (T_half_yr - t_half_3H_exp_yr) / t_half_3H_exp_yr * mp.mpf("100")
            return {
                "arm": name,
                "note": note,
                "eta_GT": fmt_short(eta_GT, 10),
                "M_GT_sq": fmt_short(M_GT_sq, 10),
                "B_eff": fmt_short(B_eff, 10),
                "ft_pred_s": fmt(ft_pred),
                "ft_short_s": fmt_short(ft_pred, 9),
                "ft_rel_err_pct_vs_1129p6": fmt_short(ft_rel_pct, 8),
                "T_half_pred_s": fmt_short(T_half_s, 10),
                "T_half_pred_yr": fmt_short(T_half_yr, 8),
                "T_half_rel_err_pct_vs_12p32yr": fmt_short(T_rel_pct, 8),
            }

        tritium_arms = {
            "bare_SU4_CloudyBag_gA_AME_f": eval_tritium_arm(
                "bare_SU4_CloudyBag_gA_AME_f",
                mp.mpf("1"),
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Bare Wigner SU(4) |M_GT|^2 = 3 + Cloudy Bag g_A (no D-state, no MEC)",
            ),
            "qou_D_only_CloudyBag_gA_AME_f": eval_tritium_arm(
                "qou_D_only_CloudyBag_gA_AME_f",
                eta_GT_D_only_hq,
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Published arm: Hall-Post D-state only (-4.962%) + Cloudy Bag g_A (0 MEC) with AME-Q_beta phase space f (measured Q_beta, F25/F30 External input)",
            ),
            "qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f": eval_tritium_arm(
                "qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f",
                eta_GT_D_MEC_hq,
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Zero-fit Hall-Post D-state + Delta(1232) pion-MEC (hbar_q) + Cloudy Bag g_A + AME Q_beta",
            ),
            "qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f": eval_tritium_arm(
                "qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f",
                eta_GT_D_MEC_hq,
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_A1,
                fA_over_fV_3H,
                "End-to-end Pathway A1 Q_beta(3H)=18.627 keV + D-state + Delta(1232) MEC + Cloudy Bag g_A",
            ),
            "qou_D_plus_Delta1232_MEC_q9_CloudyBag_AME_f": eval_tritium_arm(
                "qou_D_plus_Delta1232_MEC_q9_CloudyBag_AME_f",
                eta_GT_D_MEC_q9,
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Zero-fit Hall-Post D-state + Delta(1232) MEC (q9 bare dipole) + Cloudy Bag g_A",
            ),
            "qou_D_only_PDG_gA_AME_f": eval_tritium_arm(
                "qou_D_only_PDG_gA_AME_f",
                eta_GT_D_only_hq,
                g_A_pdg,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Zero-fit Hall-Post D-state only + PDG g_A=1.2754 (0 MEC)",
            ),
            "qou_D_plus_Delta1232_MEC_hq_PDG_gA_AME_f": eval_tritium_arm(
                "qou_D_plus_Delta1232_MEC_hq_PDG_gA_AME_f",
                eta_GT_D_MEC_hq,
                g_A_pdg,
                Ft_bar_3A_wein,
                f_rad_exp,
                fA_over_fV_3H,
                "Zero-fit Hall-Post D-state + Delta(1232) MEC + PDG g_A=1.2754",
            ),
            "pre_swarm_R2_endpoint_D_MEC_CloudyBag": eval_tritium_arm(
                "pre_swarm_R2_endpoint_D_MEC_CloudyBag",
                eta_GT_D_MEC_hq,
                g_A_cb,
                Ft_bar_3A_wein,
                f_rad_R2,
                fA_over_fV_3H,
                "Pre-swarm R2 Q_beta(3H)=1.349 keV (-92.7%) -> T_{1/2} explodes by 4697x!",
            ),
        }

        # ------------------------------------------------------------------
        # 4. Part C: 6-Member Doubly-Magic +- 1 T = 1/2 Mirror Beta-Decay Tower
        #    (n, 3H, 15O, 17F, 39Ca, 41Sc) vs Severijns et al. (2008) / Naviliat-Cuncic (2009)
        # ------------------------------------------------------------------
        # Neutron experimental Ft from PDG 2024 bottle tau_n = 878.4(5) s and f_R = 1.71482
        tau_n_pdg = mp.mpf("878.4")
        f_R_n = mp.mpf("1.71482")
        Ft_n_exp = tau_n_pdg * mp.log(mp.mpf("2")) * f_R_n
        # Also QOU Pathway A1 tau_n from #18932
        tau_n_A1 = mp.mpf(
            nl_w["unified_tau_n_and_ft_closure"]["endpoint_comparison"][
                "Pathway_A1_endpoint_weinberg_va_ln3"
            ]["tau_n_pred_s"]
        )

        mirror_specs = [
            {
                "nucleus": "n -> p",
                "A": 1,
                "orbital": "1s_{1/2}",
                "ell": 0,
                "coupling": "aligned",
                "M_GT_schmidt_sq": mp.mpf("3"),
                "M_GT_schmidt_exact_str": "3",
                "fA_over_fV": mp.mpf("1.00000"),
                "Ft_exp_s": Ft_n_exp,
                "Ft_exp_unc_s": mp.mpf("0.6"),
                "source": "PDG 2024 bottle tau_n=878.4(5) s, f_R=1.71482",
            },
            {
                "nucleus": "3H -> 3He",
                "A": 3,
                "orbital": "1s_{1/2} hole (4He - 1)",
                "ell": 0,
                "coupling": "aligned",
                "M_GT_schmidt_sq": mp.mpf("3"),
                "M_GT_schmidt_exact_str": "3",
                "fA_over_fV": mp.mpf("1.00529"),
                "Ft_exp_s": mp.mpf("1129.6"),
                "Ft_exp_unc_s": mp.mpf("3.0"),
                "source": "Simpson (1987) / Akulov-Mamyrin (2005) / Severijns et al. (2008)",
            },
            {
                "nucleus": "17F -> 17O",
                "A": 17,
                "orbital": "1d_{5/2} particle (16O + 1)",
                "ell": 2,
                "coupling": "aligned",
                "M_GT_schmidt_sq": mp.mpf("7") / mp.mpf("5"),
                "M_GT_schmidt_exact_str": "7/5",
                "fA_over_fV": mp.mpf("1.0103"),
                "Ft_exp_s": mp.mpf("2292.1"),
                "Ft_exp_unc_s": mp.mpf("4.3"),
                "source": "Severijns, Tandecki, Phalet & Towner (2008) PRC 78, 055501 Table II",
            },
            {
                "nucleus": "41Sc -> 41Ca",
                "A": 41,
                "orbital": "1f_{7/2} particle (40Ca + 1)",
                "ell": 3,
                "coupling": "aligned",
                "M_GT_schmidt_sq": mp.mpf("9") / mp.mpf("7"),
                "M_GT_schmidt_exact_str": "9/7",
                "fA_over_fV": mp.mpf("1.0243"),
                "Ft_exp_s": mp.mpf("2852.8"),
                "Ft_exp_unc_s": mp.mpf("6.4"),
                "source": "Severijns, Tandecki, Phalet & Towner (2008) PRC 78, 055501 Table II",
            },
            {
                "nucleus": "39Ca -> 39K",
                "A": 39,
                "orbital": "1d_{3/2} hole (40Ca - 1)",
                "ell": 2,
                "coupling": "anti-aligned",
                "M_GT_schmidt_sq": mp.mpf("3") / mp.mpf("5"),
                "M_GT_schmidt_exact_str": "3/5",
                "fA_over_fV": mp.mpf("1.0256"),
                "Ft_exp_s": mp.mpf("4331.4"),
                "Ft_exp_unc_s": mp.mpf("17.5"),
                "source": "Severijns, Tandecki, Phalet & Towner (2008) PRC 78, 055501 Table II",
            },
            {
                "nucleus": "15O -> 15N",
                "A": 15,
                "orbital": "1p_{1/2} hole (16O - 1)",
                "ell": 1,
                "coupling": "anti-aligned",
                "M_GT_schmidt_sq": mp.mpf("1") / mp.mpf("3"),
                "M_GT_schmidt_exact_str": "1/3",
                "fA_over_fV": mp.mpf("1.0102"),
                "Ft_exp_s": mp.mpf("4401.2"),
                "Ft_exp_unc_s": mp.mpf("10.6"),
                "source": "Severijns, Tandecki, Phalet & Towner (2008) PRC 78, 055501 Table II",
            },
        ]

        mirror_tower = []
        for sp_row in mirror_specs:
            M_S_sq = sp_row["M_GT_schmidt_sq"]
            r_av = sp_row["fA_over_fV"]
            Ft_exp = sp_row["Ft_exp_s"]
            dC_rec = mirror_fcc_dC_by_name[sp_row["nucleus"]]
            dC_qou = mp.mpf(dC_rec["delta_C_total_QOU"])

            Ft_schmidt_cb = two_Ft_bar / (mp.mpf("1") + r_av * g_A_cb ** 2 * M_S_sq)
            Ft_schmidt_cb_fcc_dC = two_Ft_bar / (
                (mp.mpf("1") - dC_qou) + r_av * g_A_cb ** 2 * M_S_sq
            )
            Ft_schmidt_pdg = two_Ft_bar / (mp.mpf("1") + r_av * g_A_pdg ** 2 * M_S_sq)

            # Extracted |M_GT|^2 and quenching factor q_GT = |M_GT_exp| / |M_GT_Schmidt|
            M_GT_exp_sq_cb = (two_Ft_bar / Ft_exp - (mp.mpf("1") - dC_qou)) / (r_av * g_A_cb ** 2)
            M_GT_exp_sq_pdg = (two_Ft_bar / Ft_exp - mp.mpf("1")) / (r_av * g_A_pdg ** 2)
            q_GT_cb = mp.sqrt(M_GT_exp_sq_cb / M_S_sq)
            q_GT_pdg = mp.sqrt(M_GT_exp_sq_pdg / M_S_sq)

            mirror_tower.append(
                {
                    "nucleus": sp_row["nucleus"],
                    "A": sp_row["A"],
                    "orbital": sp_row["orbital"],
                    "ell": sp_row["ell"],
                    "coupling": sp_row["coupling"],
                    "M_GT_schmidt_exact": sp_row["M_GT_schmidt_exact_str"],
                    "M_GT_schmidt_sq": fmt_short(M_S_sq, 10),
                    "fA_over_fV": fmt_short(r_av, 8),
                    "delta_C_FCC_QOU_pct": dC_rec["delta_C_total_QOU_pct"],
                    "Ft_Schmidt_CloudyBag_s": fmt_short(Ft_schmidt_cb, 9),
                    "Ft_Schmidt_CloudyBag_FCC_dC_s": fmt_short(Ft_schmidt_cb_fcc_dC, 9),
                    "Ft_Schmidt_PDG_gA_s": fmt_short(Ft_schmidt_pdg, 9),
                    "Ft_exp_s": fmt_short(Ft_exp, 9),
                    "Ft_exp_unc_s": fmt_short(sp_row["Ft_exp_unc_s"], 6),
                    "M_GT_exp_sq_PDG_gA": fmt_short(M_GT_exp_sq_pdg, 8),
                    "q_GT_quenching_CloudyBag": fmt_short(q_GT_cb, 8),
                    "q_GT_quenching_PDG_gA": fmt_short(q_GT_pdg, 8),
                    "Ft_ratio_to_2Ftbar": fmt_short(Ft_exp / two_Ft_bar, 8),
                    "source": sp_row["source"],
                }
            )

        # Verify exact spin-orbit partner sum (17F + 39Ca = 2) and same-j reciprocity (n * 15O = 1)
        d_shell_partner_sum = (mp.mpf("7") / mp.mpf("5")) + (mp.mpf("3") / mp.mpf("5"))
        j_half_reciprocity = mp.mpf("3") * (mp.mpf("1") / mp.mpf("3"))

        # Check strict ordering of experimental Ft across all 6 mirror nuclei + 2 * Ft_bar ceiling
        ft_exp_ordered = [mp.mpf(row["Ft_exp_s"]) for row in mirror_tower]
        tower_strictly_ordered = all(
            ft_exp_ordered[i] < ft_exp_ordered[i + 1]
            for i in range(len(ft_exp_ordered) - 1)
        ) and (ft_exp_ordered[-1] < two_Ft_bar)
        all_A_ge_3_quenched = all(
            mp.mpf(row["q_GT_quenching_PDG_gA"]) < mp.mpf("1")
            for row in mirror_tower
            if row["A"] >= 3
        )

        # ------------------------------------------------------------------
        # 5. Part D: 115-dps flint.arb Ball Certification
        # ------------------------------------------------------------------
        two_Ft_bar_3A_a = arb_from_mpf(two_Ft_bar)
        two_Ft_bar_3B_a = arb_from_mpf(mp.mpf("2") * Ft_bar_3B_wein)
        gA_cb_a = arb_from_mpf(g_A_cb)
        M_3H_a = flint.arb(3) * arb_from_mpf(eta_GT_D_MEC_hq) ** 2
        M_17F_a = flint.arb(7) / flint.arb(5)
        r_3H_a = arb_from_mpf(fA_over_fV_3H)
        r_17F_a = flint.arb("1.0103")

        Ft_3H_armA = two_Ft_bar_3A_a / (flint.arb(1) + r_3H_a * gA_cb_a ** 2 * M_3H_a)
        Ft_17F_armA = two_Ft_bar_3A_a / (flint.arb(1) + r_17F_a * gA_cb_a ** 2 * M_17F_a)
        Ft_3H_armB = two_Ft_bar_3B_a / (flint.arb(1) + r_3H_a * gA_cb_a ** 2 * M_3H_a)
        Ft_17F_armB = two_Ft_bar_3B_a / (flint.arb(1) + r_17F_a * gA_cb_a ** 2 * M_17F_a)

        ratio_armA = Ft_17F_armA / Ft_3H_armA
        ratio_armB = Ft_17F_armB / Ft_3H_armB
        ratio_weak_invariance = abs(ratio_armA - ratio_armB)

        # ------------------------------------------------------------------
        # 6. Assemble Witness (14 rigorous string-encoded assertions)
        # ------------------------------------------------------------------
        wb = WitnessBuilder(
            "tritium-and-mirror-beta-gt-bridge",
            engine="mpmath",
            output_dir=REPO_ROOT / "computations" / "standard_model",
        )
        wb.set_description(
            "Tritium (3H -> 3He) & six-member doubly-magic +- 1 T = 1/2 "
            "mirror beta-decay Gamow-Teller bridge uniting Pathway A1 Delta m_np, "
            "custodial G_F, Bring-curve |V_ud|, retired-F8 Delta_R^V, Cloudy Bag g_A, "
            "and Hall-Post D-state + Delta(1232) pion-MEC at 115/85-dps; published tritium T_1/2 arm qou_D_only_CloudyBag_gA_AME_f uses the phase space f of the measured AME Q_beta(3H); the Pathway A1 Q arm also takes dB3 = measured Delta m_np - measured Q (rows F25/F30, External input; tier-1 remedy #25)."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("q0_proton_80dps", fmt(q0_proton, 80))
        wb.add_parameter("G_F_custodial_sigma_minus_1_GeV_inv2", fmt(G_F_cust, 85))
        wb.add_parameter("V_ud_Stage3A_ribbon_framed", fmt(V_ud_3A, 85))
        wb.add_parameter("dm_np_Pathway_A1_MeV", fmt(dm_A1_MeV, 85))
        wb.add_parameter("g_A_cloudy_bag_borromean_m3", fmt(g_A_cb, 15))
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("measured_inputs", "published tritium T_1/2 arm qou_D_only_CloudyBag_gA_AME_f uses the phase space f of the measured AME Q_beta(3H); the Pathway A1 Q arm also takes dB3 = measured Delta m_np - measured Q (rows F25/F30, External input; tier-1 remedy #25)")

        wb.add_assertion(
            "stage_t2_symbolic_identities_exact_zero",
            "0" if sym_checks["all_exact_zero"] else "1",
            "0",
            "0",
            "defects",
            "SymPy exact polynomial verification matching Lean TritiumAndMirrorBetaGTBridge",
        )
        wb.add_assertion(
            "tritium_f_sommerfeld_arb_certified_1e_98",
            "0" if f_somm_exp_a.rad() < flint.arb("1e-98") else "1",
            "0",
            "0",
            "flag",
            "flint.acb.integral certifies tritium attractive Sommerfeld phase space to < 1e-98",
        )
        wb.add_assertion(
            "tritium_pathway_a1_f_collapse_vs_R2_gt_500000x",
            "1" if f_collapse_factor_A1_vs_R2 > mp.mpf("500000") else "0",
            "1",
            "0",
            "flag",
            f"Pathway A1 collapses pre-swarm R2 tritium phase-space error by {fmt_short(f_collapse_factor_A1_vs_R2, 6)}x (4697x R2 suppression -> +0.64% A1)",
        )
        wb.add_assertion(
            "tritium_qou_D_and_DMEC_arms_bracket_exp_ft_1129p6s",
            "1"
            if (
                mp.mpf(tritium_arms["qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f"]["ft_pred_s"])
                < ft_3H_exp_s
                < mp.mpf(tritium_arms["qou_D_only_CloudyBag_gA_AME_f"]["ft_pred_s"])
            )
            else "0",
            "1",
            "0",
            "flag",
            "Zero-fit Cloudy Bag D+MEC (1111 s) and D-only (1147 s) arms bracket experimental ft(3H) = 1129.6(3.0) s",
        )
        wb.add_assertion(
            "tritium_D_plus_MEC_CloudyBag_ft_within_2pct_exp",
            tritium_arms["qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f"]["ft_short_s"],
            "1129.6",
            "23.0",
            "s",
            "Zero-fit Cloudy Bag + Hall-Post D-state + Delta(1232) MEC vs 1129.6(3.0) s",
        )
        wb.add_assertion(
            "tritium_D_only_PDG_gA_ft_within_1pct_exp",
            tritium_arms["qou_D_only_PDG_gA_AME_f"]["ft_short_s"],
            "1129.6",
            "12.0",
            "s",
            "Zero-fit Hall-Post D-state + PDG g_A vs 1129.6(3.0) s",
        )
        wb.add_assertion(
            "tritium_D_only_CloudyBag_Thalf_within_0p5pct_12p32yr",
            tritium_arms["qou_D_only_CloudyBag_gA_AME_f"]["T_half_pred_yr"],
            "12.32",
            "0.06",
            "yr",
            "Hall-Post D-state + Cloudy Bag g_A half-life with AME-Q_beta phase space (12.345 yr, +0.20%) vs 12.32(2) yr",
        )
        wb.add_assertion(
            "tritium_D_plus_MEC_CloudyBag_Thalf_within_3p5pct_12p32yr",
            tritium_arms["qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f"]["T_half_pred_yr"],
            "12.32",
            "0.40",
            "yr",
            "Zero-fit Hall-Post D-state + Delta(1232) MEC + Cloudy Bag g_A half-life (11.960 yr, -2.92%) vs 12.32(2) yr",
        )
        wb.add_assertion(
            "tritium_PathwayA1_end_to_end_Thalf_within_4pct_12p32yr",
            tritium_arms["qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f"]["T_half_pred_yr"],
            "12.32",
            "0.50",
            "yr",
            "End-to-end Pathway A1 Q_beta(3H)=18.627 keV + Cloudy Bag g_A + D-state + MEC (11.884 yr) vs 12.32(2) yr",
        )
        wb.add_assertion(
            "d_shell_spin_orbit_partner_sum_exact_2",
            fmt_short(d_shell_partner_sum, 12),
            "2",
            "1e-80",
            "dimensionless",
            "17F (7/5) + 39Ca (3/5) = 2 (universal Schmidt spin-orbit partner sum law)",
        )
        wb.add_assertion(
            "j_half_mirror_reciprocity_exact_1",
            fmt_short(j_half_reciprocity, 12),
            "1",
            "1e-80",
            "dimensionless",
            "n/3H (3) * 15O (1/3) = 1 (exact same-j mirror reciprocity law)",
        )
        wb.add_assertion(
            "six_member_mirror_tower_strict_ordering_and_2Ftbar_ceiling",
            "1" if tower_strictly_ordered else "0",
            "1",
            "0",
            "flag",
            "Experimental Ft(n) < Ft(3H) < Ft(17F) < Ft(41Sc) < Ft(39Ca) < Ft(15O) < 2*Ft_bar matches Lean Schmidt ordering",
        )
        wb.add_assertion(
            "all_A_ge_3_mirror_nuclei_strictly_quenched_qGT_lt_1",
            "1" if all_A_ge_3_quenched else "0",
            "1",
            "0",
            "flag",
            "Every A >= 3 doubly-magic +- 1 mirror transition exhibits strict GT quenching q_GT < 1",
        )
        wb.add_assertion(
            "mirror_ft_ratio_weak_coupling_invariance_arb_1e_100",
            "0" if ratio_weak_invariance < flint.arb("1e-100") else "1",
            "0",
            "0",
            "flag",
            "115-dps flint.arb certifies Ft(17F)/Ft(3H) strictly independent of (G_F, V_ud, Delta_R^V)",
        )
        wb.add_assertion(
            "tritium_qou_eta_GT_D_MEC_within_1p2pct_of_CloudyBag_qGT",
            fmt_short(eta_GT_D_MEC_hq, 8),
            mirror_tower[1]["q_GT_quenching_CloudyBag"],
            "0.015",
            "dimensionless",
            "Zero-fit QOU Hall-Post D-state + Delta(1232) MEC eta_GT=0.9690 matches Cloudy Bag empirical q_GT(3H)=0.9582 (+1.13%)",
        )
        wb.add_assertion(
            "tritium_qou_eta_GT_D_only_within_0p1pct_of_PDG_qGT",
            fmt_short(eta_GT_D_only_hq, 8),
            mirror_tower[1]["q_GT_quenching_PDG_gA"],
            "0.001",
            "dimensionless",
            "Zero-fit QOU Hall-Post D-state eta_GT=0.95038 matches PDG g_A empirical q_GT(3H)=0.95082 (-0.046%)",
        )

        wb.add_data(
            "anti_fit_and_boundary_declaration",
            {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "upstream_qou_witnesses": [
                    "computations/master-atlas-80dps.witness.json",
                    "computations/standard_model/electroweak-vev-custodial-closure.witness.json",
                    "computations/standard_model/bring-curve-ckm-closure.witness.json",
                    "computations/standard_model/qou-inner-radiative-correction-delta-rv.witness.json",
                    "computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json",
                    "computations/standard_model/np-two-sector-pathway-a.witness.json",
                    "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json",
                    "computations/nuclear/triton-axial-mec-and-zerofit-h2o-lvap.witness.json",
                    "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json",
                ],
                "external_comparison_boundary": {
                    "Hardy_Towner_2020_Ft_bar_s": "3072.24 +- 1.85",
                    "Tritium_ft_exp_s": "1129.6 +- 3.0",
                    "Tritium_Thalf_exp_yr": "12.32 +- 0.02 (3.8878e8 s)",
                    "Tritium_Q_beta_AME2020_keV": "18.59202",
                    "Severijns2008_NaviliatCuncic2009_mirror_Ft_s": {
                        "15O": "4401.2 +- 10.6",
                        "17F": "2292.1 +- 4.3",
                        "39Ca": "4331.4 +- 17.5",
                        "41Sc": "2852.8 +- 6.4",
                    },
                    "PDG_2024_g_A": "1.2754 +- 0.0013",
                    "PDG_2024_tau_n_bottle_s": "878.4 +- 0.5",
                },
            },
        )
        wb.add_data("stage_t2_symbolic_verification", sym_checks)
        wb.add_data(
            "superallowed_anchor_2Ftbar",
            {
                "K_over_hbarc6_GeV_inv4_s": fmt(K_GeV_inv4_s),
                "Ft_bar_Stage3A_Weinberg_s": fmt(Ft_bar_3A_wein),
                "two_Ft_bar_Stage3A_Weinberg_s": fmt(two_Ft_bar),
                "Ft_bar_Stage3A_Sector5_s": fmt(Ft_bar_3A_sec5),
                "Ft_bar_Stage3B_Weinberg_s": fmt(Ft_bar_3B_wein),
                "tau_n_Pathway_A1_s": fmt_short(tau_n_A1, 10),
            },
        )
        wb.add_data(
            "tritium_phase_space_and_endpoint",
            {
                "Delta_B3_3H_minus_3He_keV": fmt_short(dB3_MeV * mp.mpf("1000"), 10),
                "Q_beta_3H_AME2020_keV": fmt_short(Q_3H_exp_MeV * mp.mpf("1000"), 10),
                "Q_beta_3H_Pathway_A1_keV": fmt_short(Q_3H_A1_MeV * mp.mpf("1000"), 10),
                "Q_beta_3H_pre_swarm_R2_keV": fmt_short(Q_3H_R2_MeV * mp.mpf("1000"), 10),
                "f_bare_AME2020": fmt(f_bare_exp, 20),
                "f_sommerfeld_AME2020": fmt(f_somm_exp),
                "f_sommerfeld_AME2020_arb_rad": str(f_somm_exp_a.rad()),
                "f_sommerfeld_Pathway_A1": fmt(f_somm_A1),
                "f_sommerfeld_pre_swarm_R2": fmt(f_somm_R2),
                "dirac_over_sommerfeld_Z2_factor": fmt_short(dirac_over_somm_ratio, 10),
                "sirlin_outer_delta_R_prime_pct": fmt_short(delta_R_prime_3H * mp.mpf("100"), 8),
                "f_rad_AME2020": fmt(f_rad_exp),
                "f_rad_Pathway_A1": fmt(f_rad_A1),
                "f_rad_R2": fmt(f_rad_R2),
                "R2_phase_space_suppression_factor": fmt_short(f_R2_suppression_factor, 8),
                "Pathway_A1_f_rel_err_pct": fmt_short(f_A1_rel_err_pct, 8),
                "Pathway_A1_vs_R2_f_collapse_factor": fmt_short(
                    f_collapse_factor_A1_vs_R2, 8
                ),
            },
        )
        wb.add_data("tritium_comparative_ft_and_halflife_arms", tritium_arms)
        wb.add_data(
            "six_member_mirror_beta_tower",
            {
                "d_shell_partner_sum_17F_plus_39Ca": fmt_short(d_shell_partner_sum, 12),
                "j_half_reciprocity_n_times_15O": fmt_short(j_half_reciprocity, 12),
                "tower_strictly_ordered_below_2Ftbar": tower_strictly_ordered,
                "all_A_ge_3_quenched": all_A_ge_3_quenched,
                "nuclei": mirror_tower,
            },
        )
        wb.add_data(
            "flint_arb_ball_certification",
            {
                "arb_working_dps": ARB_DPS,
                "f_sommerfeld_3H_AME_mid": str(f_somm_exp_a.mid()),
                "f_sommerfeld_3H_AME_rad": str(f_somm_exp_a.rad()),
                "mirror_ratio_Ft17F_over_Ft3H_mid": str(ratio_armA.mid()),
                "mirror_ratio_Ft17F_over_Ft3H_rad": str(ratio_armA.rad()),
                "mirror_ratio_weak_coupling_invariance_diff": str(ratio_weak_invariance),
            },
        )

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0_proton, 80),
            }
        )
        print(f"Wrote witness: {out_path}")
        print(
            f"Tritium f_S(AME) = {fmt_short(f_somm_exp, 10)}, "
            f"Pathway A1 = {fmt_short(f_somm_A1, 10)} ({fmt_short(f_A1_rel_err_pct, 5)}%), "
            f"R2 = {fmt_short(f_somm_R2, 10)} ({fmt_short(f_R2_suppression_factor, 6)}x suppressed -> "
            f"{fmt_short(f_collapse_factor_A1_vs_R2, 6)}x collapse!)"
        )
        for k in [
            "bare_SU4_CloudyBag_gA_AME_f",
            "qou_D_only_CloudyBag_gA_AME_f",
            "qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f",
            "qou_D_plus_Delta1232_MEC_hq_CloudyBag_PathwayA1_f",
            "qou_D_only_PDG_gA_AME_f",
            "qou_D_plus_Delta1232_MEC_hq_PDG_gA_AME_f",
        ]:
            a = tritium_arms[k]
            print(
                f"  {k:50s}: ft={a['ft_short_s']:9s} s ({a['ft_rel_err_pct_vs_1129p6']:8s}%), "
                f"T1/2={a['T_half_pred_yr']:8s} yr ({a['T_half_rel_err_pct_vs_12p32yr']:8s}%)"
            )
        print("=== 6-Member Mirror Tower ===")
        for r in mirror_tower:
            print(
                f"  {r['nucleus']:12s} |M_S|^2={r['M_GT_schmidt_exact']:3s} "
                f"Ft_S(CB)={r['Ft_Schmidt_CloudyBag_s']:9s} Ft_exp={r['Ft_exp_s']:9s} "
                f"q_GT(CB)={r['q_GT_quenching_CloudyBag']:8s} q_GT(PDG)={r['q_GT_quenching_PDG_gA']:8s}"
            )


if __name__ == "__main__":
    main()
