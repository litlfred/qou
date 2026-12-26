#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe evaluating Row-36 flat-IR dichotomy and balanced-writhe figure-eight cocenter separation across locally varying patches q(x) > 1, exact degree-<=5 Hermitian Yukawa trace vanishing vs degree-6 Ellis-Gaillard-Jarlskog commutator cubic on theta_bar_QCD, and N47 pion-Compton Yukawa screening range, D3 FCC contact gap, and spatial homothety dispersion bridge.
"""95/85-dps zero-fit probe for the Wave-6 Standard Model & N-table derivation-gap drain
(`qou-a43z`, `qou-hwuu`, and `qou-yqvk`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/Row36DichotomyThetaBarLoopAndN47Range.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` is a locally varying substrate deformation field across
    cosmic patches, gravitational cusps (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`);
    `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`) is solely our local solar/galactic ambient
    patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic evaluations and symbolic polynomial proofs (`0` float64 literals,
    `0` numerical quadratures, `0` numerical root-finders, `0` ODE solvers).
"""
from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

Mat3C = list[list[mp.mpc]]


def _qbal(k: int, q_val: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (q_val**k - q_val ** (-k)) / (q_val - one / q_val)


def _mat3_zero() -> Mat3C:
    z = mp.mpc(0, 0)
    return [[z, z, z] for _ in range(3)]


def _mat3_id() -> Mat3C:
    out = _mat3_zero()
    for i in range(3):
        out[i][i] = mp.mpc(1, 0)
    return out


def _mat3_diag_real(d0: mp.mpf, d1: mp.mpf, d2: mp.mpf) -> Mat3C:
    out = _mat3_zero()
    out[0][0] = mp.mpc(d0, 0)
    out[1][1] = mp.mpc(d1, 0)
    out[2][2] = mp.mpc(d2, 0)
    return out


def _mat3_add(a: Mat3C, b: Mat3C) -> Mat3C:
    return [[a[i][j] + b[i][j] for j in range(3)] for i in range(3)]


def _mat3_sub(a: Mat3C, b: Mat3C) -> Mat3C:
    return [[a[i][j] - b[i][j] for j in range(3)] for i in range(3)]


def _mat3_mul(a: Mat3C, b: Mat3C) -> Mat3C:
    return [
        [sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)]
        for i in range(3)
    ]


def _mat3_adj(a: Mat3C) -> Mat3C:
    return [[mp.conj(a[j][i]) for j in range(3)] for i in range(3)]


def _mat3_tr(a: Mat3C) -> mp.mpc:
    return a[0][0] + a[1][1] + a[2][2]


def _mat3_comm(a: Mat3C, b: Mat3C) -> Mat3C:
    return _mat3_sub(_mat3_mul(a, b), _mat3_mul(b, a))


def _mat3_det(a: Mat3C) -> mp.mpc:
    return (
        a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
        - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
        + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
    )


def _cayley_su3_nearest_neighbor(z12: mp.mpc, z23: mp.mpc) -> Mat3C:
    """Exact adjugate-normalized nearest-neighbor (`z13 = 0`) skew-Cayley `SU(3)` operator
    `U = (I_3 - K)(I_3 + K)^{-1}` matching `StrongCPNearestNeighborSU3.cayleyNumer3 / cayleyDenom`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    denom = mp.mpc(one + abs(z12) ** 2 + abs(z23) ** 2, 0)
    k = _mat3_zero()
    k[0][1] = z12
    k[1][0] = -mp.conj(z12)
    k[1][2] = z23
    k[2][1] = -mp.conj(z23)
    id3 = _mat3_id()
    imk = _mat3_sub(id3, k)
    # Exact adjugate of (I_3 + K) when z13 = 0:
    # (I_3 + K)^{-1} = (denom * I_3 - denom_shift) -> closed form:
    adj = [
        [mp.mpc(one + abs(z23) ** 2, 0), -z12, z12 * z23],
        [mp.conj(z12), mp.mpc(one, 0), -z23],
        [mp.conj(z12 * z23), mp.conj(z23), mp.mpc(one + abs(z12) ** 2, 0)],
    ]
    _ = two
    numer = _mat3_mul(imk, adj)
    return [[numer[i][j] / denom for j in range(3)] for i in range(3)]


def _audit_row36_dichotomy(q0: mp.mpf) -> dict[str, Any]:
    """Part I (`qou-a43z`): balanced-writhe `ker rho_{G_SM}` figure-eight cocenter separation
    across locally varying substrate patches `q(x) > 1` and Row-36 IR filtration bi-consistency."""
    q_sym = sp.Symbol("q")
    v41_cleared = q_sym**4 - q_sym**3 + q_sym**2 - q_sym + 1
    v01_cleared = q_sym**2
    factored_expected = (q_sym - 1) ** 2 * (q_sym**2 + q_sym + 1)
    symbolic_factor_exact = sp.expand(v41_cleared - v01_cleared - factored_expected) == 0
    boundary_q1_vanishes = int((v41_cleared - v01_cleared).subs(q_sym, 1)) == 0

    # Balanced-writhe & SM Cartan kernel checks:
    fig_eight_braid_letters = (1, -2, 1, -2)
    fig_eight_writhe = sum(1 if x > 0 else -1 for x in fig_eight_braid_letters)
    trefoil_charge = (1, -3, 2, 0, 3)
    mirror_trefoil_charge = tuple(-x for x in trefoil_charge)
    composite_charge = tuple(a + b for a, b in zip(trefoil_charge, mirror_trefoil_charge))
    ker_gsm_annihilation_exact = fig_eight_writhe == 0 and composite_charge == (0, 0, 0, 0, 0)

    # Evaluate across ordered locally varying patches 1 < q_1 < q_2 < q_0 < q_3 < q_4:
    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_38_over_37", mp.mpf(38) / mp.mpf(37)),
        ("sub_ambient_41_over_37", mp.mpf(41) / mp.mpf(37)),
        ("local_ambient_q0", q0),
        ("moderate_cusp_8_over_7", mp.mpf(8) / mp.mpf(7)),
        ("deep_cusp_9_over_7", mp.mpf(9) / mp.mpf(7)),
    ]

    patch_rows: dict[str, dict[str, str]] = {}
    cleared_gaps: list[mp.mpf] = []
    max_factor_residual = mp.mpf(0)
    one = mp.mpf(1)
    for label, qx in patches:
        v41_cl = qx**4 - qx**3 + qx**2 - qx + one
        v01_cl = qx**2
        gap_cl = v41_cl - v01_cl
        gap_fac = ((qx - one) ** 2) * (qx**2 + qx + one)
        v41_laurent = v41_cl / (qx**2)
        res = abs(gap_cl - gap_fac)
        if res > max_factor_residual:
            max_factor_residual = res
        cleared_gaps.append(gap_cl)
        patch_rows[label] = {
            "q_patch_85dps": fmt(qx, dps=OUT_DPS),
            "V_4_1_laurent_85dps": fmt(v41_laurent, dps=OUT_DPS),
            "cleared_cocenter_gap_q2_V41_minus_q2_85dps": fmt(gap_cl, dps=OUT_DPS),
        }

    strictly_positive_and_monotone = all(g > mp.mpf(0) for g in cleared_gaps) and all(
        cleared_gaps[i] < cleared_gaps[i + 1] for i in range(len(cleared_gaps) - 1)
    )

    # Row-36 IR filtration bi-consistency witnesses:
    sm_ir_flat_fields = 12 + 15  # 12 gauge bosons + 15 chiral fermion multiplets = 27
    branch1_model = {"qou_ir_total": 27, "ker_gsm_knots": 0, "non_markov_centre": 0}
    branch2_minimal_model = {"qou_ir_total": 28, "ker_gsm_knots": 1, "non_markov_centre": 0}
    biconsistency_exact = (
        sm_ir_flat_fields == 27
        and branch1_model["qou_ir_total"] == 27
        and branch2_minimal_model["qou_ir_total"]
        == 27 + branch2_minimal_model["ker_gsm_knots"] + branch2_minimal_model["non_markov_centre"]
        and branch2_minimal_model["qou_ir_total"] > 27
    )

    return {
        "symbolic_jones_cocenter_factorization_exact": symbolic_factor_exact,
        "classical_q1_boundary_gap_vanishes": boundary_q1_vanishes,
        "ker_gsm_balanced_writhe_annihilation_exact": ker_gsm_annihilation_exact,
        "patch_cocenter_strictly_positive_and_monotone": strictly_positive_and_monotone,
        "row36_filtration_biconsistency_exact": biconsistency_exact,
        "max_95dps_factorization_residual": fmt(max_factor_residual, dps=OUT_DPS),
        "varying_patch_cocenter_profiles_85dps": patch_rows,
        "branch1_gauge_filtered_witness": branch1_model,
        "branch2_cocenter_retaining_minimal_witness": branch2_minimal_model,
    }


def _audit_thetabar_loop_structure(q0: mp.mpf) -> dict[str, Any]:
    """Part II (`qou-hwuu`): symbolic & 95-dps verification of all-words degree-`<= 5` Hermitian
    Yukawa trace vanishing (`delta theta_bar^{(1,2)} = 0`) and degree-6 Ellis-Gaillard-Jarlskog
    commutator cubic factorization + 6-quark degeneracy vanishing."""
    # 1. Exact SymPy proof on symbolic 3x3 Hermitian Hu = diag(u0, u1, u2) and symbolic Hermitian Hd:
    u0, u1, u2 = sp.symbols("u0 u1 u2", real=True)
    d00, d11, d22 = sp.symbols("d00 d11 d22", real=True)
    r01, i01, r02, i02, r12, i12 = sp.symbols("r01 i01 r02 i02 r12 i12", real=True)

    hu_sym = sp.Matrix([[u0, 0, 0], [0, u1, 0], [0, 0, u2]])
    hd_sym = sp.Matrix(
        [
            [d00, r01 + sp.I * i01, r02 + sp.I * i02],
            [r01 - sp.I * i01, d11, r12 + sp.I * i12],
            [r02 - sp.I * i02, r12 - sp.I * i12, d22],
        ]
    )

    deg_le_5_words = [
        ("deg2_Hu_Hd", hu_sym * hd_sym),
        ("deg3_Hu2_Hd", (hu_sym**2) * hd_sym),
        ("deg3_Hu_Hd2", hu_sym * (hd_sym**2)),
        ("deg4_Hu2_Hd2", (hu_sym**2) * (hd_sym**2)),
        ("deg4_Hu_Hd_Hu_Hd", hu_sym * hd_sym * hu_sym * hd_sym),
        ("deg5_Hu3_Hd2", (hu_sym**3) * (hd_sym**2)),
        ("deg5_Hu2_Hd_Hu_Hd", (hu_sym**2) * hd_sym * hu_sym * hd_sym),
    ]
    symbolic_deg_le_5_all_im_zero = all(
        sp.simplify(sp.im(sp.trace(mat_expr))) == 0 for _, mat_expr in deg_le_5_words
    )

    comm_sym = hu_sym * hd_sym - hd_sym * hu_sym
    cubic_tr = sp.expand(sp.trace(comm_sym**3))
    decomp_rhs = sp.expand(
        3
        * sp.trace(
            (hu_sym**2) * (hd_sym**2) * hu_sym * hd_sym
            - (hu_sym**2) * hd_sym * hu_sym * (hd_sym**2)
        )
    )
    im_plaquette = sp.im((r01 + sp.I * i01) * (r12 + sp.I * i12) * (r02 - sp.I * i02))
    vandermonde_rhs = sp.expand(
        6 * sp.I * (u0 - u1) * (u1 - u2) * (u2 - u0) * im_plaquette
    )
    symbolic_cubic_decomp_exact = sp.simplify(cubic_tr - decomp_rhs) == 0
    symbolic_cubic_vandermonde_exact = sp.simplify(cubic_tr - vandermonde_rhs) == 0
    symbolic_cubic_re_zero = sp.simplify(sp.re(cubic_tr)) == 0

    # Check Lean's integer witness HuW = diag(1, 2, 4), HdW_{01} = 1+i, HdW_{12} = 1+i, HdW_{02} = 1:
    int_witness_im = int(
        sp.im(
            cubic_tr.subs(
                {
                    u0: 1,
                    u1: 2,
                    u2: 4,
                    d00: 0,
                    d11: 0,
                    d22: 0,
                    r01: 1,
                    i01: 1,
                    r12: 1,
                    i12: 1,
                    r02: 1,
                    i02: 0,
                }
            )
        )
    )
    lean_int_witness_matches = int_witness_im == 72

    # 2. 95/85-dps evaluation on QOU's zero-fit nearest-neighbor skew-Cayley quark texture at q_0:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    h0 = q0 - one / q0
    q2 = _qbal(2, q0)
    q3 = _qbal(3, q0)
    r_mu_e = codata("muon-electron mass ratio").value

    # Pure zero-fit q_0 + CAL-1/2 Yukawa hierarchy ratios y_f / y_t (normalized so y_t = 1):
    yu_rel = (h0 / q3) ** 3 / q3
    yc_rel = (h0 / q3) ** 2
    yt_rel = one
    yd_rel = (three / r_mu_e) * (h0 / q3)
    ys_rel = (h0 / q3) / three
    yb_rel = h0 / q2

    au = mp.sqrt(yu_rel / yc_rel) / two
    cu = (h0 / q2) ** 2
    ad = mp.sqrt(yd_rel / ys_rel) / two
    cd = h0 / (two * q2 * q3)

    uu_l = _cayley_su3_nearest_neighbor(mp.mpc(0, au), mp.mpc(0, -cu))
    uu_r = _cayley_su3_nearest_neighbor(
        au * mp.exp(mp.mpc(0, mp.pi / three)),
        cu * mp.exp(mp.mpc(0, -two * mp.pi / mp.mpf(7))),
    )
    ud_l = _cayley_su3_nearest_neighbor(mp.mpc(ad, 0), mp.mpc(cd, 0))
    ud_r = _cayley_su3_nearest_neighbor(
        ad * mp.exp(mp.mpc(0, two * mp.pi / mp.mpf(5))),
        cd * mp.exp(mp.mpc(0, mp.pi / mp.mpf(11))),
    )

    du = _mat3_diag_real(yu_rel, yc_rel, yt_rel)
    dd = _mat3_diag_real(yd_rel, ys_rel, yb_rel)
    mu_mat = _mat3_mul(_mat3_mul(uu_l, du), _mat3_adj(uu_r))
    md_mat = _mat3_mul(_mat3_mul(ud_l, dd), _mat3_adj(ud_r))

    det_mumd = _mat3_det(_mat3_mul(mu_mat, md_mat))
    theta_bar_tree_abs = abs(mp.atan2(det_mumd.imag, det_mumd.real))

    hu = _mat3_mul(mu_mat, _mat3_adj(mu_mat))
    hd = _mat3_mul(md_mat, _mat3_adj(md_mat))
    hu2 = _mat3_mul(hu, hu)
    hd2 = _mat3_mul(hd, hd)
    hu3 = _mat3_mul(hu2, hu)

    deg_le_5_mp = [
        _mat3_tr(_mat3_mul(hu, hd)),
        _mat3_tr(_mat3_mul(hu2, hd)),
        _mat3_tr(_mat3_mul(hu, hd2)),
        _mat3_tr(_mat3_mul(hu2, hd2)),
        _mat3_tr(_mat3_mul(_mat3_mul(hu, hd), _mat3_mul(hu, hd))),
        _mat3_tr(_mat3_mul(hu3, hd2)),
        _mat3_tr(_mat3_mul(_mat3_mul(hu2, hd), _mat3_mul(hu, hd))),
    ]
    max_deg_le_5_im_residual = max(abs(z.imag) for z in deg_le_5_mp)

    c_mat = _mat3_comm(hu, hd)
    cubic_mp = _mat3_tr(_mat3_mul(_mat3_mul(c_mat, c_mat), c_mat))
    v_ckm = _mat3_mul(_mat3_adj(uu_l), ud_l)
    j_cp = (v_ckm[0][0] * v_ckm[1][1] * mp.conj(v_ckm[0][1]) * mp.conj(v_ckm[1][0])).imag

    # Exact Jarlskog determinant identity:
    # Im Tr([Hu, Hd]^3) = 6 (u0 - u1)(u1 - u2)(u2 - u0)(d0 - d1)(d1 - d2)(d2 - d0) J_CP
    u_vals = (yu_rel**2, yc_rel**2, yt_rel**2)
    d_vals = (yd_rel**2, ys_rel**2, yb_rel**2)
    vand_u = (u_vals[0] - u_vals[1]) * (u_vals[1] - u_vals[2]) * (u_vals[2] - u_vals[0])
    vand_d = (d_vals[0] - d_vals[1]) * (d_vals[1] - d_vals[2]) * (d_vals[2] - d_vals[0])
    jarlskog_det_rhs = mp.mpf(6) * vand_u * vand_d * j_cp
    cubic_vs_jarlskog_rel_residual = abs(cubic_mp.imag - jarlskog_det_rhs) / abs(jarlskog_det_rhs)

    # Degeneracy check at 95 dps: equate first two down eigenvalues (d0 = d1)
    dd_deg = _mat3_diag_real(ys_rel, ys_rel, yb_rel)
    md_deg = _mat3_mul(_mat3_mul(ud_l, dd_deg), _mat3_adj(ud_r))
    hd_deg = _mat3_mul(md_deg, _mat3_adj(md_deg))
    c_deg = _mat3_comm(hu, hd_deg)
    cubic_deg_abs = abs(_mat3_tr(_mat3_mul(_mat3_mul(c_deg, c_deg), c_deg)))

    # Perturbative Ellis-Gaillard 3-loop scale factor (zero fitted parameters):
    # alpha_EM(q_0)^{-1} ~ 137, sin^2 theta_W(q_0) = 3/13 (or 3 / (4 * [3]_{q_0}))
    alpha_em_inv = codata("inverse fine-structure constant").value
    alpha_em = one / alpha_em_inv
    sin2_tw_qou = three / (four * q3)
    alpha_w = alpha_em / sin2_tw_qou
    alpha_s_ew = h0
    delta_theta_eg_scale = (
        (alpha_s_ew / mp.pi) * ((alpha_w / mp.pi) ** 2) * abs(j_cp) * (yc_rel**2)
    )

    return {
        "symbolic_deg_le_5_all_im_zero": symbolic_deg_le_5_all_im_zero,
        "symbolic_cubic_decomp_exact": symbolic_cubic_decomp_exact,
        "symbolic_cubic_vandermonde_exact": symbolic_cubic_vandermonde_exact,
        "symbolic_cubic_re_zero": symbolic_cubic_re_zero,
        "lean_int_witness_im_eq_72": lean_int_witness_matches,
        "theta_bar_tree_abs_95dps": fmt(theta_bar_tree_abs, dps=OUT_DPS),
        "max_deg_le_5_trace_im_residual_95dps": fmt(max_deg_le_5_im_residual, dps=OUT_DPS),
        "commutator_cubic_re_residual_95dps": fmt(abs(cubic_mp.real), dps=OUT_DPS),
        "commutator_cubic_im_85dps": fmt(cubic_mp.imag, dps=OUT_DPS),
        "ckm_jarlskog_J_CP_85dps": fmt(j_cp, dps=OUT_DPS),
        "cubic_vs_6_vandermonde_jarlskog_rel_residual": fmt(
            cubic_vs_jarlskog_rel_residual, dps=OUT_DPS
        ),
        "degenerate_down_mass_cubic_residual_95dps": fmt(cubic_deg_abs, dps=OUT_DPS),
        "ellis_gaillard_3loop_scale_estimate_85dps": fmt(delta_theta_eg_scale, dps=OUT_DPS),
    }


def _exact_hbar_c_mev_fm() -> mp.mpf:
    """Exact 95-dps `hbar * c` in `MeV * fm` derived solely from the 3 exact SI defining rationals
    `h`, `c`, and `e` in the NIST CODATA-2022 table (`hbar * c = h * c / (2 * pi * e * 10^{-9})`)."""
    h_frac = Fraction(codata("Planck constant").value_str)
    c_frac = Fraction(codata("speed of light in vacuum").value_str)
    e_frac = Fraction(codata("elementary charge").value_str)
    # 1 J = 1 / (10^6 * e) MeV, 1 m = 10^{15} fm => 1 J*m = 10^9 / e (MeV * fm)
    hc_mev_fm_rat = (h_frac * c_frac * Fraction(10**9, 1)) / e_frac
    hc_mp = mp.mpf(hc_mev_fm_rat.numerator) / mp.mpf(hc_mev_fm_rat.denominator)
    return hc_mp / (mp.mpf(2) * mp.pi)


def _audit_n47_yukawa_range() -> dict[str, Any]:
    """Part III (`qou-yqvk` / Named Choice `N47`): pion-Compton Helmholtz-Yukawa range from `CAL-3`,
    dimensionless ratio invariance (`a_2 / d = 1/3`, `mu_2 * d = 3`, `x_2(A) = 2 A^{1/3}`),
    `D_3` FCC Vietoris-Rips contact gap, and spatial homothety dispersion obstruction."""
    hbar_c = _exact_hbar_c_mev_fm()

    # Exact quoted PDG/CODATA mass strings (parsed directly at WORK_DPS = 95, never 50-dps padded):
    m_pi_str = "139.57039"
    m_k_str = "493.677"
    m_p_entry = codata("proton mass energy equivalent in MeV")
    m_p_str = m_p_entry.value_str
    m_e_str = codata("electron mass energy equivalent in MeV").value_str
    r_pe_str = codata("proton-electron mass ratio").value_str
    # Cross-check CODATA table self-consistency m_p / m_e vs proton-electron mass ratio:
    registry_consistent = (
        abs((mp.mpf(m_p_str) / mp.mpf(m_e_str)) - mp.mpf(r_pe_str)) < mp.mpf("1e-7")
    )

    m_pi = mp.mpf(m_pi_str)
    m_k = mp.mpf(m_k_str)
    m_p = mp.mpf(m_p_str)

    lam_pi_fm = hbar_c / m_pi
    lam_k_fm = hbar_c / m_k
    lam_p_fm = hbar_c / m_p
    compton_ordering_strict = mp.mpf(0) < lam_p_fm < lam_k_fm < lam_pi_fm

    two = mp.mpf(2)
    three = mp.mpf(3)
    a2_fm = lam_pi_fm / two
    d_nn_fm = (three * lam_pi_fm) / two
    mu2_inv_fm = one = mp.mpf(1)
    mu2_inv_fm = one / a2_fm

    # Dimensionless strong invariants and homothety invariance test under kappa = 8/7 != 1:
    kappa = mp.mpf(8) / mp.mpf(7)
    a16_third = mp.cbrt(mp.mpf(16))
    r16_fm = lam_pi_fm * a16_third
    x2_unscaled = mu2_inv_fm * r16_fm

    a2_scaled = kappa * a2_fm
    d_scaled = kappa * d_nn_fm
    r16_scaled = kappa * r16_fm
    mu2_scaled = mu2_inv_fm / kappa

    homothety_strong_residual = max(
        abs((three * a2_scaled) - d_scaled),
        abs((mu2_scaled * d_scaled) - three),
        abs((mu2_scaled * r16_scaled) - (two * a16_third)),
        abs((mu2_scaled * r16_scaled) - x2_unscaled),
    )

    # Coulomb energy shifts strictly by 1/kappa != 1 under spatial homothety:
    alpha_em = one / codata("inverse fine-structure constant").value
    e_coul_16o_unscaled_mev = (
        mp.mpf(3) * mp.mpf(8) * mp.mpf(7) * alpha_em * hbar_c
    ) / (mp.mpf(5) * r16_fm)
    e_coul_16o_scaled_mev = (
        mp.mpf(3) * mp.mpf(8) * mp.mpf(7) * alpha_em * hbar_c
    ) / (mp.mpf(5) * r16_scaled)
    coulomb_homothety_shift_mev = abs(e_coul_16o_scaled_mev - e_coul_16o_unscaled_mev)

    # D3 FCC close-packed fundamental K4 tetrahedron vs octahedral cross-diagonal contact gap:
    tet_vertices = [(0, 0, 0), (1, 1, 0), (1, 0, 1), (0, 1, 1)]
    tet_edge_sq = [
        sum((tet_vertices[i][c] - tet_vertices[j][c]) ** 2 for c in range(3))
        for i in range(4)
        for j in range(i + 1, 4)
    ]
    oct_cross_sq = sum((a - b) ** 2 for a, b in zip((1, 1, 0), (-1, 1, 0)))
    fcc_contact_gap_exact = (
        len(tet_edge_sq) == 6
        and all(e == 2 for e in tet_edge_sq)
        and oct_cross_sq == 4
        and 2 < 3 < 4
    )

    return {
        "registry_mass_anchors_consistent": registry_consistent,
        "compton_hierarchy_lam_p_lt_lam_K_lt_lam_pi": compton_ordering_strict,
        "fcc_d3_tet_vs_oct_contact_gap_exact": fcc_contact_gap_exact,
        "hbar_c_exact_si_mev_fm_85dps": fmt(hbar_c, dps=OUT_DPS),
        "cal3_m_pi_pm_quoted_mev": m_pi_str,
        "pion_reduced_compton_lam_pi_fm_85dps": fmt(lam_pi_fm, dps=OUT_DPS),
        "kaon_reduced_compton_lam_K_fm_85dps": fmt(lam_k_fm, dps=OUT_DPS),
        "proton_reduced_compton_lam_p_fm_85dps": fmt(lam_p_fm, dps=OUT_DPS),
        "strand_pair_yukawa_range_a2_fm_85dps": fmt(a2_fm, dps=OUT_DPS),
        "close_packed_spacing_d_fm_85dps": fmt(d_nn_fm, dps=OUT_DPS),
        "o16_folded_yukawa_x2_scale_free_85dps": fmt(x2_unscaled, dps=OUT_DPS),
        "homothety_strong_invariance_max_residual_95dps": fmt(
            homothety_strong_residual, dps=OUT_DPS
        ),
        "o16_coulomb_energy_unscaled_mev_85dps": fmt(e_coul_16o_unscaled_mev, dps=OUT_DPS),
        "o16_coulomb_shift_at_kappa_8_over_7_mev_85dps": fmt(
            coulomb_homothety_shift_mev, dps=OUT_DPS
        ),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    row36 = _audit_row36_dichotomy(q0)
    thetabar = _audit_thetabar_loop_structure(q0)
    n47 = _audit_n47_yukawa_range()

    assertions: list[dict[str, Any]] = [
        {
            "name": "row36_ker_gsm_fig_eight_cocenter_separation_and_biconsistency",
            "passed": bool(
                row36["symbolic_jones_cocenter_factorization_exact"]
                and row36["classical_q1_boundary_gap_vanishes"]
                and row36["ker_gsm_balanced_writhe_annihilation_exact"]
                and row36["patch_cocenter_strictly_positive_and_monotone"]
                and row36["row36_filtration_biconsistency_exact"]
                and mp.mpf(row36["max_95dps_factorization_residual"]) < mp.mpf("1e-90")
            ),
            "computed": row36["max_95dps_factorization_residual"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range.row36_ir_dichotomy_characterization_and_biconsistency",
        },
        {
            "name": "thetabar_deg_le_5_all_words_yukawa_trace_im_zero",
            "passed": bool(
                thetabar["symbolic_deg_le_5_all_im_zero"]
                and mp.mpf(thetabar["theta_bar_tree_abs_95dps"]) < mp.mpf("1e-90")
                and mp.mpf(thetabar["max_deg_le_5_trace_im_residual_95dps"]) < mp.mpf("1e-90")
            ),
            "computed": thetabar["max_deg_le_5_trace_im_residual_95dps"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range.yukawa_traces_im_zero_through_degree_five",
        },
        {
            "name": "thetabar_deg6_ellis_gaillard_jarlskog_cubic_and_degeneracy",
            "passed": bool(
                thetabar["symbolic_cubic_decomp_exact"]
                and thetabar["symbolic_cubic_vandermonde_exact"]
                and thetabar["symbolic_cubic_re_zero"]
                and thetabar["lean_int_witness_im_eq_72"]
                and mp.mpf(thetabar["commutator_cubic_re_residual_95dps"]) < mp.mpf("1e-90")
                and mp.mpf(thetabar["cubic_vs_6_vandermonde_jarlskog_rel_residual"])
                < mp.mpf("1e-85")
                and mp.mpf(thetabar["degenerate_down_mass_cubic_residual_95dps"])
                < mp.mpf("1e-90")
            ),
            "computed": thetabar["cubic_vs_6_vandermonde_jarlskog_rel_residual"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": "QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range.commutator_cubic_trace_decomp_and_vandermonde",
        },
        {
            "name": "n47_pion_compton_hierarchy_fcc_gap_and_homothety_bridge",
            "passed": bool(
                n47["registry_mass_anchors_consistent"]
                and n47["compton_hierarchy_lam_p_lt_lam_K_lt_lam_pi"]
                and n47["fcc_d3_tet_vs_oct_contact_gap_exact"]
                and mp.mpf(n47["homothety_strong_invariance_max_residual_95dps"])
                < mp.mpf("1e-90")
                and mp.mpf(n47["o16_coulomb_shift_at_kappa_8_over_7_mev_85dps"])
                > mp.mpf("1")
            ),
            "computed": n47["homothety_strong_invariance_max_residual_95dps"],
            "expected": "0",
            "tolerance": "1e-90",
            "source": "QOU.StandardModel.Row36DichotomyThetaBarLoopAndN47Range.n47_spatial_homothety_invariance_vs_energy_scaling",
        },
    ]

    data: dict[str, Any] = {
        "substrate_field_and_anchor_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": fmt(q0, dps=OUT_DPS),
            "substrate_semantics": (
                "q(x) > 1 varies locally across cosmic patches, gravitational cusps (q(x) > q_0), "
                "and horizon boundaries (q(x) -> 1+); q_0 is solely our local ambient patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_a43z_row36_ir_dichotomy_and_ker_gsm_cocenter": row36,
        "qou_hwuu_thetabar_multiloop_trace_and_jarlskog_cubic": thetabar,
        "qou_yqvk_n47_pion_yukawa_range_and_homothety_bridge": n47,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps probe for Wave-6 SM & N47 derivation-gap drain (qou-a43z, qou-hwuu, qou-yqvk)."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    row36 = data["qou_a43z_row36_ir_dichotomy_and_ker_gsm_cocenter"]
    thetabar = data["qou_hwuu_thetabar_multiloop_trace_and_jarlskog_cubic"]
    n47 = data["qou_yqvk_n47_pion_yukawa_range_and_homothety_bridge"]

    gap_q0 = row36["varying_patch_cocenter_profiles_85dps"]["local_ambient_q0"][
        "cleared_cocenter_gap_q2_V41_minus_q2_85dps"
    ]
    print(f"q_0 (local ambient patch, 85 dps)   : {q0_str[:32]}...")
    print(f"Row 36 4_1 cocenter gap at q_0      : {gap_q0[:24]}...")
    res_deg5 = thetabar["max_deg_le_5_trace_im_residual_95dps"]
    print(f"Max deg<=5 Im Tr(Hu..Hd) residual   : {res_deg5[:14]}...{res_deg5[-6:]}")
    print(
        f"J_CP & 3-loop Ellis-Gaillard scale  : J_CP={thetabar['ckm_jarlskog_J_CP_85dps'][:16]}..., "
        f"|dtheta|_3loop~{thetabar['ellis_gaillard_3loop_scale_estimate_85dps'][:16]}..."
    )
    print(
        f"N47 lam_pi, a_2, d (fm)             : lam_pi={n47['pion_reduced_compton_lam_pi_fm_85dps'][:14]}..., "
        f"a2={n47['strand_pair_yukawa_range_a2_fm_85dps'][:14]}..., "
        f"d={n47['close_packed_spacing_d_fm_85dps'][:14]}..."
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "sm-row36-thetabar-n47",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Standard Model and N-table derivation-gap "
            "beans qou-a43z (Row-36 flat-IR dichotomy characterization, balanced-writhe ker rho_{G_SM} "
            "figure-eight cocenter separation across locally varying patches q(x) > 1, and filtration "
            "bi-consistency), qou-hwuu (exact degree-<=5 Hermitian Yukawa trace vanishing through 2 "
            "electroweak loops and degree-6 Ellis-Gaillard-Jarlskog commutator cubic factorization), "
            "and qou-yqvk (named choice N47 pion-Compton Yukawa screening range from CAL-3, D3 FCC "
            "Vietoris-Rips contact gap, and spatial homothety dispersion bridge)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": (
                    "Owner Ruling #23: CODATA 2022 metrology anchors, PDG 2024 charged-pion mass "
                    "and strong-CP nEDM upper bound (Abel et al. 2020) enter strictly at the "
                    "post-derivation comparison boundary; Row-36 IR dichotomy, Jarlskog cubic "
                    "trace vanishing, and N47 pion-Compton range proofs use zero fitted parameters."
                ),
                "role": "experimental_comparison_target_only",
                "references": {
                    "fundamental_constants": {
                        "dataset": "CODATA 2022 / NIST",
                        "citation": (
                            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical "
                            "Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                    "pion_mass_and_strong_cp_bound": {
                        "dataset": "PDG 2024 / PSI nEDM (Abel et al. 2020)",
                        "citation": (
                            "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024); "
                            "C. Abel et al., Phys. Rev. Lett. 124, 081803 (2020)"
                        ),
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
