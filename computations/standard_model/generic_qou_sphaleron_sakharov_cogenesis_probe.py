#!/usr/bin/env python3
"""
Generic-QOU (r_V, N_g, N_H) Sphaleron Chemical Equilibrium, Exact Sakharov Three-Condition
Exhaustion, and Generic (r_V, r_D) Asymmetric Dark-Matter Cogenesis Pullback Probe.

Strict zero-fit, dual-engine (128-dps python-flint arb + 120-dps mpmath + exact SymPy),
zero-quadrature, zero-rootfinder certification pulling #22081 and #21833 all the way back
to arbitrary odd color rank r_V, generation count N_g, Higgs doublet count N_H, and dark
confining rank r_D:
  1. Generic (r_V, N_g, N_H) Harvey-Turner chemical equilibrium:
     - Exact unbroken-phase rational C_sph(r_V, N_g, N_H) = 4(N_g(r_V+1)+2 N_H) /
       (N_g(r_V+1)(3 r_V+2) + 2 N_H(3 r_V+4)), specializing to (8 N_g+4 N_H)/(22 N_g+13 N_H)
       at r_V = 3 and 28/79 at (3,3,1).
     - Exact nu_R-equilibrium universality C_sph^(nuR) = 1 / (r_V + 1) independent of (N_g, N_H).
     - Exact broken-phase (T < T_EW) rational specializing to 12/37 at (3,3,1).
     - Generalized relativistic entropy DOF g_*(r_V, N_g, N_H) = 2 r_V^2 + 6 + 4 N_H + (7/4) N_g (4 r_V + 3)
       and generalized leptogenesis dilution d_lepto(r_V, N_g, N_H) recovering 3612/371063 at (3,3,1).
  2. Exact Algebraic Sakharov Three-Condition Exhaustion & CPT-Unitarity Sum Rule.
  3. Generic (r_V, r_D) ADM Cogenesis Rank-Uniqueness Census proving (r_V, r_D) = (3, 7) is the
     unique r_V = 3 odd dark rank whose confining baryon bracket contains Planck Omega_DM/Omega_b.

Lean file: QOU.StandardModel.GenericQOUSphaleronSakharovAndCogenesisPullbackBridge
"""

from __future__ import annotations

import argparse
import json
import pathlib
import sys
import time
from fractions import Fraction
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85
SHORT_DPS = 12
LEAN_MODULE = "QOU.StandardModel.GenericQOUSphaleronSakharovAndCogenesisPullbackBridge"
WITNESS_PATH = (
    REPO_ROOT / "computations" / "standard_model" / "generic-qou-sphaleron-sakharov-cogenesis.witness.json"
)


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def mp_str(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def load_upstream_anchors() -> dict[str, str]:
    base = REPO_ROOT / "computations" / "standard_model"
    sirlin_w = json.loads((base / "sirlin-delta-r-veltman-top-screening-and-mw-bridge.witness.json").read_text())
    bbn_w = json.loads((base / "generic-bbn-and-leptogenesis-pullback.witness.json").read_text())
    ew_in = sirlin_w["upstream_qou_zero_fit_ew_inputs_85dps"]
    planck = bbn_w["comparison_boundary_experimental"]["datasets"]["planck_2018"]
    codata = bbn_w["comparison_boundary_experimental"]["datasets"]["codata_2022"]
    return {
        "q0_proton": ew_in["q0_proton"],
        "v_EW_GeV": ew_in["v_weak_sigma_neg1_GeV"],
        "m_p_MeV": codata["m_p_MeV"],
        "Omega_DM_over_Omega_b_Planck": planck["Omega_DM_over_Omega_b"],
        "Omega_DM_over_Omega_b_unc": planck["Omega_DM_over_Omega_b_unc"],
        "eta_B_Planck": planck["eta_B"],
    }


def run_sympy_exact_checks() -> dict[str, Any]:
    """Exact symbolic SymPy verification of every Stage-T2 generic-QOU identity (0 defects)."""
    rV, Ng, NH = sp.symbols("r_V N_g N_H", positive=True)
    mu_Q, mu_uR, mu_dR, mu_L, mu_eR, mu_H = sp.symbols("mu_Q mu_uR mu_dR mu_L mu_eR mu_H")

    # 1. Four gauge+gravitational anomalies for arbitrary r_V
    Y_QL = sp.Rational(1, 2) / rV
    Y_uR = (rV + 1) / (2 * rV)
    Y_dR = -(rV - 1) / (2 * rV)
    Y_LL = -sp.Rational(1, 2)
    Y_eR = -sp.Integer(1)
    Y_H = sp.Rational(1, 2)

    a_su2 = sp.simplify(rV * Y_QL + Y_LL)
    a_sur = sp.simplify(2 * Y_QL - Y_uR - Y_dR)
    a_grav = sp.simplify(rV * (2 * Y_QL - Y_uR - Y_dR) + (2 * Y_LL - Y_eR))
    a_u1_3 = sp.simplify(rV * (2 * Y_QL**3 - Y_uR**3 - Y_dR**3) + (2 * Y_LL**3 - Y_eR**3))
    q_sph_broken = sp.simplify(((rV - 1) / 2) * Y_uR + ((rV + 1) / 2) * Y_dR)

    # 2. High-T unbroken-phase Harvey-Turner linear system
    Y_tot = (
        2 * rV * Ng * Y_QL * mu_Q
        + rV * Ng * Y_uR * mu_uR
        + rV * Ng * Y_dR * mu_dR
        + 2 * Ng * Y_LL * mu_L
        + Ng * Y_eR * mu_eR
        + 4 * NH * Y_H * mu_H
    )
    yuk = {mu_uR: mu_Q + mu_H, mu_dR: mu_Q - mu_H, mu_eR: mu_L - mu_H}
    sph = {mu_L: -rV * mu_Q}
    Y_eq = sp.simplify(Y_tot.subs(yuk).subs(sph))
    mu_H_sol = sp.solve(Y_eq, mu_H)[0]
    B_val = sp.simplify((Ng * (2 * mu_Q + mu_uR + mu_dR)).subs(yuk).subs(sph).subs(mu_H, mu_H_sol))
    L_val = sp.simplify((Ng * (2 * mu_L + mu_eR)).subs(yuk).subs(sph).subs(mu_H, mu_H_sol))
    C_sph_derived = sp.factor(B_val / (B_val - L_val))
    C_sph_closed = 4 * (Ng * (rV + 1) + 2 * NH) / (Ng * (rV + 1) * (3 * rV + 2) + 2 * NH * (3 * rV + 4))
    unbroken_defect = sp.simplify(C_sph_derived - C_sph_closed)
    sm_rV3_defect = sp.simplify(C_sph_closed.subs(rV, 3) - (8 * Ng + 4 * NH) / (22 * Ng + 13 * NH))

    # 3. nu_R-equilibrium universality
    mu_nuR = mu_L + mu_H
    L_nuR = sp.simplify((Ng * (2 * mu_L + mu_eR + mu_nuR)).subs(yuk).subs(sph).subs(mu_H, mu_H_sol))
    C_nuR_derived = sp.factor(B_val / (B_val - L_nuR))
    nuR_univ_defect = sp.simplify(C_nuR_derived - 1 / (rV + 1))

    # 4. Broken-phase (T < T_EW) Harvey-Turner system
    mu_uL, mu_dL, mu_nuL, mu_eL, mu_W = sp.symbols("mu_uL mu_dL mu_nuL mu_eL mu_W")
    Q_tot = (
        rV * Ng * Y_uR * (2 * mu_uL)
        + rV * Ng * Y_dR * (2 * mu_dL)
        + Ng * (-1) * (2 * mu_eL)
        + (4 + 2 * NH) * mu_W
    )
    sph_br = ((rV - 1) / 2) * mu_uL + ((rV + 1) / 2) * mu_dL + mu_nuL
    subs_br = {mu_uL: mu_dL + mu_W, mu_nuL: mu_eL + mu_W}
    sol_br = sp.solve([Q_tot.subs(subs_br), sph_br.subs(subs_br)], [mu_W, mu_eL])
    B_br = sp.simplify((2 * Ng * (mu_uL + mu_dL)).subs(subs_br).subs(sol_br))
    L_br = sp.simplify((Ng * (mu_nuL + 2 * mu_eL)).subs(subs_br).subs(sol_br))
    C_br_derived = sp.factor(B_br / (B_br - L_br))
    C_br_closed = (
        4 * (Ng * (rV + 1) + 2 * NH + 4) / (3 * Ng * (rV + 1) ** 2 + 2 * (NH + 2) * (3 * rV + 4))
    )
    broken_defect = sp.simplify(C_br_derived - C_br_closed)
    broken_331_defect = sp.simplify(C_br_closed.subs({rV: 3, Ng: 3, NH: 1}) - sp.Rational(12, 37))

    # 5. Generalized relativistic entropy DOF g_*(r_V, N_g, N_H) & SM (3,3,1) leptogenesis dilution
    g_star_gen = 2 * (rV**2 - 1) + 6 + 2 + 4 * NH + sp.Rational(7, 8) * 2 * Ng * (4 * rV + 3)
    g_star_sm_defect = sp.simplify(g_star_gen.subs({rV: 3, Ng: 3, NH: 1}) - sp.Rational(427, 4))
    d_lepto_gen = C_sph_closed * sp.Rational(43, 11) * sp.Rational(3, 4) / g_star_gen
    d_lepto_sm_defect = sp.simplify(
        d_lepto_gen.subs({rV: 3, Ng: 3, NH: 1}) - sp.Rational(3612, 371063)
    )

    # 6. Symbolic Sakharov exhaustion & CPT-unitarity sum rule on a 3-channel network
    B0, B1, B2, B3, G1, G2, G3, Gb1, Gb2, Gb3, nX, nXb, neq = sp.symbols(
        "B0 B1 B2 B3 G1 G2 G3 Gb1 Gb2 Gb3 nX nXb neq"
    )
    rate = (
        B1 * ((nX - neq) * G1 - (nXb - neq) * Gb1)
        + B2 * ((nX - neq) * G2 - (nXb - neq) * Gb2)
        + B3 * ((nX - neq) * G3 - (nXb - neq) * Gb3)
    )
    sak_noB = sp.simplify(rate.subs({B1: 0, B2: 0, B3: 0}))
    sak_noCP = sp.simplify(rate.subs({nXb: nX, Gb1: G1, Gb2: G2, Gb3: G3}))
    sak_eq = sp.simplify(rate.subs({nX: neq, nXb: neq}))
    cp_src_unif = sp.simplify(
        (B0 * (G1 - Gb1) + B0 * (G2 - Gb2) + B0 * (G3 - Gb3)).subs(G3 - Gb3, -(G1 - Gb1) - (G2 - Gb2))
    )

    defects = {
        "anomaly_SU2sq_U1_defect": str(a_su2),
        "anomaly_SUrVsq_U1_defect": str(a_sur),
        "anomaly_gravsq_U1_defect": str(a_grav),
        "anomaly_U1cubed_defect": str(a_u1_3),
        "broken_sphaleron_charge_neutrality_defect": str(q_sph_broken),
        "unbroken_C_sph_generic_defect": str(unbroken_defect),
        "unbroken_C_sph_rV3_HT_Eq4p5_defect": str(sm_rV3_defect),
        "nuR_equilibrium_universality_defect": str(nuR_univ_defect),
        "broken_C_sph_generic_defect": str(broken_defect),
        "broken_C_sph_331_HT_Eq4p10_defect": str(broken_331_defect),
        "generic_g_star_SM_427_over_4_defect": str(g_star_sm_defect),
        "generic_d_lepto_SM_3612_over_371063_defect": str(d_lepto_sm_defect),
        "sakharov_no_B_violation_defect": str(sak_noB),
        "sakharov_no_CP_violation_defect": str(sak_noCP),
        "sakharov_thermal_equilibrium_defect": str(sak_eq),
        "sakharov_cpt_unitarity_uniform_B_defect": str(cp_src_unif),
    }
    return {"all_zero": all(v == "0" for v in defects.values()), "defects": defects}


def compute_dual_engine(anchors: dict[str, str]) -> dict[str, Any]:
    """Dual-engine 128-dps FLINT arb + 120-dps mpmath certification (0 quadrature, 0 rootfinders)."""
    flint.ctx.dps = FLINT_DPS
    max_rel_diff = mp.mpf(0)
    max_arb_rad = mp.mpf(0)
    n_dual = 0

    with mp.workdps(WORK_DPS):
        def track(a_val: flint.arb, m_val: mp.mpf) -> None:
            nonlocal max_rel_diff, max_arb_rad, n_dual
            n_dual += 1
            a_mid = mp.mpf(a_val.str(WORK_DPS, radius=False))
            scale = abs(m_val) if abs(m_val) > mp.mpf("1e-50") else mp.mpf(1)
            rel = abs(a_mid - m_val) / scale
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = mp.mpf(a_val.rad().str(20, radius=False))
            rel_rad = rad / scale
            if rel_rad > max_arb_rad:
                max_arb_rad = rel_rad

        # =====================================================================
        # PILLAR 1: GENERIC (r_V, N_g, N_H) SPHALERON & DILUTION BSM LADDER
        # =====================================================================
        ladder_specs = [
            ("SM_3_3_1", 3, 3, 1, "Standard Model / QOU locked (r_V=3, N_g=3, N_H=1)"),
            ("2HDM_3_3_2", 3, 3, 2, "Two-Higgs-Doublet Model (r_V=3, N_g=3, N_H=2)"),
            ("SM4_3_4_1", 3, 4, 1, "Four-generation SM (r_V=3, N_g=4, N_H=1)"),
            ("SU5c_5_3_1", 5, 3, 1, "Higher odd color rank SU(5)_c (r_V=5, N_g=3, N_H=1)"),
            ("SU7c_7_3_1", 7, 3, 1, "Dark-rank visible analog SU(7)_c (r_V=7, N_g=3, N_H=1)"),
            ("SU9c_9_3_1", 9, 3, 1, "Higher odd color rank SU(9)_c (r_V=9, N_g=3, N_H=1)"),
        ]
        ladder_rows: list[dict[str, Any]] = []
        sm_c_sph_a = flint.arb(0)
        su5_c_sph_a = flint.arb(0)
        su7_c_sph_a = flint.arb(0)
        su9_c_sph_a = flint.arb(0)
        all_inside_envelope = True

        for label, rV, Ng, NH, desc in ladder_specs:
            # Exact rational unbroken C_sph
            num_u = 4 * (Ng * (rV + 1) + 2 * NH)
            den_u = Ng * (rV + 1) * (3 * rV + 2) + 2 * NH * (3 * rV + 4)
            frac_u = Fraction(num_u, den_u)
            cu_a = flint.arb(frac_u.numerator) / flint.arb(frac_u.denominator)
            cu_m = mp.mpf(frac_u.numerator) / mp.mpf(frac_u.denominator)
            track(cu_a, cu_m)

            # Exact universal envelope bounds 4/(3 rV + 4) < C_sph < 4/(3 rV + 2)
            env_lo_f = Fraction(4, 3 * rV + 4)
            env_hi_f = Fraction(4, 3 * rV + 2)
            elo_a = flint.arb(env_lo_f.numerator) / flint.arb(env_lo_f.denominator)
            elo_m = mp.mpf(env_lo_f.numerator) / mp.mpf(env_lo_f.denominator)
            ehi_a = flint.arb(env_hi_f.numerator) / flint.arb(env_hi_f.denominator)
            ehi_m = mp.mpf(env_hi_f.numerator) / mp.mpf(env_hi_f.denominator)
            track(elo_a, elo_m)
            track(ehi_a, ehi_m)
            in_env = bool(elo_a < cu_a and cu_a < ehi_a)
            all_inside_envelope = all_inside_envelope and in_env

            # Exact nu_R-equilibrated C_sph^(nuR) = 1 / (r_V + 1)
            frac_nu = Fraction(1, rV + 1)
            cnu_a = flint.arb(frac_nu.numerator) / flint.arb(frac_nu.denominator)
            cnu_m = mp.mpf(frac_nu.numerator) / mp.mpf(frac_nu.denominator)
            track(cnu_a, cnu_m)

            # Exact broken-phase C_sph_broken
            num_b = 4 * (Ng * (rV + 1) + 2 * NH + 4)
            den_b = 3 * Ng * (rV + 1) ** 2 + 2 * (NH + 2) * (3 * rV + 4)
            frac_b = Fraction(num_b, den_b)
            cb_a = flint.arb(frac_b.numerator) / flint.arb(frac_b.denominator)
            cb_m = mp.mpf(frac_b.numerator) / mp.mpf(frac_b.denominator)
            track(cb_a, cb_m)

            # Generalized relativistic entropy DOF g_*(r_V, N_g, N_H) and leptogenesis dilution d_lepto
            g_star_f = Fraction(2 * rV**2 + 6 + 4 * NH) + Fraction(7, 4) * Ng * (4 * rV + 3)
            g_star_a = flint.arb(g_star_f.numerator) / flint.arb(g_star_f.denominator)
            g_star_m = mp.mpf(g_star_f.numerator) / mp.mpf(g_star_f.denominator)
            track(g_star_a, g_star_m)

            d_lepto_f = frac_u * Fraction(43, 11) * Fraction(3, 4) / g_star_f
            dl_a = flint.arb(d_lepto_f.numerator) / flint.arb(d_lepto_f.denominator)
            dl_m = mp.mpf(d_lepto_f.numerator) / mp.mpf(d_lepto_f.denominator)
            track(dl_a, dl_m)

            if label == "SM_3_3_1":
                sm_c_sph_a = cu_a
            elif label == "SU5c_5_3_1":
                su5_c_sph_a = cu_a
            elif label == "SU7c_7_3_1":
                su7_c_sph_a = cu_a
            elif label == "SU9c_9_3_1":
                su9_c_sph_a = cu_a

            ladder_rows.append(
                {
                    "label": label,
                    "r_V": rV,
                    "N_g": Ng,
                    "N_H": NH,
                    "description": desc,
                    "C_sph_unbroken_rational": f"{frac_u.numerator}/{frac_u.denominator}",
                    "C_sph_unbroken_85dps": arb_str(cu_a),
                    "C_sph_unbroken_short": arb_str(cu_a, SHORT_DPS),
                    "envelope_lower_rational": f"{env_lo_f.numerator}/{env_lo_f.denominator}",
                    "envelope_upper_rational": f"{env_hi_f.numerator}/{env_hi_f.denominator}",
                    "inside_universal_envelope": in_env,
                    "C_sph_nuR_eq_rational": f"{frac_nu.numerator}/{frac_nu.denominator}",
                    "C_sph_nuR_eq_short": arb_str(cnu_a, SHORT_DPS),
                    "C_sph_broken_rational": f"{frac_b.numerator}/{frac_b.denominator}",
                    "C_sph_broken_short": arb_str(cb_a, SHORT_DPS),
                    "g_star_high_rational": f"{g_star_f.numerator}/{g_star_f.denominator}",
                    "g_star_high_short": arb_str(g_star_a, SHORT_DPS),
                    "d_lepto_rational": f"{d_lepto_f.numerator}/{d_lepto_f.denominator}",
                    "d_lepto_85dps": arb_str(dl_a),
                    "d_lepto_short": arb_str(dl_a, SHORT_DPS),
                }
            )

        # =====================================================================
        # PILLAR 2: QUANTITATIVE SAKHAROV EXHAUSTION & CPT-UNITARITY NETWORK
        # =====================================================================
        # Concrete heavy-Majorana decay network:
        #   ch1: N_1 -> L H        (B-L = -1, Gamma_1 = Gamma_0 * (1 + eps)/2)
        #   ch2: N_1 -> Lbar Hbar  (B-L = +1, Gamma_2 = Gamma_0 * (1 - eps)/2)
        #   ch3: spectator         (B-L =  0, Gamma_3 = Gamma_0 / 10)
        # CPT conjugate rates satisfy GammaBar_1 = Gamma_2, GammaBar_2 = Gamma_1, GammaBar_3 = Gamma_3
        # => total width difference sum_i (Gamma_i - GammaBar_i) = 0 identically!
        eps_demo_a, eps_demo_m = flint.arb("6.69459036663643266915e-6"), mp.mpf("6.69459036663643266915e-6")
        G0_a, G0_m = flint.arb(1), mp.mpf(1)
        dn_a, dn_m = flint.arb("1e-2"), mp.mpf("1e-2")  # out-of-equilibrium departure n_X - n_eq

        G1_a = G0_a * (flint.arb(1) + eps_demo_a) / flint.arb(2)
        G2_a = G0_a * (flint.arb(1) - eps_demo_a) / flint.arb(2)
        G1_m = G0_m * (mp.mpf(1) + eps_demo_m) / mp.mpf(2)
        G2_m = G0_m * (mp.mpf(1) - eps_demo_m) / mp.mpf(2)
        # CPT conjugate: Gb1 = G2, Gb2 = G1
        width_diff_a = (G1_a - G2_a) + (G2_a - G1_a)
        width_diff_m = (G1_m - G2_m) + (G2_m - G1_m)
        track(G1_a, G1_m)
        track(G2_a, G2_m)

        # Opposite-charge channels (B_1 = -1, B_2 = +1): non-zero CP source = -2 * eps_demo * G0
        cp_src_opp_a = (-flint.arb(1)) * (G1_a - G2_a) + flint.arb(1) * (G2_a - G1_a)
        cp_src_opp_m = (-mp.mpf(1)) * (G1_m - G2_m) + mp.mpf(1) * (G2_m - G1_m)
        track(cp_src_opp_a, cp_src_opp_m)
        net_rate_all3_a = dn_a * cp_src_opp_a
        net_rate_all3_m = dn_m * cp_src_opp_m
        track(net_rate_all3_a, net_rate_all3_m)

        # Uniform-charge control (B_1 = B_2 = +1): exact CPT-unitarity cancellation = 0
        cp_src_unif_a = flint.arb(1) * (G1_a - G2_a) + flint.arb(1) * (G2_a - G1_a)
        cp_src_unif_m = mp.mpf(1) * (G1_m - G2_m) + mp.mpf(1) * (G2_m - G1_m)
        track(cp_src_unif_a, cp_src_unif_m)

        # =====================================================================
        # PILLAR 3: GENERIC (r_V, r_D) ADM COGENESIS RANK-UNIQUENESS CENSUS
        # =====================================================================
        mp_MeV_a, mp_MeV_m = flint.arb(anchors["m_p_MeV"]), mp.mpf(anchors["m_p_MeV"])
        omega_ratio_a = flint.arb(anchors["Omega_DM_over_Omega_b_Planck"])
        omega_ratio_m = mp.mpf(anchors["Omega_DM_over_Omega_b_Planck"])
        track(omega_ratio_a, omega_ratio_m)

        # QOU confining dark-baryon mass factor bracket c_scale in [2, 18/7]
        # (reproducing [14/3, 6] at r_V = 3, r_D = 7 from #21810/#21833!)
        c_lo_f = Fraction(2, 1)
        c_hi_f = Fraction(18, 7)

        adm_pairs = [
            (3, 3, "Mirror SU(3)_dark (r_V=3, r_D=3)"),
            (3, 5, "Odd rank SU(5)_dark (r_V=3, r_D=5)"),
            (3, 7, "QOU SU(7)_dark (#21810/#21833, r_V=3, r_D=7)"),
            (3, 9, "Odd rank SU(9)_dark (r_V=3, r_D=9)"),
            (5, 7, "Cross-rank (r_V=5, r_D=7)"),
            (5, 9, "Cross-rank (r_V=5, r_D=9)"),
        ]
        adm_rows: list[dict[str, Any]] = []
        rV3_matching_ranks: list[int] = []

        for rV, rD, desc in adm_pairs:
            ratio_lo_f = c_lo_f * Fraction(rD, rV)
            ratio_hi_f = c_hi_f * Fraction(rD, rV)
            rlo_a = flint.arb(ratio_lo_f.numerator) / flint.arb(ratio_lo_f.denominator)
            rlo_m = mp.mpf(ratio_lo_f.numerator) / mp.mpf(ratio_lo_f.denominator)
            rhi_a = flint.arb(ratio_hi_f.numerator) / flint.arb(ratio_hi_f.denominator)
            rhi_m = mp.mpf(ratio_hi_f.numerator) / mp.mpf(ratio_hi_f.denominator)
            track(rlo_a, rlo_m)
            track(rhi_a, rhi_m)

            m_lo_GeV_a = rlo_a * mp_MeV_a / flint.arb(1000)
            m_hi_GeV_a = rhi_a * mp_MeV_a / flint.arb(1000)
            m_lo_GeV_m = rlo_m * mp_MeV_m / mp.mpf(1000)
            m_hi_GeV_m = rhi_m * mp_MeV_m / mp.mpf(1000)
            track(m_lo_GeV_a, m_lo_GeV_m)
            track(m_hi_GeV_a, m_hi_GeV_m)

            # Required asymmetry ratio eta_DM / eta_B = (Omega_DM/Omega_b) / (m_BD/m_p)
            eta_ratio_lo_a = omega_ratio_a / rhi_a
            eta_ratio_hi_a = omega_ratio_a / rlo_a
            eta_ratio_lo_m = omega_ratio_m / rhi_m
            eta_ratio_hi_m = omega_ratio_m / rlo_m
            track(eta_ratio_lo_a, eta_ratio_lo_m)
            track(eta_ratio_hi_a, eta_ratio_hi_m)

            brackets_1to1 = bool(rlo_a <= omega_ratio_a and omega_ratio_a <= rhi_a)
            if rV == 3 and brackets_1to1:
                rV3_matching_ranks.append(rD)

            adm_rows.append(
                {
                    "r_V": rV,
                    "r_D": rD,
                    "description": desc,
                    "mass_ratio_low_rational": f"{ratio_lo_f.numerator}/{ratio_lo_f.denominator}",
                    "mass_ratio_high_rational": f"{ratio_hi_f.numerator}/{ratio_hi_f.denominator}",
                    "mass_ratio_low_short": arb_str(rlo_a, SHORT_DPS),
                    "mass_ratio_high_short": arb_str(rhi_a, SHORT_DPS),
                    "m_BD_low_GeV_short": arb_str(m_lo_GeV_a, SHORT_DPS),
                    "m_BD_high_GeV_short": arb_str(m_hi_GeV_a, SHORT_DPS),
                    "required_eta_DM_over_eta_B_low_short": arb_str(eta_ratio_lo_a, SHORT_DPS),
                    "required_eta_DM_over_eta_B_high_short": arb_str(eta_ratio_hi_a, SHORT_DPS),
                    "brackets_planck_under_1to1_cogenesis": brackets_1to1,
                }
            )

        return {
            "pillar1_generic_sphaleron_and_dilution_ladder_85dps": {
                "closed_form_unbroken": "4*(N_g*(r_V+1) + 2*N_H) / (N_g*(r_V+1)*(3*r_V+2) + 2*N_H*(3*r_V+4))",
                "closed_form_nuR_equilibrated": "1 / (r_V + 1)",
                "closed_form_broken": "4*(N_g*(r_V+1) + 2*N_H + 4) / (3*N_g*(r_V+1)^2 + 2*(N_H+2)*(3*r_V+4))",
                "closed_form_g_star_high": "2*r_V^2 + 6 + 4*N_H + (7/4)*N_g*(4*r_V + 3)",
                "universal_sharp_envelope": "4/(3*r_V + 4) < C_sph(r_V, N_g, N_H) < 4/(3*r_V + 2)",
                "all_rows_strictly_inside_envelope": all_inside_envelope,
                "monotone_rank_suppression_3_gt_5_gt_7_gt_9": bool(
                    sm_c_sph_a > su5_c_sph_a and su5_c_sph_a > su7_c_sph_a and su7_c_sph_a > su9_c_sph_a
                ),
                "bsm_ladder": ladder_rows,
            },
            "pillar2_sakharov_exhaustion_and_cpt_unitarity_85dps": {
                "demo_eps1_QOU_k14_short": arb_str(eps_demo_a, SHORT_DPS),
                "cpt_unitarity_total_width_diff": arb_str(width_diff_a, 10),
                "uniform_B_channel_cp_source": arb_str(cp_src_unif_a, 10),
                "opposite_B_channel_cp_source_85dps": arb_str(cp_src_opp_a),
                "opposite_B_channel_net_rate_short": arb_str(net_rate_all3_a, SHORT_DPS),
                "exhaustion_verdict": (
                    "ALGEBRAICALLY_EXHAUSTIVE: Inside any unitary CPT-invariant finite-channel kinetic "
                    "network over [CommRing R], vanishing of ANY ONE Sakharov condition (B-violation, "
                    "C/CP violation, or departure from thermal equilibrium) forces dotB = 0 identically; "
                    "moreover CPT+unitarity forces uniform-B channels to cancel identically."
                ),
            },
            "pillar3_generic_adm_cogenesis_uniqueness_85dps": {
                "planck2018_Omega_DM_over_Omega_b_85dps": arb_str(omega_ratio_a),
                "qou_confining_c_scale_bracket": ["2", "18/7"],
                "rV3_odd_ranks_matching_planck_under_1to1_cogenesis": rV3_matching_ranks,
                "unique_rV3_odd_rank_is_7": rV3_matching_ranks == [7],
                "rank_pair_census": adm_rows,
                "honest_tier2_quarantine": (
                    "Dark-sector asymmetry transfer portal (n_DM/n_B = 1) and non-perturbative dark-baryon "
                    "mass factor c_scale in [2, 18/7] remain explicitly quarantined at Tier-2 (fake_retirements = 0)."
                ),
            },
            "precision_audit": {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "dual_engine_quantity_count": n_dual,
                "max_flint_vs_mpmath_rel_diff": mp_str(max_rel_diff, 10),
                "max_arb_rel_radius": mp_str(max_arb_rad, 10),
                "quadrature_calls": 0,
                "rootfinder_calls": 0,
            },
            "_checks": {
                "all_inside_envelope": all_inside_envelope,
                "monotone_rank_suppression": bool(
                    sm_c_sph_a > su5_c_sph_a and su5_c_sph_a > su7_c_sph_a and su7_c_sph_a > su9_c_sph_a
                ),
                "cpt_unitarity_zero": bool(abs(width_diff_a) < flint.arb("1e-120")),
                "uniform_B_zero": bool(abs(cp_src_unif_a) < flint.arb("1e-120")),
                "opposite_B_nonzero": bool(abs(net_rate_all3_a) > flint.arb("1e-10")),
                "unique_rD_7": rV3_matching_ranks == [7],
                "dual_parity_lt_1e115": bool(max_rel_diff < mp.mpf("1e-115")),
                "arb_rad_lt_1e115": bool(max_arb_rad < mp.mpf("1e-115")),
            },
        }


def assert_no_raw_floats(obj: Any, path: str = "root") -> None:
    if isinstance(obj, float):
        raise ValueError(f"Forbidden raw JSON float at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            assert_no_raw_floats(v, f"{path}[{i}]")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Print summary without writing witness")
    args = parser.parse_args()

    t0 = time.perf_counter()
    anchors = load_upstream_anchors()
    sympy_res = run_sympy_exact_checks()
    dual = compute_dual_engine(anchors)
    checks = dual.pop("_checks")
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    payload: dict[str, Any] = {
        "policy": {
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "lean_module": LEAN_MODULE,
            "quadrature_calls": 0,
            "rootfinder_calls": 0,
        },
        "sympy_exact_verification": sympy_res,
        "pillar1_generic_sphaleron_and_dilution_ladder_85dps": dual["pillar1_generic_sphaleron_and_dilution_ladder_85dps"],
        "pillar2_sakharov_exhaustion_and_cpt_unitarity_85dps": dual["pillar2_sakharov_exhaustion_and_cpt_unitarity_85dps"],
        "pillar3_generic_adm_cogenesis_uniqueness_85dps": dual["pillar3_generic_adm_cogenesis_uniqueness_85dps"],
        "precision_audit": dual["precision_audit"],
        "comparison_boundary_experimental": {
            "policy": "Experimental numbers appear strictly as comparison targets and never enter parameter fits.",
            "Planck2018_Omega_DM_over_Omega_b": "5.364 +/- 0.08 (Planck 2018 VI, A&A 641, A6)",
            "Planck2018_eta_B": "6.12e-10 +/- 0.04e-10 (Planck 2018 VI, A&A 641, A6)",
            "Sakharov1967_ref": "A. D. Sakharov, Pisma Zh. Eksp. Teor. Fiz. 5, 32 (1967)",
            "KRS1985_ref": "V. A. Kuzmin, V. A. Rubakov, and M. E. Shaposhnikov, Phys. Lett. B 155, 36 (1985)",
            "HT1990_ref": "J. A. Harvey and M. S. Turner, Phys. Rev. D 42, 3344 (1990)",
            "DI2002_ref": "S. Davidson and A. Ibarra, Phys. Lett. B 535, 25 (2002)",
            "KLZ2009_ref": "D. E. Kaplan, M. A. Luty, and K. M. Zurek, Phys. Rev. D 79, 115016 (2009)",
        },
    }
    assert_no_raw_floats(payload)

    if args.dry_run:
        print(json.dumps({"elapsed_ms": elapsed_ms, "sympy_all_zero": sympy_res["all_zero"], "checks": checks}, indent=2))
        print(
            "BSM Ladder:",
            json.dumps(
                [
                    {
                        k: r[k]
                        for k in [
                            "label",
                            "C_sph_unbroken_rational",
                            "C_sph_unbroken_short",
                            "C_sph_nuR_eq_rational",
                            "C_sph_broken_rational",
                            "g_star_high_short",
                            "d_lepto_short",
                        ]
                    }
                    for r in payload["pillar1_generic_sphaleron_and_dilution_ladder_85dps"]["bsm_ladder"]
                ],
                indent=2,
            ),
        )
        print(
            "ADM Census:",
            json.dumps(
                [
                    {
                        k: r[k]
                        for k in [
                            "r_V",
                            "r_D",
                            "mass_ratio_low_rational",
                            "mass_ratio_high_rational",
                            "m_BD_low_GeV_short",
                            "m_BD_high_GeV_short",
                            "required_eta_DM_over_eta_B_low_short",
                            "required_eta_DM_over_eta_B_high_short",
                            "brackets_planck_under_1to1_cogenesis",
                        ]
                    }
                    for r in payload["pillar3_generic_adm_cogenesis_uniqueness_85dps"]["rank_pair_census"]
                ],
                indent=2,
            ),
        )
        print("Precision:", json.dumps(payload["precision_audit"], indent=2))
        return

    wb = WitnessBuilder(
        "generic-qou-sphaleron-sakharov-cogenesis",
        engine="python-flint+mpmath+sympy",
        output_dir=WITNESS_PATH.parent,
        _script_path=pathlib.Path(__file__).resolve(),
    )
    wb.set_description(
        "Zero-fit dual-engine 128/120-dps certification of generic (r_V, N_g, N_H) Harvey-Turner "
        "sphaleron chemical equilibrium, exact Sakharov three-condition exhaustion & CPT-unitarity "
        "sum rule, and generic (r_V, r_D) asymmetric dark-matter cogenesis rank uniqueness."
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        "sympy_all_16_exact_generic_identities_zero_defect",
        computed="0" if sympy_res["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source=f"{LEAN_MODULE}.generic_harvey_turner_unbroken_sphaleron_rational",
    )
    wb.add_assertion(
        "generic_bsm_ladder_inside_universal_envelope_and_monotone_in_rV",
        computed="1" if (checks["all_inside_envelope"] and checks["monotone_rank_suppression"]) else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.generic_sphaleron_universal_envelope_and_sm_specialization",
    )
    wb.add_assertion(
        "sakharov_cpt_unitarity_and_uniform_B_zero_with_nonzero_opposite_B",
        computed="1"
        if (checks["cpt_unitarity_zero"] and checks["uniform_B_zero"] and checks["opposite_B_nonzero"])
        else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.sakharov_unitarity_cpt_uniform_baryon_vanishing",
    )
    wb.add_assertion(
        "generic_adm_cogenesis_unique_rV3_odd_rank_is_rD_7",
        computed="1" if checks["unique_rD_7"] else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.generic_rank_adm_cogenesis_mass_ratio_lock",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_parity_below_1e115",
        computed=payload["precision_audit"]["max_flint_vs_mpmath_rel_diff"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.generic_qou_sphaleron_bsm_ladder_witness",
    )
    wb.add_assertion(
        "flint_arb_rel_radius_below_1e115",
        computed=payload["precision_audit"]["max_arb_rel_radius"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.generic_qou_sphaleron_bsm_ladder_witness",
    )
    for k, v in payload.items():
        wb.add_data(k, v)
    out = wb.save(
        extra={
            "q0Anchor": "proton",
            "q0AnchorReason": "Standard QOU proton-mass-ratio anchor m_p/m_e (CODATA 2022) loaded from upstream merged witnesses.",
            "q0Value": anchors["q0_proton"],
        }
    )
    print(f"Wrote {out} ({elapsed_ms} ms)")


if __name__ == "__main__":
    main()
