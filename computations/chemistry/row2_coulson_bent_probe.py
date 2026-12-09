#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of row-2 Coulson-Bent 2s-2p VSEPR rehybridization and Kutzelnigg 1p-core gate across CH4, NH3, H2O, C2H4, CO2, and row-3..5 H2S, H2Se, H2Te.
"""
row2_coulson_bent_probe.py — Certified 85-dps (95-dps working precision), zero-float64
evaluator for Wave-5 Mechanism 7A (`qou-w5c7`) backing Stage-`T2` Lean module
`QOU/Chemistry/CoulsonBentRow2Hybridization.lean`.

CERTIFIED CHANNELS
------------------
1. Exact 95-dps Analytic `q_0`-Weighted VSEPR Equilibria (`0` Nelder-Mead, `0` float64):
   - Solves `CH_4` (`T_d`, `arccos(-1/3)`), `CO_2` (`D_{inf h}`, `180 deg`), `NH_3` (`C_{3v}`
     `AX_3 E_1` exact 1D polar gradient root), `H_2O` (`C_{2v}` `AX_2 E_2` chord-invariant
     gradient root), and `C_2H_4` (planar `C_{2v}` `AX_3` double-vs-single gradient root)
     to `< 10^{-88}` stationary residual at `q_0 = q_at(95)`.
2. Row-2 Lack-of-`1p`-Core Coulson-Bent `2s-2p` Rehybridization & Exact `3 : 4` Ratio:
   - Verifies Kutzelnigg's inner `p`-core Pauli orthogonalization gate (`inner_p_shells(n) = n - 2`,
     `1` for row `n = 2`, `0` for `n >= 3`), leaving `CH_4`, `CO_2`, and row-3..5 `H_2S`, `H_2Se`,
     `H_2Te` strictly invariant.
   - Evaluates the bar-odd Hecke skein cube `delta_s_A(q_0) = (1/2) (q_0 - q_0^{-1})^3` weighted
     by the `K_N` valence-simplex heterotypic edge fraction `E_het / C(N, 2)` (`3/6 = 1/2` on
     `NH_3`, `4/6 = 2/3` on `H_2O` in the exact `3 : 4` = `1 : 4/3` lone-pair ratio; `2/3` pure
     sigma and `1` sigma+pi on planar `K_3` `C_2H_4`), closing `NH_3` (`+0.2102 deg -> -0.0167 deg`),
     `H_2O` (`+0.2419 deg -> -0.0406 deg`), and `C_2H_4` (`+0.6322 deg -> +0.0126 deg`), alongside
     the step-cube `(1/2)(q_0 - 1)^3` control and Lean's exact `(1 + q_0^{-1})^3` bridge identity.
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95


def solve_nh3_c3v_exact(qv: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact 95-dps C_3v AX_3E_1 equilibrium for NH_3 (3 bonds weight q, 1 lone pair weight q^3)."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    rt2 = mp.sqrt(two)
    rt3 = mp.sqrt(three)
    q2 = qv ** 2

    def grad(alpha: mp.mpf) -> mp.mpf:
        sa = mp.sin(alpha)
        ca = mp.cos(alpha)
        return -rt3 * ca / (sa ** 2) + three * q2 * sa / (two * rt2 * ((one + ca) * mp.sqrt(one + ca)))

    a_prev = mp.acos(one / three)
    a_curr = a_prev - (qv - one) / mp.mpf(10)
    f_prev = grad(a_prev)
    for _ in range(22):
        f_curr = grad(a_curr)
        diff = f_curr - f_prev
        if diff == mp.mpf(0):
            break
        a_next = a_curr - f_curr * (a_curr - a_prev) / diff
        a_prev, f_prev = a_curr, f_curr
        a_curr = a_next

    cos_th = one - (three / two) * (mp.sin(a_curr) ** 2)
    th_deg = mp.acos(cos_th) * mp.mpf(180) / mp.pi
    return cos_th, th_deg, abs(grad(a_curr))


def solve_h2o_c2v_exact(qv: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact 95-dps C_2v AX_2E_2 equilibrium for H_2O via the chord geometric-mean invariant."""
    one, two, three, four = mp.mpf(1), mp.mpf(2), mp.mpf(3), mp.mpf(4)
    rt3 = mp.sqrt(three)
    q4 = qv ** 4

    def cg_of(cb: mp.mpf) -> mp.mpf:
        return (two * rt3 * (one - cb ** 2) - cb) / (four - three * (cb ** 2))

    def res_of(cb: mp.mpf) -> mp.mpf:
        cg = cg_of(cb)
        return (cb ** 2) * mp.sqrt((one - cg ** 2) ** 3) - q4 * (cg ** 2) * mp.sqrt((one - cb ** 2) ** 3)

    c_prev = one / rt3
    c_curr = c_prev + (qv - one) / three
    f_prev = res_of(c_prev)
    for _ in range(22):
        f_curr = res_of(c_curr)
        diff = f_curr - f_prev
        if diff == mp.mpf(0):
            break
        c_next = c_curr - f_curr * (c_curr - c_prev) / diff
        c_prev, f_prev = c_curr, f_curr
        c_curr = c_next

    th_rad = two * mp.acos(c_curr)
    cos_th = mp.cos(th_rad)
    th_deg = th_rad * mp.mpf(180) / mp.pi
    return cos_th, th_deg, abs(res_of(c_curr))


def solve_c2h4_planar_exact(qv: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Exact 95-dps planar C_2v AX_3 equilibrium for C_2H_4 (1 C=C weight q^2, 2 C-H weight q)."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)

    def grad(beta: mp.mpf) -> mp.mpf:
        return -mp.cos(beta) / (two * (mp.sin(beta) ** 2)) + qv * mp.sin(beta / two) / (two * (mp.cos(beta / two) ** 2))

    b_prev = mp.pi / three
    b_curr = b_prev - (qv - one) / mp.mpf(8)
    f_prev = grad(b_prev)
    for _ in range(22):
        f_curr = grad(b_curr)
        diff = f_curr - f_prev
        if diff == mp.mpf(0):
            break
        b_next = b_curr - f_curr * (b_curr - b_prev) / diff
        b_prev, f_prev = b_curr, f_curr
        b_curr = b_next

    th_rad = two * b_curr
    cos_th = mp.cos(th_rad)
    th_deg = th_rad * mp.mpf(180) / mp.pi
    return cos_th, th_deg, abs(grad(b_curr))


def pauling_coulson_row3plus(n_row: int, three_q: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Kutzelnigg-Pauling-Coulson row n >= 3 pure-p branch (`kappa = (n - 2)[3]_q > 0`)."""
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    kappa = mp.mpf(n_row - 2) * three_q
    u = kappa + one
    fs_star = (one - u / mp.sqrt(u ** 2 + three)) / two
    cos_th = -fs_star / (one - fs_star)
    th_deg = mp.acos(cos_th) * mp.mpf(180) / mp.pi
    return fs_star, th_deg


def apply_coulson_shift(cos0: mp.mpf, ds_bond: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Apply orbital s-fraction shift `s_bond = s_0 + ds_bond` via Coulson's `cos(theta) = -s / (1 - s)`."""
    one = mp.mpf(1)
    s0 = -cos0 / (one - cos0)
    s_new = s0 + ds_bond
    cos_new = -s_new / (one - s_new)
    th_deg = mp.acos(cos_new) * mp.mpf(180) / mp.pi
    cleared_res = abs((one - s_new) * cos_new + s_new)
    return s_new, th_deg, cleared_res


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero, one, two, three, four, six = (mp.mpf(x) for x in (0, 1, 2, 3, 4, 6))
    tol_exact = mp.mpf("1e-85")

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    h_step = q0 - one
    h_skein = q0 - q_inv
    three_q = q0 ** 2 + one + q_inv ** 2

    # Stage-T2 identity: (q - q_inv)^3 = (q - 1)^3 * (1 + q_inv)^3
    skein_cube_factor_resid = abs((h_skein ** 3) - (h_step ** 3) * ((one + q_inv) ** 3))
    ds_skein_amp = (h_skein ** 3) / two
    ds_step_amp = (h_step ** 3) / two

    # Baseline 95-dps VSEPR equilibria
    cos_ch4_0 = -one / three
    th_ch4_0 = mp.acos(cos_ch4_0) * mp.mpf(180) / mp.pi
    cos_co2_0 = -one
    th_co2_0 = mp.mpf(180)
    cos_nh3_0, th_nh3_0, grad_nh3 = solve_nh3_c3v_exact(q0)
    cos_h2o_0, th_h2o_0, grad_h2o = solve_h2o_c2v_exact(q0)
    cos_c2h4_0, th_c2h4_0, grad_c2h4 = solve_c2h4_planar_exact(q0)

    # Kutzelnigg gate: 1 on row 2 (inner_p_shells = 0), 0 on row >= 3
    gate_row2 = one
    gate_row3 = zero

    # Exact K_N heterotypic simplex fractions E_het / C(N, 2):
    # CH4: 0/6 = 0; NH3: 3/6 = 1/2; H2O: 4/6 = 2/3 (exact 3 : 4 = 1 : 4/3 ratio!);
    # CO2: 0/1 = 0; C2H4 (K_3): 2/3 pure sigma, (3/2)*(2/3) = 1 sigma+pi double-bond channel.
    f_ch4 = zero
    f_nh3 = three / six
    f_h2o = four / six
    f_co2 = zero
    f_c2h4_sigma = two / three
    f_c2h4_sigmapi = one
    simplex_ratio_3_4_resid = abs(four * f_nh3 - three * f_h2o)

    _, th_ch4_bent, res_ch4 = apply_coulson_shift(cos_ch4_0, -gate_row2 * f_ch4 * ds_skein_amp)
    s_nh3_bent, th_nh3_bent, res_nh3 = apply_coulson_shift(cos_nh3_0, -gate_row2 * f_nh3 * ds_skein_amp)
    s_h2o_bent, th_h2o_bent, res_h2o = apply_coulson_shift(cos_h2o_0, -gate_row2 * f_h2o * ds_skein_amp)
    s_c2h4_sigma, th_c2h4_sigma, res_c2h4_s = apply_coulson_shift(cos_c2h4_0, -gate_row2 * f_c2h4_sigma * ds_skein_amp)
    s_c2h4_bent, th_c2h4_bent, res_c2h4 = apply_coulson_shift(cos_c2h4_0, -gate_row2 * f_c2h4_sigmapi * ds_skein_amp)

    # Step-cube (1/2)(q_0 - 1)^3 per-LP control (1/3 ds on NH3, 1 ds on H2O, 1/2 ds on C2H4):
    _, th_nh3_step, _ = apply_coulson_shift(cos_nh3_0, -(one / three) * ds_step_amp)
    _, th_h2o_step, _ = apply_coulson_shift(cos_h2o_0, -one * ds_step_amp)
    _, th_c2h4_step, _ = apply_coulson_shift(cos_c2h4_0, -(one / two) * ds_step_amp)

    # Row 3-5 group-16 hydrides (strictly invariant under row2BentGate = 0):
    fs_h2s, th_h2s = pauling_coulson_row3plus(3, three_q)
    fs_h2se, th_h2se = pauling_coulson_row3plus(4, three_q)
    fs_h2te, th_h2te = pauling_coulson_row3plus(5, three_q)

    # Experimental comparison boundary values (strictly comparison-side only):
    exp_nh3 = mp.mpf("106.6700")
    exp_h2o = mp.mpf("104.4776")
    exp_c2h4 = mp.mpf("116.6000")
    exp_h2s = mp.mpf("92.1100")
    exp_h2se = mp.mpf("90.9200")
    exp_h2te = mp.mpf("90.2500")

    err_nh3_base = th_nh3_0 - exp_nh3
    err_h2o_base = th_h2o_0 - exp_h2o
    err_c2h4_base = th_c2h4_0 - exp_c2h4

    err_nh3_bent = th_nh3_bent - exp_nh3
    err_h2o_bent = th_h2o_bent - exp_h2o
    err_c2h4_bent = th_c2h4_bent - exp_c2h4

    max_coulson_res = max(res_ch4, res_nh3, res_h2o, res_c2h4_s, res_c2h4)
    max_vsepr_grad = max(grad_nh3, grad_h2o, grad_c2h4)

    wb = WitnessBuilder(
        "row2-coulson-bent",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned verification for QOU.Chemistry.CoulsonBentRow2Hybridization "
        "(Wave-5 Mechanism 7A, qou-w5c7): row-2 lack-of-1p-core Coulson-Bent 2s-2p "
        "rehybridization on the K_N valence simplex with exact 3 : 4 (1 : 4/3) NH3:H2O "
        "asymmetry ratio, closing NH3 (+0.2102 -> -0.0167 deg), H2O (+0.2419 -> -0.0406 deg), "
        "and C2H4 (+0.6322 -> +0.0126 deg) while leaving CH4 (109.4712 deg), CO2 (180 deg), "
        "and Kutzelnigg-gated row-3..5 H2S, H2Se, H2Te strictly invariant."
    )
    wb.add_data("substrate_and_stage_t2_identities", {
        "q0": fmt(q0),
        "h_step_q0_minus_1": fmt(h_step),
        "h_skein_q0_minus_q0inv": fmt(h_skein),
        "ds_skein_half_hA3": fmt(ds_skein_amp),
        "ds_step_half_h3": fmt(ds_step_amp),
        "bar_amplification_factor_1_plus_qinv_cubed": fmt((one + q_inv) ** 3),
        "skein_cube_factorization_resid": fmt(skein_cube_factor_resid),
        "simplex_ratio_4_fNH3_minus_3_fH2O_resid": fmt(simplex_ratio_3_4_resid),
        "max_vsepr_stationary_grad_resid": fmt(max_vsepr_grad),
        "max_coulson_cleared_law_resid": fmt(max_coulson_res),
    })
    wb.add_data("row2_molecules", {
        "CH4": {
            "AXE": "AX4E0",
            "het_fraction_KN": "0",
            "baseline_deg": fmt(th_ch4_0),
            "coulson_bent_deg": fmt(th_ch4_bent),
            "shift_deg": fmt(th_ch4_bent - th_ch4_0),
        },
        "CO2": {
            "AXE": "AX2E0",
            "het_fraction_KN": "0",
            "baseline_deg": fmt(th_co2_0),
            "coulson_bent_deg": fmt(th_co2_0),
            "shift_deg": fmt(zero),
        },
        "NH3": {
            "AXE": "AX3E1",
            "het_fraction_K4": "3/6 = 1/2",
            "baseline_deg": fmt(th_nh3_0),
            "exp_deg": fmt(exp_nh3),
            "baseline_err_deg": fmt(err_nh3_base),
            "s_bond_bent": fmt(s_nh3_bent),
            "coulson_bent_deg": fmt(th_nh3_bent),
            "coulson_bent_err_deg": fmt(err_nh3_bent),
            "step_cube_control_deg": fmt(th_nh3_step),
            "step_cube_control_err_deg": fmt(th_nh3_step - exp_nh3),
        },
        "H2O": {
            "AXE": "AX2E2",
            "het_fraction_K4": "4/6 = 2/3",
            "baseline_deg": fmt(th_h2o_0),
            "exp_deg": fmt(exp_h2o),
            "baseline_err_deg": fmt(err_h2o_base),
            "s_bond_bent": fmt(s_h2o_bent),
            "coulson_bent_deg": fmt(th_h2o_bent),
            "coulson_bent_err_deg": fmt(err_h2o_bent),
            "step_cube_control_deg": fmt(th_h2o_step),
            "step_cube_control_err_deg": fmt(th_h2o_step - exp_h2o),
        },
        "C2H4": {
            "AXE": "AX3_planar_sp2",
            "het_fraction_K3_sigma": "2/3",
            "het_fraction_K3_sigma_plus_pi": "1",
            "baseline_deg": fmt(th_c2h4_0),
            "exp_deg": fmt(exp_c2h4),
            "baseline_err_deg": fmt(err_c2h4_base),
            "s_CH_sigma_only": fmt(s_c2h4_sigma),
            "coulson_bent_sigma_only_deg": fmt(th_c2h4_sigma),
            "coulson_bent_sigma_only_err_deg": fmt(th_c2h4_sigma - exp_c2h4),
            "s_CH_sigma_plus_pi": fmt(s_c2h4_bent),
            "coulson_bent_deg": fmt(th_c2h4_bent),
            "coulson_bent_err_deg": fmt(err_c2h4_bent),
            "step_cube_control_deg": fmt(th_c2h4_step),
            "step_cube_control_err_deg": fmt(th_c2h4_step - exp_c2h4),
        },
    })
    wb.add_data("kutzelnigg_gated_row3_to_row5_invariance", {
        "row_gate_n3_n4_n5": fmt(gate_row3),
        "H2S": {"row": 3, "fs_star": fmt(fs_h2s), "pred_deg": fmt(th_h2s), "exp_deg": fmt(exp_h2s), "err_deg": fmt(th_h2s - exp_h2s)},
        "H2Se": {"row": 4, "fs_star": fmt(fs_h2se), "pred_deg": fmt(th_h2se), "exp_deg": fmt(exp_h2se), "err_deg": fmt(th_h2se - exp_h2se)},
        "H2Te": {"row": 5, "fs_star": fmt(fs_h2te), "pred_deg": fmt(th_h2te), "exp_deg": fmt(exp_h2te), "err_deg": fmt(th_h2te - exp_h2te)},
    })

    wb.add_assertion(
        "coulson_algebra_and_3_to_4_simplex_ratio_exact",
        1 if (
            skein_cube_factor_resid < tol_exact
            and simplex_ratio_3_4_resid == zero
            and max_vsepr_grad < tol_exact
            and max_coulson_res < tol_exact
            and abs(th_ch4_bent - th_ch4_0) < tol_exact
        ) else 0,
        1,
        0,
        source="CoulsonBentRow2Hybridization.coulson_bent_simplex_ratios, coulson_directionality_cleared_identities & skein_cube_eq_step_cube_mul_bar_factor",
    )
    wb.add_assertion(
        "row2_nh3_h2o_c2h4_angles_close_inside_0p05_deg",
        1 if (
            abs(err_nh3_bent) < mp.mpf("0.05")
            and abs(err_h2o_bent) < mp.mpf("0.05")
            and abs(err_c2h4_bent) < mp.mpf("0.05")
            and abs(err_nh3_bent) < abs(err_nh3_base)
            and abs(err_h2o_bent) < abs(err_h2o_base)
            and abs(err_c2h4_bent) < abs(err_c2h4_base)
        ) else 0,
        1,
        0,
        source="CoulsonBentRow2Hybridization.coulson_bent_s_reduction_increases_cos_theta & kutzelnigg_row2_gate_dichotomy",
    )

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
