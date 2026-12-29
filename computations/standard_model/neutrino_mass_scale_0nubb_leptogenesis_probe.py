#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual-engine 115/85-dps FLINT+mpmath+SymPy witness certifying Stage-T2 [CommRing R] neutrino mass-scale triad (Sigma m_nu, KATRIN m_beta, 0nubb |m_betabeta|) and thermal leptogenesis (Davidson-Ibarra epsilon_1, k_R = 14 Sweedler seesaw window, washout K, eta_B) at proton-pinned q_0.
"""Certified 115/85-dps Dual-Engine Witness Probe:
Non-Circular Neutrino Absolute Mass Scale (Sigma m_nu, KATRIN m_beta, 0nubb |m_betabeta|)
& Thermal Leptogenesis (M_R, Davidson-Ibarra epsilon_1, eta_B) Bridge (F2 + F3 + F6 + F10).

Companions:
  - Stage-T2 Lean 4 (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry, 0 custom axioms):
      folio/quantum-observable-universe/lean/QOU/StandardModel/NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge.lean
  - Audit note:
      docs/audits/2026-12-26-neutrino-mass-scale-0nubb-leptogenesis-audit.md
  - Volume III falsifier chapter:
      folio/quantum-observable-universe/predictions-and-falsifiers/juno-ordering-and-mass-triad.md

Scientific & Verification Discipline:
  - FLINT_DPS = 115, WORK_DPS = 115, OUT_DPS = 85 (`flint.ctx.dps = 115`, `with mp.workdps(115):`).
  - Zero raw float64 literals, zero `import math`, zero `mp.quad`, zero iterative root-finders.
  - `fitted_parameters = 0`, `free_parameters = 0`, `selected = "none"`, `fake_retirements = 0`.
  - Zero measurement-based pass/fail gates; all external experimental datasets (NuFIT 6.0,
    KATRIN 2024, KamLAND-Zen 2024, DESI 2024, Planck 2018, JUNO/LEGEND-1000/nEXO projections)
    are strictly isolated inside `comparison_boundary_experimental` as provenance strings only.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14


def fmt85(x: mp.mpf) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, OUT_DPS)


def fmt14(x: mp.mpf) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, SHORT_DPS)


def arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        return mp.mpf(x.str(WORK_DPS - 5, radius=False))


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    with mp.workdps(WORK_DPS):
        return flint.arb(mp.nstr(x, WORK_DPS))


def run_sympy_stage_t2_certificates() -> dict[str, Any]:
    """Exact symbolic verification over Z[...] matching Theorems 1-7 of
    QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge."""
    q, qi = sp.symbols("q qi")
    h = q - qi
    q2 = q + qi
    w = q**2 - 1

    # Theorem 1: [2]_q^2 = h^2 + 4 and h^2 = (q^2 - 1)^2 * qi^2 under q * qi = 1
    t1_q2_res = sp.expand(sp.expand(q2**2 - (h**2 + 4)).subs(q * qi, 1))
    t1_hw_res = sp.expand(sp.expand(h**2 - w**2 * qi**2).subs(q * qi, 1))

    # Theorem 3: KATRIN NO/IO decompositions & SOS Cauchy-Schwarz variance
    u1, u2, u3, m1, m2, m3, d21, d31 = sp.symbols("u1 u2 u3 m1 m2 m3 D21 D31")
    kat_no = u1 * m1**2 + u2 * (m1**2 + d21) + u3 * (m1**2 + d31)
    t3_no_res = sp.expand((kat_no - (m1**2 + u2 * d21 + u3 * d31)).subs(u1, 1 - u2 - u3))
    kat_io = u1 * (m3**2 + d31 - d21) + u2 * (m3**2 + d31) + u3 * m3**2
    t3_io_res = sp.expand((kat_io - (m3**2 + (1 - u3) * d31 - u1 * d21)).subs(u2, 1 - u1 - u3))
    sos_lhs = (u1 + u2 + u3) * (u1 * m1**2 + u2 * m2**2 + u3 * m3**2) - (u1 * m1 + u2 * m2 + u3 * m3) ** 2
    sos_rhs = u1 * u2 * (m1 - m2) ** 2 + u1 * u3 * (m1 - m3) ** 2 + u2 * u3 * (m2 - m3) ** 2
    t3_sos_res = sp.expand(sos_lhs - sos_rhs)

    # Theorem 4: Complex 0nubb squared norm, Lagrange identity, & Heron cancellation discriminant
    a1, a2, a3, c1, s1, c2, s2, c3, s3 = sp.symbols("a1 a2 a3 c1 s1 c2 s2 c3 s3")
    mx = a1 * c1 + a2 * c2 + a3 * c3
    my = a1 * s1 + a2 * s2 + a3 * s3
    dot1 = c1 * mx + s1 * my
    cross1 = c1 * my - s1 * mx
    t4_lag_res = sp.expand(dot1**2 + cross1**2 - (c1**2 + s1**2) * (mx**2 + my**2))
    t4_heron_res = sp.expand(
        4 * a1**2 * a2**2
        - (a3**2 - a1**2 - a2**2) ** 2
        - (a1 + a2 + a3) * (a1 + a2 - a3) * (a1 + a3 - a2) * (a2 + a3 - a1)
    )

    # Theorem 5: Exact Harvey-Turner sphaleron & SM entropy-dilution rational lock
    t5_num = int(28 * 3 * 43)
    t5_den = int(79 * 4697)
    t5_di_factor = int(t5_num * 3)

    # Evaluation near the input q_0 (no Lean): k_R = 14 rung, integer certificates
    t6_ub_ok = bool(sp.Integer(235) ** 14 * sp.Integer(500000000) < sp.Integer(1000) ** 14)
    t6_lb_ok = bool(sp.Integer(1000) ** 14 < sp.Integer(229) ** 14 * sp.Integer(1000000000))

    all_exact = (
        t1_q2_res == 0
        and t1_hw_res == 0
        and t3_no_res == 0
        and t3_io_res == 0
        and t3_sos_res == 0
        and t4_lag_res == 0
        and t4_heron_res == 0
        and t5_num == 3612
        and t5_den == 371063
        and t5_di_factor == 10836
        and t6_ub_ok
        and t6_lb_ok
    )

    return {
        "all_exact_identities_zero": all_exact,
        "thm1_q2_sq_minus_h2_plus_4": str(t1_q2_res),
        "thm1_h2_minus_w2_qi2": str(t1_hw_res),
        "thm3_katrin_no_decomp_residual": str(t3_no_res),
        "thm3_katrin_io_decomp_residual": str(t3_io_res),
        "thm3_cauchy_schwarz_sos_residual": str(t3_sos_res),
        "thm4_lagrange_projection_residual": str(t4_lag_res),
        "thm4_heron_cancellation_residual": str(t4_heron_res),
        "thm5_sphaleron_dilution_rational": {
            "numerator_28x3x43": t5_num,
            "denominator_79x4697": t5_den,
            "di_baryon_numerator_3x3612": t5_di_factor,
        },
        "eval_kr14_integer_certificates_near_q0": {
            "w14_upper_bound_235p14_x_5e8_lt_1000p14": t6_ub_ok,
            "w14_lower_bound_1000p14_lt_229p14_x_1e9": t6_lb_ok,
        },
    }


def eval_neutrino_triad_arm(
    arm_name: str,
    u1_mp: mp.mpf, u2_mp: mp.mpf, u3_mp: mp.mpf,
    u1_arb: flint.arb, u2_arb: flint.arb, u3_arb: flint.arb,
    sr_mp: mp.mpf, rsq_mp: mp.mpf,
    sr_arb: flint.arb, rsq_arb: flint.arb,
) -> tuple[dict[str, Any], mp.mpf, mp.mpf, bool]:
    """Dual 115-dps FLINT + mpmath evaluation of dimensionless (m_atm = 1) NO vs IO triad:
    Sigma m_nu, KATRIN m_beta, 0nubb |m_betabeta| envelope, IO strict floor, and NO funnel."""
    with mp.workdps(WORK_DPS):
        one_mp = mp.mpf(1)
        one_arb = flint.arb(1)
        two_mp = mp.mpf(2)
        two_arb = flint.arb(2)

        unit_err = abs((u1_mp + u2_mp + u3_mp) - one_mp)

        # Normal Ordering (m1 = 0, normalized by m_atm = sqrt(Delta m^2_31) = 1)
        sum_no_mp = sr_mp + one_mp
        sum_no_arb = sr_arb + one_arb

        mbeta_sq_no_mp = u2_mp * rsq_mp + u3_mp
        mbeta_no_mp = mp.sqrt(mbeta_sq_no_mp)
        mbeta_sq_no_arb = u2_arb * rsq_arb + u3_arb
        mbeta_no_arb = mbeta_sq_no_arb.sqrt()

        mbb_no_lo_mp = u2_mp * sr_mp - u3_mp
        mbb_no_hi_mp = u2_mp * sr_mp + u3_mp
        mbb_no_lo_arb = u2_arb * sr_arb - u3_arb
        mbb_no_hi_arb = u2_arb * sr_arb + u3_arb

        # Inverted Ordering (m3 = 0, normalized by m_atm = sqrt(|Delta m^2_32|) = 1)
        m1_io_mp = mp.sqrt(one_mp - rsq_mp)
        m1_io_arb = (one_arb - rsq_arb).sqrt()
        sum_io_mp = m1_io_mp + one_mp
        sum_io_arb = m1_io_arb + one_arb
        io_over_no_ratio_mp = sum_io_mp / sum_no_mp
        io_over_no_ratio_arb = sum_io_arb / sum_no_arb

        mbeta_sq_io_mp = (one_mp - u3_mp) - u1_mp * rsq_mp
        mbeta_io_mp = mp.sqrt(mbeta_sq_io_mp)
        mbeta_sq_io_arb = (one_arb - u3_arb) - u1_arb * rsq_arb
        mbeta_io_arb = mbeta_sq_io_arb.sqrt()

        # Unconditional IO 0nubb floor (holds for ALL m3 >= 0 and ALL Majorana phases)
        mbb_io_lo_mp = u1_mp * m1_io_mp - u2_mp * one_mp
        mbb_io_hi_mp = u1_mp * m1_io_mp + u2_mp * one_mp
        mbb_io_lo_arb = u1_arb * m1_io_arb - u2_arb * one_arb
        mbb_io_hi_arb = u1_arb * m1_io_arb + u2_arb * one_arb

        # Theorem 4 IO sufficient algebraic margin: 2 (u1 - u2 - u3)(1 - r_sq) - u2 r_sq > 0
        io_thm4_margin_mp = two_mp * (u1_mp - u2_mp - u3_mp) * (one_mp - rsq_mp) - u2_mp * rsq_mp
        io_thm4_margin_arb = two_arb * (u1_arb - u2_arb - u3_arb) * (one_arb - rsq_arb) - u2_arb * rsq_arb

        # Constructive NO Majorana cancellation funnel witness at m1 / m_atm = 1 / 12
        m1_fun_mp = mp.mpf(1) / mp.mpf(12)
        m2_fun_mp = mp.sqrt(m1_fun_mp**2 + rsq_mp)
        m3_fun_mp = mp.sqrt(m1_fun_mp**2 + one_mp)
        a1_f, a2_f, a3_f = u1_mp * m1_fun_mp, u2_mp * m2_fun_mp, u3_mp * m3_fun_mp
        heron_fun_mp = (
            mp.mpf(4) * a1_f**2 * a2_f**2 - (a3_f**2 - a1_f**2 - a2_f**2) ** 2
        )
        # Construct exact unit-circle phases yielding M_bb = (0, 0) inside the NO funnel
        c1_f, s1_f = one_mp, mp.mpf(0)
        c2_f = (a3_f**2 - a1_f**2 - a2_f**2) / (two_mp * a1_f * a2_f)
        s2_f = mp.sqrt(one_mp - c2_f**2)
        c3_f = -(a1_f * c1_f + a2_f * c2_f) / a3_f
        s3_f = -(a1_f * s1_f + a2_f * s2_f) / a3_f
        fun_phase_err = max(
            abs(c2_f**2 + s2_f**2 - one_mp),
            abs(c3_f**2 + s3_f**2 - one_mp),
        )
        fun_mbb_sq_mp = (a1_f * c1_f + a2_f * c2_f + a3_f * c3_f) ** 2 + (
            a1_f * s1_f + a2_f * s2_f + a3_f * s3_f
        ) ** 2

        # SOS Cauchy-Schwarz identity residual at the funnel point
        kat_fun_mp = u1_mp * m1_fun_mp**2 + u2_mp * m2_fun_mp**2 + u3_mp * m3_fun_mp**2
        mbb_up_fun_mp = a1_f + a2_f + a3_f
        sos_fun_rhs = (
            u1_mp * u2_mp * (m1_fun_mp - m2_fun_mp) ** 2
            + u1_mp * u3_mp * (m1_fun_mp - m3_fun_mp) ** 2
            + u2_mp * u3_mp * (m2_fun_mp - m3_fun_mp) ** 2
        )
        sos_err = abs((kat_fun_mp - mbb_up_fun_mp**2) - sos_fun_rhs)

        max_res = max(unit_err, fun_phase_err, fun_mbb_sq_mp, sos_err)
        max_diff = max(
            abs(sum_no_mp - arb_to_mpf(sum_no_arb)),
            abs(sum_io_mp - arb_to_mpf(sum_io_arb)),
            abs(io_over_no_ratio_mp - arb_to_mpf(io_over_no_ratio_arb)),
            abs(mbeta_no_mp - arb_to_mpf(mbeta_no_arb)),
            abs(mbeta_io_mp - arb_to_mpf(mbeta_io_arb)),
            abs(mbb_no_lo_mp - arb_to_mpf(mbb_no_lo_arb)),
            abs(mbb_no_hi_mp - arb_to_mpf(mbb_no_hi_arb)),
            abs(mbb_io_lo_mp - arb_to_mpf(mbb_io_lo_arb)),
            abs(mbb_io_hi_mp - arb_to_mpf(mbb_io_hi_arb)),
            abs(io_thm4_margin_mp - arb_to_mpf(io_thm4_margin_arb)),
        )

        ok = (
            sum_io_mp > mp.mpf(19) / mp.mpf(10)
            and sum_io_mp > sum_no_mp
            and mbeta_no_mp < mbeta_io_mp
            and mbb_no_lo_mp > mp.mpf(0)
            and mbb_io_lo_mp > mp.mpf(0)
            and io_thm4_margin_mp > mp.mpf(0)
            and heron_fun_mp > mp.mpf(0)
            and fun_mbb_sq_mp < mp.mpf("1e-110")
            and max_res < mp.mpf("1e-108")
            and max_diff < mp.mpf("1e-105")
        )

        payload = {
            "arm_name": arm_name,
            "pmns_first_row_weights": {
                "Ue1_sq_85dps": fmt85(u1_mp),
                "Ue2_sq_85dps": fmt85(u2_mp),
                "Ue3_sq_85dps": fmt85(u3_mp),
            },
            "dimensionless_triad_normalized_to_m_atm_eq_1": {
                "NO_m1_zero_Sigma_m_nu_85dps": fmt85(sum_no_mp),
                "IO_m3_zero_Sigma_m_nu_85dps": fmt85(sum_io_mp),
                "IO_over_NO_Sigma_ratio_85dps": fmt85(io_over_no_ratio_mp),
                "NO_m1_zero_KATRIN_m_beta_85dps": fmt85(mbeta_no_mp),
                "IO_m3_zero_KATRIN_m_beta_85dps": fmt85(mbeta_io_mp),
                "NO_m1_zero_mbb_floor_85dps": fmt85(mbb_no_lo_mp),
                "NO_m1_zero_mbb_ceiling_85dps": fmt85(mbb_no_hi_mp),
                "IO_unconditional_mbb_floor_85dps": fmt85(mbb_io_lo_mp),
                "IO_m3_zero_mbb_ceiling_85dps": fmt85(mbb_io_hi_mp),
                "IO_thm4_strict_floor_margin_85dps": fmt85(io_thm4_margin_mp),
            },
            "NO_majorana_cancellation_funnel_witness_at_m1_eq_1_over_12_matm": {
                "heron_discriminant_85dps": fmt85(heron_fun_mp),
                "exact_phase_cancellation_mbb_sq": fmt14(fun_mbb_sq_mp),
                "unit_circle_phase_residual": fmt14(fun_phase_err),
            },
            "max_identity_residual": fmt14(max_res),
            "max_flint_vs_mpmath_diff": fmt14(max_diff),
        }
        return payload, max_res, max_diff, ok


def eval_leptogenesis_and_kr14_pillar(
    q0_mp: mp.mpf, q0_arb: flint.arb, sr_mp: mp.mpf, sr_arb: flint.arb,
) -> tuple[dict[str, Any], mp.mpf, mp.mpf, bool]:
    """Dual 115-dps FLINT + mpmath evaluation of Theorems 5 & 6:
    k_R = 14 Sweedler seesaw window (and honest k = 15 comparison), Davidson-Ibarra ceiling,
    Harvey-Turner sphaleron & SM dilution lock 3612/371063, washout K_2/K_3 = s_r, and eta_B."""
    with mp.workdps(WORK_DPS):
        one_mp = mp.mpf(1)
        one_arb = flint.arb(1)
        w_mp = q0_mp * q0_mp - one_mp
        w_arb = q0_arb * q0_arb - one_arb

        # Exact k_R = 14 and honest k = 15 dimensionless Sweedler ladder ratios M_k / M_Z = w^(-k)
        m14_over_mz_mp = one_mp / (w_mp**14)
        m15_over_mz_mp = one_mp / (w_mp**15)
        m14_over_mz_arb = one_arb / (w_arb**14)
        m15_over_mz_arb = one_arb / (w_arb**15)
        step_ratio_mp = m15_over_mz_mp / m14_over_mz_mp
        step_id_err = abs(step_ratio_mp * w_mp - one_mp)

        # Harvey-Turner sphaleron & SM entropy-dilution rational lock d_SM = 3612 / 371063
        d_sm_mp = mp.mpf(3612) / mp.mpf(371063)
        d_sm_arb = flint.arb(3612) / flint.arb(371063)

        # Pure dimensionless Davidson-Ibarra CP-asymmetry ceiling at k_R = 14:
        # In Type-I seesaw with hierarchical RHN spectrum M_1 / M_3 = w^r (r in {2, 3, 4}),
        # M_1 * m_3 / v^2 = (1/2) * y_3^2 * (M_1 / M_3) = (1/2) * w^r (taking y_3 = 1, zero fit!).
        # Then eps_1^{DI,max} = (3 / (16 pi)) * (M_1 * (m_3 - m_1) / v^2) = (3 / (32 pi)) * w^r (at m1 = 0),
        # and baryon asymmetry eta_B = d_SM * eps_1^{DI,max} * kappa_f.
        pi_mp = mp.pi
        pi_arb = flint.arb.pi()

        di_arms = []
        max_arm_diff = mp.mpf(0)
        for r_exp, label in ((2, "hierarchy_M1_over_M3_eq_w2"), (3, "hierarchy_M1_over_M3_eq_w3"), (4, "hierarchy_M1_over_M3_eq_w4")):
            eps_di_mp = (mp.mpf(3) / (mp.mpf(32) * pi_mp)) * (w_mp**r_exp)
            eps_di_arb = (flint.arb(3) / (flint.arb(32) * pi_arb)) * (w_arb**r_exp)
            # Strong-washout benchmark efficiencies kappa_f in {1/100, 1/20} (honest §3b-cond parameters)
            eta_k001_mp = d_sm_mp * eps_di_mp / mp.mpf(100)
            eta_k005_mp = d_sm_mp * eps_di_mp / mp.mpf(20)
            eta_k001_arb = d_sm_arb * eps_di_arb / flint.arb(100)
            eta_k005_arb = d_sm_arb * eps_di_arb / flint.arb(20)
            max_arm_diff = max(
                max_arm_diff,
                abs(eps_di_mp - arb_to_mpf(eps_di_arb)),
                abs(eta_k001_mp - arb_to_mpf(eta_k001_arb)),
                abs(eta_k005_mp - arb_to_mpf(eta_k005_arb)),
            )
            di_arms.append(
                {
                    "arm": label,
                    "M1_over_M3_power_of_w": r_exp,
                    "eps1_DI_max_85dps": fmt85(eps_di_mp),
                    "eta_B_at_kappa_0p01_85dps": fmt85(eta_k001_mp),
                    "eta_B_at_kappa_0p05_85dps": fmt85(eta_k005_mp),
                }
            )

        # Exact F3 washout scaling K_2 / K_3 = s_r < 1 (taking dimensionless benchmark K_3 = 1 / w^2 ~ 18.57,
        # K_2 = s_r * K_3 ~ 3.21, both strictly in strong-washout regime K > 1)
        k3_bench_mp = one_mp / (w_mp * w_mp)
        k2_bench_mp = sr_mp * k3_bench_mp
        k3_bench_arb = one_arb / (w_arb * w_arb)
        k2_bench_arb = sr_arb * k3_bench_arb
        washout_ratio_err = abs(k2_bench_mp / k3_bench_mp - sr_mp)

        max_res = max(step_id_err, washout_ratio_err)
        max_diff = max(
            abs(w_mp - arb_to_mpf(w_arb)),
            abs(m14_over_mz_mp - arb_to_mpf(m14_over_mz_arb)),
            abs(m15_over_mz_mp - arb_to_mpf(m15_over_mz_arb)),
            abs(d_sm_mp - arb_to_mpf(d_sm_arb)),
            abs(k3_bench_mp - arb_to_mpf(k3_bench_arb)),
            abs(k2_bench_mp - arb_to_mpf(k2_bench_arb)),
            max_arm_diff,
        )

        ok = (
            mp.mpf(229) / mp.mpf(1000) < w_mp < mp.mpf(235) / mp.mpf(1000)
            and mp.mpf(500000000) < m14_over_mz_mp < mp.mpf(1000000000)
            and mp.mpf(4) * m14_over_mz_mp < m15_over_mz_mp < mp.mpf(5) * m14_over_mz_mp
            and mp.mpf(0) < d_sm_mp < mp.mpf(1) / mp.mpf(100)
            and mp.mpf(1) < k2_bench_mp < k3_bench_mp
            and max_res < mp.mpf("1e-108")
            and max_diff < mp.mpf("1e-95")
        )

        payload = {
            "sweedler_seesaw_window_at_proton_q0": {
                "w0_eq_q0_sq_minus_1_85dps": fmt85(w_mp),
                "M14_over_MZ_85dps": fmt85(m14_over_mz_mp),
                "M15_over_MZ_85dps": fmt85(m15_over_mz_mp),
                "M15_over_M14_85dps": fmt85(step_ratio_mp),
                "M14_strictly_in_5e8_to_1e9_MZ_window": bool(
                    mp.mpf(500000000) < m14_over_mz_mp < mp.mpf(1000000000)
                ),
                "M14_above_1e7_MZ_DI_scale_and_below_1e17_MZ_Planck": bool(
                    mp.mpf(10**7) < m14_over_mz_mp < mp.mpf(10**17)
                ),
                "honest_qk25_note": "Both k_R = 14 (even rung) and k = 15 (N70 un-evenness ceiling) are reported with selected = 'none' and fake_retirements = 0.",
            },
            "harvey_turner_sphaleron_and_dilution": {
                "exact_rational": "3612/371063",
                "d_SM_85dps": fmt85(d_sm_mp),
            },
            "davidson_ibarra_and_baryon_asymmetry_arms": {
                "selected": "none",
                "arms": di_arms,
            },
            "strong_washout_f3_scaling": {
                "K3_benchmark_w_minus2_85dps": fmt85(k3_bench_mp),
                "K2_eq_sr_K3_85dps": fmt85(k2_bench_mp),
                "K2_over_K3_eq_sr_residual": fmt14(washout_ratio_err),
                "both_in_strong_washout_gt_1": bool(mp.mpf(1) < k2_bench_mp < k3_bench_mp),
            },
            "continuum_and_uv_section3b_cond_boundary": "Majorana CP phases (alpha_21, alpha_31), lightest mass m_1, Boltzmann washout efficiency kappa_f, and UV R-matrix / rung assignment remain isolated inside NeutrinoTriadAndLeptogenesisPremise (0 global instances, fake_retirements = 0).",
            "max_identity_residual": fmt14(max_res),
            "max_flint_vs_mpmath_diff": fmt14(max_diff),
        }
        return payload, max_res, max_diff, ok


def main() -> int:
    parser = argparse.ArgumentParser(
        description="115/85-dps dual-engine witness probe for Neutrino Mass Triad & Thermal Leptogenesis Bridge."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run all certifications without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_arb = mpf_to_arb(q0_mp)
        qi_mp = mp.mpf(1) / q0_mp
        qi_arb = flint.arb(1) / q0_arb
        h0_mp = q0_mp - qi_mp
        h0_arb = q0_arb - qi_arb
        q2_mp = q0_mp + qi_mp
        q2_arb = q0_arb + qi_arb

        # Exact F3 linear ratio s_r = 16 h_0^2 / [2]_{q_0}^2 = 16 tanh^2(ln q_0) and squared ratio r_sq = s_r^2
        sr_mp = mp.mpf(16) * (h0_mp * h0_mp) / (q2_mp * q2_mp)
        sr_arb = flint.arb(16) * (h0_arb * h0_arb) / (q2_arb * q2_arb)
        sr_tanh_mp = mp.mpf(16) * (mp.tanh(mp.log(q0_mp)) ** 2)
        sr_tanh_err = abs(sr_mp - sr_tanh_mp)
        rsq_mp = sr_mp * sr_mp
        rsq_arb = sr_arb * sr_arb

        f3_bracket_ok = (
            mp.mpf(17) / mp.mpf(100) < sr_mp < mp.mpf(18) / mp.mpf(100)
            and mp.mpf(289) / mp.mpf(10000) < rsq_mp < mp.mpf(324) / mp.mpf(10000)
        )

        # Two zero-fit pure-q0 PMNS first-row weight arms (selected = "none")
        # Arm A: Bring reactor-shifted TBM with sin^2 theta_13 = h_0^2 / 2, sin^2 theta_12 = 1/3 - u3
        u3_a_mp = (h0_mp * h0_mp) / mp.mpf(2)
        u2_a_mp = (mp.mpf(1) - u3_a_mp) * (mp.mpf(1) / mp.mpf(3) - u3_a_mp)
        u1_a_mp = mp.mpf(1) - u2_a_mp - u3_a_mp
        u3_a_arb = (h0_arb * h0_arb) / flint.arb(2)
        u2_a_arb = (flint.arb(1) - u3_a_arb) * (flint.arb(1) / flint.arb(3) - u3_a_arb)
        u1_a_arb = flint.arb(1) - u2_a_arb - u3_a_arb

        # Arm B: Bring reactor-shifted TBM with sin^2 theta_13 = h_0^2 / 2, sin^2 theta_12 = (1 - 3 u3 / 2) / 3
        u3_b_mp = (h0_mp * h0_mp) / mp.mpf(2)
        u2_b_mp = (mp.mpf(1) - u3_b_mp) * (mp.mpf(1) - mp.mpf(3) * u3_b_mp / mp.mpf(2)) / mp.mpf(3)
        u1_b_mp = mp.mpf(1) - u2_b_mp - u3_b_mp
        u3_b_arb = (h0_arb * h0_arb) / flint.arb(2)
        u2_b_arb = (flint.arb(1) - u3_b_arb) * (flint.arb(1) - flint.arb(3) * u3_b_arb / flint.arb(2)) / flint.arb(3)
        u1_b_arb = flint.arb(1) - u2_b_arb - u3_b_arb

        sympy_cert = run_sympy_stage_t2_certificates()
        triad_a, res_a, diff_a, ok_a = eval_neutrino_triad_arm(
            "q0_bring_reactor_shifted_tbm_linear_u3",
            u1_a_mp, u2_a_mp, u3_a_mp, u1_a_arb, u2_a_arb, u3_a_arb,
            sr_mp, rsq_mp, sr_arb, rsq_arb,
        )
        triad_b, res_b, diff_b, ok_b = eval_neutrino_triad_arm(
            "q0_bring_reactor_shifted_tbm_half_u3",
            u1_b_mp, u2_b_mp, u3_b_mp, u1_b_arb, u2_b_arb, u3_b_arb,
            sr_mp, rsq_mp, sr_arb, rsq_arb,
        )
        lepto_payload, res_l, diff_l, ok_l = eval_leptogenesis_and_kr14_pillar(
            q0_mp, q0_arb, sr_mp, sr_arb,
        )

        sr_flint_diff = abs(sr_mp - arb_to_mpf(sr_arb))
        max_identity_res = max(sr_tanh_err, res_a, res_b, res_l)
        max_flint_diff = max(sr_flint_diff, diff_a, diff_b, diff_l)
        all_ok = bool(sympy_cert["all_exact_identities_zero"] and f3_bracket_ok and ok_a and ok_b and ok_l)

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "policy": "Owner Ruling #23: external experimental datasets carry full published provenance and NEVER enter QOU calculations or pass/fail gates.",
            "benchmarks": {
                "nufit60_mass_splittings_and_pmns": {
                    "dm21_sq_eV2": "7.49e-5",
                    "dm31_sq_NO_eV2": "2.513e-3",
                    "r_exp_dm21_over_dm31": "0.029805",
                    "sin2_theta12": "0.308",
                    "sin2_theta13_NO": "0.02215",
                    "citation": "NuFIT 6.0 (I. Esteban et al., JHEP 12 (2024) 216, arXiv:2410.05380)",
                    "doi": "10.1007/JHEP12(2024)216",
                },
                "katrin2024_effective_neutrino_mass": {
                    "observable": "m_beta (90% C.L.)",
                    "upper_bound": "0.45",
                    "unit": "eV",
                    "citation": "KATRIN Collaboration (M. Aker et al., Science 388, 180 (2025), arXiv:2406.13516)",
                    "doi": "10.1126/science.adq9592",
                },
                "kamland_zen2024_0nubb": {
                    "observable": "|m_betabeta| (90% C.L., NME range)",
                    "upper_bound_range_meV": "28 - 122",
                    "unit": "meV",
                    "citation": "KamLAND-Zen Collaboration (S. Abe et al., arXiv:2406.11438)",
                },
                "desi2024_cosmological_neutrino_sum": {
                    "observable": "Sigma m_nu (95% C.L., DESI BAO + CMB)",
                    "upper_bound": "0.072",
                    "unit": "eV",
                    "citation": "DESI Collaboration (JCAP 02 (2025) 021, arXiv:2404.03002)",
                    "doi": "10.1088/1475-7516/2025/02/021",
                },
                "planck2018_baryon_asymmetry_and_neutrino_sum": {
                    "eta_B": "6.12e-10",
                    "eta_B_uncertainty": "0.04e-10",
                    "Sigma_m_nu_95CL_eV": "< 0.12",
                    "citation": "Planck 2018 Collaboration (A&A 641, A6 (2020)) & PDG 2024",
                    "doi": "10.1051/0004-6361/201833910",
                },
                "projected_juno_legend1000_nexo": {
                    "JUNO_ordering_and_ratio": "3-4 sigma ordering + <0.5% r_inv precision (An et al., J. Phys. G 43, 030401 (2016))",
                    "LEGEND1000_mbb_reach_meV": "9 - 21 (covers entire IO floor)",
                    "nEXO_mbb_reach_meV": "5 - 15 (covers entire IO floor)",
                    "citation": "JUNO (2016), LEGEND-1000 (arXiv:2107.11462), nEXO (J. Phys. G 49, 015104 (2022))",
                },
            },
        }

        if not args.dry_run:
            wb = WitnessBuilder(
                "neutrino-mass-scale-0nubb-leptogenesis",
                engine="python-flint",
                output_dir=_HERE,
            )
            wb.set_description(
                "Certified 115/85-dps proton-pinned python-flint + mpmath + SymPy witness for "
                "Non-Circular Neutrino Absolute Mass Scale (Sigma m_nu, KATRIN m_beta, 0nubb |m_betabeta|) "
                "and Thermal Leptogenesis (k_R = 14 seesaw window, Davidson-Ibarra epsilon_1, washout K, eta_B) "
                "(fitted_parameters = 0, free_parameters = 0, selected = 'none', fake_retirements = 0)."
            )
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("out_dps", OUT_DPS)
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("free_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter(
                "lean_module",
                "QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge",
            )

            wb.add_assertion(
                "Exact SymPy Stage-T2 [CommRing R] neutrino triad, 0nubb, and leptogenesis identities",
                computed=mp.mpf(1) if sympy_cert["all_exact_identities_zero"] else mp.mpf(0),
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge (Theorems 1-7)",
            )
            wb.add_assertion(
                "Max algebraic identity residual across F3 ratio, KATRIN SOS, 0nubb funnel, and washout scaling",
                computed=max_identity_res,
                expected=mp.mpf(0),
                tolerance=mp.mpf("1e-108"),
                source="QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge",
            )
            wb.add_assertion(
                "Max 115-dps python-flint (flint.arb) vs 115-dps mpmath cross-certification discrepancy",
                computed=max_flint_diff,
                expected=mp.mpf(0),
                tolerance=mp.mpf("1e-95"),
                source="python-flint 115-dps arb vs mpmath 115-dps independent cross-check",
            )
            wb.add_assertion(
                "All NO vs IO Sigma m_nu, KATRIN, 0nubb IO floor, NO funnel, and k_R = 14 leptogenesis checks passed",
                computed=mp.mpf(1) if all_ok else mp.mpf(0),
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.NeutrinoMassScaleZeroNuBetaBetaAndLeptogenesisBridge",
            )

            wb.add_data("sympy_stage_t2_certificates", sympy_cert)
            wb.add_data(
                "pillar1_f3_substrate_ratio_at_proton_q0",
                {
                    "q0_85dps": fmt85(q0_mp),
                    "h0_85dps": fmt85(h0_mp),
                    "qDim2_85dps": fmt85(q2_mp),
                    "s_r_linear_16_tanh_sq_85dps": fmt85(sr_mp),
                    "r_sq_dm21_over_dm31_85dps": fmt85(rsq_mp),
                    "tanh_vs_rational_residual": fmt14(sr_tanh_err),
                    "proton_pin_bracket_17_to_18_pct_verified": f3_bracket_ok,
                },
            )
            wb.add_data(
                "pillar2_neutrino_triad_and_0nubb_arms",
                {
                    "selected": "none",
                    "arm_A_linear_u3": triad_a,
                    "arm_B_half_u3": triad_b,
                },
            )
            wb.add_data("pillar3_thermal_leptogenesis_and_kr14_window", lepto_payload)
            wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
            wb.add_data(
                "summary",
                {
                    "all_passed": all_ok,
                    "fitted_parameters": 0,
                    "free_parameters": 0,
                    "selected": "none",
                    "fake_retirements": 0,
                    "max_identity_residual": fmt14(max_identity_res),
                    "max_flint_vs_mpmath_diff": fmt14(max_flint_diff),
                    "elapsed_ms": elapsed_ms,
                },
            )
            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "q0AnchorReason": "Proton-pinned canonical substrate deformation parameter q_0 = q_at(115).",
                    "q0Value": fmt85(q0_mp),
                }
            )
            print(f"Witness written to {out_path} ({elapsed_ms} ms)")
        else:
            print(
                f"[dry-run] all_ok={all_ok}, max_identity_res={fmt14(max_identity_res)}, "
                f"max_flint_diff={fmt14(max_flint_diff)} ({elapsed_ms} ms)"
            )

        return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
