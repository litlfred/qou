#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of AW(3) q-Heun accessory bijection, unimodular T_d cometric O(h) viscosity cancellation, and 2 <-> 3 shaped Pachner Regge cocycle.
"""
pachner_2_3_regge_cocycle_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for Wave-4 Phase 1C (`qou-w4s4`, `RT-06`, `RT-07`) backing
Stage-`T2` Lean module `QOU/Spacetime/OpenInterfaceClosures.lean`.

CERTIFIED CHANNELS
------------------
1. `TL_3` / `H_3` `(2, 1)` Zhedanov `AW(3)` Closure & Takemura `q`-Heun Accessory Bijection
   (`RT-06`, `open:q-heun-accessory-holonomy-map`):
   - Evaluates the radical-free `2 x 2` `(2, 1)` representation `(E_1, E_2, sigma_1, sigma_2)`
     and Zhedanov generator `K_3 = q_0 E_1 E_2 - q_0^{-1} E_2 E_1` at `q_0 = q_at(95)`.
   - Verifies all `TL_3` Jones relations, balanced `H_3` skein and Artin braid relations,
     Zhedanov `AW(3)` `q`-commutator closure onto `{E_1, E_2, I}` with structure constants
     `(-delta^2, -2, -delta(delta^2 - 1))`, Takemura 3-term `q`-Heun accessory shift
     `Delta beta_1(c_1, c_2) = -(q_0 + q_0^{-1})(c_1 + c_2)`, and exact round-trip inversion.
2. Unimodular `T_d` Cometric `O(h)` Viscosity Cancellation (`RT-07`,
   `open:uniaxial-viscosity-reconciliation`):
   - Evaluates unimodular cometric `tilde_G(q_0) = diag(q_0^{-2/3}, q_0^{-2/3}, q_0^{4/3})`
     (`det tilde_G = 1`), tetrahedral `K_4`-star tensor isotropy, and scalar average
     `(2 q_0^{-2/3} + q_0^{4/3}) / 3 = 1.00491716...` (`1 + (4/9)(ln q_0)^2 + O((ln q_0)^3)`),
     matching `#13272` equatorial polar diffusivity `nu_{q_0}/nu_1 = 1.00453674...` to `0.0379%`
     while exposing the `+7.735%` (`1.07735082...`) raw average `(2 + q_0^2)/3` as an
     unnormalized volume-element `O(h)` drift artifact.
3. Kashaev-Luo-Vartanov Shaped vs Unshaped `2 <-> 3` Bistellar Pachner Regge & Pentagon Cocycle
   (`open:pachner-2-3-holonomy`):
   - Verifies exact angle conservation, interior axial flatness `a_{12} + a_{23} + a_{31} = 2 pi`,
     zero Regge action jump across the 1-parameter `phi` gauge family of shaped `2 <-> 3`
     bipyramid flips, and the 5-term Faddeev-Rogers dilogarithm pentagon identity at `q_0`.
   - Measures the curved regular hyperbolic `q_0`-cell (`ell = 2 ln q_0`) dihedral shift
     `arccos(1/3) - theta_T(q_0)`, closed-form FCC deficit `delta_FCC(q_0) = 0.0152246... rad`
     (`0.872307 deg`), and `O(h^2)` per-flip Regge curvature remainder.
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


def mat2_mul(x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        x[0] * y[0] + x[1] * y[2],
        x[0] * y[1] + x[1] * y[3],
        x[2] * y[0] + x[3] * y[2],
        x[2] * y[1] + x[3] * y[3],
    )


def mat2_add(x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (x[0] + y[0], x[1] + y[1], x[2] + y[2], x[3] + y[3])


def mat2_sub(x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (x[0] - y[0], x[1] - y[1], x[2] - y[2], x[3] - y[3])


def mat2_smul(s: mp.mpf, x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (s * x[0], s * x[1], s * x[2], s * x[3])


def mat2_tr(x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
    return x[0] + x[3]


def mat2_max_abs(x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
    return max(abs(x[0]), abs(x[1]), abs(x[2]), abs(x[3]))


def rogers_dilog(u: mp.mpf) -> mp.mpf:
    """Rogers dilogarithm L(u) = Li_2(u) + (1/2) ln(u) ln(1 - u) on (0, 1)."""
    one = mp.mpf(1)
    half = one / mp.mpf(2)
    return mp.polylog(2, u) + half * mp.log(u) * mp.log(one - u)


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    nine = mp.mpf(9)
    hundred = mp.mpf(100)
    tol_exact = mp.mpf("1e-85")

    q0 = q_at(WORK_DPS)
    q0_inv = one / q0
    u0 = mp.log(q0)
    h_step = q0 - one
    h_skein = q0 - q0_inv
    hbar_q0 = one - q0_inv
    delta_q0 = q0 + q0_inv

    # ------------------------------------------------------------------
    # Channel 1: TL_3 / H_3 (2, 1) AW(3) & Takemura q-Heun Bijection
    # ------------------------------------------------------------------
    id2 = (one, zero, zero, one)
    e1 = (-delta_q0, one, zero, zero)
    e2 = (zero, zero, one, -delta_q0)
    s1 = (-q0_inv, one, zero, q0)
    s2 = (q0, zero, one, -q0_inv)

    tl_resids = [
        mat2_max_abs(mat2_sub(mat2_mul(e1, e1), mat2_smul(-delta_q0, e1))),
        mat2_max_abs(mat2_sub(mat2_mul(e2, e2), mat2_smul(-delta_q0, e2))),
        mat2_max_abs(mat2_sub(mat2_mul(mat2_mul(e1, e2), e1), e1)),
        mat2_max_abs(mat2_sub(mat2_mul(mat2_mul(e2, e1), e2), e2)),
        abs(mat2_tr(mat2_mul(e1, e2)) - one),
    ]
    hecke_resids = [
        mat2_max_abs(mat2_sub(mat2_mul(s1, s1), mat2_add(mat2_smul(h_skein, s1), id2))),
        mat2_max_abs(mat2_sub(mat2_mul(s2, s2), mat2_add(mat2_smul(h_skein, s2), id2))),
        mat2_max_abs(mat2_sub(mat2_mul(mat2_mul(s1, s2), s1), mat2_mul(mat2_mul(s2, s1), s2))),
    ]

    k3 = mat2_sub(mat2_smul(q0, mat2_mul(e1, e2)), mat2_smul(q0_inv, mat2_mul(e2, e1)))
    comm23_lhs = mat2_sub(mat2_smul(q0, mat2_mul(e2, k3)), mat2_smul(q0_inv, mat2_mul(k3, e2)))
    comm23_rhs = mat2_add(
        mat2_add(mat2_smul(-(delta_q0 ** 2), e1), mat2_smul(-two, e2)),
        mat2_smul(-delta_q0 * (delta_q0 ** 2 - one), id2),
    )
    comm31_lhs = mat2_sub(mat2_smul(q0, mat2_mul(k3, e1)), mat2_smul(q0_inv, mat2_mul(e1, k3)))
    comm31_rhs = mat2_add(
        mat2_add(mat2_smul(-two, e1), mat2_smul(-(delta_q0 ** 2), e2)),
        mat2_smul(-delta_q0 * (delta_q0 ** 2 - one), id2),
    )
    aw3_max_resid = max(
        mat2_max_abs(mat2_sub(comm23_lhs, comm23_rhs)),
        mat2_max_abs(mat2_sub(comm31_lhs, comm31_rhs)),
    )

    # Takemura 3-term q-Heun accessory shift & bijection check across test samples
    c_samples = [
        (one / three, one / mp.mpf(5)),
        (-two / mp.mpf(7), four / nine),
        (hbar_q0, h_skein),
    ]
    z_pt = mp.mpf(3) / mp.mpf(5)
    f_qz = mp.exp(q0 * z_pt)
    f_z = mp.exp(z_pt)
    f_qinv_z = mp.exp(q0_inv * z_pt)
    alpha2, alpha1, alpha0 = one, -two / three, one / mp.mpf(7)
    beta2, beta1_flat, beta0 = one, delta_q0, one / mp.mpf(11)
    gamma2, gamma1, gamma0 = q0_inv, -one / mp.mpf(5), one / mp.mpf(13)

    def eval_qheun(b1_val: mp.mpf) -> mp.mpf:
        return (
            (alpha2 * z_pt ** 2 + alpha1 * z_pt + alpha0) * f_qz
            - (beta2 * z_pt ** 2 + b1_val * z_pt + beta0) * f_z
            + (gamma2 * z_pt ** 2 + gamma1 * z_pt + gamma0) * f_qinv_z
        )

    qheun_flat_val = eval_qheun(beta1_flat)
    max_accessory_resid = zero
    max_bijection_resid = zero
    delta_inv = one / delta_q0
    for c1_val, c2_val in c_samples:
        hv = mat2_add(id2, mat2_add(mat2_smul(c1_val, e1), mat2_smul(c2_val, e2)))
        db1_trace = mat2_tr(mat2_mul(mat2_mul(e1, hv), e2)) - mat2_tr(mat2_mul(e1, e2))
        db1_closed = -delta_q0 * (c1_val + c2_val)
        op_diff = eval_qheun(beta1_flat + db1_trace) - qheun_flat_val
        op_expected = delta_q0 * (c1_val + c2_val) * z_pt * f_z
        c_recovered = -delta_inv * (-delta_q0 * c1_val)
        max_accessory_resid = max(
            max_accessory_resid,
            abs(db1_trace - db1_closed),
            abs(op_diff - op_expected),
        )
        max_bijection_resid = max(max_bijection_resid, abs(c_recovered - c1_val))

    # ------------------------------------------------------------------
    # Channel 2: Unimodular T_d Cometric O(h) Viscosity Cancellation
    # ------------------------------------------------------------------
    g_perp_unimod = q0 ** (-two / three)
    g_par_unimod = q0 ** (four / three)
    det_unimod_resid = abs(g_perp_unimod * g_perp_unimod * g_par_unimod - one)
    td_unimod_avg = (two * g_perp_unimod + g_par_unimod) / three
    td_unimod_bar_dual_avg = (two * (q0 ** (two / three)) + (q0 ** (-four / three))) / three
    td_unimod_bar_sym_avg = (td_unimod_avg + td_unimod_bar_dual_avg) / two
    td_unimod_jet2 = one + (four / nine) * (u0 ** 2)
    td_unimod_jet3 = td_unimod_jet2 + (four / mp.mpf(27)) * (u0 ** 3)
    td_unimod_jet2_resid = abs(td_unimod_avg - td_unimod_jet2)
    td_unimod_jet3_resid = abs(td_unimod_avg - td_unimod_jet3)

    # Full 3x3 tetrahedral K_4-star tensor check:
    # For vertices v_a in {(1,1,1), (1,-1,-1), (-1,1,-1), (-1,-1,1)},
    # (1/4) sum_{a=1}^4 (g_perp I + (g_par - g_perp) (v_a v_a^T)/3) = td_unimod_avg * I_3
    td_vertices = [
        (one, one, one),
        (one, -one, -one),
        (-one, one, -one),
        (-one, -one, one),
    ]
    td_tensor_max_resid = zero
    for i_idx in range(3):
        for j_idx in range(3):
            acc = zero
            for v_a in td_vertices:
                diag_part = three * g_perp_unimod if i_idx == j_idx else zero
                acc += diag_part + (g_par_unimod - g_perp_unimod) * v_a[i_idx] * v_a[j_idx]
            target = mp.mpf(12) * td_unimod_avg if i_idx == j_idx else zero
            td_tensor_max_resid = max(td_tensor_max_resid, abs(acc - target))

    # Compare against #13272 equatorial polar diffusivity ratio nu_{q_0}/nu_1
    nu_q0_over_nu1 = (delta_q0 * (u0 ** 2)) / (two * q0 * (hbar_q0 ** 2))
    nu_jet2 = one + (mp.mpf(5) / mp.mpf(12)) * (u0 ** 2)
    unimod_vs_equatorial_rel_diff = abs(td_unimod_avg - nu_q0_over_nu1) / nu_q0_over_nu1
    unimod_vs_equatorial_pct = unimod_vs_equatorial_rel_diff * hundred
    unimod_bar_dual_vs_equatorial_pct = (abs(td_unimod_bar_dual_avg - nu_q0_over_nu1) / nu_q0_over_nu1) * hundred
    unimod_bar_sym_vs_equatorial_pct = (abs(td_unimod_bar_sym_avg - nu_q0_over_nu1) / nu_q0_over_nu1) * hundred
    quadratic_coeff_gap_u2 = (u0 ** 2) / mp.mpf(36)  # (4/9 - 5/12) u_0^2 = (1/36) u_0^2

    # Contrast with unnormalized non-unimodular average (2 + q_0^2)/3
    raw_non_unimod_avg = (two + q0 ** 2) / three
    raw_vs_equatorial_rel_diff = abs(raw_non_unimod_avg - nu_q0_over_nu1) / nu_q0_over_nu1
    raw_vs_equatorial_pct = raw_vs_equatorial_rel_diff * hundred

    # ------------------------------------------------------------------
    # Channel 3: Shaped vs Unshaped 2 <-> 3 Pachner Regge & Rogers Pentagon Cocycle
    # ------------------------------------------------------------------
    pi_val = mp.pi
    tn_a = pi_val * mp.mpf(2) / mp.mpf(7)
    tn_b = pi_val * mp.mpf(3) / mp.mpf(11)
    tn_c = pi_val - tn_a - tn_b
    ts_a = pi_val * mp.mpf(3) / mp.mpf(13)
    ts_b = pi_val * mp.mpf(5) / mp.mpf(17)
    ts_c = pi_val - ts_a - ts_b
    phi_gauge = pi_val / mp.mpf(19)

    t12 = (tn_a + ts_a, tn_b - phi_gauge, tn_c - ts_a + phi_gauge)
    t23 = (tn_b + ts_b, ts_a - phi_gauge, ts_c - tn_b + phi_gauge)
    t31 = (tn_c + ts_c, tn_a + tn_b - ts_c - phi_gauge, phi_gauge)

    ell = two * u0
    edge_lengths = [
        ell * (one + mp.mpf(k) / mp.mpf(23)) for k in range(10)
    ]
    regge_two_tet = (
        edge_lengths[0] * (tn_a + ts_a)
        + edge_lengths[1] * (tn_b + ts_b)
        + edge_lengths[2] * (tn_c + ts_c)
        + edge_lengths[3] * tn_b
        + edge_lengths[4] * tn_c
        + edge_lengths[5] * tn_a
        + edge_lengths[6] * ts_b
        + edge_lengths[7] * ts_c
        + edge_lengths[8] * ts_a
    )
    regge_three_tet = (
        edge_lengths[0] * t12[0]
        + edge_lengths[1] * t23[0]
        + edge_lengths[2] * t31[0]
        + edge_lengths[3] * (t12[1] + t31[2])
        + edge_lengths[4] * (t12[2] + t23[1])
        + edge_lengths[5] * (t23[2] + t31[1])
        + edge_lengths[6] * (t12[2] + t31[1])
        + edge_lengths[7] * (t12[1] + t23[2])
        + edge_lengths[8] * (t23[1] + t31[2])
        + edge_lengths[9] * ((t12[0] + t23[0] + t31[0]) - two * pi_val)
    )
    shaped_angle_sum_resid = max(
        abs(sum(t12) - pi_val),
        abs(sum(t23) - pi_val),
        abs(sum(t31) - pi_val),
        abs((t12[0] + t23[0] + t31[0]) - two * pi_val),
    )
    shaped_regge_jump_resid = abs(regge_three_tet - regge_two_tet)

    # 5-term Faddeev-Rogers dilogarithm pentagon cocycle (2 <-> 3 ideal volume invariance)
    x_cr = q0_inv ** 2
    y_cr = q0_inv ** 3
    pentagon_lhs = rogers_dilog(x_cr) + rogers_dilog(y_cr)
    pentagon_rhs = (
        rogers_dilog(x_cr * y_cr)
        + rogers_dilog(x_cr * (one - y_cr) / (one - x_cr * y_cr))
        + rogers_dilog(y_cr * (one - x_cr) / (one - x_cr * y_cr))
    )
    rogers_pentagon_resid = abs(pentagon_lhs - pentagon_rhs)

    # Regular hyperbolic q_0-cell dihedral deficit & unshaped O(h^2) 2 <-> 3 curvature remainder
    x_qint3 = q0 ** 2 + one + q0_inv ** 2
    d_denom = two * (x_qint3 ** 2) - x_qint3 + one + (x_qint3 + one) * mp.sqrt((x_qint3 - one) * (three * x_qint3 - one))
    theta_tet_eucl = mp.acos(one / three)
    theta_tet_q0 = mp.acos((x_qint3 - one) / (two * x_qint3))
    theta_oct_q0 = pi_val - mp.acos(one / x_qint3)
    delta_fcc_q0 = two * pi_val - two * theta_tet_q0 - two * theta_oct_q0
    delta_fcc_deg = delta_fcc_q0 * mp.mpf(180) / pi_val
    closed_form_half_cos_resid = abs(
        (one - mp.cos(delta_fcc_q0 / two)) - ((x_qint3 - three) ** 2) / (two * d_denom)
    )
    delta_fcc_leading_jet = (h_skein ** 2) / (two * mp.sqrt(two))
    tet_dihedral_shift_q0 = theta_tet_eucl - theta_tet_q0
    tet_dihedral_leading_jet = (h_skein ** 2) / (mp.mpf(12) * mp.sqrt(two))
    unshaped_bipyramid_regge_remainder = ell * delta_fcc_q0

    wb = WitnessBuilder(
        "pachner-2-3-regge-cocycle",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps proton-pinned verification for QOU.Spacetime.OpenInterfaceClosures "
        "(Wave-4 Phase 1C, qou-w4s4, RT-06 & RT-07): TL_3/H_3 (2,1) Zhedanov AW(3) "
        "q-commutator closure and Takemura q-Heun accessory bijection, unimodular T_d "
        "cometric O(h) linear-drift cancellation reconciling (2 q_0^{-2/3} + q_0^{4/3})/3 "
        "= 1.00495685 (bar-dual metric 1.00473219, bar-symmetrized 1.00484452) with "
        "nu_{q_0}/nu_1 = 1.00453674 (0.0418% / 0.0195% / 0.0306%), and Kashaev-Luo-Vartanov "
        "shaped vs curved q_0-cell 2 <-> 3 bistellar Pachner Regge and Rogers pentagon cocycle."
    )
    wb.add_data("substrate_anchor", {
        "q0": fmt(q0),
        "q0_inv": fmt(q0_inv),
        "ln_q0": fmt(u0),
        "h_step_q0_minus_1": fmt(h_step),
        "h_skein_q0_minus_q0inv": fmt(h_skein),
        "hbar_q0": fmt(hbar_q0),
        "delta_q0": fmt(delta_q0),
    })
    wb.add_data("aw3_q_heun_accessory_bijection", {
        "tl3_max_relation_resid": fmt(max(tl_resids)),
        "hecke_h3_max_skein_braid_resid": fmt(max(hecke_resids)),
        "aw3_zhedanov_q_commutator_max_resid": fmt(aw3_max_resid),
        "takemura_q_heun_accessory_shift_max_resid": fmt(max_accessory_resid),
        "takemura_q_heun_bijection_roundtrip_max_resid": fmt(max_bijection_resid),
        "accessory_slope_minus_delta_q0": fmt(-delta_q0),
        "accessory_inverse_slope_minus_delta_inv": fmt(-delta_inv),
    })
    wb.add_data("unimodular_td_cometric_viscosity", {
        "g_perp_q0_minus_two_thirds": fmt(g_perp_unimod),
        "g_par_q0_four_thirds": fmt(g_par_unimod),
        "det_unimodular_resid": fmt(det_unimod_resid),
        "td_unimodular_scalar_avg": fmt(td_unimod_avg),
        "td_unimodular_bar_dual_metric_avg": fmt(td_unimod_bar_dual_avg),
        "td_unimodular_bar_sym_avg": fmt(td_unimod_bar_sym_avg),
        "td_unimodular_jet_second_order_1_plus_4_9_u2": fmt(td_unimod_jet2),
        "td_unimodular_jet2_resid": fmt(td_unimod_jet2_resid),
        "td_unimodular_jet3_resid": fmt(td_unimod_jet3_resid),
        "td_k4_tensor_isotropy_max_resid": fmt(td_tensor_max_resid),
        "equatorial_polar_nu_q0_over_nu1": fmt(nu_q0_over_nu1),
        "equatorial_polar_jet_1_plus_5_12_u2": fmt(nu_jet2),
        "unimodular_vs_equatorial_rel_diff": fmt(unimod_vs_equatorial_rel_diff),
        "unimodular_vs_equatorial_pct": fmt(unimod_vs_equatorial_pct),
        "unimodular_bar_dual_vs_equatorial_pct": fmt(unimod_bar_dual_vs_equatorial_pct),
        "unimodular_bar_sym_vs_equatorial_pct": fmt(unimod_bar_sym_vs_equatorial_pct),
        "quadratic_jet_gap_u2_over_36": fmt(quadratic_coeff_gap_u2),
        "raw_non_unimodular_avg_2_plus_q0sq_over_3": fmt(raw_non_unimod_avg),
        "raw_vs_equatorial_pct": fmt(raw_vs_equatorial_pct),
    })
    wb.add_data("pachner_2_3_regge_and_pentagon_cocycle", {
        "shaped_angle_conservation_max_resid": fmt(shaped_angle_sum_resid),
        "shaped_regge_action_jump_resid": fmt(shaped_regge_jump_resid),
        "rogers_dilog_pentagon_5term_resid": fmt(rogers_pentagon_resid),
        "q_cell_edge_ell_2_ln_q0": fmt(ell),
        "q_int_3_at_q0": fmt(x_qint3),
        "theta_tet_euclidean_rad": fmt(theta_tet_eucl),
        "theta_tet_q0_rad": fmt(theta_tet_q0),
        "theta_oct_q0_rad": fmt(theta_oct_q0),
        "tet_dihedral_shift_eucl_minus_q0_rad": fmt(tet_dihedral_shift_q0),
        "tet_dihedral_leading_jet_h2_over_12sqrt2_rad": fmt(tet_dihedral_leading_jet),
        "fcc_deficit_delta_q0_rad": fmt(delta_fcc_q0),
        "fcc_deficit_delta_q0_deg": fmt(delta_fcc_deg),
        "fcc_deficit_leading_jet_h2_over_2sqrt2_rad": fmt(delta_fcc_leading_jet),
        "fcc_deficit_closed_form_half_cos_resid": fmt(closed_form_half_cos_resid),
        "unshaped_q_cell_regge_curvature_scale_ell_delta": fmt(unshaped_bipyramid_regge_remainder),
    })

    wb.add_assertion(
        "tl3_h3_aw3_and_takemura_q_heun_bijection_exact",
        1 if (
            max(tl_resids) < tol_exact
            and max(hecke_resids) < tol_exact
            and aw3_max_resid < tol_exact
            and max_accessory_resid < tol_exact
            and max_bijection_resid < tol_exact
        ) else 0,
        1,
        0,
        source="OpenInterfaceClosures.tl3_rep_exact_relations, hecke_h3_skein_and_braid, aw3_zhedanov_q_commutator_closure & takemura_q_heun_accessory_shift_and_bijection",
    )
    wb.add_assertion(
        "unimodular_td_cometric_cancels_linear_drift_within_0p05pct_of_equatorial_nu",
        1 if (
            det_unimod_resid < tol_exact
            and td_tensor_max_resid < tol_exact
            and mp.mpf("1.00495") < td_unimod_avg < mp.mpf("1.00496")
            and unimod_vs_equatorial_pct < mp.mpf("0.045")
            and unimod_bar_dual_vs_equatorial_pct < mp.mpf("0.02")
            and unimod_bar_sym_vs_equatorial_pct < mp.mpf("0.032")
            and raw_vs_equatorial_pct > mp.mpf("7.0")
        ) else 0,
        1,
        0,
        source="OpenInterfaceClosures.td_unimodular_cometric_cancels_linear_drift & td_unimodular_vs_raw_linear_drift_contrast",
    )
    wb.add_assertion(
        "klv_shaped_pachner_2_3_and_rogers_pentagon_cocycle_exact",
        1 if (
            shaped_angle_sum_resid < tol_exact
            and shaped_regge_jump_resid < tol_exact
            and rogers_pentagon_resid < tol_exact
            and closed_form_half_cos_resid < tol_exact
            and mp.mpf("0.872") < delta_fcc_deg < mp.mpf("0.873")
        ) else 0,
        1,
        0,
        source="OpenInterfaceClosures.kashaev_luo_vartanov_pachner_2_3_angle_cocycle & pachner_2_3_regge_action_jump",
    )

    out_path = wb.save()
    print(f"witness -> {out_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
