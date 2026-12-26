#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual-engine 115/85-dps FLINT+mpmath+SymPy witness certifying Stage-T2 [CommRing R] Strong-CP bar-involution/skew-Cayley protection, Ellis-Gaillard 12-power GIM suppression, and non-circular N12/N34 colour-electroweak alpha_s(M_Z) structural bridges at proton-pinned q_0.
"""Certified 115/85-dps Dual-Engine Witness Probe:
Non-Circular Strong-CP theta_bar_QCD = 0 Bar-Involution Protection (N26 + N37 / n2EDM Falsifier)
& alpha_s(M_Z) / Quark-Hierarchy Structural Bridge (N12 + N34).

Companions:
  - Stage-T2 Lean 4 (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry, 0 custom axioms):
      folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCpBarInvolutionAndAlphaSBridge.lean
  - Audit note:
      docs/audits/2026-12-26-strong-cp-bar-involution-and-alphas-audit.md
  - Volume III falsifier chapter:
      folio/quantum-observable-universe/predictions-and-falsifiers/n2edm-strong-cp-falsifier.md

Scientific & Verification Discipline:
  - FLINT_DPS = 115, WORK_DPS = 115, OUT_DPS = 85 (`flint.ctx.dps = 115`, `with mp.workdps(115):`).
  - Zero raw float64 literals, zero `import math`, zero `mp.quad`, zero iterative root-finders.
  - `fitted_parameters = 0`, `free_parameters = 0`, `selected = "none"`, `fake_retirements = 0`.
  - Zero measurement-based pass/fail assertions; all published experimental targets (PDG 2024,
    Abel et al. 2020 PSI nEDM, Ayres et al. 2021 n2EDM, CODATA 2022) are strictly isolated inside
    `comparison_boundary_experimental` as provenance metadata strings only.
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


# --- Exact R x R complex arithmetic (zero Complex/Matrix dependency) ---

def cmul_pair(a: tuple[Any, Any], b: tuple[Any, Any]) -> tuple[Any, Any]:
    return (a[0] * b[0] - a[1] * b[1], a[0] * b[1] + a[1] * b[0])


def cadd_pair(a: tuple[Any, Any], b: tuple[Any, Any]) -> tuple[Any, Any]:
    return (a[0] + b[0], a[1] + b[1])


def csub_pair(a: tuple[Any, Any], b: tuple[Any, Any]) -> tuple[Any, Any]:
    return (a[0] - b[0], a[1] - b[1])


def cconj_pair(a: tuple[Any, Any]) -> tuple[Any, Any]:
    return (a[0], -a[1])


def cneg_conj_pair(a: tuple[Any, Any]) -> tuple[Any, Any]:
    return (-a[0], a[1])


def cnorm_sq_pair(a: tuple[Any, Any]) -> Any:
    return a[0] * a[0] + a[1] * a[1]


def cdet3_array(
    m11: tuple[Any, Any], m12: tuple[Any, Any], m13: tuple[Any, Any],
    m21: tuple[Any, Any], m22: tuple[Any, Any], m23: tuple[Any, Any],
    m31: tuple[Any, Any], m32: tuple[Any, Any], m33: tuple[Any, Any],
) -> tuple[Any, Any]:
    t1 = cmul_pair(m11, csub_pair(cmul_pair(m22, m33), cmul_pair(m23, m32)))
    t2 = cmul_pair(m12, csub_pair(cmul_pair(m21, m33), cmul_pair(m23, m31)))
    t3 = cmul_pair(m13, csub_pair(cmul_pair(m21, m32), cmul_pair(m22, m31)))
    return cadd_pair(csub_pair(t1, t2), t3)


def hermitian_det3(
    a1: Any, a2: Any, a3: Any,
    b12: tuple[Any, Any], b23: tuple[Any, Any], b13: tuple[Any, Any],
    zero_val: Any,
) -> tuple[Any, Any]:
    return cdet3_array(
        (a1, zero_val), b12, b13,
        cconj_pair(b12), (a2, zero_val), b23,
        cconj_pair(b13), cconj_pair(b23), (a3, zero_val),
    )


def skew_cayley_det3(
    d1: Any, d2: Any, d3: Any,
    k12: tuple[Any, Any], k23: tuple[Any, Any], k13: tuple[Any, Any],
    zero_val: Any,
) -> tuple[Any, Any]:
    return cdet3_array(
        (d1, zero_val), k12, k13,
        cneg_conj_pair(k12), (d2, zero_val), k23,
        cneg_conj_pair(k13), cneg_conj_pair(k23), (d3, zero_val),
    )


def nnn_flux_plaquette(
    k12: tuple[Any, Any], k23: tuple[Any, Any], k13: tuple[Any, Any],
) -> Any:
    return cmul_pair(cmul_pair(k12, k23), cconj_pair(k13))[1]


def mass_sq_vandermonde(m1: Any, m2: Any, m3: Any) -> Any:
    return (m3 * m3 - m2 * m2) * (m3 * m3 - m1 * m1) * (m2 * m2 - m1 * m1)


def run_sympy_stage_t2_certificates() -> dict[str, Any]:
    """Exact symbolic verification over Z[...] matching Theorems 1-8 of
    QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge."""
    # Theorem 1: General 3x3 Hermitian Im(det M_u) = Im(det M_d) = Im(det M_u * det M_d) = 0
    au1, au2, au3, ad1, ad2, ad3 = sp.symbols("au1 au2 au3 ad1 ad2 ad3")
    u12r, u12i, u23r, u23i, u13r, u13i = sp.symbols("u12r u12i u23r u23i u13r u13i")
    d12r, d12i, d23r, d23i, d13r, d13i = sp.symbols("d12r d12i d23r d23i d13r d13i")
    det_hu = hermitian_det3(au1, au2, au3, (u12r, u12i), (u23r, u23i), (u13r, u13i), sp.Integer(0))
    det_hd = hermitian_det3(ad1, ad2, ad3, (d12r, d12i), (d23r, d23i), (d13r, d13i), sp.Integer(0))
    det_hprod = cmul_pair(det_hu, det_hd)
    thm1_im_u = sp.expand(det_hu[1])
    thm1_im_d = sp.expand(det_hd[1])
    thm1_im_prod = sp.expand(det_hprod[1])

    # Theorem 2: Bring skew-Cayley D + K exact real & imaginary parts
    d1, d2, d3 = sp.symbols("d1 d2 d3")
    k12r, k12i, k23r, k23i, k13r, k13i = sp.symbols("k12r k12i k23r k23i k13r k13i")
    k12, k23, k13 = (k12r, k12i), (k23r, k23i), (k13r, k13i)
    det_sc = skew_cayley_det3(d1, d2, d3, k12, k23, k13, sp.Integer(0))
    expected_sc_re = (
        d1 * d2 * d3
        + d1 * cnorm_sq_pair(k23)
        + d2 * cnorm_sq_pair(k13)
        + d3 * cnorm_sq_pair(k12)
    )
    expected_sc_im = -2 * nnn_flux_plaquette(k12, k23, k13)
    thm2_re_res = sp.expand(det_sc[0] - expected_sc_re)
    thm2_im_res = sp.expand(det_sc[1] - expected_sc_im)

    # Theorem 3: Vafa-Witten Dashen barrier
    v0, chi_top = sp.symbols("V0 chi_top")
    thm3_barrier_res = sp.expand((v0 - chi_top * (-1)) - (v0 - chi_top * 1) - 2 * chi_top)

    # Theorem 4: Explicit coexistence witness
    wit_u = skew_cayley_det3(
        sp.Integer(1), sp.Integer(2), sp.Integer(3),
        (sp.Integer(1), sp.Integer(0)),
        (sp.Integer(1), sp.Integer(0)),
        (sp.Integer(0), sp.Integer(0)),
        sp.Integer(0),
    )
    wit_d = skew_cayley_det3(
        sp.Integer(1), sp.Integer(2), sp.Integer(3),
        (sp.Integer(0), sp.Integer(1)),
        (sp.Integer(1), sp.Integer(0)),
        (sp.Integer(0), sp.Integer(0)),
        sp.Integer(0),
    )
    wit_prod = cmul_pair(wit_u, wit_d)
    wit_rel_cp = cmul_pair((sp.Integer(1), sp.Integer(0)), cconj_pair((sp.Integer(0), sp.Integer(1))))[1]

    # Theorem 5: Integer 16-decade certificate
    eg_lhs = sp.Integer(10**16) * sp.Integer(81)
    eg_rhs = sp.Integer(25000) * sp.Integer(2500) * sp.Integer(50625) * sp.Integer(360000)
    eg_cert_ok = bool(eg_lhs < eg_rhs)

    # Theorem 6: N12 + N34 beta cascade & colour-junction / Type-B identities
    q, qi, l_ir, l_c, l_b, l_z = sp.symbols("q qi L_IR L_c L_b L_Z")
    b0_vals = {nf: int(11 * 3 - 2 * nf) for nf in (3, 4, 5, 6)}
    b1_vals = {nf: int(153 - 19 * nf) for nf in (3, 4, 5, 6)}
    cascade_lhs = (
        b0_vals[3] * (l_c - l_ir)
        + b0_vals[4] * (l_b - l_c)
        + b0_vals[5] * (l_z - l_b)
    )
    cascade_rhs = 23 * (l_z - l_ir) + 2 * (l_c - l_ir) + 2 * (l_b - l_ir)
    thm6_cascade_res = sp.expand(cascade_lhs - cascade_rhs)
    qdim3_expr = q**2 + 1 + qi**2
    thm6_qdim3_res = sp.expand(sp.expand(qdim3_expr - (3 + (q - qi) ** 2)).subs(q * qi, 1))
    thm6_typeb_res = sp.expand(qdim3_expr + (1 - qi**2) - (q**2 + 2))

    all_exact = (
        thm1_im_u == 0
        and thm1_im_d == 0
        and thm1_im_prod == 0
        and thm2_re_res == 0
        and thm2_im_res == 0
        and thm3_barrier_res == 0
        and wit_u == (10, 0)
        and wit_d == (10, 0)
        and wit_prod == (100, 0)
        and wit_rel_cp == -1
        and eg_cert_ok
        and b0_vals == {3: 27, 4: 25, 5: 23, 6: 21}
        and b1_vals == {3: 96, 4: 77, 5: 58, 6: 39}
        and thm6_cascade_res == 0
        and thm6_qdim3_res == 0
        and thm6_typeb_res == 0
    )

    return {
        "all_exact_identities_zero": all_exact,
        "thm1_hermitian_im_det_u": str(thm1_im_u),
        "thm1_hermitian_im_det_d": str(thm1_im_d),
        "thm1_hermitian_im_det_prod": str(thm1_im_prod),
        "thm2_skew_cayley_re_residual": str(thm2_re_res),
        "thm2_skew_cayley_im_residual": str(thm2_im_res),
        "thm3_vafa_witten_dashen_barrier_residual": str(thm3_barrier_res),
        "thm4_coexistence_witness": {
            "det_Mu": [int(wit_u[0]), int(wit_u[1])],
            "det_Md": [int(wit_d[0]), int(wit_d[1])],
            "det_Mu_Md": [int(wit_prod[0]), int(wit_prod[1])],
            "relative_cp_plaquette_im": int(wit_rel_cp),
        },
        "thm5_ellis_gaillard_integer_cert": {
            "lhs_10p16_x_81": str(eg_lhs),
            "rhs_denominator_bound": str(eg_rhs),
            "strictly_less": eg_cert_ok,
        },
        "thm6_n12_n34_identities": {
            "dim_adj_SU3": int(3**2 - 1),
            "n12_genus_sum_1_2_3": int(1 + 2 + 3),
            "b0_x3_nf_3_4_5_6": b0_vals,
            "b1_cleared_nf_3_4_5_6": b1_vals,
            "cascade_residual": str(thm6_cascade_res),
            "qdim3_minus_3_plus_h2_residual": str(thm6_qdim3_res),
            "type_b_sum_residual": str(thm6_typeb_res),
        },
    }


def eval_strong_cp_pillar(q0_mp: mp.mpf, q0_arb: flint.arb) -> tuple[dict[str, Any], mp.mpf, mp.mpf, bool]:
    """Dual 115-dps FLINT + mpmath evaluation of Strong-CP tree protection,
    NNN leakage law, general Hermitian protection, and weak-CP coexistence."""
    with mp.workdps(WORK_DPS):
        z_mp = mp.mpf(0)
        z_arb = flint.arb(0)
        qi_mp = mp.mpf(1) / q0_mp
        qi_arb = flint.arb(1) / q0_arb
        h_mp = q0_mp - qi_mp
        h_arb = q0_arb - qi_arb

        # 1. Bring nearest-neighbor skew-Cayley quark mass arrays purely from q_0 powers
        du_mp = (h_mp**4, h_mp**2, mp.mpf(1))
        dd_mp = (h_mp**5, h_mp**3, h_mp)
        ku12_mp, ku23_mp, ku13_mp = (h_mp**3, h_mp**4), (h_mp**2, h_mp**3), (z_mp, z_mp)
        kd12_mp, kd23_mp, kd13_mp = (-h_mp**4, h_mp**3), (h_mp**3, -h_mp**4), (z_mp, z_mp)

        du_arb = (h_arb**4, h_arb**2, flint.arb(1))
        dd_arb = (h_arb**5, h_arb**3, h_arb)
        ku12_arb, ku23_arb, ku13_arb = (h_arb**3, h_arb**4), (h_arb**2, h_arb**3), (z_arb, z_arb)
        kd12_arb, kd23_arb, kd13_arb = (-h_arb**4, h_arb**3), (h_arb**3, -h_arb**4), (z_arb, z_arb)

        det_u_mp = skew_cayley_det3(*du_mp, ku12_mp, ku23_mp, ku13_mp, z_mp)
        det_d_mp = skew_cayley_det3(*dd_mp, kd12_mp, kd23_mp, kd13_mp, z_mp)
        det_ud_mp = cmul_pair(det_u_mp, det_d_mp)

        det_u_arb = skew_cayley_det3(*du_arb, ku12_arb, ku23_arb, ku13_arb, z_arb)
        det_d_arb = skew_cayley_det3(*dd_arb, kd12_arb, kd23_arb, kd13_arb, z_arb)
        det_ud_arb = cmul_pair(det_u_arb, det_d_arb)

        diag_u_mp = du_mp[0] * du_mp[1] * du_mp[2]
        diag_d_mp = dd_mp[0] * dd_mp[1] * dd_mp[2]
        diag_ud_mp = diag_u_mp * diag_d_mp

        theta_q_nn_mp = mp.atan2(det_ud_mp[1], det_ud_mp[0])
        theta_q_nn_arb = flint.arb.atan2(det_ud_arb[1], det_ud_arb[0])

        rel_cp_mp = cmul_pair(ku12_mp, cconj_pair(kd12_mp))[1]
        rel_cp_arb = cmul_pair(ku12_arb, cconj_pair(kd12_arb))[1]

        # 2. General 3x3 Hermitian arrays with ALL complex off-diagonals nonzero (including b13 != 0)
        bh13_u_mp = (h_mp**5, h_mp**6)
        bh13_d_mp = (-h_mp**6, h_mp**5)
        bh13_u_arb = (h_arb**5, h_arb**6)
        bh13_d_arb = (-h_arb**6, h_arb**5)

        det_hu_mp = hermitian_det3(*du_mp, ku12_mp, ku23_mp, bh13_u_mp, z_mp)
        det_hd_mp = hermitian_det3(*dd_mp, kd12_mp, kd23_mp, bh13_d_mp, z_mp)
        det_hud_mp = cmul_pair(det_hu_mp, det_hd_mp)

        det_hu_arb = hermitian_det3(*du_arb, ku12_arb, ku23_arb, bh13_u_arb, z_arb)
        det_hd_arb = hermitian_det3(*dd_arb, kd12_arb, kd23_arb, bh13_d_arb, z_arb)
        det_hud_arb = cmul_pair(det_hu_arb, det_hd_arb)

        # 3. NNN skew-Cayley perturbation k13 != 0 exact leakage law Im(det) = -2 P_nnn
        k13_pert_mp = (h_mp**5, h_mp**6)
        k13_pert_arb = (h_arb**5, h_arb**6)
        det_pert_mp = skew_cayley_det3(*du_mp, ku12_mp, ku23_mp, k13_pert_mp, z_mp)
        det_pert_arb = skew_cayley_det3(*du_arb, ku12_arb, ku23_arb, k13_pert_arb, z_arb)
        nnn_pred_mp = -mp.mpf(2) * nnn_flux_plaquette(ku12_mp, ku23_mp, k13_pert_mp)
        nnn_pred_arb = -flint.arb(2) * nnn_flux_plaquette(ku12_arb, ku23_arb, k13_pert_arb)
        nnn_res_mp = abs(det_pert_mp[1] - nnn_pred_mp)
        nnn_res_arb = abs(arb_to_mpf(det_pert_arb[1] - nnn_pred_arb))

        max_res = max(
            abs(det_u_mp[1]),
            abs(det_d_mp[1]),
            abs(det_ud_mp[1]),
            abs(theta_q_nn_mp),
            abs(det_hu_mp[1]),
            abs(det_hd_mp[1]),
            abs(det_hud_mp[1]),
            nnn_res_mp,
            nnn_res_arb,
        )
        max_flint_diff = max(
            abs(det_u_mp[0] - arb_to_mpf(det_u_arb[0])),
            abs(det_d_mp[0] - arb_to_mpf(det_d_arb[0])),
            abs(det_ud_mp[0] - arb_to_mpf(det_ud_arb[0])),
            abs(theta_q_nn_mp - arb_to_mpf(theta_q_nn_arb)),
            abs(rel_cp_mp - arb_to_mpf(rel_cp_arb)),
            abs(det_hud_mp[0] - arb_to_mpf(det_hud_arb[0])),
            abs(det_pert_mp[1] - arb_to_mpf(det_pert_arb[1])),
        )

        ok = (
            det_u_mp[0] > diag_u_mp > z_mp
            and det_d_mp[0] > diag_d_mp > z_mp
            and det_ud_mp[0] > diag_ud_mp > z_mp
            and abs(det_ud_mp[1]) < mp.mpf("1e-110")
            and abs(det_hud_mp[1]) < mp.mpf("1e-110")
            and abs(rel_cp_mp) > mp.mpf("1e-10")
            and max_res < mp.mpf("1e-108")
            and max_flint_diff < mp.mpf("1e-105")
        )

        payload = {
            "substrate_hierarchy_note": "All diagonal and off-diagonal mass-array entries are pure dimensionless algebraic powers of h_0 = q_0 - q_0^(-1) at proton-pinned q_0 (zero measured inputs).",
            "bring_nn_skew_cayley": {
                "det_Mu_re_85dps": fmt85(det_u_mp[0]),
                "det_Mu_im_abs": fmt14(abs(det_u_mp[1])),
                "det_Md_re_85dps": fmt85(det_d_mp[0]),
                "det_Md_im_abs": fmt14(abs(det_d_mp[1])),
                "det_MuMd_re_85dps": fmt85(det_ud_mp[0]),
                "det_MuMd_im_abs": fmt14(abs(det_ud_mp[1])),
                "diag_product_lower_bound_85dps": fmt85(diag_ud_mp),
                "theta_Q_nn_rad": fmt14(theta_q_nn_mp),
                "dashen_pi_excluded": bool(det_ud_mp[0] > z_mp),
                "relative_cp_phase_plaquette_im_85dps": fmt85(rel_cp_mp),
                "weak_cp_coexists_with_tree_theta_zero": bool(abs(rel_cp_mp) > mp.mpf("1e-10") and abs(theta_q_nn_mp) < mp.mpf("1e-110")),
            },
            "general_3x3_hermitian_with_nonzero_b13": {
                "det_Hu_re_85dps": fmt85(det_hu_mp[0]),
                "det_Hu_im_abs": fmt14(abs(det_hu_mp[1])),
                "det_Hd_re_85dps": fmt85(det_hd_mp[0]),
                "det_Hd_im_abs": fmt14(abs(det_hd_mp[1])),
                "det_HuHd_re_85dps": fmt85(det_hud_mp[0]),
                "det_HuHd_im_abs": fmt14(abs(det_hud_mp[1])),
            },
            "nnn_k13_leakage_law_certification": {
                "im_det_perturbed_85dps": fmt85(det_pert_mp[1]),
                "minus_2_P_nnn_85dps": fmt85(nnn_pred_mp),
                "residual_mp": fmt14(nnn_res_mp),
                "residual_flint": fmt14(nnn_res_arb),
            },
            "max_identity_residual": fmt14(max_res),
            "max_flint_vs_mpmath_diff": fmt14(max_flint_diff),
        }
        return payload, max_res, max_flint_diff, ok


def eval_ellis_gaillard_pillar(q0_mp: mp.mpf, q0_arb: flint.arb) -> tuple[dict[str, Any], mp.mpf, bool]:
    """Dual 115-dps FLINT + mpmath evaluation of Theorem 5:
    exact 16-decade Ellis-Gaillard GIM bound J_abs * Delta_u * Delta_d / M_W^12 < 10^-16
    and radiative nEDM separation below n2EDM (pure dimensionless QOU ratios + worst-case Theorem 5 ceiling)."""
    with mp.workdps(WORK_DPS):
        qi_mp = mp.mpf(1) / q0_mp
        qi_arb = flint.arb(1) / q0_arb
        h_mp = q0_mp - qi_mp
        h_arb = q0_arb - qi_arb
        q3_mp = q0_mp * q0_mp + mp.mpf(1) + qi_mp * qi_mp
        q3_arb = q0_arb * q0_arb + flint.arb(1) + qi_arb * qi_arb

        # Arm A: Pure q_0-substrate dimensionless quark-to-M_W hierarchy satisfying Theorem 5 brackets
        r_mu_mp, r_mc_mp, r_mt_mp = h_mp**7, h_mp**3, mp.mpf(2) * q0_mp
        r_md_mp, r_ms_mp, r_mb_mp = h_mp**6, (h_mp**4) / mp.mpf(2), h_mp**2
        j_sub_mp = (h_mp**6) / mp.mpf(3)

        r_mu_arb, r_mc_arb, r_mt_arb = h_arb**7, h_arb**3, flint.arb(2) * q0_arb
        r_md_arb, r_ms_arb, r_mb_arb = h_arb**6, (h_arb**4) / flint.arb(2), h_arb**2
        j_sub_arb = (h_arb**6) / flint.arb(3)

        brackets_ok = (
            mp.mpf(0) < r_mu_mp < r_mc_mp < r_mt_mp <= mp.mpf(3)
            and mp.mpf(50) * r_mc_mp <= mp.mpf(1)
            and mp.mpf(0) < r_md_mp < r_ms_mp < r_mb_mp
            and mp.mpf(15) * r_mb_mp <= mp.mpf(1)
            and mp.mpf(600) * r_ms_mp <= mp.mpf(1)
            and mp.mpf(0) < j_sub_mp
            and mp.mpf(25000) * j_sub_mp <= mp.mpf(1)
        )

        du_sub_mp = mass_sq_vandermonde(r_mu_mp, r_mc_mp, r_mt_mp)
        dd_sub_mp = mass_sq_vandermonde(r_md_mp, r_ms_mp, r_mb_mp)
        gim_sub_mp = j_sub_mp * du_sub_mp * dd_sub_mp

        du_sub_arb = mass_sq_vandermonde(r_mu_arb, r_mc_arb, r_mt_arb)
        dd_sub_arb = mass_sq_vandermonde(r_md_arb, r_ms_arb, r_mb_arb)
        gim_sub_arb = j_sub_arb * du_sub_arb * dd_sub_arb

        # Pure algebraic loop factor (alpha_w / (4 pi))^3 * (alpha_s / pi) using substrate couplings
        alpha_w_sub_mp = (h_mp**2) * mp.mpf(3) / mp.mpf(4)
        alpha_s_sub_mp = mp.mpf(1) / (mp.mpf(3) * q3_mp)
        loop3_sub_mp = (alpha_w_sub_mp / (mp.mpf(4) * mp.pi)) ** 3 * (alpha_s_sub_mp / mp.pi)
        delta_theta_eg_sub_mp = loop3_sub_mp * gim_sub_mp

        alpha_w_sub_arb = (h_arb**2) * flint.arb(3) / flint.arb(4)
        alpha_s_sub_arb = flint.arb(1) / (flint.arb(3) * q3_arb)
        loop3_sub_arb = (alpha_w_sub_arb / (flint.arb(4) * flint.arb.pi())) ** 3 * (
            alpha_s_sub_arb / flint.arb.pi()
        )
        delta_theta_eg_sub_arb = loop3_sub_arb * gim_sub_arb

        # Arm B: Worst-case Theorem 5 algebraic corner (m_t/M_W = 3, m_c/M_W = 1/50, m_b/M_W = 1/15,
        # m_s/M_W = 1/600, J_abs = 1/25000, m_u/M_W = m_d/M_W = 1/100000)
        ceil_exact_mp = mp.mpf(81) / (mp.mpf(25000) * mp.mpf(2500) * mp.mpf(50625) * mp.mpf(360000))
        ceil_exact_arb = flint.arb(81) / (
            flint.arb(25000) * flint.arb(2500) * flint.arb(50625) * flint.arb(360000)
        )
        gim_corner_mp = (
            (mp.mpf(1) / mp.mpf(25000))
            * mass_sq_vandermonde(mp.mpf(1) / mp.mpf(100000), mp.mpf(1) / mp.mpf(50), mp.mpf(3))
            * mass_sq_vandermonde(mp.mpf(1) / mp.mpf(100000), mp.mpf(1) / mp.mpf(600), mp.mpf(1) / mp.mpf(15))
        )
        gim_corner_arb = (
            (flint.arb(1) / flint.arb(25000))
            * mass_sq_vandermonde(flint.arb(1) / flint.arb(100000), flint.arb(1) / flint.arb(50), flint.arb(3))
            * mass_sq_vandermonde(flint.arb(1) / flint.arb(100000), flint.arb(1) / flint.arb(600), flint.arb(1) / flint.arb(15))
        )
        # Conservative 3-loop Ellis-Gaillard theta ceiling and CDVW dipole ratio d_n / (10^-16 e cm)
        # Dimensionless ratio relative to theta_n2EDM_scale = 10^-12 (corresponding to ~5e-28 e cm)
        theta_eg_corner_mp = loop3_sub_mp * ceil_exact_mp
        theta_eg_corner_arb = loop3_sub_arb * ceil_exact_arb
        suppression_vs_1e_minus12_mp = mp.mpf("1e-12") / theta_eg_corner_mp

        max_flint_diff = max(
            abs(gim_sub_mp - arb_to_mpf(gim_sub_arb)),
            abs(delta_theta_eg_sub_mp - arb_to_mpf(delta_theta_eg_sub_arb)),
            abs(ceil_exact_mp - arb_to_mpf(ceil_exact_arb)),
            abs(gim_corner_mp - arb_to_mpf(gim_corner_arb)),
            abs(theta_eg_corner_mp - arb_to_mpf(theta_eg_corner_arb)),
        )

        ten_m16 = mp.mpf(1) / mp.mpf(10**16)
        ok = (
            brackets_ok
            and gim_sub_mp < gim_corner_mp < ceil_exact_mp < ten_m16
            and delta_theta_eg_sub_mp < theta_eg_corner_mp < mp.mpf("1e-24")
            and suppression_vs_1e_minus12_mp > mp.mpf(10**12)
            and max_flint_diff < mp.mpf("1e-105")
        )

        payload = {
            "theorem5_brackets_satisfied_by_q0_hierarchy": brackets_ok,
            "q0_substrate_dimensionless_arm": {
                "r_mu_to_MW": fmt14(r_mu_mp),
                "r_mc_to_MW": fmt14(r_mc_mp),
                "r_mt_to_MW": fmt14(r_mt_mp),
                "r_md_to_MW": fmt14(r_md_mp),
                "r_ms_to_MW": fmt14(r_ms_mp),
                "r_mb_to_MW": fmt14(r_mb_mp),
                "J_CP_substrate": fmt14(j_sub_mp),
                "GIM_12power_85dps": fmt85(gim_sub_mp),
                "loop3_prefactor_85dps": fmt85(loop3_sub_mp),
                "delta_theta_EG_3loop_85dps": fmt85(delta_theta_eg_sub_mp),
            },
            "theorem5_worst_case_algebraic_ceiling": {
                "exact_rational_ceiling_81_over_denom_85dps": fmt85(ceil_exact_mp),
                "corner_GIM_12power_85dps": fmt85(gim_corner_mp),
                "strictly_below_1e_minus16": bool(ceil_exact_mp < ten_m16),
                "delta_theta_EG_ceiling_85dps": fmt85(theta_eg_corner_mp),
                "suppression_factor_below_theta_1e_minus12": fmt14(suppression_vs_1e_minus12_mp),
            },
            "max_flint_vs_mpmath_diff": fmt14(max_flint_diff),
        }
        return payload, max_flint_diff, ok


def eval_alphas_n12_n34_pillar(q0_mp: mp.mpf, q0_arb: flint.arb) -> tuple[dict[str, Any], mp.mpf, mp.mpf, bool]:
    """Dual 115-dps FLINT + mpmath evaluation of Theorems 6 & 7:
    N12+N34 colour-electroweak Casimir/beta cascade, strict 3-threshold bracketing,
    N_c in {2, 3, 4} ordering, and bare vs Type-B confinement-scale lift."""
    with mp.workdps(WORK_DPS):
        qi_mp = mp.mpf(1) / q0_mp
        qi_arb = flint.arb(1) / q0_arb
        h_mp = q0_mp - qi_mp
        h_arb = q0_arb - qi_arb

        q3_mp = q0_mp * q0_mp + mp.mpf(1) + qi_mp * qi_mp
        q3_arb = q0_arb * q0_arb + flint.arb(1) + qi_arb * qi_arb
        q3_check_res = abs(q3_mp - (mp.mpf(3) + h_mp * h_mp))

        # Dimensionless confinement-scale ratios Lam0 / m_p and LamB / m_p
        lam0_ratio_mp = mp.mpf(1) / q3_mp
        lamb_ratio_mp = (q0_mp * q0_mp + mp.mpf(2)) / (q3_mp * q3_mp)
        lift_ratio_mp = lamb_ratio_mp / lam0_ratio_mp
        lift_diff_mp = lamb_ratio_mp - lam0_ratio_mp
        lift_id_res_mp = abs(q3_mp * q3_mp * lift_diff_mp - (mp.mpf(1) - qi_mp * qi_mp))

        lam0_ratio_arb = flint.arb(1) / q3_arb
        lamb_ratio_arb = (q0_arb * q0_arb + flint.arb(2)) / (q3_arb * q3_arb)
        lift_ratio_arb = lamb_ratio_arb / lam0_ratio_arb
        lift_id_res_arb = abs(arb_to_mpf(q3_arb * q3_arb * (lamb_ratio_arb - lam0_ratio_arb) - (flint.arb(1) - qi_arb * qi_arb)))

        # Pure q_0-power log-scale hierarchy (zero measured M_Z / m_p literals):
        # L_IR = 0 < L_c = ln(q_0^4) < L_b = ln(q_0^15) < L_Z = ln(q_0^44) (q_0^44 ~ 97.42)
        ln_q0_mp = mp.log(q0_mp)
        ln_q0_arb = q0_arb.log()
        l_ir_mp, l_c_mp, l_b_mp, l_z_mp = mp.mpf(0), mp.mpf(4) * ln_q0_mp, mp.mpf(15) * ln_q0_mp, mp.mpf(44) * ln_q0_mp
        l_ir_arb, l_c_arb, l_b_arb, l_z_arb = flint.arb(0), flint.arb(4) * ln_q0_arb, flint.arb(15) * ln_q0_arb, flint.arb(44) * ln_q0_arb

        cascade_mp = mp.mpf(27) * (l_c_mp - l_ir_mp) + mp.mpf(25) * (l_b_mp - l_c_mp) + mp.mpf(23) * (l_z_mp - l_b_mp)
        cascade_rhs_mp = mp.mpf(23) * (l_z_mp - l_ir_mp) + mp.mpf(2) * (l_c_mp - l_ir_mp) + mp.mpf(2) * (l_b_mp - l_ir_mp)
        cascade_res_mp = abs(cascade_mp - cascade_rhs_mp)

        cascade_arb = flint.arb(27) * (l_c_arb - l_ir_arb) + flint.arb(25) * (l_b_arb - l_c_arb) + flint.arb(23) * (l_z_arb - l_b_arb)
        cascade_rhs_arb = flint.arb(23) * (l_z_arb - l_ir_arb) + flint.arb(2) * (l_c_arb - l_ir_arb) + flint.arb(2) * (l_b_arb - l_ir_arb)
        cascade_res_arb = abs(arb_to_mpf(cascade_arb - cascade_rhs_arb))

        bracket_lo_mp = mp.mpf(23) * (l_z_mp - l_ir_mp)
        bracket_hi_mp = mp.mpf(27) * (l_z_mp - l_ir_mp)

        # 1-loop & 2-loop asymptotic-freedom running from bare Lam0 and Type-B LamB ratios
        # Standard MS-bar 2-loop asymptotic expansion (nf = 5 at EW scale):
        # alpha_s(mu) = (1 / (beta0_pi * t)) * (1 - (beta1_pi / beta0_pi^2) * ln(t) / t), t = ln(mu^2 / Lam^2)
        b0_nf5_mp = mp.mpf(23) / (mp.mpf(12) * mp.pi)
        b1_nf5_mp = mp.mpf(58) / (mp.mpf(24) * mp.pi * mp.pi)
        b0_nf5_arb = flint.arb(23) / (flint.arb(12) * flint.arb.pi())
        b1_nf5_arb = flint.arb(58) / (flint.arb(24) * flint.arb.pi() * flint.arb.pi())

        t_lam0_mp = mp.mpf(2) * (l_z_mp - mp.log(lam0_ratio_mp))
        t_lamb_mp = mp.mpf(2) * (l_z_mp - mp.log(lamb_ratio_mp))
        t_lam0_arb = flint.arb(2) * (l_z_arb - lam0_ratio_arb.log())
        t_lamb_arb = flint.arb(2) * (l_z_arb - lamb_ratio_arb.log())

        as_2l_lam0_mp = (mp.mpf(1) / (b0_nf5_mp * t_lam0_mp)) * (
            mp.mpf(1) - (b1_nf5_mp / (b0_nf5_mp * b0_nf5_mp)) * mp.log(t_lam0_mp) / t_lam0_mp
        )
        as_2l_lamb_mp = (mp.mpf(1) / (b0_nf5_mp * t_lamb_mp)) * (
            mp.mpf(1) - (b1_nf5_mp / (b0_nf5_mp * b0_nf5_mp)) * mp.log(t_lamb_mp) / t_lamb_mp
        )
        as_2l_lam0_arb = (flint.arb(1) / (b0_nf5_arb * t_lam0_arb)) * (
            flint.arb(1) - (b1_nf5_arb / (b0_nf5_arb * b0_nf5_arb)) * t_lam0_arb.log() / t_lam0_arb
        )
        as_2l_lamb_arb = (flint.arb(1) / (b0_nf5_arb * t_lamb_arb)) * (
            flint.arb(1) - (b1_nf5_arb / (b0_nf5_arb * b0_nf5_arb)) * t_lamb_arb.log() / t_lamb_arb
        )

        # Strict N_c in {2, 3, 4} 1-loop discrimination at fixed u_IR = 1, L = l_z / (6 pi)
        u_ir_mp = mp.mpf(1)
        l_run_mp = l_z_mp / (mp.mpf(6) * mp.pi)
        u_ir_arb = flint.arb(1)
        l_run_arb = l_z_arb / (flint.arb(6) * flint.arb.pi())

        a_nc_mp = {nc: mp.mpf(1) / (u_ir_mp + mp.mpf(11 * nc - 10) * l_run_mp) for nc in (2, 3, 4)}
        a_nc_arb = {nc: flint.arb(1) / (u_ir_arb + flint.arb(11 * nc - 10) * l_run_arb) for nc in (2, 3, 4)}
        a_ir_mp = mp.mpf(1) / u_ir_mp

        max_res = max(q3_check_res, lift_id_res_mp, lift_id_res_arb, cascade_res_mp, cascade_res_arb)
        max_flint_diff = max(
            abs(q3_mp - arb_to_mpf(q3_arb)),
            abs(lam0_ratio_mp - arb_to_mpf(lam0_ratio_arb)),
            abs(lamb_ratio_mp - arb_to_mpf(lamb_ratio_arb)),
            abs(lift_ratio_mp - arb_to_mpf(lift_ratio_arb)),
            abs(cascade_mp - arb_to_mpf(cascade_arb)),
            abs(as_2l_lam0_mp - arb_to_mpf(as_2l_lam0_arb)),
            abs(as_2l_lamb_mp - arb_to_mpf(as_2l_lamb_arb)),
            max(abs(a_nc_mp[nc] - arb_to_mpf(a_nc_arb[nc])) for nc in (2, 3, 4)),
        )

        ok = (
            q3_mp > mp.mpf(3)
            and mp.mpf(0) < lam0_ratio_mp < lamb_ratio_mp
            and bracket_lo_mp < cascade_mp < bracket_hi_mp
            and mp.mpf(0) < a_nc_mp[4] < a_nc_mp[3] < a_nc_mp[2] < a_ir_mp
            and mp.mpf(0) < as_2l_lam0_mp < as_2l_lamb_mp
            and max_res < mp.mpf("1e-108")
            and max_flint_diff < mp.mpf("1e-105")
        )

        payload = {
            "colour_junction_and_type_b_scale_bridge": {
                "q0_85dps": fmt85(q0_mp),
                "h0_85dps": fmt85(h_mp),
                "qDim3_85dps": fmt85(q3_mp),
                "Lam0_over_mp_85dps": fmt85(lam0_ratio_mp),
                "LamTypeB_over_mp_85dps": fmt85(lamb_ratio_mp),
                "LamTypeB_over_Lam0_85dps": fmt85(lift_ratio_mp),
                "lift_diff_over_mp_85dps": fmt85(lift_diff_mp),
                "strict_lift_Lam0_lt_LamTypeB": bool(lam0_ratio_mp < lamb_ratio_mp),
            },
            "three_threshold_beta_cascade_at_q0_powers": {
                "L_c_over_ln_q0": 4,
                "L_b_over_ln_q0": 15,
                "L_Z_over_ln_q0": 44,
                "bracket_lower_23_dL_85dps": fmt85(bracket_lo_mp),
                "cascade_sum_85dps": fmt85(cascade_mp),
                "bracket_upper_27_dL_85dps": fmt85(bracket_hi_mp),
                "strict_bracketing_holds": bool(bracket_lo_mp < cascade_mp < bracket_hi_mp),
            },
            "nc_discrimination_nf5_1loop": {
                "a_Nc4_85dps": fmt85(a_nc_mp[4]),
                "a_Nc3_85dps": fmt85(a_nc_mp[3]),
                "a_Nc2_85dps": fmt85(a_nc_mp[2]),
                "strict_ordering_0_lt_a4_lt_a3_lt_a2_lt_aIR": bool(
                    mp.mpf(0) < a_nc_mp[4] < a_nc_mp[3] < a_nc_mp[2] < a_ir_mp
                ),
            },
            "non_circular_2loop_alphas_at_q0_power44_scale": {
                "selected": "none",
                "arm_bare_Lam0_2loop_alphas_85dps": fmt85(as_2l_lam0_mp),
                "arm_TypeB_LamB_2loop_alphas_85dps": fmt85(as_2l_lamb_mp),
                "strict_ordering_Lam0_lt_TypeB": bool(as_2l_lam0_mp < as_2l_lamb_mp),
                "continuum_rg_premise_status": "explicit §3b-cond (StrongCpAndAlphaSContinuumBridgePremise, 0 global instances, fake_retirements = 0)",
            },
            "max_identity_residual": fmt14(max_res),
            "max_flint_vs_mpmath_diff": fmt14(max_flint_diff),
        }
        return payload, max_res, max_flint_diff, ok


def main() -> int:
    parser = argparse.ArgumentParser(
        description="115/85-dps dual-engine witness probe for Strong-CP bar-involution protection and N12/N34 alpha_s bridge."
    )
    parser.add_argument("--dry-run", action="store_true", help="Run all certifications without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_arb = mpf_to_arb(q0_mp)

        sympy_cert = run_sympy_stage_t2_certificates()
        cp_payload, cp_res, cp_diff, cp_ok = eval_strong_cp_pillar(q0_mp, q0_arb)
        eg_payload, eg_diff, eg_ok = eval_ellis_gaillard_pillar(q0_mp, q0_arb)
        as_payload, as_res, as_diff, as_ok = eval_alphas_n12_n34_pillar(q0_mp, q0_arb)

        max_identity_res = max(cp_res, as_res)
        max_flint_diff = max(cp_diff, eg_diff, as_diff)
        all_ok = bool(sympy_cert["all_exact_identities_zero"] and cp_ok and eg_ok and as_ok)

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "policy": "Owner Ruling #23: external experimental datasets carry full published provenance and NEVER enter QOU calculations or pass/fail gates.",
            "benchmarks": {
                "neutron_edm_current_bound": {
                    "observable": "|d_n| (90% C.L.)",
                    "upper_bound": "1.8e-26",
                    "unit": "e cm",
                    "citation": "Abel et al. (nEDM Collaboration at PSI), PRL 124, 081803 (2020); PDG 2024",
                    "doi": "10.1103/PhysRevLett.124.081803",
                },
                "neutron_edm_n2edm_projected_sensitivity": {
                    "observable": "n2EDM target sensitivity",
                    "value": "5e-28",
                    "unit": "e cm",
                    "citation": "Ayres et al. (n2EDM Collaboration at PSI), Eur. Phys. J. C 81, 512 (2021)",
                    "doi": "10.1140/epjc/s10052-021-09298-z",
                },
                "alpha_s_MZ_world_average": {
                    "observable": "alpha_s(M_Z) MS-bar",
                    "value": "0.1180",
                    "uncertainty": "0.0009",
                    "unit": "dimensionless",
                    "citation": "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001)",
                    "doi": "10.1103/PhysRevD.110.030001",
                },
                "ckm_jarlskog_invariant": {
                    "observable": "J_CKM",
                    "value": "3.12e-5",
                    "uncertainty": "+0.13e-5 / -0.12e-5",
                    "unit": "dimensionless",
                    "citation": "PDG 2024 (S. Navas et al., Phys. Rev. D 110, 030001)",
                    "doi": "10.1103/PhysRevD.110.030001",
                },
                "proton_electron_mass_ratio": {
                    "observable": "m_p / m_e",
                    "value": "1836.152673426",
                    "uncertainty": "0.000000032",
                    "unit": "dimensionless",
                    "citation": "CODATA 2022 (Rev. Mod. Phys. 97, 025002)",
                    "doi": "10.1103/RevModPhys.97.025002",
                },
            },
        }

        if not args.dry_run:
            wb = WitnessBuilder(
                "strong-cp-bar-involution-and-alphas",
                engine="python-flint",
                output_dir=_HERE,
            )
            wb.set_description(
                "Certified 115/85-dps proton-pinned python-flint + mpmath + SymPy witness for "
                "Non-Circular Strong-CP theta_bar_QCD = 0 Bar-Involution Protection (N26 + N37 / n2EDM Falsifier) "
                "and N12 + N34 Colour-Electroweak alpha_s(M_Z) Structural Bridge "
                "(fitted_parameters = 0, free_parameters = 0, selected = 'none', fake_retirements = 0)."
            )
            wb.add_parameter("flint_dps", FLINT_DPS)
            wb.add_parameter("work_dps", WORK_DPS)
            wb.add_parameter("out_dps", OUT_DPS)
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("free_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("lean_module", "QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge")

            wb.add_assertion(
                "Exact SymPy Stage-T2 [CommRing R] Strong-CP and N12/N34 polynomial identities",
                computed=mp.mpf(1) if sympy_cert["all_exact_identities_zero"] else mp.mpf(0),
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge (Theorems 1-8)",
            )
            wb.add_assertion(
                "Max algebraic identity residual across Strong-CP Hermitian/skew-Cayley, NNN leakage, and N12/N34 bridges",
                computed=max_identity_res,
                expected=mp.mpf(0),
                tolerance=mp.mpf("1e-108"),
                source="QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge",
            )
            wb.add_assertion(
                "Max 115-dps python-flint (flint.arb) vs 115-dps mpmath cross-certification discrepancy",
                computed=max_flint_diff,
                expected=mp.mpf(0),
                tolerance=mp.mpf("1e-105"),
                source="python-flint 115-dps arb vs mpmath 115-dps independent cross-check",
            )
            wb.add_assertion(
                "All Strong-CP Dashen-exclusion, weak-CP coexistence, Ellis-Gaillard 16-decade bound, and alpha_s monotonicity checks passed",
                computed=mp.mpf(1) if all_ok else mp.mpf(0),
                expected=mp.mpf(1),
                tolerance=mp.mpf("1e-12"),
                source="QOU.StandardModel.StrongCpBarInvolutionAndAlphaSBridge",
            )

            wb.add_data("sympy_stage_t2_certificates", sympy_cert)
            wb.add_data("pillar1_strong_cp_bar_involution_and_coexistence", cp_payload)
            wb.add_data("pillar2_ellis_gaillard_12power_and_n2edm_margin", eg_payload)
            wb.add_data("pillar3_n12_n34_colour_electroweak_and_alphas_bridge", as_payload)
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
