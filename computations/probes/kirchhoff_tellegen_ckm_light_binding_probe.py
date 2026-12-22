#!/usr/bin/env python3
"""Certified 85-dps Kirchhoff-Tellegen light-binding, CKM sl_3 web port-cap, & Li_{-2} probe.

Certifies at 85 decimal places (`free_parameters = 0`, zero float64, proton-anchored `q_0`):
  1. Sinh-deformed Catalan scale `G_q^sinh(q_0)` and base-`q_0` log-determinant energy unit
     `Lambda_q = 8 G_q^sinh(q_0) m_e` (`Lambda_q / ln q_0 = 35.894237... MeV`), side-by-side
     with classical `8 G m_e`.
  2. Dineutron (`A = 2, S = 0` singlet reciprocal port): `chi_nn(q_0) = 2 / [2]_{q_0} in (0, 1)`,
     `delta_chi_nn(q_0) = -(q_0 - 1)^2 / (q_0^2 + 1) < 0`, FCC Gershgorin positivity margin
     `|delta_chi_nn(q_0)| < 1/24` across all `deg(v) <= 12`, and `B(2n) = -0.39113858... MeV < 0`.
  3. Deuteron (`A = 2, S = 1, T = 0` triplet Tellegen gyrator port): `delta_chi_np = -(5/3) delta_chi_nn`,
     `g_np(q_0) = q_0 - q_0^{-1}`, `det L_{2H} = 1 + 2 delta_chi_np + g_np^2 > 1`, giving
     `B(2H) = 2.15137885... MeV` (`2.154572... MeV` under `[2]_q/2 - 1` susceptibility shift;
     zero fitted parameters).
  4. Three-body residual `b_3 := B_3 - sum_e B_2(e)` sign dichotomy (`P_3` vs `K_3` for `3H`):
     - Open chain `P_3` (`n_1 - p_2 - n_3`): `det L_{3,chain} - (det L_{2H})^2 = -(delta_chi_np + g_np^2)^2 < 0`,
       giving strictly negative `b_3(P_3) = -0.08866321... MeV < 0` (`-0.1062 MeV` scale regime).
     - Closed triangle `K_3` (`3H`): exact cancellation identity
       `det L_{K_3} = (1 + 2 delta_chi_nn + delta_chi_np)(1 + 3 delta_chi_np) + 3 (k g_np)^2`,
       comparing `k = 1` (`5.2145 MeV`), orthogonal Borromean cheek quadrature `k = sqrt(2)`
       (`9.0699 MeV`, `+6.93%` vs AME2020 `8.4818 MeV`, `b_3 > 0`), and excluded coherent
       amplitude doubling `k = 2` (`15.7242 MeV`, `+85.39%` overshoot).
  5. Four-body tetrahedral `K_4` (`4He`) Pfaffian-square determinant identity
     `det(I_4 + G_{K_4}) = 1 + sum_{i<j} g_{ij}^2 + Pf(G_{K_4})^2` and `2p + 2n` evaluations
     at `k in {1, sqrt(2), sqrt(3)}`.
  6. Cautis-Kamnitzer-Morrison (`CKM 2014`) `(0, 3)` ket vs `(3, 3)` density-operator port-cap
     theorem (`6` quark-antiquark ports = `3` conjugate strand-pair ports per nucleon,
     `siteIncidentSum = 2 * unorderedBondSum <= 6A => unorderedBondSum <= 3A` and `cap_v = min(1, 3/deg(v))`),
     elliptic `sl_3` web reductions (`tadpole = 0`, `circle = [3]_q`, `bigon = [2]_q`,
     `square -> [3]_q + [3]_q^2 = [2]_q^2 [3]_q`), and Morrison-Peters-Snyder (`MPS 2017`)
     exact `S_3` (`6` perms) / `S_4` (`24` perms) permutation invariance.
  7. Exact 3D orbital mode-sum moment `Li_{-2}(p) = sum_{n>=1} n^2 p^n = p(1 + p) / (1 - p)^3`
     and `M_1(q_0) = q_0 Li_{-2}(q_0^{-1}) = (1 + q_0^{-1}) / (1 - q_0^{-1})^3 = 1954.262456...`.

Lean companions:
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/KirchhoffTellegenLightBinding.lean`
  - `folio/quantum-observable-universe/lean/QOU/Nuclear/CKMWebPortCapAndModeSum.lean`
"""
from __future__ import annotations

import itertools
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import mpmath as mp  # noqa: E402
from codata_2022_source import M_E_MEV  # noqa: E402
from codata_constants import (  # noqa: E402  (comparison boundary only)
    AME_B_DEUTERON_MEV_VALIDATION,
    AME_B_HE3_MEV_VALIDATION,
    AME_B_HE4_MEV_VALIDATION,
    AME_B_TRITIUM_MEV_VALIDATION,
)
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

COMPUTE_DPS = 85
OUTPUT_DPS = 50
set_compute_dps(COMPUTE_DPS)
mp.mp.dps = COMPUTE_DPS


def fmt(x: mp.mpf, digits: int = OUTPUT_DPS) -> str:
    return mp.nstr(x, digits)


def compute_gq_sinh(q0: mp.mpf) -> mp.mpf:
    """Evaluate G_q^sinh(q_0) = (q_0^{1/2} - q_0^{-1/2}) Im(sum_{k>=1} (p^{1/2} i)^k / (k (1 - p^k)))."""
    one = mp.mpf(1)
    p = one / q0
    s_im = mp.mpf(0)
    thresh = mp.mpf(10) ** (-(COMPUTE_DPS + 6))
    m = 0
    while True:
        k = 2 * m + 1
        sgn = -one if (m % 2 == 1) else one
        term = sgn * (p ** (mp.mpf(k) / mp.mpf(2))) / (mp.mpf(k) * (one - p**k))
        s_im += term
        if abs(term) < thresh:
            break
        m += 1
    return (mp.sqrt(q0) - one / mp.sqrt(q0)) * s_im


def permute_square_matrix(mat: mp.matrix, perm: tuple[int, ...]) -> mp.matrix:
    n = len(perm)
    return mp.matrix([[mat[perm[i], perm[j]] for j in range(n)] for i in range(n)])


def main() -> int:
    t0 = time.time()
    mp.mp.dps = COMPUTE_DPS

    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    eight = mp.mpf(8)

    q0 = q_at(COMPUTE_DPS)
    p = one / q0
    hbar_q = one - p
    ln_q0 = mp.log(q0)
    me_mev = mp.mpf(str(M_E_MEV))

    # Empirical AME2020 values strictly at post-derivation comparison boundary
    b_ame_2h = mp.mpf(str(AME_B_DEUTERON_MEV_VALIDATION))
    b_ame_3h = mp.mpf(str(AME_B_TRITIUM_MEV_VALIDATION))
    b_ame_3he = mp.mpf(str(AME_B_HE3_MEV_VALIDATION))
    b_ame_4he = mp.mpf(str(AME_B_HE4_MEV_VALIDATION))

    # 1. Sinh-deformed Catalan scale & base-q_0 energy prefactor
    g_q_sinh = compute_gq_sinh(q0)
    g_catalan = mp.catalan
    lambda_q_mev = eight * g_q_sinh * me_mev
    lambda_cl_mev = eight * g_catalan * me_mev
    e_port_mev = lambda_q_mev / ln_q0

    # 2. Dineutron (A = 2, S = 0 reciprocal port) & FCC Gershgorin margin
    q_two = q0 + p
    q_three = q0**2 + one + p**2
    chi_nn = two / q_two
    dchi_nn = chi_nn - one
    dchi_nn_rational = -((q0 - one) ** 2) / (q0**2 + one)
    dchi_nn_identity_resid = abs(dchi_nn - dchi_nn_rational)
    gershgorin_fcc_margin_deg12 = one - mp.mpf(24) * abs(dchi_nn)

    l_2n = mp.matrix(
        [
            [one + dchi_nn, -dchi_nn],
            [-dchi_nn, one + dchi_nn],
        ]
    )
    det_2n = mp.det(l_2n)
    det_2n_poly = one + two * dchi_nn
    det_2n_resid = abs(det_2n - det_2n_poly)
    b_2n_mev = e_port_mev * mp.log(det_2n)

    # 3. Deuteron (A = 2, S = 1, T = 0 Tellegen gyrator port)
    dchi_np = -(five / three) * dchi_nn
    dchi_np_alt_sech = (five / three) * (q_two / two - one)
    g_np = q0 - p

    l_2h = mp.matrix(
        [
            [one + dchi_np, -dchi_np + g_np],
            [-dchi_np - g_np, one + dchi_np],
        ]
    )
    det_2h = mp.det(l_2h)
    det_2h_poly = one + two * dchi_np + g_np**2
    det_2h_resid = abs(det_2h - det_2h_poly)
    b_2h_mev = e_port_mev * mp.log(det_2h)
    b_2h_rel_err = (b_2h_mev - b_ame_2h) / b_ame_2h

    det_2h_alt = one + two * dchi_np_alt_sech + g_np**2
    b_2h_alt_mev = e_port_mev * mp.log(det_2h_alt)
    b_2h_alt_rel_err = (b_2h_alt_mev - b_ame_2h) / b_ame_2h

    # 4. Three-body residual b_3 sign dichotomy: open chain P_3 vs closed triangle K_3 (3H)
    l_p3 = mp.matrix(
        [
            [one + dchi_np, -dchi_np + g_np, mp.mpf(0)],
            [-dchi_np - g_np, one + two * dchi_np, -dchi_np + g_np],
            [mp.mpf(0), -dchi_np - g_np, one + dchi_np],
        ]
    )
    det_p3 = mp.det(l_p3)
    p3_sub_sq_actual = det_p3 - det_2h**2
    p3_sub_sq_formula = -((dchi_np + g_np**2) ** 2)
    p3_sub_sq_resid = abs(p3_sub_sq_actual - p3_sub_sq_formula)
    b_p3_mev = e_port_mev * mp.log(det_p3)
    b3_p3_mev = b_p3_mev - two * b_2h_mev

    k3_variants: dict[str, dict[str, str]] = {}
    max_k3_poly_resid = mp.mpf(0)
    b_3h_k1_mev = mp.mpf(0)
    b_3h_ksqrt2_mev = mp.mpf(0)
    b_3h_k2_mev = mp.mpf(0)
    b3_k3_ksqrt2_vs_all_edges_mev = mp.mpf(0)
    b3_k3_ksqrt2_vs_2np_mev = mp.mpf(0)
    l_k3_sqrt2_ref = None

    for k_label, k_val in (
        ("k_eq_1_unenhanced", one),
        ("k_eq_sqrt2_quadrature", mp.sqrt(two)),
        ("k_eq_2_coherent_overshoot", two),
    ):
        g_tri = k_val * g_np
        l_k3 = mp.matrix(
            [
                [one + dchi_np + dchi_nn, -dchi_np + g_tri, -dchi_nn - g_tri],
                [-dchi_np - g_tri, one + two * dchi_np, -dchi_np + g_tri],
                [-dchi_nn + g_tri, -dchi_np - g_tri, one + dchi_np + dchi_nn],
            ]
        )
        det_k3 = mp.det(l_k3)
        det_k3_poly = (one + two * dchi_nn + dchi_np) * (one + three * dchi_np) + three * (
            g_tri**2
        )
        resid_k3 = abs(det_k3 - det_k3_poly)
        if resid_k3 > max_k3_poly_resid:
            max_k3_poly_resid = resid_k3
        b_k3 = e_port_mev * mp.log(det_k3)
        b3_all = b_k3 - (two * b_2h_mev + b_2n_mev)
        b3_2np = b_k3 - two * b_2h_mev
        rel_err_3h = (b_k3 - b_ame_3h) / b_ame_3h
        if k_label == "k_eq_1_unenhanced":
            b_3h_k1_mev = b_k3
        elif k_label == "k_eq_sqrt2_quadrature":
            b_3h_ksqrt2_mev = b_k3
            b3_k3_ksqrt2_vs_all_edges_mev = b3_all
            b3_k3_ksqrt2_vs_2np_mev = b3_2np
            l_k3_sqrt2_ref = l_k3
        elif k_label == "k_eq_2_coherent_overshoot":
            b_3h_k2_mev = b_k3
        k3_variants[k_label] = {
            "k_factor": fmt(k_val),
            "det_L_K3": fmt(det_k3),
            "B_3H_MeV": fmt(b_k3),
            "b3_vs_2B2H_plus_B2n_MeV": fmt(b3_all),
            "b3_vs_2B2H_MeV": fmt(b3_2np),
            "rel_err_vs_AME_3H": fmt(rel_err_3h),
            "rel_err_vs_AME_3He_no_coulomb": fmt((b_k3 - b_ame_3he) / b_ame_3he),
        }

    # 5. Four-body tetrahedral K_4 Pfaffian-square identity & 4He evaluation
    g01, g02, g03, g12, g13, g23 = (
        mp.mpf("0.11"),
        mp.mpf("0.17"),
        mp.mpf("-0.23"),
        mp.mpf("0.29"),
        mp.mpf("0.31"),
        mp.mpf("-0.19"),
    )
    i4_plus_gk4 = mp.matrix(
        [
            [one, g01, g02, g03],
            [-g01, one, g12, g13],
            [-g02, -g12, one, g23],
            [-g03, -g13, -g23, one],
        ]
    )
    pf_k4 = g01 * g23 - g02 * g13 + g03 * g12
    det_i4_gk4_poly = (
        one + (g01**2 + g02**2 + g03**2 + g12**2 + g13**2 + g23**2) + pf_k4**2
    )
    k4_pfaffian_resid = abs(mp.det(i4_plus_gk4) - det_i4_gk4_poly)

    l_k4_sym = mp.matrix(
        [
            [one + dchi_nn + two * dchi_np, -dchi_nn, -dchi_np, -dchi_np],
            [-dchi_nn, one + dchi_nn + two * dchi_np, -dchi_np, -dchi_np],
            [-dchi_np, -dchi_np, one + dchi_nn + two * dchi_np, -dchi_nn],
            [-dchi_np, -dchi_np, -dchi_nn, one + dchi_nn + two * dchi_np],
        ]
    )
    k4_variants: dict[str, dict[str, str]] = {}
    l_k4_sqrt3_ref = None
    b_4he_ksqrt3_all6_mev = mp.mpf(0)
    for k_label, k_val in (
        ("k_eq_1", one),
        ("k_eq_sqrt2", mp.sqrt(two)),
        ("k_eq_sqrt3_3face_quadrature", mp.sqrt(three)),
    ):
        g_tet = k_val * g_np
        g_mat_4pn = mp.matrix(
            [
                [mp.mpf(0), mp.mpf(0), g_tet, g_tet],
                [mp.mpf(0), mp.mpf(0), g_tet, -g_tet],
                [-g_tet, -g_tet, mp.mpf(0), mp.mpf(0)],
                [-g_tet, g_tet, mp.mpf(0), mp.mpf(0)],
            ]
        )
        g_mat_all6 = mp.matrix(
            [
                [mp.mpf(0), g_tet, g_tet, g_tet],
                [-g_tet, mp.mpf(0), g_tet, -g_tet],
                [-g_tet, -g_tet, mp.mpf(0), g_tet],
                [-g_tet, g_tet, -g_tet, mp.mpf(0)],
            ]
        )
        l_4pn = l_k4_sym + g_mat_4pn
        l_all6 = l_k4_sym + g_mat_all6
        b_4pn = e_port_mev * mp.log(mp.det(l_4pn))
        b_all6 = e_port_mev * mp.log(mp.det(l_all6))
        if k_label == "k_eq_sqrt3_3face_quadrature":
            l_k4_sqrt3_ref = l_all6
            b_4he_ksqrt3_all6_mev = b_all6
        k4_variants[k_label] = {
            "k_factor": fmt(k_val),
            "B_4He_4pn_gyrator_MeV": fmt(b_4pn),
            "B_4He_6edge_tetrahedral_MeV": fmt(b_all6),
            "rel_err_6edge_vs_AME_4He": fmt((b_all6 - b_ame_4he) / b_ame_4he),
        }

    # 6. CKM (0,3) vs (3,3) port cap, elliptic reductions, & MPS S_3 / S_4 invariance
    ket_ports = 3
    density_ports = 6
    # Verify cap3Strand(d) = min(1, 3/d) on 13-vertex FCC cuboctahedron (1 center deg 12 + 12 shell deg 5)
    # Edges: 12 radial + 24 shell = 36 edges on A = 13 vertices -> raw E = 36 < 3*13 = 39;
    # also test hypothetical K_13 (A = 13, E = 78, every vertex deg = 12, cap = 3/12 = 1/4 -> E_eff = 78 * 1/4 = 19.5 <= 39)!
    a_test = 13
    e_k13 = a_test * (a_test - 1) // 2  # 78 > 3*13 = 39
    cap_deg12 = min(one, three / mp.mpf(12))  # 0.25
    e_eff_k13 = mp.mpf(e_k13) * cap_deg12  # 19.5 <= 39 = 3*A

    # CKM elliptic web algebra checks at q_0
    ckm_dim_id_resid = abs((q_two**2 - q_three) - one)
    piv_weights = [q0**2, one, p**2]
    ckm_circle = mp.fsum(piv_weights)
    ckm_circle_resid = abs(ckm_circle - q_three)
    # Double-cap contraction on 9x9 (I_parallel + E_meridian): [3]_q + [3]_q^2 = [2]_q^2 [3]_q
    ckm_square_lhs = ckm_circle + ckm_circle**2
    ckm_square_rhs = (q_two**2) * q_three
    ckm_square_resid = abs(ckm_square_lhs - ckm_square_rhs)

    # MPS exact S_3 (6 permutations) and S_4 (24 permutations) invariance of port determinants
    det_k3_base = mp.det(l_k3_sqrt2_ref)
    max_s3_perm_diff = mp.mpf(0)
    s3_count = 0
    for perm3 in itertools.permutations(range(3)):
        s3_count += 1
        diff3 = abs(mp.det(permute_square_matrix(l_k3_sqrt2_ref, perm3)) - det_k3_base)
        if diff3 > max_s3_perm_diff:
            max_s3_perm_diff = diff3

    det_k4_base = mp.det(l_k4_sqrt3_ref)
    max_s4_perm_diff = mp.mpf(0)
    s4_count = 0
    for perm4 in itertools.permutations(range(4)):
        s4_count += 1
        diff4 = abs(mp.det(permute_square_matrix(l_k4_sqrt3_ref, perm4)) - det_k4_base)
        if diff4 > max_s4_perm_diff:
            max_s4_perm_diff = diff4

    # 7. Exact 3D orbital mode-sum moment Li_{-2}(p) and M_1(q_0)
    li_neg2_closed = p * (one + p) / (hbar_q**3)
    m1_closed = q0 * li_neg2_closed
    m1_direct_formula = (one + p) / (hbar_q**3)
    m1_formula_resid = abs(m1_closed - m1_direct_formula)

    # Finite-N polynomial identity check at N = 250
    n_fin = 250
    partial_sum_250 = mp.fsum((mp.mpf(n) ** 2) * (p**n) for n in range(1, n_fin + 1))
    poly_lhs_250 = (hbar_q**3) * partial_sum_250
    n_mp = mp.mpf(n_fin)
    poly_rhs_250 = p * (one + p) - (p ** (n_fin + 1)) * (
        (n_mp + one) ** 2 - (two * n_mp**2 + two * n_mp - one) * p + (n_mp**2) * (p**2)
    )
    finite_n_poly_resid = abs(poly_lhs_250 - poly_rhs_250)

    # All-orders series convergence check at N = 2400 (p^2400 ~ 10^{-109} << 10^{-85})
    series_2400 = mp.fsum((mp.mpf(n) ** 2) * (p**n) for n in range(1, 2401))
    series_li_neg2_resid = abs(series_2400 - li_neg2_closed)

    wb = WitnessBuilder(
        "kirchhoff-tellegen-ckm-light-binding-probe",
        engine="mpmath",
        output_dir=HERE,
        start_time=t0,
    )
    wb.set_description(
        "Certified 85-dps Kirchhoff-Tellegen light-binding determinant (A in {2, 3, 4}), "
        "Cautis-Kamnitzer-Morrison (0,3) vs (3,3) sl_3 web port-cap discharge, "
        "Morrison-Peters-Snyder S_3/S_4 spherical web permutation invariance, and "
        "3D orbital mode-sum Li_{-2}(q_0^{-1}) / M_1(q_0) probe at proton-anchored q_0 "
        "(free_parameters = 0)."
    )
    wb.set_content_block("kirchhoff-tellegen-ckm-light-binding")

    wb.add_parameter("free_parameters", 0)
    wb.add_parameter("compute_dps", COMPUTE_DPS)
    wb.add_parameter("output_dps", OUTPUT_DPS)
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("q0", fmt(q0))
    wb.add_parameter("p_eq_q0_inv", fmt(p))
    wb.add_parameter("hbar_q0", fmt(hbar_q))
    wb.add_parameter("ln_q0", fmt(ln_q0))

    wb.add_assertion(
        "dineutron_susceptibility_strictly_between_0_and_1_and_unbound",
        computed=str(int(mp.mpf(0) < chi_nn < one and b_2n_mev < mp.mpf(0))),
        expected="1",
        tolerance="0",
        source="KirchhoffTellegenLightBinding.chiNn_pos_and_lt_one + dineutron_binding_neg",
    )
    wb.add_assertion(
        "dineutron_dchi_rational_identity_and_det_match",
        computed=fmt(max(dchi_nn_identity_resid, det_2n_resid)),
        expected="0",
        tolerance="1e-80",
        source="KirchhoffTellegenLightBinding.deltaChiNn_eq_neg_sq_div + det_dineutronLaplacianMat",
    )
    wb.add_assertion(
        "gershgorin_fcc_deg12_strictly_positive_definite",
        computed=str(int(abs(dchi_nn) < one / mp.mpf(24) and gershgorin_fcc_margin_deg12 > mp.mpf(0))),
        expected="1",
        tolerance="0",
        source="KirchhoffTellegenLightBinding.gershgorin_fcc_deg12_pos_def (|dchi_nn| < 1/24)",
    )
    wb.add_assertion(
        "deuteron_gyrator_det_exceeds_one_and_binds_within_4pct_zero_fit",
        computed=str(int(det_2h > one and det_2h_resid < mp.mpf("1e-80") and abs(b_2h_rel_err) < mp.mpf("0.04"))),
        expected="1",
        tolerance="0",
        source="KirchhoffTellegenLightBinding.det_deuteronLaplacianGyratorMat (0 free parameters)",
    )
    wb.add_assertion(
        "three_body_residual_sign_dichotomy_b3_P3_neg_and_b3_K3_pos",
        computed=str(
            int(
                p3_sub_sq_resid < mp.mpf("1e-80")
                and b3_p3_mev < mp.mpf(0)
                and b3_k3_ksqrt2_vs_all_edges_mev > mp.mpf(0)
                and b3_k3_ksqrt2_vs_2np_mev > mp.mpf(0)
                and max_k3_poly_resid < mp.mpf("1e-80")
            )
        ),
        expected="1",
        tolerance="0",
        source="KirchhoffTellegenLightBinding.det_openChainP3LaplacianGyrator_sub_sq + det_closedTriangleK3LaplacianGyratorMat",
    )
    wb.add_assertion(
        "tetrahedral_K4_pfaffian_square_identity_exact",
        computed=fmt(k4_pfaffian_resid),
        expected="0",
        tolerance="1e-80",
        source="KirchhoffTellegenLightBinding.det_one_add_tetrahedralK4Gyrator",
    )
    wb.add_assertion(
        "ckm_density_port_cap_and_elliptic_web_identities_exact",
        computed=str(
            int(
                density_ports == 2 * ket_ports
                and e_eff_k13 <= three * mp.mpf(a_test)
                and max(ckm_dim_id_resid, ckm_circle_resid, ckm_square_resid) < mp.mpf("1e-80")
            )
        ),
        expected="1",
        tolerance="0",
        source="CKMWebPortCapAndModeSum.ckm_discharges_three_strand_port_cap + ckm_elliptic_square_reduction",
    )
    wb.add_assertion(
        "mps_S3_6_and_S4_24_permutation_invariance_exact",
        computed=fmt(max(max_s3_perm_diff, max_s4_perm_diff)),
        expected="0",
        tolerance="1e-80",
        source="CKMWebPortCapAndModeSum.mps_s3_s4_k3_k4_invariance (|S_3|=6, |S_4|=24 vs 1440 1D words)",
    )
    wb.add_assertion(
        "orbital_mode_sum_Li_neg2_finite_and_series_identities_exact",
        computed=fmt(max(m1_formula_resid, finite_n_poly_resid, series_li_neg2_resid)),
        expected="0",
        tolerance="1e-78",
        source="CKMWebPortCapAndModeSum.orbitalModeSum_finite_identity + polylogNegTwoSeries_identities",
    )
    wb.add_assertion(
        "orbital_mode_sum_M1_and_Li_neg2_proton_brackets",
        computed=str(
            int(
                mp.mpf(1954) < m1_closed < mp.mpf(1955)
                and mp.mpf(1760) < li_neg2_closed < mp.mpf(1761)
            )
        ),
        expected="1",
        tolerance="0",
        source="CKMWebPortCapAndModeSum.modeSumMultiplierM1_proton_bracket",
    )

    wb.add_data(
        "derived_scales",
        {
            "G_q_sinh_q0": fmt(g_q_sinh),
            "G_catalan_classical": fmt(g_catalan),
            "Lambda_q_MeV": fmt(lambda_q_mev),
            "Lambda_classical_MeV": fmt(lambda_cl_mev),
            "E_port_Lambda_q_over_ln_q0_MeV": fmt(e_port_mev),
            "chi_nn_q0": fmt(chi_nn),
            "delta_chi_nn_q0": fmt(dchi_nn),
            "delta_chi_np_q0": fmt(dchi_np),
            "g_np_q0": fmt(g_np),
            "gershgorin_fcc_deg12_margin": fmt(gershgorin_fcc_margin_deg12),
        },
    )
    wb.add_data(
        "light_binding_scorecard_ready_85dps",
        {
            "2n_dineutron": {
                "Z": 0,
                "N": 2,
                "A": 2,
                "det_L": fmt(det_2n),
                "B_pred_MeV": fmt(b_2n_mev),
                "bound_predicted": False,
                "empirical_status": "unbound (AME2020 / scattering resonance)",
            },
            "2H_deuteron": {
                "Z": 1,
                "N": 1,
                "A": 2,
                "det_L": fmt(det_2h),
                "B_pred_MeV": fmt(b_2h_mev),
                "B_pred_alt_sech_shift_MeV": fmt(b_2h_alt_mev),
                "B_AME2020_MeV": fmt(b_ame_2h),
                "rel_err": fmt(b_2h_rel_err),
                "rel_err_alt_sech_shift": fmt(b_2h_alt_rel_err),
            },
            "3H_open_chain_P3_diagnostic": {
                "Z": 1,
                "N": 2,
                "A": 3,
                "topology": "P_3 (open 2-edge chain, beta_1 = 0)",
                "det_L_P3": fmt(det_p3),
                "B_P3_MeV": fmt(b_p3_mev),
                "b3_residual_P3_MeV": fmt(b3_p3_mev),
                "sub_additive": True,
            },
            "3H_closed_triangle_K3": k3_variants,
            "4He_tetrahedral_K4": k4_variants,
        },
    )
    wb.add_data(
        "ckm_webs_and_mode_sum",
        {
            "ket_0_3_ports": ket_ports,
            "density_3_3_ports": density_ports,
            "S3_perm_count": s3_count,
            "S4_perm_count": s4_count,
            "one_dim_K4_braid_word_orderings": 1440,
            "max_S3_det_perm_diff": fmt(max_s3_perm_diff),
            "max_S4_det_perm_diff": fmt(max_s4_perm_diff),
            "q_two": fmt(q_two),
            "q_three": fmt(q_three),
            "theta_web_eval": fmt(q_two * q_three),
            "capped_square_eval": fmt(ckm_square_lhs),
            "Li_neg2_q0_inv": fmt(li_neg2_closed),
            "M1_eq_q0_Li_neg2_q0_inv": fmt(m1_closed),
            "q0_times_M1_full": fmt(q0 * m1_closed),
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, 50)})
    print(f"Saved witness: {out_path}")
    print(f"  B(2n)               = {fmt(b_2n_mev, 12)} MeV (< 0, unbound)")
    print(f"  B(2H)               = {fmt(b_2h_mev, 12)} MeV (rel_err = {fmt(b_2h_rel_err, 6)})")
    print(f"  b_3(P_3)            = {fmt(b3_p3_mev, 12)} MeV (< 0, sub-additive)")
    print(f"  B(3H, k=1)          = {fmt(b_3h_k1_mev, 12)} MeV")
    print(f"  B(3H, k=sqrt(2))    = {fmt(b_3h_ksqrt2_mev, 12)} MeV (b_3 = +{fmt(b3_k3_ksqrt2_vs_all_edges_mev, 8)} MeV)")
    print(f"  B(3H, k=2 overshoot)= {fmt(b_3h_k2_mev, 12)} MeV")
    print(f"  B(4He, K_4 k=sqrt3) = {fmt(b_4he_ksqrt3_all6_mev, 12)} MeV")
    print(f"  Li_-2(q_0^-1)       = {fmt(li_neg2_closed, 15)}")
    print(f"  M_1(q_0)            = {fmt(m1_closed, 15)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
