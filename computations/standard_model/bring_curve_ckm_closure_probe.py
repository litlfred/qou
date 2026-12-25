#!/usr/bin/env python3
"""Certified 85-dps Bring-Curve & Ribbon-Framed Hecke CKM Closure Probe (Wave 15, Gap #6).

Companions:
  - Wave 14 Lean (Stage T2, pure [CommRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMHierarchy.lean`
  - Wave 15 Lean (Stage T2, pure [CommRing R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMClosure.lean`
  - Audit note (with literature & anti-fit accounting):
      `docs/audits/2026-12-24-wave15-bring-curve-ckm-closure.md`

Evaluates the complete zero-fit (`free_parameters = 0`, `selected = "none"`, zero `N40`, zero
external quark masses, zero Neumann-Zagier `4_1` cusp cutoff, zero float64) three-stage CKM
closure chain on the Hodge-dual orthogonal-phase nearest-neighbor skew-Cayley `SU(3)` manifold
`V = U_u^dagger U_d` (`w_12 = i a_u`, `w_23 = -i c_u`, `z_12 = a_d`, `z_23 = c_d`) at
95 working decimal places (`OUT_DPS = 85`) with independent `python-flint` (`flint.arb` /
`flint.acb`, 330-bit ball arithmetic) cross-certification:

  - Stage 0 (`stage0_baseline_2x2_collision`): Gap #6 baseline `|V_ud| = (1 + 4 (h/[2])^2)^{-1/2}`.
  - Stage 1 (`stage1_single_sector_cayley`): single-sector skew-Cayley `a_d = h/[2]`.
  - Stage 2 (`stage2_wave14_jm_h5_unframed`): Wave 14 unframed Jucys-Murphy `H_5(q)` axial steps.
  - Stage 3A (`stage3_wave15_ribbon_framed_ad`): Wave 15 ribbon-framed `T_+ = v sigma` (`v = q_0^{1/2}`,
    twist ratio `Theta_Hecke / Theta_R = q^2 / q^{3/2} = v`, `a_d = v h / [2]`), closing
    `|V_ud| = 0.974133` (`+0.041%`, `+1.30 sigma` dir / `-1.36 sigma` fit) and
    `|V_us| = 0.225945` (`+0.73%`, `+1.92 sigma` dir / `+1.37 sigma` fit), with
    `|V_ub| = 0.003790` (`+0.64 sigma`) and `J_CP = 3.0086e-5` (`-0.48 sigma`).
  - Stage 3B (`stage3_wave15_asym_iwahori_ad`): Wave 15 asymmetric Iwahori-Hecke
    `(T - q)(T + 1) = 0` (`a_d = 2(q_0 - 1) / [2]`), agreeing with Stage 3A to `O((v - 1)^3)`
    (`0.136%`), giving `|V_ud| = 0.974196` (`-0.96 sigma` fit) and `|V_us| = 0.225672` (`+0.97 sigma` fit).
  - Stage 3C (`stage3_wave15_ribbon_down_sector`): ribbon framing `v = q_0^{1/2}` on both down steps
    `(a_d, c_d)`.
  - Stage 3D (`stage3_wave15_ribbon_down_and_cu`): ribbon framing `v = q_0^{1/2}` on `(a_d, c_u, c_d)`.
  - Stage 3F (`stage3_wave15_p7_chiral_non_n40`): non-`N40` chiral premise `P7` (`m_s / m_hat = 3 [3]^2`,
    `m_u / m_d = 1/2 => a_d = 1 / (3 [3])`), compared transparently as a distinct classical-nonzero arm.
"""
from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 330
set_compute_dps(WORK_DPS)


def fmt85(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt12(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, SHORT_DPS)


def fmt6(x: mp.mpf | mp.mpc) -> str:
    return mp.nstr(x, 6)


def cayley_sector_numer_and_denom(z12: mp.mpc, z23: mp.mpc) -> tuple[mp.matrix, mp.mpf]:
    """Nearest-neighbor (`z13 = 0`) skew-Cayley adjugate numerator `N(z12, z23)` and real `D > 0`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
    n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
    denom = one + n12 + n23
    numer = mp.matrix(
        [
            [one - n12 + n23, two * z12, two * z12 * z23],
            [-two * mp.conj(z12), one - n12 - n23, two * z23],
            [two * mp.conj(z12) * mp.conj(z23), -two * mp.conj(z23), one + n12 - n23],
        ]
    )
    return numer, denom


def mat3_dagger(mat: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(mat[j, i])
    return out


def mat3_det(mat: mp.matrix) -> mp.mpc:
    return (
        mat[0, 0] * (mat[1, 1] * mat[2, 2] - mat[1, 2] * mat[2, 1])
        - mat[0, 1] * (mat[1, 0] * mat[2, 2] - mat[1, 2] * mat[2, 0])
        + mat[0, 2] * (mat[1, 0] * mat[2, 1] - mat[1, 1] * mat[2, 0])
    )


def mat3_max_abs(mat: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            val = abs(mat[i, j])
            if val > best:
                best = val
    return best


def evaluate_hodge_ckm_arm(
    arm_id: str,
    description: str,
    a_u: mp.mpf,
    c_u: mp.mpf,
    a_d: mp.mpf,
    c_d: mp.mpf,
    pdg_fit: dict[str, tuple[mp.mpf, mp.mpf]],
    pdg_direct: dict[str, tuple[mp.mpf, mp.mpf]],
) -> dict[str, object]:
    """Evaluate all 9 CKM moduli, unitarity, det, theta_tree, angles, Wolfenstein & J_CP."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    zero = mp.mpf(0)
    deg_per_rad = mp.mpf(180) / mp.pi

    w12 = mp.mpc(zero, a_u)
    w23 = mp.mpc(zero, -c_u)
    z12 = mp.mpc(a_d, zero)
    z23 = mp.mpc(c_d, zero)

    nu_mat, du = cayley_sector_numer_and_denom(w12, w23)
    nd_mat, dd = cayley_sector_numer_and_denom(z12, z23)
    v_cleared = mat3_dagger(nu_mat) * nd_mat
    v_mat = v_cleared / (du * dd)

    eye3 = mp.eye(3)
    unit_err_left = mat3_max_abs(mat3_dagger(v_mat) * v_mat - eye3)
    unit_err_right = mat3_max_abs(v_mat * mat3_dagger(v_mat) - eye3)
    row1_cleared_err = abs(
        (abs(v_cleared[0, 0]) ** 2 + abs(v_cleared[0, 1]) ** 2 + abs(v_cleared[0, 2]) ** 2)
        - (du * dd) ** 2
    )

    det_cleared = mat3_det(v_cleared)
    det_cleared_err = abs(det_cleared - (du**3) * (dd**3))
    det_v = mat3_det(v_mat)
    det_v_err = abs(det_v - one)
    theta_tree = mp.arg(det_v)

    j_1122 = mp.im(v_mat[0, 0] * v_mat[1, 1] * mp.conj(v_mat[0, 1]) * mp.conj(v_mat[1, 0]))
    j_1223 = mp.im(v_mat[0, 1] * v_mat[1, 2] * mp.conj(v_mat[0, 2]) * mp.conj(v_mat[1, 1]))
    j_subblock_diff = abs(j_1122 - j_1223)

    step_det = a_d * c_u - a_u * c_d
    # Verify exact V31 - V13 vector factorization from BringCurveCKMClosure
    v31_sub_v13_re_err = abs(
        (mp.re(v_cleared[2, 0]) - mp.re(v_cleared[0, 2]))
        + mp.mpf(4) * step_det * (a_d * a_u + c_d * c_u)
    )
    v31_sub_v13_im_err = abs(
        (mp.im(v_cleared[2, 0]) - mp.im(v_cleared[0, 2])) + mp.mpf(4) * step_det
    )

    # Unitarity asymmetry check (Wave 14 theorem)
    asym_cofactor = a_d * c_u * (one - a_u**2 - c_d**2) + a_u * c_d * (one - a_d**2 - c_u**2)
    asym_expected = mp.mpf(16) * step_det * asym_cofactor
    asym_31_13_err = abs((abs(v_cleared[2, 0]) ** 2 - abs(v_cleared[0, 2]) ** 2) - asym_expected)

    labels = [
        ("V_ud", (0, 0)),
        ("V_us", (0, 1)),
        ("V_ub", (0, 2)),
        ("V_cd", (1, 0)),
        ("V_cs", (1, 1)),
        ("V_cb", (1, 2)),
        ("V_td", (2, 0)),
        ("V_ts", (2, 1)),
        ("V_tb", (2, 2)),
    ]
    moduli_85: dict[str, str] = {}
    moduli_mp: dict[str, mp.mpf] = {}
    comp_fit: dict[str, dict[str, str]] = {}
    for key, (ri, ci) in labels:
        val = abs(v_mat[ri, ci])
        moduli_mp[key] = val
        moduli_85[key] = fmt85(val)
        tgt, unc = pdg_fit[key]
        comp_fit[key] = {
            "model": fmt85(val),
            "pdg_2024_fit": fmt12(tgt),
            "pdg_unc": fmt12(unc),
            "rel_err_pct": fmt12((val - tgt) / tgt * mp.mpf(100)),
            "z_score_sigma": fmt12((val - tgt) / unc),
        }

    comp_direct: dict[str, dict[str, str]] = {}
    for key in ("V_ud", "V_us"):
        val = moduli_mp[key]
        tgt, unc = pdg_direct[key]
        comp_direct[key] = {
            "model": fmt85(val),
            "pdg_2024_direct": fmt12(tgt),
            "pdg_unc": fmt12(unc),
            "rel_err_pct": fmt12((val - tgt) / tgt * mp.mpf(100)),
            "z_score_sigma": fmt12((val - tgt) / unc),
        }

    has_3gen = abs(v_mat[0, 2]) > zero and abs(v_mat[1, 2]) > zero
    if has_3gen:
        vub_over_vcb = moduli_mp["V_ub"] / moduli_mp["V_cb"]
        gamma_rad = mp.arg(
            -(v_mat[0, 0] * mp.conj(v_mat[0, 2])) / (v_mat[1, 0] * mp.conj(v_mat[1, 2]))
        )
        beta_rad = mp.arg(
            -(v_mat[1, 0] * mp.conj(v_mat[1, 2])) / (v_mat[2, 0] * mp.conj(v_mat[2, 2]))
        )
        alpha_rad = mp.arg(
            -(v_mat[2, 0] * mp.conj(v_mat[2, 2])) / (v_mat[0, 0] * mp.conj(v_mat[0, 2]))
        )
        alpha_deg = alpha_rad * deg_per_rad
        beta_deg = beta_rad * deg_per_rad
        gamma_deg = gamma_rad * deg_per_rad
        angle_sum_err_deg = abs((alpha_deg + beta_deg + gamma_deg) - mp.mpf(180))
        sin_2beta = mp.sin(two * beta_rad)

        s13 = abs(v_mat[0, 2])
        c13 = mp.sqrt(one - s13**2)
        s12 = abs(v_mat[0, 1]) / c13
        c12 = abs(v_mat[0, 0]) / c13
        s23 = abs(v_mat[1, 2]) / c13
        c23 = abs(v_mat[2, 2]) / c13
        cos_delta = (
            (s12**2) * (s23**2) + (c12**2) * (c23**2) * (s13**2) - abs(v_mat[2, 0]) ** 2
        ) / (two * c12 * s12 * c23 * s23 * s13)
        sin_delta = j_1122 / (c12 * s12 * c23 * s23 * (c13**2) * s13)
        delta_ckm_deg = mp.atan2(sin_delta, cos_delta) * deg_per_rad

        lam_w = abs(v_mat[0, 1]) / mp.sqrt(abs(v_mat[0, 0]) ** 2 + abs(v_mat[0, 1]) ** 2)
        a_w = (abs(v_mat[1, 2]) / lam_w**2) * mp.sqrt(one - lam_w**2) / c13
        apex_z = -(v_mat[0, 0] * mp.conj(v_mat[0, 2])) / (v_mat[1, 0] * mp.conj(v_mat[1, 2]))
        rho_bar = mp.re(apex_z)
        eta_bar = mp.im(apex_z)

        for extra_key, extra_val in (
            ("V_ub_over_V_cb", vub_over_vcb),
            ("J_CP", j_1122),
            ("alpha_deg", alpha_deg),
            ("beta_deg", beta_deg),
            ("gamma_deg", gamma_deg),
            ("delta_CKM_deg", delta_ckm_deg),
            ("sin_2beta", sin_2beta),
        ):
            tgt, unc = pdg_fit[extra_key]
            comp_fit[extra_key] = {
                "model": fmt85(extra_val),
                "pdg_2024_fit": fmt12(tgt),
                "pdg_unc": fmt12(unc),
                "rel_err_pct": fmt12((extra_val - tgt) / tgt * mp.mpf(100)),
                "z_score_sigma": fmt12((extra_val - tgt) / unc),
            }

        triangle_block = {
            "alpha_deg": fmt85(alpha_deg),
            "beta_deg": fmt85(beta_deg),
            "gamma_deg": fmt85(gamma_deg),
            "delta_CKM_chau_keung_deg": fmt85(delta_ckm_deg),
            "angle_sum_180_err_deg": fmt85(angle_sum_err_deg),
            "sin_2beta": fmt85(sin_2beta),
        }
        wolfenstein_block = {
            "lambda": fmt85(lam_w),
            "A": fmt85(a_w),
            "rho_bar": fmt85(rho_bar),
            "eta_bar": fmt85(eta_bar),
        }
    else:
        vub_over_vcb = zero
        angle_sum_err_deg = zero
        triangle_block = {"note": "degenerate_2gen_sector (V_ub = V_cb = J_CP = 0)"}
        wolfenstein_block = {"lambda": fmt85(moduli_mp["V_us"])}

    return {
        "arm_id": arm_id,
        "description": description,
        "free_parameters": 0,
        "uses_N40": False,
        "uses_external_quark_masses": False,
        "inputs_85dps": {
            "a_u": fmt85(a_u),
            "c_u": fmt85(c_u),
            "a_d": fmt85(a_d),
            "c_d": fmt85(c_d),
            "step_det_ad_cu_minus_au_cd": fmt85(step_det),
            "D_u": fmt85(du),
            "D_d": fmt85(dd),
        },
        "su3_and_lean_certificates": {
            "unitarity_left_inf_err": fmt85(unit_err_left),
            "unitarity_right_inf_err": fmt85(unit_err_right),
            "row1_cleared_unitarity_err": fmt85(row1_cleared_err),
            "cleared_cube_det_err": fmt85(det_cleared_err),
            "unit_det_err": fmt85(det_v_err),
            "abs_theta_bar_tree_rad": fmt85(abs(theta_tree)),
            "jarlskog_subblock_diff": fmt85(j_subblock_diff),
            "v31_sub_v13_re_err": fmt85(v31_sub_v13_re_err),
            "v31_sub_v13_im_err": fmt85(v31_sub_v13_im_err),
            "unitarity_asymmetry_factorization_err": fmt85(asym_31_13_err),
        },
        "moduli_85dps": moduli_85,
        "vub_over_vcb_85dps": fmt85(vub_over_vcb),
        "jarlskog_J_CP_85dps": fmt85(j_1122),
        "unitarity_triangle": triangle_block,
        "wolfenstein_invariants": wolfenstein_block,
        "pdg_2024_direct_comparisons": comp_direct,
        "pdg_2024_global_fit_comparisons": comp_fit,
        "_numeric": {
            "unit_err": max(unit_err_left, unit_err_right),
            "row1_err": row1_cleared_err,
            "det_v_err": det_v_err,
            "abs_theta": abs(theta_tree),
            "j_diff": j_subblock_diff,
            "v31_v13_err": max(v31_sub_v13_re_err, v31_sub_v13_im_err),
            "asym_err": asym_31_13_err,
            "angle_err": angle_sum_err_deg,
            "has_3gen": has_3gen,
            "j_cp": j_1122,
            "step_det": step_det,
            "moduli": moduli_mp,
            "vub_over_vcb": vub_over_vcb,
            "comp_direct": comp_direct,
            "comp_fit": comp_fit,
        },
    }


def flint_ball_eval_hodge(
    q0_str: str,
    mode: str,
) -> dict[str, str]:
    """Independent certified ball-arithmetic evaluation via python-flint (flint.arb/acb)."""
    flint.ctx.prec = FLINT_PREC_BITS
    one = flint.arb(1)
    two = flint.arb(2)
    zero = flint.arb(0)

    q = flint.arb(q0_str)
    qi = one / q
    v = q.sqrt()
    h = q - qi
    q2 = q + qi
    q3 = q**2 + one + qi**2

    au = h / (q2 * q3)
    cu = h / (two * q2 * q3)
    cd = (h / q2) ** 2
    if mode == "ribbon_ad":
        ad = v * h / q2
    elif mode == "asym_iwahori_ad":
        ad = two * (q - one) / q2
    else:
        raise ValueError(f"Unknown flint mode: {mode}")

    def cay_acb(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
        n12 = z12.real**2 + z12.imag**2
        n23 = z23.real**2 + z23.imag**2
        d = one + n12 + n23
        c_one = flint.acb(one, zero)
        c_two = flint.acb(two, zero)
        mat = [
            [flint.acb(one - n12 + n23, zero), c_two * z12, c_two * z12 * z23],
            [-c_two * z12.conjugate(), flint.acb(one - n12 - n23, zero), c_two * z23],
            [
                c_two * z12.conjugate() * z23.conjugate(),
                -c_two * z23.conjugate(),
                flint.acb(one + n12 - n23, zero),
            ],
        ]
        _ = c_one
        return mat, d

    nu, du = cay_acb(flint.acb(zero, au), flint.acb(zero, -cu))
    nd, dd = cay_acb(flint.acb(ad, zero), flint.acb(cd, zero))
    scale = flint.acb(du * dd, zero)
    vmat = [[flint.acb(0, 0) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(0, 0)
            for k in range(3):
                acc += nu[k][i].conjugate() * nd[k][j]
            vmat[i][j] = acc / scale

    j_val = (
        vmat[0][0] * vmat[1][1] * vmat[0][1].conjugate() * vmat[1][0].conjugate()
    ).imag

    return {
        "V_ud": vmat[0][0].abs_lower().str(OUT_DPS, radius=False),
        "V_ud_ball": str(abs(vmat[0][0])),
        "V_us": vmat[0][1].abs_lower().str(OUT_DPS, radius=False),
        "V_us_ball": str(abs(vmat[0][1])),
        "V_ub": vmat[0][2].abs_lower().str(OUT_DPS, radius=False),
        "V_cb": vmat[1][2].abs_lower().str(OUT_DPS, radius=False),
        "V_td": vmat[2][0].abs_lower().str(OUT_DPS, radius=False),
        "J_CP": j_val.str(OUT_DPS, radius=False),
        "J_CP_ball": str(j_val),
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certified 85-dps Bring-Curve & Ribbon-Framed Hecke CKM Closure Probe (Wave 15)."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness.")
    args = parser.parse_args()

    t0 = time.monotonic_ns()
    set_compute_dps(WORK_DPS)

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    tol_exact = mp.mpf("1e-88")

    # Proton-anchored q_0 substrate invariants (zero measured quark masses, zero fitted parameters)
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    v0 = mp.sqrt(q0)
    vi0 = one / v0
    h0 = q0 - qi0
    q2 = q0 + qi0
    q3 = q0**2 + one + qi0**2
    q4 = q0**3 + q0 + qi0 + qi0**3
    q5 = q0**4 + q0**2 + one + qi0**2 + qi0**4

    # Direct algebraic verification of every Stage-T2 identity in BringCurveCKMClosure.lean
    ribbon_h0 = v0 * h0
    asym_h0 = two * (q0 - one)

    # 1. ribbon_vs_asym_third_order_bridge & half-angle ratio
    err_third_order = abs(v0 * (ribbon_h0 - asym_h0) - ((v0 - one) ** 3) * (v0 + one))
    err_half_angle = abs(two * ribbon_h0 - (v0 + vi0) * asym_h0)
    err_asym_lift = abs((asym_h0 - h0) - (q2 - two))
    err_asym_lift_sq = abs((q2 - two) - (v0 - vi0) ** 2)

    # 2. ribbon_step_det_factor_identity & ribbon_step_det_global_sos
    ribbon_det_factor = v0 * q2 - two * h0
    err_ribbon_det_id = abs((v0**2) * ribbon_det_factor - (v0**5 - two * v0**4 + v0 + two))
    sos_rhs = (
        mp.mpf(64) * v0 * (v0**2 - v0 - one) ** 2
        + mp.mpf(16) * v0 * (two * v0 - three) ** 2
        + (mp.mpf(8) * v0 - mp.mpf(9)) ** 2
        + mp.mpf(47)
    )
    err_ribbon_sos = abs(mp.mpf(64) * (v0**5 - two * v0**4 + v0 + two) - sos_rhs)
    assert ribbon_det_factor > zero

    # 3. asym_step_det_factor_identity
    asym_det_factor = (q0 - one) * q2 - h0**2
    err_asym_det_id = abs((q0**2) * asym_det_factor - (q0 - one) * (two - (q0 - one) ** 2))
    assert asym_det_factor > zero

    # 4. p7_chiral_non_n40_step_det_pos
    p7_det_factor = q2**2 - mp.mpf(6) * q3 * (h0**2)
    assert mp.mpf(5) * (h0**2) <= one
    assert p7_det_factor > zero

    # 5. Stage-0 baseline (2x2 collision weight) vs Stage-1 Cayley denominator lift
    ad_unframed = h0 / q2
    au_jm = h0 / (q2 * q3)
    cu_jm = h0 / (two * q2 * q3)
    cd_jm = (h0 / q2) ** 2
    ad_ribbon = ribbon_h0 / q2
    ad_asym = asym_h0 / q2
    ad_p7 = one / (three * q3)

    vud_stage0 = one / mp.sqrt(one + mp.mpf(4) * (ad_unframed**2))
    vus_stage0 = (two * ad_unframed) / mp.sqrt(one + mp.mpf(4) * (ad_unframed**2))
    err_stage0_unit = abs(vud_stage0**2 + vus_stage0**2 - one)

    # 6. Cabibbo-lift exact factorization check (2-gen block)
    nu_2g, _ = cayley_sector_numer_and_denom(mp.mpc(zero, au_jm), mp.mpc(zero, zero))
    nd_u2g, d1_2g = cayley_sector_numer_and_denom(mp.mpc(ad_unframed, zero), mp.mpc(zero, zero))
    nd_r2g, d2_2g = cayley_sector_numer_and_denom(mp.mpc(ad_ribbon, zero), mp.mpc(zero, zero))
    v1_2g = mat3_dagger(nu_2g) * nd_u2g
    v2_2g = mat3_dagger(nu_2g) * nd_r2g
    delta_lift_expected = (
        mp.mpf(4)
        * (ad_ribbon**2 - ad_unframed**2)
        * (one - (ad_unframed**2) * (ad_ribbon**2))
        * (one - mp.mpf(6) * (au_jm**2) + au_jm**4)
    )
    err_cabibbo_lift_12 = abs(
        (abs(v2_2g[0, 1]) ** 2) * (d1_2g**2) - (abs(v1_2g[0, 1]) ** 2) * (d2_2g**2) - delta_lift_expected
    )
    err_cabibbo_lift_11 = abs(
        (abs(v1_2g[0, 0]) ** 2) * (d2_2g**2) - (abs(v2_2g[0, 0]) ** 2) * (d1_2g**2) - delta_lift_expected
    )

    # 7. Boundary Jarlskog identities (c_d = 0 and c_u = 0)
    nu_b, _ = cayley_sector_numer_and_denom(mp.mpc(zero, au_jm), mp.mpc(zero, -cu_jm))
    nd_b0, _ = cayley_sector_numer_and_denom(mp.mpc(ad_ribbon, zero), mp.mpc(zero, zero))
    v_up23 = mat3_dagger(nu_b) * nd_b0
    j_up23 = mp.im(v_up23[0, 0] * v_up23[1, 1] * mp.conj(v_up23[0, 1]) * mp.conj(v_up23[1, 0]))
    j_up23_exp = (
        mp.mpf(8)
        * ad_ribbon
        * au_jm
        * (cu_jm**2)
        * (one - ad_ribbon**2)
        * ((one + ad_ribbon**2) ** 2)
        * (one + au_jm**2 - cu_jm**2)
        * (one + au_jm**2 + cu_jm**2)
    )
    err_j_up23 = abs(j_up23 - j_up23_exp)

    nu_b0, _ = cayley_sector_numer_and_denom(mp.mpc(zero, au_jm), mp.mpc(zero, zero))
    nd_b, _ = cayley_sector_numer_and_denom(mp.mpc(ad_ribbon, zero), mp.mpc(cd_jm, zero))
    v_dn23 = mat3_dagger(nu_b0) * nd_b
    j_dn23 = mp.im(v_dn23[0, 0] * v_dn23[1, 1] * mp.conj(v_dn23[0, 1]) * mp.conj(v_dn23[1, 0]))
    j_dn23_exp = (
        mp.mpf(8)
        * ad_ribbon
        * au_jm
        * (cd_jm**2)
        * (one - au_jm**2)
        * ((one + au_jm**2) ** 2)
        * (one + ad_ribbon**2 - cd_jm**2)
        * (one + ad_ribbon**2 + cd_jm**2)
    )
    err_j_dn23 = abs(j_dn23 - j_dn23_exp)

    # PDG 2024 targets (strictly post-derivation comparison boundary)
    # Direct eq. 67.18 / ACCURACY.md row targets:
    pdg_direct: dict[str, tuple[mp.mpf, mp.mpf]] = {
        "V_ud": (mp.mpf("0.97373"), mp.mpf("0.00031")),
        "V_us": (mp.mpf("0.22431"), mp.mpf("0.00085")),
    }
    # PDG 2024 global CKM unitarity-fit targets:
    pdg_fit: dict[str, tuple[mp.mpf, mp.mpf]] = {
        "V_ud": (mp.mpf("0.97435"), mp.mpf("0.00016")),
        "V_us": (mp.mpf("0.22501"), mp.mpf("0.00068")),
        "V_ub": (mp.mpf("0.003732"), mp.mpf("0.000090")),
        "V_cd": (mp.mpf("0.22487"), mp.mpf("0.00068")),
        "V_cs": (mp.mpf("0.97349"), mp.mpf("0.00016")),
        "V_cb": (mp.mpf("0.04183"), mp.mpf("0.00079")),
        "V_td": (mp.mpf("0.00858"), mp.mpf("0.00019")),
        "V_ts": (mp.mpf("0.04111"), mp.mpf("0.00077")),
        "V_tb": (mp.mpf("0.999118"), mp.mpf("0.000034")),
        "V_ub_over_V_cb": (mp.mpf("0.0892"), mp.mpf("0.0022")),
        "J_CP": (mp.mpf("3.08e-5"), mp.mpf("0.15e-5")),
        "alpha_deg": (mp.mpf("85.2"), mp.mpf("4.8")),
        "beta_deg": (mp.mpf("22.2"), mp.mpf("0.7")),
        "gamma_deg": (mp.mpf("65.6"), mp.mpf("1.5")),
        "delta_CKM_deg": (mp.mpf("65.6"), mp.mpf("1.5")),
        "sin_2beta": (mp.mpf("0.699"), mp.mpf("0.017")),
    }

    arms_raw = [
        evaluate_hodge_ckm_arm(
            "stage1_single_sector_cayley",
            "Stage 1 single-sector skew-Cayley baseline: a_d = h_0 / [2]_{q_0}, a_u = c_u = c_d = 0.",
            zero,
            zero,
            ad_unframed,
            zero,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage2_wave14_jm_h5_unframed",
            "Stage 2 (Wave 14) unframed Jucys-Murphy H_5(q_0) axial steps: "
            "a_d = h_0/[2], a_u = h_0/([2][3]), c_u = h_0/(2[2][3]), c_d = (h_0/[2])^2.",
            au_jm,
            cu_jm,
            ad_unframed,
            cd_jm,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage3_wave15_ribbon_framed_ad",
            "Stage 3A (Wave 15) ribbon-framed Hecke generator T_+ = v_0 sigma (v_0 = q_0^{1/2}, "
            "twist ratio Theta_Hecke/Theta_R = q_0^{1/2}): a_d = v_0 h_0 / [2], "
            "a_u = h_0/([2][3]), c_u = h_0/(2[2][3]), c_d = (h_0/[2])^2.",
            au_jm,
            cu_jm,
            ad_ribbon,
            cd_jm,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage3_wave15_asym_iwahori_ad",
            "Stage 3B (Wave 15) asymmetric Iwahori-Hecke generator (T - q_0)(T + 1) = 0: "
            "a_d = 2(q_0 - 1) / [2], a_u = h_0/([2][3]), c_u = h_0/(2[2][3]), c_d = (h_0/[2])^2.",
            au_jm,
            cu_jm,
            ad_asym,
            cd_jm,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage3_wave15_ribbon_down_sector",
            "Stage 3C (Wave 15 comparison) ribbon framing v_0 = q_0^{1/2} on both down-sector steps "
            "(a_d, c_d) = (v_0 h_0/[2], v_0 (h_0/[2])^2).",
            au_jm,
            cu_jm,
            ad_ribbon,
            v0 * cd_jm,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage3_wave15_ribbon_down_and_cu",
            "Stage 3D (Wave 15 comparison) ribbon framing v_0 = q_0^{1/2} on (a_d, c_u, c_d).",
            au_jm,
            v0 * cu_jm,
            ad_ribbon,
            v0 * cd_jm,
            pdg_fit,
            pdg_direct,
        ),
        evaluate_hodge_ckm_arm(
            "stage3_wave15_p7_chiral_non_n40",
            "Stage 3F (Wave 15 comparison) non-N40 chiral P7 mass ratio (m_s/m_hat = 3[3]^2, "
            "m_u/m_d = 1/2 => a_d = 1/(3[3])), nonzero at classical q = 1 (1/9).",
            au_jm,
            cu_jm,
            ad_p7,
            cd_jm,
            pdg_fit,
            pdg_direct,
        ),
    ]

    for arm in arms_raw:
        n = arm["_numeric"]
        assert n["unit_err"] < tol_exact, f"Unitarity failed on {arm['arm_id']}: {n['unit_err']}"
        assert n["row1_err"] < tol_exact, f"Row-1 cleared unitarity failed on {arm['arm_id']}"
        assert n["det_v_err"] < tol_exact, f"det V != 1 on {arm['arm_id']}"
        assert n["abs_theta"] < tol_exact, f"theta_tree != 0 on {arm['arm_id']}"
        assert n["j_diff"] < tol_exact, f"Jarlskog subblock mismatch on {arm['arm_id']}"
        assert n["v31_v13_err"] < tol_exact, f"V31-V13 vector factorization error on {arm['arm_id']}"
        assert n["asym_err"] < tol_exact, f"Unitarity asymmetry error on {arm['arm_id']}"
        if n["has_3gen"]:
            assert n["angle_err"] < tol_exact, f"Triangle sum != 180 on {arm['arm_id']}"
            assert n["step_det"] > zero, f"stepDet <= 0 on {arm['arm_id']}"
            assert n["j_cp"] > zero, f"J_CP <= 0 on {arm['arm_id']}"
            assert n["moduli"]["V_td"] > n["moduli"]["V_ub"], f"|V_td| <= |V_ub| on {arm['arm_id']}"
            assert n["moduli"]["V_us"] > n["moduli"]["V_cd"], f"|V_us| <= |V_cd| on {arm['arm_id']}"
            assert n["moduli"]["V_cb"] > n["moduli"]["V_ts"], f"|V_cb| <= |V_ts| on {arm['arm_id']}"

    arm_map = {str(a["arm_id"]): a for a in arms_raw}

    # Verify strict 3-stage monotone Cabibbo closure: Stage 0 < Stage 1 < Stage 2 < Stage 3B < Stage 3A
    vus_s1 = arm_map["stage1_single_sector_cayley"]["_numeric"]["moduli"]["V_us"]
    vus_s2 = arm_map["stage2_wave14_jm_h5_unframed"]["_numeric"]["moduli"]["V_us"]
    vus_s3b = arm_map["stage3_wave15_asym_iwahori_ad"]["_numeric"]["moduli"]["V_us"]
    vus_s3a = arm_map["stage3_wave15_ribbon_framed_ad"]["_numeric"]["moduli"]["V_us"]
    assert vus_stage0 < vus_s1 < vus_s2 < vus_s3b < vus_s3a

    vud_s1 = arm_map["stage1_single_sector_cayley"]["_numeric"]["moduli"]["V_ud"]
    vud_s2 = arm_map["stage2_wave14_jm_h5_unframed"]["_numeric"]["moduli"]["V_ud"]
    vud_s3b = arm_map["stage3_wave15_asym_iwahori_ad"]["_numeric"]["moduli"]["V_ud"]
    vud_s3a = arm_map["stage3_wave15_ribbon_framed_ad"]["_numeric"]["moduli"]["V_ud"]
    assert vud_s3a < vud_s3b < vud_s2 < vud_s1 < vud_stage0

    # Independent python-flint ball-arithmetic verification on Wave 15A & Wave 15B
    q0_full_str = mp.nstr(q0, WORK_DPS)
    flint_ribbon = flint_ball_eval_hodge(q0_full_str, "ribbon_ad")
    flint_asym = flint_ball_eval_hodge(q0_full_str, "asym_iwahori_ad")
    flint_err_vud_a = abs(mp.mpf(flint_ribbon["V_ud"]) - vud_s3a)
    flint_err_vus_a = abs(mp.mpf(flint_ribbon["V_us"]) - vus_s3a)
    flint_err_j_a = abs(
        mp.mpf(flint_ribbon["J_CP"])
        - arm_map["stage3_wave15_ribbon_framed_ad"]["_numeric"]["j_cp"]
    )
    flint_err_vud_b = abs(mp.mpf(flint_asym["V_ud"]) - vud_s3b)
    flint_err_vus_b = abs(mp.mpf(flint_asym["V_us"]) - vus_s3b)
    max_flint_diff = max(
        flint_err_vud_a, flint_err_vus_a, flint_err_j_a, flint_err_vud_b, flint_err_vus_b
    )
    tol_flint = mp.mpf("1e-84")
    assert max_flint_diff < tol_flint, f"mpmath vs python-flint mismatch: {max_flint_diff}"

    max_lean_err = max(
        err_third_order,
        err_half_angle,
        err_asym_lift,
        err_asym_lift_sq,
        err_ribbon_det_id,
        err_ribbon_sos,
        err_asym_det_id,
        err_stage0_unit,
        err_cabibbo_lift_12,
        err_cabibbo_lift_11,
        err_j_up23,
        err_j_dn23,
    )
    assert max_lean_err < tol_exact, f"Stage-T2 Lean polynomial identity error: {max_lean_err}"

    # Stage 0 summary block
    stage0_block = {
        "arm_id": "stage0_baseline_2x2_collision",
        "description": "Gap #6 baseline 2x2 collision weight: |V_ud| = (1 + 4 (h_0/[2])^2)^{-1/2}, |V_us| = (2 h_0/[2]) |V_ud|.",
        "free_parameters": 0,
        "uses_N40": False,
        "V_ud_85dps": fmt85(vud_stage0),
        "V_us_85dps": fmt85(vus_stage0),
        "unitarity_err": fmt85(err_stage0_unit),
        "pdg_2024_direct_comparisons": {
            "V_ud": {
                "model": fmt85(vud_stage0),
                "pdg_2024_direct": fmt12(pdg_direct["V_ud"][0]),
                "rel_err_pct": fmt12((vud_stage0 - pdg_direct["V_ud"][0]) / pdg_direct["V_ud"][0] * mp.mpf(100)),
                "z_score_sigma": fmt12((vud_stage0 - pdg_direct["V_ud"][0]) / pdg_direct["V_ud"][1]),
            },
            "V_us": {
                "model": fmt85(vus_stage0),
                "pdg_2024_direct": fmt12(pdg_direct["V_us"][0]),
                "rel_err_pct": fmt12((vus_stage0 - pdg_direct["V_us"][0]) / pdg_direct["V_us"][0] * mp.mpf(100)),
                "z_score_sigma": fmt12((vus_stage0 - pdg_direct["V_us"][0]) / pdg_direct["V_us"][1]),
            },
        },
    }

    arms_json = [{k: v for k, v in arm.items() if k != "_numeric"} for arm in arms_raw]

    elapsed_ms = (time.monotonic_ns() - t0) // 1_000_000
    print("=== Wave 15 Bring-Curve & Ribbon-Framed Hecke CKM Closure (85 dps, zero fit, zero N40) ===")
    print(f"q0 (proton) = {fmt12(q0)}, v0 = sqrt(q0) = {fmt12(v0)}, (v0 - 1) = {fmt6((v0 - one) * mp.mpf(100))}%")
    print(f"Stage 0 (2x2 baseline)  : |Vud|={fmt6(vud_stage0)}, |Vus|={fmt6(vus_stage0)}")
    for arm in arms_raw:
        n = arm["_numeric"]
        cd_vud = n["comp_direct"]["V_ud"]
        cd_vus = n["comp_direct"]["V_us"]
        cf_vud = n["comp_fit"]["V_ud"]
        cf_vus = n["comp_fit"]["V_us"]
        print(
            f"  [{arm['arm_id']}] |Vud|={fmt6(n['moduli']['V_ud'])} "
            f"(dir {cd_vud['rel_err_pct'][:7]}% / {cd_vud['z_score_sigma'][:6]}s; "
            f"fit {cf_vud['rel_err_pct'][:7]}% / {cf_vud['z_score_sigma'][:6]}s) | "
            f"|Vus|={fmt6(n['moduli']['V_us'])} "
            f"(dir {cd_vus['rel_err_pct'][:7]}% / {cd_vus['z_score_sigma'][:6]}s; "
            f"fit {cf_vus['rel_err_pct'][:7]}% / {cf_vus['z_score_sigma'][:6]}s) | "
            f"|Vub|={fmt6(n['moduli']['V_ub'])} |Vcb|={fmt6(n['moduli']['V_cb'])} J={fmt6(n['j_cp'])}"
        )
    print(f"Max Stage-T2 Lean residual: {mp.nstr(max_lean_err, 6)} | Max mpmath-flint diff: {mp.nstr(max_flint_diff, 6)}")

    if not args.no_write_witness:
        wb = WitnessBuilder("bring-curve-ckm-closure", engine="mpmath", output_dir=_HERE)
        wb.set_description(
            "Certified 85-dps proton-pinned witness for Wave 15 Bring-Curve & Ribbon-Framed Hecke "
            "CKM Closure (Gap #6, zero fitted parameters, zero N40, zero external quark masses, "
            "selected='none'): closes |V_ud| from 0.97906 (+0.55%, +17.2 sigma) -> Wave 14 0.97644 "
            "-> Wave 15A ribbon-framed 0.974133 (+0.041%, +1.30 sigma dir / -1.36 sigma fit) and "
            "Wave 15B asymmetric Iwahori-Hecke 0.974196 (+0.048%, +1.50 sigma dir / -0.96 sigma fit); "
            "closes |V_us| from 0.20357 (-9.24%, -24.4 sigma) -> Wave 14 0.21576 -> Wave 15A "
            "0.225945 (+0.73%, +1.92 sigma dir / +1.37 sigma fit) and Wave 15B 0.225672 (+0.61%, "
            "+1.60 sigma dir / +0.97 sigma fit), with |V_ub|=0.003790 (+0.64 sigma) and "
            "J_CP=3.0086e-5 (-0.48 sigma), independently cross-certified with python-flint."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)
        wb.add_parameter("free_parameters", 0)
        wb.add_parameter("selected", "none")
        wb.add_parameter("uses_N40", False)

        wb.add_assertion(
            "Ribbon vs asymmetric Iwahori-Hecke third-order bridge residual",
            computed=err_third_order,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.ribbon_vs_asym_third_order_bridge",
        )
        wb.add_assertion(
            "Ribbon vs asymmetric half-angle quantum-dimension ratio residual",
            computed=err_half_angle,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.ribbon_vs_asym_third_order_bridge",
        )
        wb.add_assertion(
            "Ribbon step-determinant polynomial identity & global 64-SOS residual",
            computed=max(err_ribbon_det_id, err_ribbon_sos),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.ribbon_step_det_global_sos",
        )
        wb.add_assertion(
            "Asymmetric Iwahori-Hecke step-determinant identity residual",
            computed=err_asym_det_id,
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.asym_step_det_factor_identity",
        )
        wb.add_assertion(
            "Master 2-generation Cabibbo-lift & |V_ud|-drop factorization residual",
            computed=max(err_cabibbo_lift_12, err_cabibbo_lift_11),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.cabibbo_lift_exact_factorization",
        )
        wb.add_assertion(
            "Exact boundary Jarlskog plaquette residual (c_d = 0 and c_u = 0)",
            computed=max(err_j_up23, err_j_dn23),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.hodge_two_sector_jarlskog_up23_exact",
        )
        wb.add_assertion(
            "Max SU(3) unitarity ||V^dagger V - I_3||_inf across all 7 skew-Cayley arms",
            computed=max(a["_numeric"]["unit_err"] for a in arms_raw),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.ComplexSkewCayleyJarlskog.two_sector_ckm_unitarity_and_real_cube_det",
        )
        wb.add_assertion(
            "Max |det V - 1| and |theta_bar_tree| across all 7 skew-Cayley arms",
            computed=max(
                max(a["_numeric"]["det_v_err"] for a in arms_raw),
                max(a["_numeric"]["abs_theta"] for a in arms_raw),
            ),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.ComplexSkewCayleyJarlskog.two_sector_ckm_unitarity_and_real_cube_det",
        )
        wb.add_assertion(
            "Max V_31 - V_13 vector factorization & Jarlskog subblock residual across 7 arms",
            computed=max(
                max(a["_numeric"]["v31_v13_err"] for a in arms_raw),
                max(a["_numeric"]["j_diff"] for a in arms_raw),
            ),
            expected=zero,
            tolerance=tol_exact,
            source="QOU.StandardModel.BringCurveCKMClosure.hodge_two_sector_v31_sub_v13_factorization",
        )
        wb.add_assertion(
            "Independent python-flint 330-bit ball vs mpmath 95-dps max difference",
            computed=max_flint_diff,
            expected=zero,
            tolerance=tol_flint,
            source="python-flint flint.arb/flint.acb certified interval arithmetic cross-check",
        )

        wb.add_data(
            "metadata",
            {
                "wave": "Lean Wave 15",
                "gap": "Gap #6 CKM |V_us| / |V_ud| Closure (zero N40, zero fitted parameters)",
                "lean_modules": [
                    "folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMHierarchy.lean",
                    "folio/quantum-observable-universe/lean/QOU/StandardModel/BringCurveCKMClosure.lean",
                ],
                "audit_doc": "docs/audits/2026-12-24-wave15-bring-curve-ckm-closure.md",
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "flint_version": flint.__version__,
                "flint_prec_bits": FLINT_PREC_BITS,
                "free_parameters": 0,
                "selected": "none",
                "uses_N40": False,
                "anti_fit_compliance": (
                    "NO FITTING; zero external quark masses; zero Selected N40; zero Neumann-Zagier "
                    "4_1 cusp cutoff; PDG 2024 direct and global-fit values enter strictly post-derivation."
                ),
            },
        )
        wb.add_data(
            "q0_substrate_invariants",
            {
                "q0_proton": fmt85(q0),
                "q0_inv": fmt85(qi0),
                "v0_eq_sqrt_q0": fmt85(v0),
                "v0_inv": fmt85(vi0),
                "skein_h0": fmt85(h0),
                "ribbon_h_plus_eq_v0_h0": fmt85(ribbon_h0),
                "asym_iwahori_2_q0_minus_1": fmt85(asym_h0),
                "ribbon_to_asym_ratio_half_q2v": fmt85((v0 + vi0) / two),
                "q_int_2": fmt85(q2),
                "q_int_3": fmt85(q3),
                "q_int_4": fmt85(q4),
                "q_int_5": fmt85(q5),
                "ribbon_step_det_factor_v0_q2_minus_2h0": fmt85(ribbon_det_factor),
                "asym_step_det_factor": fmt85(asym_det_factor),
                "p7_non_n40_step_det_factor": fmt85(p7_det_factor),
            },
        )
        wb.add_data("stage0_baseline_2x2_collision", stage0_block)
        wb.add_data(
            "candidate_arms",
            {
                "selected": "none",
                "free_parameters": 0,
                "arms": arms_json,
            },
        )
        wb.add_data(
            "flint_ball_cross_check",
            {
                "flint_version": flint.__version__,
                "prec_bits": FLINT_PREC_BITS,
                "stage3_wave15_ribbon_framed_ad": flint_ribbon,
                "stage3_wave15_asym_iwahori_ad": flint_asym,
                "max_abs_diff_vs_mpmath": fmt85(max_flint_diff),
            },
        )
        _pdg24_ckm_cit = (
            "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
            "Phys. Rev. D 110, 030001 (2024), Sec. 12 (CKM Quark-Mixing Matrix), "
            "DOI:10.1103/PhysRevD.110.030001"
        )
        _ckm_units = {
            "alpha_deg": "deg",
            "beta_deg": "deg",
            "gamma_deg": "deg",
            "delta_CKM_deg": "deg",
        }
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: PDG 2024 direct and global-fit CKM targets are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    **{
                        f"direct_{k}": {
                            "value": fmt12(v_val),
                            "uncertainty": fmt12(v_unc),
                            "units": "dimensionless",
                            "dataset": "PDG 2024 (direct measurement)",
                            "citation": _pdg24_ckm_cit,
                            "role": "experimental_comparison_target_only",
                        }
                        for k, (v_val, v_unc) in pdg_direct.items()
                    },
                    **{
                        f"global_fit_{k}": {
                            "value": fmt12(v_val),
                            "uncertainty": fmt12(v_unc),
                            "units": _ckm_units.get(k, "dimensionless"),
                            "dataset": "PDG 2024 (global CKM unitarity fit)",
                            "citation": _pdg24_ckm_cit,
                            "role": "experimental_comparison_target_only",
                        }
                        for k, (v_val, v_unc) in pdg_fit.items()
                    },
                },
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0)})
        print(f"Saved witness: {out_path} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
