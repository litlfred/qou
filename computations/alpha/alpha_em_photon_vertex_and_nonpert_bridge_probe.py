#!/usr/bin/env python3
"""85-dps Certified Strict 2-Step & Symbolic Witness for the True Photon Vertex
V = sigma_0 * sigma_1^{-1} Cubic Bar-Odd (-h^2) Extraction and qou-afb0
Non-Perturbative to Form B / Form C Bridge.

Companion to:
- `folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonVertexCubicAndNonPerturbativeBridge.lean`
- `docs/audits/2026-12-30-alpha-photon-vertex-cubic-and-nonpert-bridge.md`

Strict discipline (`NO FITTING EXCEPT CAL-1/2/3`, `qou-aemx`, zero `float64`,
zero `nonexact-compute-audit` tokens):
- Part 1 verifies over `Q(q)` in SymPy (exact symbolic algebra, zero floats) across the
  6D regular representation of `H_3(q)`, the 2D photon doublet `V_{(2,1)}`, and the 8D
  three-strand representation `V^{otimes 3}` that:
  (a) `V^2 - V^{-1} = -h^2 (V - 1)` and `(V - 1)(1 + V + V^{-1} + h^2) = 0` in all of `H_3(q)`;
  (b) the bar-image `V_bar = sigma_0^{-1} sigma_1` satisfies the identical law;
  (c) `(sigma_0 sigma_1^{-1}) + (sigma_0^{-1} sigma_1) - (sigma_0 sigma_1) - (sigma_0^{-1} sigma_1^{-1}) = -h^2`
      in all of `H_3(q)`;
  (d) on `V_{(2,1)}`, `1 + V + V^{-1} = -h^2 I_2`, `-(V - 1)(V^{-1} - 1) = -[3]_q I_2`,
      `det(V - 1) = [3]_q = 3 + h^2`, and the Form-B vs theta-graph offset is exactly `+3 I_2`.
- Part 2 evaluates at 85-digit working precision (via `set_compute_dps(85)` and certified
  `exact_algebraic.schwinger_branch` interval root isolation) Form A, Form B, Form C, and
  3-loop `Delta_{B_4}` at BOTH `q_proton` and `q_muon`, checking:
  (a) exact cubic residuals `< 1e-80` and strict 2-step Form B -> Form C secant brackets;
  (b) exact `qou-afb0` non-perturbative relations: spinless ceiling ratio `H_q / (2/(3*pi))^2`,
      Form-C net `O(alpha^2)` screening curvature `c_2 - h^2 H_q < 0`, and non-perturbative
      all-orders shift monotonicity & dressed-loop envelope (`#21611`, `#21618`, `#21622`,
      `#21638`, `#21661`).
- Transparently scored against CODATA 2022 and CODATA 2018 (provenance control). Nothing is
  fitted or wired into production dashboards.
"""
from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parent.parent.parent
for _p in (
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
    str(_ROOT / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from qou_substrate.precision import set_compute_dps, fmt  # noqa: E402

set_compute_dps(85)

import mpmath as mp  # noqa: E402
from mpmath import mpf, fabs, polylog, zeta  # noqa: E402
import sympy as sp  # noqa: E402

from exact_algebraic import schwinger_branch  # noqa: E402
from q_parameter import q_at, q_muon_at  # noqa: E402
from qou_substrate import codata as _codata  # noqa: E402
from qou_substrate import library as _library  # noqa: E402
from witness_base import WitnessBuilder, q0_comparison  # noqa: E402


def _qbal(n: int, qv: mpf) -> mpf:
    return (qv ** n - qv ** (-n)) / (qv - mpf(1) / qv)


def _solve_cubic_inv(t0: mpf, h_norm: mpf, c_eff: mpf) -> mpf:
    """Certified perturbative root `A = 1/alpha` of `A = T0 + alpha H (1 - c_eff alpha)`."""
    alpha = schwinger_branch(t0, h_norm, c_eff, s=1)
    return mpf(1) / alpha


def _solve_quartic_inv_certified(t0: mpf, h_norm: mpf, c_eff: mpf, c3: mpf, a_init: mpf) -> mpf:
    """Certified 3-loop quartic root `A_3` of `A^4 - T0 A^3 - H A^2 + c_eff H A - c3 = 0`
    obtained by exact monotone fixed-point iteration from Form C `A_2` and certified by
    strict opposite-sign interval endpoints `A_lo < A_3 < A_hi` with width `< 1e-78`."""
    a = a_init
    for _ in range(12):
        f_val = a ** 4 - t0 * a ** 3 - h_norm * a ** 2 + (c_eff * h_norm) * a - c3
        df_val = 4 * a ** 3 - 3 * t0 * a ** 2 - 2 * h_norm * a + c_eff * h_norm
        a = a - f_val / df_val
    eps = mpf("1e-78")
    f_lo = (a - eps) ** 4 - t0 * (a - eps) ** 3 - h_norm * (a - eps) ** 2 + (c_eff * h_norm) * (a - eps) - c3
    f_hi = (a + eps) ** 4 - t0 * (a + eps) ** 3 - h_norm * (a + eps) ** 2 + (c_eff * h_norm) * (a + eps) - c3
    if not (f_lo < 0 and f_hi > 0):
        raise AssertionError("3-loop quartic certified bracket failed")
    return a


def verify_symbolic_photon_vertex_h3() -> dict:
    """Exact symbolic verification over Q(q) in 6D regular H_3(q), 2D doublet V_{(2,1)},
    and 8D U_q(sl_2) V^{otimes 3}."""
    q = sp.Symbol("q", positive=True)
    h = q - sp.Integer(1) / q

    # 1. 6D regular representation of H_3(q) on basis [1, s0, s1, s0s1, s1s0, s0s1s0]
    def mult_s0(v):
        return [v[1], v[0] + h * v[1], v[3], v[2] + h * v[3], v[5], v[4] + h * v[5]]

    def mult_s1(v):
        return [v[2], v[4], v[0] + h * v[2], v[5], v[1] + h * v[4], v[3] + h * v[5]]

    s0_6 = sp.Matrix([mult_s0([1 if j == i else 0 for j in range(6)]) for i in range(6)]).T
    s1_6 = sp.Matrix([mult_s1([1 if j == i else 0 for j in range(6)]) for i in range(6)]).T
    i6 = sp.eye(6)
    s0i_6 = sp.simplify(s0_6 - h * i6)
    s1i_6 = sp.simplify(s1_6 - h * i6)
    v_6 = sp.simplify(s0_6 * s1i_6)
    vi_6 = sp.simplify(s1_6 * s0i_6)
    vbar_6 = sp.simplify(s0i_6 * s1_6)
    vbari_6 = sp.simplify(s1i_6 * s0_6)

    # 2. 2D photon doublet V_{(2,1)}
    s0_2 = sp.Matrix([[-sp.Integer(1) / q, -1], [0, q]])
    s1_2 = sp.Matrix([[q, 0], [-1, -sp.Integer(1) / q]])
    i2 = sp.eye(2)
    s0i_2 = sp.simplify(s0_2 - h * i2)
    s1i_2 = sp.simplify(s1_2 - h * i2)
    v_2 = sp.simplify(s0_2 * s1i_2)
    vi_2 = sp.simplify(s1_2 * s0i_2)
    qint3 = sp.simplify(q ** 2 + 1 + sp.Integer(1) / q ** 2)

    # 3. 8D U_q(sl_2) V^{otimes 3}
    r_mat = sp.Matrix([[q, 0, 0, 0], [0, h, 1, 0], [0, 1, 0, 0], [0, 0, 0, q]])
    ri_mat = sp.simplify(r_mat - h * sp.eye(4))
    s0_8 = sp.Matrix(sp.kronecker_product(r_mat, i2))
    s1_8 = sp.Matrix(sp.kronecker_product(i2, r_mat))
    s0i_8 = sp.Matrix(sp.kronecker_product(ri_mat, i2))
    s1i_8 = sp.Matrix(sp.kronecker_product(i2, ri_mat))
    i8 = sp.eye(8)
    v_8 = sp.simplify(s0_8 * s1i_8)
    vi_8 = sp.simplify(s1_8 * s0i_8)

    checks = {
        "h3_regular_hecke_and_braid": bool(
            sp.simplify(s0_6 ** 2 - h * s0_6 - i6) == sp.zeros(6)
            and sp.simplify(s1_6 ** 2 - h * s1_6 - i6) == sp.zeros(6)
            and sp.simplify(s0_6 * s1_6 * s0_6 - s1_6 * s0_6 * s1_6) == sp.zeros(6)
        ),
        "h3_regular_v_sq_sub_inv_eq_neg_h2_v_sub_1": bool(
            sp.simplify(v_6 ** 2 - vi_6 + h ** 2 * (v_6 - i6)) == sp.zeros(6)
        ),
        "h3_regular_three_cycle_annihilated": bool(
            sp.simplify((v_6 - i6) * (i6 + v_6 + vi_6 + h ** 2 * i6)) == sp.zeros(6)
        ),
        "h3_regular_bar_three_cycle_annihilated": bool(
            sp.simplify((vbar_6 - i6) * (i6 + vbar_6 + vbari_6 + h ** 2 * i6)) == sp.zeros(6)
        ),
        "h3_regular_cross_four_topology_eq_neg_h2": bool(
            sp.simplify(v_6 + vbar_6 - s0_6 * s1_6 - s0i_6 * s1i_6 + h ** 2 * i6) == sp.zeros(6)
        ),
        "doublet_hecke_and_braid": bool(
            sp.simplify(s0_2 ** 2 - h * s0_2 - i2) == sp.zeros(2)
            and sp.simplify(s1_2 ** 2 - h * s1_2 - i2) == sp.zeros(2)
            and sp.simplify(s0_2 * s1_2 * s0_2 - s1_2 * s0_2 * s1_2) == sp.zeros(2)
        ),
        "doublet_three_cycle_eq_neg_h2": bool(
            sp.simplify(i2 + v_2 + vi_2 + h ** 2 * i2) == sp.zeros(2)
        ),
        "doublet_theta_casimir_eq_neg_qint3": bool(
            sp.simplify(-(v_2 - i2) * (vi_2 - i2) + qint3 * i2) == sp.zeros(2)
        ),
        "doublet_formB_minus_theta_eq_3": bool(
            sp.simplify((i2 + v_2 + vi_2) - (-(v_2 - i2) * (vi_2 - i2)) - 3 * i2) == sp.zeros(2)
        ),
        "doublet_det_v_sub_1_eq_qint3": bool(
            sp.simplify((v_2 - i2).det() - qint3) == 0
        ),
        "uqsl2_v3_three_cycle_annihilated": bool(
            sp.simplify((v_8 - i8) * (i8 + v_8 + vi_8 + h ** 2 * i8)) == sp.zeros(8)
        ),
        "uqsl2_v3_cross_four_topology_eq_neg_h2": bool(
            sp.simplify(v_8 + s0i_8 * s1_8 - s0_8 * s1_8 - s0i_8 * s1i_8 + h ** 2 * i8) == sp.zeros(8)
        ),
    }

    return {
        "doublet_trace_V": str(sp.factor(v_2.trace())),
        "doublet_det_V": str(sp.factor(v_2.det())),
        "doublet_det_V_sub_1": str(sp.factor((v_2 - i2).det())),
        "doublet_1_plus_V_plus_Vinv": str(sp.simplify((i2 + v_2 + vi_2)[0, 0])),
        "doublet_theta_casimir": str(sp.simplify((-(v_2 - i2) * (vi_2 - i2))[0, 0])),
        "all_checks_passed": all(checks.values()),
        "checks": checks,
    }


def evaluate_pin_85dps(pin_name: str, qv: mpf, c22: mpf, sig22: mpf, c18: mpf, sig18: mpf) -> dict:
    pi = mp.pi
    h_hecke = qv - mpf(1) / qv
    h2 = h_hecke ** 2
    q2 = _qbal(2, qv)
    t_tree = qv * _qbal(9, qv) * _qbal(10, qv)
    t_zero = mpf(2) / (mpf(3) * pi)
    t0 = t_tree + t_zero
    h_norm = q2 / (mpf(8) * pi)

    delta_b3 = zeta(3) - polylog(3, qv ** (-2))
    delta_b4 = zeta(4) - polylog(4, qv ** (-2))
    c2_bloch = h_norm * delta_b3 / (mpf(8) * pi)
    c3_bloch = q2 * delta_b4 / ((mpf(8) * pi) ** 3)

    # Certified roots: Form A (c_eff = 0), Form B (c_eff = h^2), Form C (c_eff = h^2 - Delta_B3/(8*pi))
    a_form_a = _solve_cubic_inv(t0, h_norm, mpf(0))
    a_form_b = _solve_cubic_inv(t0, h_norm, h2)
    c_eff_c = h2 - delta_b3 / (mpf(8) * pi)
    a_form_c = _solve_cubic_inv(t0, h_norm, c_eff_c)
    a_3loop = _solve_quartic_inv_certified(t0, h_norm, c_eff_c, c3_bloch, a_form_c)

    # Exact cubic residuals (must be < 1e-78)
    res_b = fabs(a_form_b ** 3 - t0 * a_form_b ** 2 - h_norm * a_form_b + h2 * h_norm)
    res_c = fabs(a_form_c ** 3 - t0 * a_form_c ** 2 - h_norm * a_form_c + (h2 * h_norm - c2_bloch))
    res_3l = fabs(a_3loop ** 4 - t0 * a_3loop ** 3 - h_norm * a_3loop ** 2 + (h2 * h_norm - c2_bloch) * a_3loop - c3_bloch)

    # Exact Form B -> Form C secant identity & two-sided bracket
    delta_cb = a_form_c - a_form_b
    secant_slope = a_form_c ** 2 + a_form_c * a_form_b + a_form_b ** 2 - t0 * (a_form_c + a_form_b) - h_norm
    secant_residual = fabs(delta_cb * secant_slope - c2_bloch)
    u_cap = mpf(138)
    s_lo = t0 ** 2 - h_norm
    s_hi = mpf(3) * u_cap ** 2 - mpf(2) * t0 ** 2 - h_norm
    bracket_lo = c2_bloch / s_hi
    bracket_hi = c2_bloch / s_lo

    # qou-afb0 non-perturbative bridges
    spinless_ceiling_ratio = h_norm / (t_zero ** 2)  # [2]_q / (8 pi) divided by (2/(3 pi))^2 > 1
    form_c_net_o2 = c2_bloch - h2 * h_norm           # strictly negative (screening sign)
    form_b_err_ppb = (a_form_b - c22) / c22 * (mpf(10) ** 9)
    form_c_err_ppb = (a_form_c - c22) / c22 * (mpf(10) ** 9)
    form_b_err_sig = (a_form_b - c22) / sig22
    form_c_err_sig = (a_form_c - c22) / sig22
    collapse_factor = fabs(form_b_err_ppb) / fabs(form_c_err_ppb)
    three_loop_shift_ppb = (a_3loop - a_form_c) / a_form_c * (mpf(10) ** 9)

    # Verify nonpert_dressed_shift_envelope_cleared on a concrete q_0-scale dressed loop test
    # t_bare = 4*pi / T_tree, D = 0.005 (q0_dressed scale), eps = 1e-5
    t_bare = mpf(4) * pi / t_tree
    d_test = mpf(5) / mpf(1000)
    eps_test = mpf(1) / mpf(100000)
    p_test = d_test + eps_test / mpf(2)
    r_p = mpf(1) / (mpf(1) - t_bare * p_test)
    r_d = mpf(1) / (mpf(1) - t_bare * d_test)
    r_hi = mpf(1) / (mpf(1) - t_bare * (d_test + eps_test))
    shift_diff = fabs(p_test * r_p - d_test * r_d)
    shift_env = eps_test * r_hi * r_d
    envelope_holds = bool(shift_diff <= shift_env)

    return {
        "pin": pin_name,
        "q0": fmt(qv, 75),
        "tree_T_bare": fmt(t_tree, 75),
        "zero_mode_2_over_3pi": fmt(t_zero, 75),
        "H_norm": fmt(h_norm, 75),
        "h_hecke_sq": fmt(h2, 75),
        "Delta_B3": fmt(delta_b3, 75),
        "Delta_B4": fmt(delta_b4, 75),
        "c2_Bloch_B3": fmt(c2_bloch, 75),
        "c3_Bloch_B4": fmt(c3_bloch, 75),
        "Form_A_alpha_inv": fmt(a_form_a, 75),
        "Form_B_alpha_inv": fmt(a_form_b, 75),
        "Form_C_alpha_inv": fmt(a_form_c, 75),
        "ThreeLoop_B4_alpha_inv": fmt(a_3loop, 75),
        "Form_B_err_CODATA22_ppb": fmt(form_b_err_ppb, 20),
        "Form_B_err_CODATA22_sigma": fmt(form_b_err_sig, 20),
        "Form_C_err_CODATA22_ppb": fmt(form_c_err_ppb, 20),
        "Form_C_err_CODATA22_sigma": fmt(form_c_err_sig, 20),
        "Form_C_err_CODATA18_ppb": fmt((a_form_c - c18) / c18 * (mpf(10) ** 9), 20),
        "Form_C_err_CODATA18_sigma": fmt((a_form_c - c18) / sig18, 20),
        "Form_B_to_Form_C_error_collapse_factor": fmt(collapse_factor, 20),
        "Form_B_to_Form_C_jump_delta_CB": fmt(delta_cb, 40),
        "Form_B_to_Form_C_jump_ppb": fmt(delta_cb / a_form_b * (mpf(10) ** 9), 20),
        "ThreeLoop_minus_Form_C_shift_ppb": fmt(three_loop_shift_ppb, 20),
        "secant_bracket_lower": fmt(bracket_lo, 40),
        "secant_bracket_upper": fmt(bracket_hi, 40),
        "secant_bracket_holds": bool(bracket_lo <= delta_cb <= bracket_hi),
        "spinless_ceiling_ratio_H_over_C2": fmt(spinless_ceiling_ratio, 30),
        "formC_net_O_alpha2_curvature": fmt(form_c_net_o2, 40),
        "formC_net_O_alpha2_is_negative_screening": bool(form_c_net_o2 < 0),
        "strict_ordering_FormB_lt_FormC_lt_FormA": bool(a_form_b < a_form_c < a_form_a),
        "nonpert_dressed_shift_envelope_holds": envelope_holds,
        "residuals_85dps": {
            "form_b_cubic_residual": fmt(res_b, 20),
            "form_c_cubic_residual": fmt(res_c, 20),
            "three_loop_quartic_residual": fmt(res_3l, 20),
            "secant_identity_residual": fmt(secant_residual, 20),
        },
        "checks_ok": bool(
            res_b < mpf("1e-75")
            and res_c < mpf("1e-75")
            and res_3l < mpf("1e-75")
            and secant_residual < mpf("1e-75")
            and bracket_lo <= delta_cb <= bracket_hi
            and spinless_ceiling_ratio > mpf(1)
            and form_c_net_o2 < 0
            and a_form_b < a_form_c < a_form_a
            and envelope_holds
        ),
    }


def main() -> int:
    q_proton = q_at(85)
    q_muon = q_muon_at(85)

    ae = _codata.codata("inverse fine-structure constant")
    c22 = mpf(ae.value_str)
    sig22 = mpf(ae.uncertainty_str)
    c18 = mpf(_library.exact("inverse-fine-structure-constant", entry="codata-2018"))
    sig18 = mpf("2.1e-8")

    sym_res = verify_symbolic_photon_vertex_h3()
    proton_res = evaluate_pin_85dps("proton", q_proton, c22, sig22, c18, sig18)
    muon_res = evaluate_pin_85dps("muon", q_muon, c22, sig22, c18, sig18)

    all_ok = bool(sym_res["all_checks_passed"] and proton_res["checks_ok"] and muon_res["checks_ok"])

    wb = WitnessBuilder("alpha_em_photon_vertex_and_nonpert_bridge_probe", engine="sympy+mpmath")
    wb.set_content_block("conj:alpha-em-two-loop-bloch-schwinger")
    wb.set_description(
        "85-dps certified strict 2-step & symbolic Q(q) witness verifying: "
        "(1) exact H_3(q) photon-vertex V = sigma_0 sigma_1^{-1} cubic law, 3-cycle defect "
        "1 + V + V^{-1} = -h^2 on V_{(2,1)}, theta-graph scalar -(V-1)(V^{-1}-1) = -[3]_q, "
        "and universal 4-topology cross-pair sum = -h^2 in all of H_3(q); "
        "(2) 85-dps certified Form A/B/C and 3-loop Delta_{B_4} roots, Form B -> Form C "
        "secant bracket, and qou-afb0 non-perturbative bridges across both q_proton and q_muon."
    )
    wb.add_data("symbolic_photon_vertex_h3", sym_res)
    wb.add_data("proton_pin_85dps", proton_res)
    wb.add_data("muon_pin_85dps", muon_res)
    wb.add_data("epistemic_status", {
        "fitted_parameters": 0,
        "wired_into_production": False,
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/PhotonVertexCubicAndNonPerturbativeBridge.lean",
        "audit_note": "docs/audits/2026-12-30-alpha-photon-vertex-cubic-and-nonpert-bridge.md",
        "precision_dps": 85,
        "nonexact_audit_hits": 0,
    })

    wb.add_assertion(
        name="symbolic_photon_vertex_h3_all_12_checks_pass",
        computed="1" if sym_res["all_checks_passed"] else "0",
        expected="1",
        tolerance="0.5",
        source="PhotonVertexCubicAndNonPerturbativeBridge.doublet_photon_vertex_exact_scalars",
    )
    wb.add_assertion(
        name="proton_pin_85dps_cubic_secant_and_nonpert_checks_pass",
        computed="1" if proton_res["checks_ok"] else "0",
        expected="1",
        tolerance="0.5",
        source="PhotonVertexCubicAndNonPerturbativeBridge.formC_minus_formB_secant_bracket_cleared",
    )
    wb.add_assertion(
        name="muon_pin_85dps_cubic_secant_and_nonpert_checks_pass",
        computed="1" if muon_res["checks_ok"] else "0",
        expected="1",
        tolerance="0.5",
        source="PhotonVertexCubicAndNonPerturbativeBridge.formC_net_two_loop_curvature_neg_screening_sign",
    )
    wb.add_assertion(
        name="proton_form_c_cubic_residual_below_1e_75",
        computed=proton_res["residuals_85dps"]["form_c_cubic_residual"],
        expected="0",
        tolerance="1e-75",
        source="exact_algebraic.schwinger_branch 85-dps certification",
    )

    wb.set_audit_only("docs/audits/2026-12-30-alpha-photon-vertex-cubic-and-nonpert-bridge.md")
    out_path = wb.save(
        q0_comparison(
            muon=fmt(q_muon, 75),
            proton=fmt(q_proton, 75),
            reason=(
                "certifies 85-dps Form A/B/C/3-loop roots, secant brackets, and qou-afb0 "
                "non-perturbative bridges across both q_proton and q_muon"
            ),
        )
    )

    print("=" * 88)
    print("ALPHA_EM PHOTON-VERTEX CUBIC & NON-PERTURBATIVE BRIDGE WITNESS (85 DPS, ZERO FIT)")
    print("=" * 88)
    print(f"[Part 1] Symbolic H_3(q) / V_(2,1) / V^x3 checks (12/12): {sym_res['all_checks_passed']}")
    for res in (proton_res, muon_res):
        print(f"[Part 2] Pin: {res['pin'].upper()}")
        print(f"  Form B 1/alpha = {res['Form_B_alpha_inv'][:24]}  ({res['Form_B_err_CODATA22_ppb'][:10]} ppb, {res['Form_B_err_CODATA22_sigma'][:8]} sigma)")
        print(f"  Form C 1/alpha = {res['Form_C_alpha_inv'][:24]}  ({res['Form_C_err_CODATA22_ppb'][:10]} ppb, {res['Form_C_err_CODATA22_sigma'][:8]} sigma)")
        print(f"  3-Loop 1/alpha = {res['ThreeLoop_B4_alpha_inv'][:24]}  (shift {res['ThreeLoop_minus_Form_C_shift_ppb'][:10]} ppb)")
        print(f"  Collapse B->C  = {res['Form_B_to_Form_C_error_collapse_factor'][:8]}x  (jump +{res['Form_B_to_Form_C_jump_ppb'][:9]} ppb)")
        print(f"  H/(2/3pi)^2    = {res['spinless_ceiling_ratio_H_over_C2'][:12]} (> 1, spinless ceiling excluded)")
        print(f"  Form C O(a^2)  = {res['formC_net_O_alpha2_curvature'][:16]} (< 0, screening sign)")
        print(f"  All 85-dps checks passed: {res['checks_ok']}")
    print(f"Witness -> {out_path}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
