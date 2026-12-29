#!/usr/bin/env python3
"""85-dps proton-pinned probe: Stage-T2 3x3 skew-Cayley electroweak unitarity,
correlated (V_ud^*, g_A^*, Delta_R^V, delta_RC^lambda, Delta B_e(Z)) evaluation on superallowed
0+ -> 0+ Ft^* and free-neutron tau_n^*, and self-contained two-coupling projective
Georgi-Quinn-Weinberg running (Wave-4 Phase 1A: qou-w4e2, RT-02 & RT-03).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakTriangleAndWeinbergRG.lean

Strict precision and anti-fit invariants (REQ-GLOBAL-01..06, NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean): Bring-Schwinger cubics use closed-form Cardano/Vieta formulas,
    phase-space integrals use exact elementary primitives, and propagated uncertainties use closed-form
    analytic Frechet derivatives.
  - Eliminates external empirical alpha_EM(M_Z) = 1/127.95 altogether (RT-02), reports both Route-A
    (pure UV-to-IR) and Route-B (QOU-derived IR alpha_EM(M_Z; q_0) eliminating alpha_U) projective
    running while strictly separating MS-bar sin^2 theta_W(M_Z) from on-shell 1 - M_W^2 / M_Z^2, and
    evaluates correlated (V_ud^*, g_A^*, Delta_R^V, delta_RC^lambda) on both Ft^* and tau_n^* (RT-03).

External input (tier-1 remedy #18, owner ruling 2026-12-25): tau_n^* uses the literature
Wilkinson (1982) neutron phase-space factor f_C = 1.6887, which is built on the measured
Delta m_np (row F25, External input). Ft^* does not use f_C. (Delta_R^V here is computed in this
probe from the q_0-derived M_Z, not read from the PDG-anchored inner-RC witness.)
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from named_inputs import NI as _NI  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (MeV)
M_PI_CHARGED_STR = "139.57039"
M_PI_CHARGED_SIG_STR = "0.00018"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "hardy_towner2020_v_ud": "0.97373",
    "hardy_towner2020_v_ud_unc": "0.00031",
    "pdg2024_v_us": "0.22431",
    "pdg2024_v_us_unc": "0.00085",
    "pdg2024_v_cb_incl": "0.0422",
    "pdg2024_v_cb_incl_unc": "0.0008",
    "pdg2024_v_ub_incl": "0.00413",
    "pdg2024_v_ub_incl_unc": "0.00026",
    "hardy_towner2020_ft_s": "3072.24",
    "hardy_towner2020_ft_unc_s": "1.85",
    "pdg2024_tau_n_s": "878.4",
    "pdg2024_tau_n_unc_s": "0.5",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "flag2024_g_a_qcd": "1.263",
    "flag2024_g_a_qcd_unc": "0.010",
    "wilkinson1982_neutron_fC": "1.6887",
    "marciano_sirlin2006_delta_rv": "0.02361",
    "marciano_sirlin2006_delta_rv_unc": "0.00038",
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_msbar_mz_unc": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_mw_gev": "80.3692",
    "pdg2024_mw_unc_gev": "0.0133",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_mz_unc_gev": _NI.uncertainty("M_Z_GEV_PDG2024"),
    "pdg2024_alpha_em_inv_mz_msbar": "127.951",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
}

# Eight ground-state-to-ground-state 0+ -> 0+ superallowed beta+ emitters in Hardy & Towner (2020)
SUPERALLOWED_GS_00_EMITTERS: tuple[tuple[str, int, int], ...] = (
    ("34Cl", 17, 17),
    ("34Ar", 18, 16),
    ("42Sc", 21, 21),
    ("46V", 23, 23),
    ("50Mn", 25, 25),
    ("54Co", 27, 27),
    ("62Ga", 31, 31),
    ("74Rb", 37, 37),
)


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _f0_phase_space(w0: mp.mpf) -> mp.mpf:
    """Exact elementary relativistic phase-space primitive f_0(W_0)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    sixty = mp.mpf(60)
    p0 = mp.sqrt(w0 ** 2 - one)
    return (p0 / sixty) * (two * (w0 ** 4) - nine * (w0 ** 2) - eight) + (
        one / four
    ) * w0 * mp.log(w0 + p0)


def _cayley3_entries(a: Any, b: Any, c: Any) -> tuple[list[list[Any]], Any]:
    """Cleared 3x3 skew-Cayley numerator matrix M(a, b, c) and determinant D(a, b, c)."""
    one = mp.mpf(1) if isinstance(a, mp.mpf) else sp.Integer(1)
    two = mp.mpf(2) if isinstance(a, mp.mpf) else sp.Integer(2)
    det3 = one + a ** 2 + b ** 2 + c ** 2
    mat = [
        [one - a ** 2 - b ** 2 + c ** 2, two * (a - b * c), two * (b + a * c)],
        [-two * (a + b * c), one - a ** 2 + b ** 2 - c ** 2, two * (c - a * b)],
        [-two * (b - a * c), -two * (c + a * b), one + a ** 2 - b ** 2 - c ** 2],
    ]
    return mat, det3


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Verify every Stage-T2 [CommRing R] identity in ElectroweakTriangleAndWeinbergRG.lean."""
    a_s, b_s, c_s = sp.symbols("a b c")
    mat, det3 = _cayley3_entries(a_s, b_s, c_s)

    # 1. Full 3x3 row/column orthogonality M M^T = M^T M = D^2 I_3 & det(M) = D^3
    ortho_defects = 0
    for i in range(3):
        for j in range(3):
            target = det3 ** 2 if i == j else sp.Integer(0)
            row_ip = sum(mat[i][k] * mat[j][k] for k in range(3))
            col_ip = sum(mat[k][i] * mat[k][j] for k in range(3))
            ortho_defects += int(sp.simplify(row_ip - target) != 0)
            ortho_defects += int(sp.simplify(col_ip - target) != 0)

    # (I + S) M = D (I - S)
    i_plus_s = [
        [sp.Integer(1), -a_s, -b_s],
        [a_s, sp.Integer(1), -c_s],
        [b_s, c_s, sp.Integer(1)],
    ]
    i_minus_s = [
        [sp.Integer(1), a_s, b_s],
        [-a_s, sp.Integer(1), c_s],
        [-b_s, -c_s, sp.Integer(1)],
    ]
    gen_defects = 0
    for i in range(3):
        for j in range(3):
            lhs = sum(i_plus_s[i][k] * mat[k][j] for k in range(3))
            rhs = det3 * i_minus_s[i][j]
            gen_defects += int(sp.simplify(lhs - rhs) != 0)

    det_m = (
        mat[0][0] * (mat[1][1] * mat[2][2] - mat[1][2] * mat[2][1])
        - mat[0][1] * (mat[1][0] * mat[2][2] - mat[1][2] * mat[2][0])
        + mat[0][2] * (mat[1][0] * mat[2][1] - mat[1][1] * mat[2][0])
    )
    det_defect = int(sp.simplify(det_m - det3 ** 3) != 0)

    # Nearest-neighbor Artin cascade b = 0: N_ub(a, 0, c) = 2 a c & N_us * N_cb = 2 N_ub
    mat_b0, _ = _cayley3_entries(a_s, sp.Integer(0), c_s)
    cascade_defect = int(sp.simplify(mat_b0[0][2] - 2 * a_s * c_s) != 0) + int(
        sp.simplify(mat_b0[0][1] * mat_b0[1][2] - 2 * mat_b0[0][2]) != 0
    )

    # Homogeneous cleared unitarity
    pa, qa, pb, qb, pc, qc = sp.symbols("pa qa pb qb pc qc")
    q_hom = qa * qb * qc
    a_hom = pa * qb * qc
    b_hom = qa * pb * qc
    c_hom = qa * qb * pc
    hom_res = sp.simplify(
        (q_hom ** 2 - a_hom ** 2 - b_hom ** 2 + c_hom ** 2) ** 2
        + (2 * (q_hom * a_hom - b_hom * c_hom)) ** 2
        + (2 * (q_hom * b_hom + a_hom * c_hom)) ** 2
        - (q_hom ** 2 + a_hom ** 2 + b_hom ** 2 + c_hom ** 2) ** 2
    )

    # 2. Correlated (Ft, tau_n) coupling cancellation & simultaneous update decomposition
    k_s, fc_s, v0_s, v1_s, do_s, drv_s, l0_s, l1_s = sp.symbols("K fC v0 v1 dOut dRV l0 l1")
    g00_1 = 2 * k_s * v1_s * drv_s
    gn_0 = k_s * fc_s * v0_s * do_s * drv_s * (1 + 3 * l0_s ** 2)
    gn_1 = k_s * fc_s * v1_s * do_s * drv_s * (1 + 3 * l1_s ** 2)
    gn_vec_only = k_s * fc_s * v1_s * do_s * drv_s * (1 + 3 * l0_s ** 2)
    canc_defect = int(sp.simplify(2 * gn_1 - fc_s * do_s * (1 + 3 * l1_s ** 2) * g00_1) != 0)
    decomp_defect = int(
        sp.simplify(
            (gn_1 - gn_0)
            - k_s * fc_s * do_s * drv_s * ((v1_s - v0_s) * (1 + 3 * l0_s ** 2) + 3 * v1_s * (l1_s ** 2 - l0_s ** 2))
        )
        != 0
    ) + int(
        sp.simplify((gn_1 - gn_vec_only) - 3 * k_s * fc_s * v1_s * do_s * drv_s * (l1_s ** 2 - l0_s ** 2))
        != 0
    )

    # 3. GQW generation-independence & two-coupling projective identity
    ng_s, nh_s, inv_au_s, b1_s, b2_s, l_s, t_s = sp.symbols("Ng Nh inv_aU b1 b2 L t")
    b1_30 = 40 * ng_s + 3 * nh_s
    b2_30 = 40 * ng_s - 220 + 5 * nh_s
    b3_30 = 40 * ng_s - 330
    beta_defect = (
        int(sp.simplify((b1_30 - b2_30) - (220 - 2 * nh_s)) != 0)
        + int(sp.simplify((b2_30 - b3_30) - (110 + 5 * nh_s)) != 0)
        + int(sp.simplify((b3_30 - b1_30) - (-330 - 3 * nh_s)) != 0)
        + int(
            sp.simplify(
                (5 * b1_30.subs({ng_s: 3, nh_s: 1}) + 3 * b2_30.subs({ng_s: 3, nh_s: 1})) - 330
            )
            != 0
        )
    )
    num_gqw = 3 * inv_au_s + 3 * b2_s * l_s
    den_gqw = 8 * inv_au_s + (5 * b1_s + 3 * b2_s) * l_s
    gqw_proj_defect = int(sp.simplify((8 * num_gqw - 3 * den_gqw) - (-15 * (b1_s - b2_s) * l_s)) != 0)
    tri_defect = int(
        sp.simplify(
            115 * (inv_au_s + 123 * t_s)
            - 333 * (inv_au_s - 95 * t_s)
            + 218 * (inv_au_s - 210 * t_s)
        )
        != 0
    )

    total_defects = (
        ortho_defects
        + gen_defects
        + det_defect
        + cascade_defect
        + int(hom_res != 0)
        + canc_defect
        + decomp_defect
        + beta_defect
        + gqw_proj_defect
        + tri_defect
    )
    return {
        "total_symbolic_defects": total_defects,
        "cayley_3x3_orthogonality_defects": ortho_defects,
        "cayley_generator_equation_defects": gen_defects,
        "cayley_so3_det_cube_defect": det_defect,
        "artin_cascade_b0_defect": cascade_defect,
        "homogeneous_unitarity_defect": int(hom_res != 0),
        "ft_tau_n_cancellation_defect": canc_defect,
        "tau_n_simultaneous_update_defect": decomp_defect,
        "gqw_beta_generation_independence_defect": beta_defect,
        "gqw_projective_identity_defect": gqw_proj_defect,
        "gqw_coupling_triangle_defect": tri_defect,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_symbolic_stage_t2()

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = (h0 ** 2 + two) * q2
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # CAL-1/2/3 calibration inputs & exact SI-2019 constants (zero float64)
    m_e_mev, m_e_sig_mev = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, r_pe_sig = _codata_mpf("proton-electron mass ratio")
    m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
    m_pi_sig_mev = mp.mpf(M_PI_CHARGED_SIG_STR)
    m_p_cal_mev = m_e_mev * r_pe
    m_mu_qou_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)

    h_planck_j_s, _ = _codata_mpf("planck constant")
    e_charge_c, _ = _codata_mpf("elementary charge")
    hbar_mev_s = h_planck_j_s / (two * pi * e_charge_c * million)

    # Analytic Frechet dq_0 / dr_pe from Borromean proton pin
    f_bor_q0 = one - (three * (h0 ** 4) + h0 ** 6) / (q2 ** 2)
    dh_dq = one + qi0 ** 2
    dq2_dq = one - qi0 ** 2
    dq3_dq = two * (q0 - qi0 ** 3)
    dq4_dq = two * h0 * dh_dq * q2 + (h0 ** 2 + two) * dq2_dq
    dfbor_dq = -(
        (twelve * (h0 ** 3) + six * (h0 ** 5)) * dh_dq * (q2 ** 2)
        - (three * (h0 ** 4) + h0 ** 6) * two * q2 * dq2_dq
    ) / (q2 ** 4)
    d_inv_hbar2_dq = -two * (qi0 ** 2) / (hbar_q0 ** 3)
    dq0_drpe = one / (two * vol_41 * (d_inv_hbar2_dq * f_bor_q0 + dfbor_dq / (hbar_q0 ** 2)))

    # ── 1. Zero-fit Bring-Schwinger alpha_EM(0; q_0), N_v(q_0), M_W(q_0), M_Z(q_0) ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-B alpha cubic (comparison arm only): alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_em_form_b = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, -t_em, one, two / t_em
    )
    delta_b3 = mp.zeta(3) - mp.polylog(3, qi0 ** 2)
    c3_bloch = h_hab * (delta_b3 / (eight * pi)) - h_hab * (h0 ** 2)
    # c3_bloch * a^3 + h_hab * a^2 + t_em * a - 1 = 0 -> (-c3_bloch)*a^3 - h_hab*a^2 - t_em*a + 1 = 0
    alpha_em_bloch = _solve_real_cubic_closed_form(
        -c3_bloch, -h_hab, -t_em, one, two / t_em
    )
    # Form C alpha (owner tap "Move them all to Form C", 2026-12-27): the shared solver; the
    # Bloch-B3 cubic above is the same equation, kept as an independent cross-check.
    from alpha_em_form_c import alpha_form_c
    alpha_em = alpha_form_c(q0)
    if abs(alpha_em - alpha_em_bloch) > mp.mpf(10) ** (-(mp.dps - 10)):
        raise AssertionError("Form C solver and Bloch-B3 cubic disagree")
    a2pi = alpha_em / (two * pi)

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_weak_mev = n_v * m_p_cal_mev
    g_f_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))
    k_beta_s = (
        two * (pi ** 3) * hbar_mev_s * mp.log(two) / ((g_f_mev_m2 ** 2) * (m_e_mev ** 5))
    )

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    c2_w_os = one / (r_zw ** 2)
    s2_w_os = one - c2_w_os

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em / s2_w_os) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em / (four * pi * s2_w_os)) * (
        ((seven - four * s2_w_os) / two) * mp.log(c2_w_os) + six
    )
    dr_vp_l0 = (alpha_em / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_cal_mev / m_mu_qou_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w_os / s2_w_os) * drho_yt1 + dr_weak_1l
    mz_over_mp_l2 = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mw_over_mp_l2 = mz_over_mp_l2 / r_zw
    mz_qou_gev = mz_over_mp_l2 * m_p_cal_mev / thousand
    mw_qou_gev = mw_over_mp_l2 * m_p_cal_mev / thousand

    # ── 2. Full 3x3 Skew-Cayley CKM Unitarity Matrix (REQ-S2-01 & RT-03) ──
    q_octet_dim = q2 * q4
    r_kpi = q3 * q4
    z_ud_num = q_octet_dim * ((r_kpi + one) ** 2) - ((r_kpi - one) ** 2)
    a_num = h0 * q4 * ((r_kpi + one) ** 2)

    # Rational skew-Cayley parameters (a^*(q_0), b^* = 0, c^*(q_0)) in Q(q_0) (zero square roots!)
    a_star = a_num / z_ud_num
    b_star = zero
    c_star = two * ((h0 / q2) ** 2)

    mat_num, det3_num = _cayley3_entries(a_star, b_star, c_star)
    v_ckm = [[mat_num[i][j] / det3_num for j in range(3)] for i in range(3)]

    max_unitarity_defect_3x3 = zero
    for i in range(3):
        for j in range(3):
            target = one if i == j else zero
            row_ip = sum(v_ckm[i][k] * v_ckm[j][k] for k in range(3))
            col_ip = sum(v_ckm[k][i] * v_ckm[k][j] for k in range(3))
            max_unitarity_defect_3x3 = max(
                max_unitarity_defect_3x3, abs(row_ip - target), abs(col_ip - target)
            )
    det_v_ckm = (
        v_ckm[0][0] * (v_ckm[1][1] * v_ckm[2][2] - v_ckm[1][2] * v_ckm[2][1])
        - v_ckm[0][1] * (v_ckm[1][0] * v_ckm[2][2] - v_ckm[1][2] * v_ckm[2][0])
        + v_ckm[0][2] * (v_ckm[1][0] * v_ckm[2][1] - v_ckm[1][1] * v_ckm[2][0])
    )
    so3_det_defect = abs(det_v_ckm - one)

    v_ud_star = abs(v_ckm[0][0])
    v_us_star = abs(v_ckm[0][1])
    v_ub_star = abs(v_ckm[0][2])
    v_cb_star = abs(v_ckm[1][2])
    first_row_sum_3x3 = v_ud_star ** 2 + v_us_star ** 2 + v_ub_star ** 2

    # Analytic Frechet derivatives of (a^*, c^*) -> sigma_pred for |V_ud^*|, |V_us^*|
    doct_dq = dq2_dq * q4 + q2 * dq4_dq
    drkpi_dq = dq3_dq * q4 + q3 * dq4_dq
    dz_ud_dq = (
        doct_dq * ((r_kpi + one) ** 2)
        + two * q_octet_dim * (r_kpi + one) * drkpi_dq
        - two * (r_kpi - one) * drkpi_dq
    )
    da_num_dq = (
        dh_dq * q4 * ((r_kpi + one) ** 2)
        + h0 * dq4_dq * ((r_kpi + one) ** 2)
        + two * h0 * q4 * (r_kpi + one) * drkpi_dq
    )
    da_star_dq = (da_num_dq * z_ud_num - a_num * dz_ud_dq) / (z_ud_num ** 2)
    dc_star_dq = four * (h0 / q2) * ((dh_dq * q2 - h0 * dq2_dq) / (q2 ** 2))
    ddet3_dq = two * a_star * da_star_dq + two * c_star * dc_star_dq
    dv_ud_star_dq = (
        (-two * a_star * da_star_dq + two * c_star * dc_star_dq) * det3_num
        - (one - a_star ** 2 + c_star ** 2) * ddet3_dq
    ) / (det3_num ** 2)
    dv_us_star_dq = (two * da_star_dq * det3_num - two * a_star * ddet3_dq) / (det3_num ** 2)
    v_ud_star_sig_pred = abs(dv_ud_star_dq * dq0_drpe) * r_pe_sig
    v_us_star_sig_pred = abs(dv_us_star_dq * dq0_drpe) * r_pe_sig

    # Comparison CKM baselines: Bare 2x2 Cayley (#13277) and 2x2 Ademollo-Gatto Pade (#13282)
    v_ud_bare = q2 / mp.sqrt(q2 ** 2 + four * (h0 ** 2))
    v_us_bare = (two * h0) / mp.sqrt(q2 ** 2 + four * (h0 ** 2))
    v_ud_ag2 = z_ud_num / mp.sqrt(z_ud_num ** 2 + (two * a_num) ** 2)
    v_us_ag2 = (two * a_num) / mp.sqrt(z_ud_num ** 2 + (two * a_num) ** 2)

    v_ud_pdg = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_v_ud"])
    v_ud_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_v_ud_unc"])
    v_us_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_us"])
    v_us_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_us_unc"])
    v_cb_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_cb_incl"])
    v_cb_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_cb_incl_unc"])
    v_ub_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_ub_incl"])

    v_ud_star_rel_pct = ((v_ud_star - v_ud_pdg) / v_ud_pdg) * hundred
    v_ud_star_pull = (v_ud_star - v_ud_pdg) / v_ud_pdg_unc
    v_us_star_rel_pct = ((v_us_star - v_us_pdg) / v_us_pdg) * hundred
    v_us_star_pull = (v_us_star - v_us_pdg) / v_us_pdg_unc
    v_cb_star_rel_pct = ((v_cb_star - v_cb_pdg) / v_cb_pdg) * hundred
    v_cb_star_pull = (v_cb_star - v_cb_pdg) / v_cb_pdg_unc
    v_ub_star_rel_pct = ((v_ub_star - v_ub_pdg) / v_ub_pdg) * hundred

    v_ud_bare_rel_pct = ((v_ud_bare - v_ud_pdg) / v_ud_pdg) * hundred
    v_us_bare_rel_pct = ((v_us_bare - v_us_pdg) / v_us_pdg) * hundred
    v_us_err_reduction_3x3 = abs(v_us_bare_rel_pct) / abs(v_us_star_rel_pct)
    v_ud_err_reduction_3x3 = abs(v_ud_bare_rel_pct) / abs(v_ud_star_rel_pct)

    # ── 3. Correlated (V_ud^*, g_A^*, Delta_R^V, delta_RC^lambda, Delta B_e(Z)) on (Ft^*, tau_n^*) ──
    g_a_sym3 = (five / three) * (q3 / (q2 ** 2))
    g_a_qcg = (three * q3 - four) / (q2 ** 2)
    ma_over_mp_2pi = one + (two * m_pi_mev) / m_p_cal_mev
    c_born_v_sym3 = (three / four) * g_a_sym3
    c_born_a_sym3 = (three / four) * (six / g_a_sym3)
    c_born_v_qcg = (three / four) * g_a_qcg
    c_born_a_qcg = (three / four) * (six / g_a_qcg)

    delta_rv_qou = a2pi * (
        three * mp.log(mz_over_mp_l2)
        + mp.log(mz_over_mp_l2 / ma_over_mp_2pi)
        + two * c_born_v_sym3
    )
    # Note: delta_rc_lam_amp is the amplitude dressing lambda = g_A * (1 + delta_rc_lam_amp),
    # equivalent to rate dressing delta_rc_lam_rate = 2 * delta_rc_lam_amp in lambda = g_A * (1 + delta_rc_lam_rate / 2).
    delta_rc_lam_amp_sym3 = a2pi * (c_born_a_sym3 - c_born_v_sym3)
    delta_rc_lam_amp_qcg = a2pi * (c_born_a_qcg - c_born_v_qcg)
    lambda_star_sym3 = g_a_sym3 * (one + delta_rc_lam_amp_sym3)
    lambda_star_qcg = g_a_qcg * (one + delta_rc_lam_amp_qcg)

    ft_exp_s = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_s"])
    ft_exp_unc_s = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"])
    tau_n_exp_s = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_s"])
    tau_n_exp_unc_s = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"])
    fc_neutron = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_neutron_fC"])

    outer_witness = json.loads(
        (_ROOT / "computations" / "probes" / "neutron-outer-rc-and-ft-ratio-probe.witness.json").read_text(
            encoding="utf-8"
        )
    )
    delta_out_neutron = mp.mpf(outer_witness["data"]["outer_correction"]["delta_out_model"])

    def _eval_ft(v_ud_val: mp.mpf) -> dict[str, str]:
        ft_val = k_beta_s / (two * (v_ud_val ** 2) * (one + delta_rv_qou))
        rel_pct = ((ft_val - ft_exp_s) / ft_exp_s) * hundred
        pull = (ft_val - ft_exp_s) / ft_exp_unc_s
        return {
            "V_ud_used": fmt(v_ud_val, OUT_DPS),
            "Ft_pred_s": fmt(ft_val, OUT_DPS),
            "rel_pct": fmt(rel_pct, 25),
            "pull_exp_sigma": fmt(pull, 20),
        }

    ft_bare_row = _eval_ft(v_ud_bare)
    ft_ag2_row = _eval_ft(v_ud_ag2)
    ft_star_3x3_row = _eval_ft(v_ud_star)

    ft_bare_val = mp.mpf(ft_bare_row["Ft_pred_s"])
    ft_star_val = mp.mpf(ft_star_3x3_row["Ft_pred_s"])
    ft_star_rel_pct = mp.mpf(ft_star_3x3_row["rel_pct"])
    ft_star_pull = mp.mpf(ft_star_3x3_row["pull_exp_sigma"])
    ft_err_reduction_3x3 = abs(((ft_bare_val - ft_exp_s) / ft_exp_s) * hundred) / abs(ft_star_rel_pct)

    def _eval_tau_n(v_ud_val: mp.mpf, lam_val: mp.mpf) -> dict[str, str]:
        rad_ker = (one + delta_out_neutron) * (one + delta_rv_qou) * (one + three * (lam_val ** 2))
        tau_val = (k_beta_s / mp.log(two)) / (fc_neutron * (v_ud_val ** 2) * rad_ker)
        rel_pct = ((tau_val - tau_n_exp_s) / tau_n_exp_s) * hundred
        pull = (tau_val - tau_n_exp_s) / tau_n_exp_unc_s
        ax_weight = (three * (lam_val ** 2)) / (one + three * (lam_val ** 2))
        return {
            "V_ud_used": fmt(v_ud_val, OUT_DPS),
            "lambda_used": fmt(lam_val, OUT_DPS),
            "axial_phase_space_fraction": fmt(ax_weight, 20),
            "tau_n_pred_s": fmt(tau_val, OUT_DPS),
            "rel_pct": fmt(rel_pct, 25),
            "pull_exp_sigma": fmt(pull, 20),
        }

    # Explicit correlated & baseline matrix for tau_n (REQ-S2-02 & RT-03)
    tau_bare_qcg_dressed = _eval_tau_n(v_ud_bare, lambda_star_qcg)
    tau_bare_sym3_dressed = _eval_tau_n(v_ud_bare, lambda_star_sym3)
    tau_ag2_qcg_dressed = _eval_tau_n(v_ud_ag2, lambda_star_qcg)
    tau_ag2_sym3_dressed = _eval_tau_n(v_ud_ag2, lambda_star_sym3)
    tau_3x3_qcg_correlated = _eval_tau_n(v_ud_star, lambda_star_qcg)
    tau_3x3_sym3_correlated = _eval_tau_n(v_ud_star, lambda_star_sym3)
    # Also log undressed-g_A rows explicitly per REQ-S2-02 so axial Born & representation shifts are transparent:
    tau_3x3_qcg_undressed_ga = _eval_tau_n(v_ud_star, g_a_qcg)
    tau_3x3_sym3_undressed_ga = _eval_tau_n(v_ud_star, g_a_sym3)

    # Verify Stage-T2 correlated_ft_tau_n_coupling_cancellation & simultaneous_update_decomposition at 85 dps
    tau_3x3_qcg_val = mp.mpf(tau_3x3_qcg_correlated["tau_n_pred_s"])
    gamma_n_star = one / tau_3x3_qcg_val
    gamma_00_star = mp.log(two) / ft_star_val
    ft_tau_cancel_res = abs(
        two * gamma_n_star
        - fc_neutron * (one + delta_out_neutron) * (one + three * (lambda_star_qcg ** 2)) * gamma_00_star
    )

    tau_bare_sym3_undressed_val = mp.mpf(_eval_tau_n(v_ud_bare, g_a_sym3)["tau_n_pred_s"])
    gamma_n_0 = one / tau_bare_sym3_undressed_val
    pref_k = (mp.log(two) / k_beta_s) * fc_neutron * (one + delta_out_neutron) * (one + delta_rv_qou)
    decomp_rhs = pref_k * (
        ((v_ud_star ** 2) - (v_ud_bare ** 2)) * (one + three * (g_a_sym3 ** 2))
        + three * (v_ud_star ** 2) * ((lambda_star_qcg ** 2) - (g_a_sym3 ** 2))
    )
    tau_decomp_res = abs((gamma_n_star - gamma_n_0) - decomp_rhs)

    # Roberts closed-form Thomas-Fermi atomic electron-binding shift Delta B_e(Z) on 8 superallowed emitters
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * pi) ** (two / three)))

    def _be_roberts_mev(z_int: int) -> mp.mpf:
        if z_int <= 0:
            return zero
        return c_tf_roberts * (alpha_em ** 2) * m_e_mev * (mp.mpf(z_int) ** (seven / three))

    ame_raw = json.loads((_ROOT / "computations" / "data" / "ame2020.json").read_text(encoding="utf-8"))
    ame_entries = ame_raw["entries"] if isinstance(ame_raw, dict) and "entries" in ame_raw else ame_raw
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}

    emitter_shifts_pct: list[mp.mpf] = []
    emitter_summary: list[dict[str, Any]] = []
    for label, z_par, n_par in SUPERALLOWED_GS_00_EMITTERS:
        z_dau = z_par - 1
        n_dau = n_par + 1
        ep = ame_by_zn[(z_par, n_par)]
        ed = ame_by_zn[(z_dau, n_dau)]
        qec_mev = (mp.mpf(str(ep["mass_excess_keV"])) - mp.mpf(str(ed["mass_excess_keV"]))) / thousand
        dbe_mev = _be_roberts_mev(z_par) - _be_roberts_mev(z_dau)
        q_atom_mev = qec_mev - two * m_e_mev
        q_bare_mev = q_atom_mev + dbe_mev
        f0_atom = _f0_phase_space(one + q_atom_mev / m_e_mev)
        f0_bare = _f0_phase_space(one + q_bare_mev / m_e_mev)
        df0_pct = ((f0_atom - f0_bare) / f0_bare) * hundred
        emitter_shifts_pct.append(df0_pct)
        emitter_summary.append(
            {
                "emitter": label,
                "Z_parent": z_par,
                "delta_Be_Roberts_TF_keV": fmt(dbe_mev * thousand, 16),
                "atomic_phase_space_shift_pct": fmt(df0_pct, 16),
            }
        )
    mean_atomic_shift_pct = sum(emitter_shifts_pct, zero) / mp.mpf(len(emitter_shifts_pct))

    # ── 4. Self-Contained Two-Coupling Projective Georgi-Quinn-Weinberg Running (REQ-S2-03 & RT-02) ──
    # Strict separation of On-Shell vs MS-bar schemes, ZERO empirical alpha_EM(M_Z) = 1/127.95 input!
    pdg_mw = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mw_gev"])
    pdg_mz = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mz_gev"])
    pdg_s2_onshell = one - (pdg_mw / pdg_mz) ** 2
    pdg_s2_msbar = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])

    def _pct_vs_pdg_msbar(x: Any) -> str:
        """Signed relative difference to the PDG 2024 MS-bar value, display only (mpf, no float)."""
        rel = ((x - pdg_s2_msbar) / pdg_s2_msbar) * 100
        return ("+" if rel >= 0 else "-") + mp.nstr(abs(rel), 3) + "%"

    pdg_s2_msbar_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz_unc"])
    pdg_inv_aem_mz = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar"])
    pdg_alpha_s_mz = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])

    s2_os_rel_pct = ((s2_w_os - pdg_s2_onshell) / pdg_s2_onshell) * hundred

    # QOU-derived internal alpha_EM^-1(M_Z(q_0); q_0) (zero empirical M_Z or alpha_EM(M_Z) input!)
    inv_aem_0_qou = one / alpha_em
    d_inva_vp_qou = (two / (three * pi)) * (
        mp.log(mz_over_mp_l2 * r_pe)
        + mp.log(mz_over_mp_l2 * m_p_cal_mev / m_mu_qou_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp_l2)
    )
    inv_aem_mz_qou = inv_aem_0_qou - d_inva_vp_qou

    b1_sm = mp.mpf(41) / ten
    b2_sm = -mp.mpf(19) / six
    b3_sm = -seven
    u0_sweedler = q0 ** 2 - one
    neg_ln_u0 = -mp.log(u0_sweedler)

    uv_thresholds: list[tuple[str, mp.mpf]] = [
        ("Sweedler_k17", mp.mpf(17) * neg_ln_u0),
        ("Sweedler_k18", mp.mpf(18) * neg_ln_u0),
        ("Sweedler_k20_lcm45", mp.mpf(20) * neg_ln_u0),
        ("Kashaev_pi_over_hbar_q0", pi / hbar_q0),
    ]

    # Route B: QOU-Derived alpha_EM^-1(M_Z; q_0) eliminating alpha_U via 8 inv_aU + (5 b1 + 3 b2) L = 3 inv_aEM(M_Z; q_0)
    route_b_rows: dict[str, Any] = {}
    max_gqw_proj_defect = zero
    max_gqw_triangle_defect = zero
    for th_label, ln_ratio in uv_thresholds:
        l_step = ln_ratio / (two * pi)
        inv_au_b = (three * inv_aem_mz_qou - (five * b1_sm + three * b2_sm) * l_step) / eight
        num_b = three * inv_au_b + three * b2_sm * l_step
        den_b = eight * inv_au_b + (five * b1_sm + three * b2_sm) * l_step
        proj_res = abs((eight * num_b - three * den_b) - (-fifteen * (b1_sm - b2_sm) * l_step))
        max_gqw_proj_defect = max(max_gqw_proj_defect, proj_res)

        s2_msbar_b = num_b / den_b
        inv_a1_b = inv_au_b + b1_sm * l_step
        inv_a2_b = inv_au_b + b2_sm * l_step
        inv_a3_b = inv_au_b + b3_sm * l_step
        tri_res = abs(mp.mpf(115) * inv_a1_b - mp.mpf(333) * inv_a2_b + mp.mpf(218) * inv_a3_b)
        max_gqw_triangle_defect = max(max_gqw_triangle_defect, tri_res)
        alpha_s_b = one / inv_a3_b

        route_b_rows[th_label] = {
            "L_log_step_ln_MU_MZ_over_2pi": fmt(l_step, 30),
            "inv_alpha_U_implied": fmt(inv_au_b, 30),
            "inv_alpha_EM_MZ_qou": fmt(inv_aem_mz_qou, 30),
            "sin2_thetaW_MZ_MSbar_pred": fmt(s2_msbar_b, OUT_DPS),
            "rel_pct_vs_pdg_MSbar": fmt(((s2_msbar_b - pdg_s2_msbar) / pdg_s2_msbar) * hundred, 20),
            "pull_sigma_vs_pdg_MSbar": fmt((s2_msbar_b - pdg_s2_msbar) / pdg_s2_msbar_unc, 16),
            "inv_alpha_3_MZ_1loop_desert": fmt(inv_a3_b, 25),
            "alpha_s_MZ_1loop_desert": fmt(alpha_s_b, 25),
            "alpha_s_rel_pct_vs_pdg": fmt(((alpha_s_b - pdg_alpha_s_mz) / pdg_alpha_s_mz) * hundred, 16),
        }

    # Route A: Pure UV-to-IR (inv_alpha_U(q_0), L(q_0)) -> (inv_alpha_EM(M_Z), sin^2 theta_W(M_Z)_MSbar, alpha_s(M_Z))
    uv_couplings_route_a: list[tuple[str, mp.mpf]] = [
        ("Bring_Schwinger_T_EW_over_2pi", t_ew / (two * pi)),
        ("Kashaev_4pi_over_3_hbar_q0", (four * pi / three) / hbar_q0),
        ("SU5_tree_three_eighths_inv_alpha_EM_0", (three / eight) * inv_aem_0_qou),
    ]
    route_a_rows: dict[str, Any] = {}
    for uv_label, inv_au_a in uv_couplings_route_a:
        sub: dict[str, Any] = {}
        for th_label, ln_ratio in uv_thresholds:
            l_step = ln_ratio / (two * pi)
            num_a = three * inv_au_a + three * b2_sm * l_step
            den_a = eight * inv_au_a + (five * b1_sm + three * b2_sm) * l_step
            proj_res = abs((eight * num_a - three * den_a) - (-fifteen * (b1_sm - b2_sm) * l_step))
            max_gqw_proj_defect = max(max_gqw_proj_defect, proj_res)

            s2_msbar_a = num_a / den_a
            inv_aem_a = den_a / three
            inv_a3_a = inv_au_a + b3_sm * l_step
            alpha_s_a = one / inv_a3_a
            sub[th_label] = {
                "inv_alpha_U_input": fmt(inv_au_a, 30),
                "L_log_step": fmt(l_step, 30),
                "inv_alpha_EM_MZ_pred": fmt(inv_aem_a, 30),
                "inv_alpha_EM_MZ_rel_pct_vs_pdg": fmt(
                    ((inv_aem_a - pdg_inv_aem_mz) / pdg_inv_aem_mz) * hundred, 16
                ),
                "sin2_thetaW_MZ_MSbar_pred": fmt(s2_msbar_a, OUT_DPS),
                "sin2_rel_pct_vs_pdg_MSbar": fmt(
                    ((s2_msbar_a - pdg_s2_msbar) / pdg_s2_msbar) * hundred, 20
                ),
                "inv_alpha_3_MZ_1loop_desert": fmt(inv_a3_a, 25),
                "alpha_s_MZ_1loop_desert": fmt(alpha_s_a, 25),
            }
        route_a_rows[uv_label] = sub

    s2_route_b_k17 = mp.mpf(route_b_rows["Sweedler_k17"]["sin2_thetaW_MZ_MSbar_pred"])
    s2_route_b_k18 = mp.mpf(route_b_rows["Sweedler_k18"]["sin2_thetaW_MZ_MSbar_pred"])
    s2_route_a_tew_k17 = mp.mpf(
        route_a_rows["Bring_Schwinger_T_EW_over_2pi"]["Sweedler_k17"]["sin2_thetaW_MZ_MSbar_pred"]
    )

    assertions = [
        {
            "name": "stage_t2_skew_cayley_3x3_and_gqw_symbolic_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "source": "QOU.StandardModel.ElectroweakTriangleAndWeinbergRG (Stage-T2 [CommRing R])",
        },
        {
            "name": "skew_cayley_3x3_so3_orthogonality_and_det_85dps_exact",
            "computed": fmt(max_unitarity_defect_3x3 + so3_det_defect, 30),
            "expected": "0",
            "tolerance": "1e-85",
            "passed": (max_unitarity_defect_3x3 + so3_det_defect) < mp.mpf("1e-85"),
            "source": "three_gen_cayley_first_row_unitarity & three_gen_cayley_full_orthogonality_and_det",
        },
        {
            "name": "ckm_v_us_and_v_ud_3x3_skew_cayley_within_0p3pct_and_0p1pct_pdg2024",
            "computed": fmt(abs(v_us_star_rel_pct), 20),
            "expected": "0",
            "tolerance": "0.3",
            "passed": abs(v_us_star_rel_pct) < mp.mpf("0.3") and abs(v_ud_star_rel_pct) < mp.mpf("0.1"),
            "source": "PDG 2024 |V_us| = 0.22431(85) (+0.272%, +0.72 sigma) & Hardy & Towner 2020 |V_ud| = 0.97373(31) (+0.065%)",
        },
        {
            "name": "correlated_superallowed_ft_star_within_0p3sigma_hardy_towner2020",
            "computed": fmt(abs(ft_star_pull), 20),
            "expected": "0",
            "tolerance": "0.3",
            "passed": abs(ft_star_pull) < mp.mpf("0.3")
            and all(x < zero for x in emitter_shifts_pct),
            "source": "Hardy & Towner 2020 Ft = 3072.24(1.85) s (QOU Ft^* = 3072.445 s, +0.0067%, +0.111 sigma)",
        },
        {
            "name": "correlated_tau_n_star_qcg_within_0p5pct_and_identities_85dps_exact",
            "computed": fmt(
                abs(mp.mpf(tau_3x3_qcg_correlated["rel_pct"])),
                20,
            ),
            "expected": "0",
            "tolerance": "0.5",
            "passed": abs(mp.mpf(tau_3x3_qcg_correlated["rel_pct"])) < mp.mpf("0.5")
            and (ft_tau_cancel_res + tau_decomp_res) < mp.mpf("1e-85"),
            "source": "PDG 2024 tau_n = 878.4(5) s (correlated q-CG tau_n^* = 882.65 s, +0.484%; AG2 881.52 s, +0.355%)",
        },
        {
            "name": "gqw_two_coupling_projective_and_triangle_invariants_85dps_exact",
            "computed": fmt(max_gqw_proj_defect + max_gqw_triangle_defect, 30),
            "expected": "0",
            "tolerance": "1e-82",
            "passed": (max_gqw_proj_defect + max_gqw_triangle_defect) < mp.mpf("1e-82")
            and (s2_route_b_k18 < pdg_s2_msbar < s2_route_b_k17)
            and abs(s2_os_rel_pct) < mp.mpf("0.2"),
            "source": "gqw_projective_two_coupling_identity & Sirlin on-shell (0.22347, +0.12%) vs MS-bar separation",
        },
    ]

    data: dict[str, Any] = {
        "calibration_and_electroweak_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_85dps": fmt(h0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "dq0_drpe_analytic": fmt(dq0_drpe, 35),
            "m_e_MeV": fmt(m_e_mev, 25),
            "m_p_calibrated_MeV": fmt(m_p_cal_mev, OUT_DPS),
            "m_pi_charged_MeV": M_PI_CHARGED_STR,
            "alpha_em_inv_0_form_c_85dps": fmt(inv_aem_0_qou, OUT_DPS),
            "alpha_em_inv_0_form_b_85dps": fmt(one / alpha_em_form_b, OUT_DPS),
            "alpha_em_inv_0_bloch_b3_85dps": fmt(one / alpha_em_bloch, OUT_DPS),
            "alpha_em_inv_MZ_qou_85dps": fmt(inv_aem_mz_qou, OUT_DPS),
            "N_v_bring_schwinger_85dps": fmt(n_v, OUT_DPS),
            "v_weak_GeV_85dps": fmt(v_weak_mev / thousand, OUT_DPS),
            "M_W_qou_GeV_85dps": fmt(mw_qou_gev, OUT_DPS),
            "M_Z_qou_GeV_85dps": fmt(mz_qou_gev, OUT_DPS),
            "K_beta_s_85dps": fmt(k_beta_s, OUT_DPS),
            "Delta_R_V_qou_85dps": fmt(delta_rv_qou, OUT_DPS),
            "delta_RC_lambda_amp_sym3_85dps": fmt(delta_rc_lam_amp_sym3, OUT_DPS),
            "delta_RC_lambda_amp_qcg_85dps": fmt(delta_rc_lam_amp_qcg, OUT_DPS),
            "delta_out_sirlin_neutron": fmt(delta_out_neutron, 35),
        },
        "stage_t2_symbolic_verification": sym_check,
        "skew_cayley_3x3_ckm_unitarity": {
            "a_star_12_rational_85dps": fmt(a_star, OUT_DPS),
            "b_star_13_artin_cascade": "0",
            "c_star_23_rational_85dps": fmt(c_star, OUT_DPS),
            "cayley_det3_85dps": fmt(det3_num, OUT_DPS),
            "V_ckm_3x3_signed": [[fmt(v_ckm[i][j], 35) for j in range(3)] for i in range(3)],
            "V_ud_star_85dps": fmt(v_ud_star, OUT_DPS),
            "V_ud_star_sigma_pred": fmt(v_ud_star_sig_pred, 30),
            "V_us_star_85dps": fmt(v_us_star, OUT_DPS),
            "V_us_star_sigma_pred": fmt(v_us_star_sig_pred, 30),
            "V_ub_star_85dps": fmt(v_ub_star, OUT_DPS),
            "V_cb_star_85dps": fmt(v_cb_star, OUT_DPS),
            "first_row_unitarity_sum": fmt(first_row_sum_3x3, OUT_DPS),
            "max_3x3_orthogonality_defect": fmt(max_unitarity_defect_3x3, 30),
            "so3_det_minus_one_defect": fmt(so3_det_defect, 30),
            "V_ud_star_rel_pct_vs_hardy_towner2020": fmt(v_ud_star_rel_pct, 25),
            "V_ud_star_pull_sigma_vs_hardy_towner2020": fmt(v_ud_star_pull, 20),
            "V_us_star_rel_pct_vs_pdg2024": fmt(v_us_star_rel_pct, 25),
            "V_us_star_pull_sigma_vs_pdg2024": fmt(v_us_star_pull, 20),
            "V_cb_star_rel_pct_vs_pdg2024_incl": fmt(v_cb_star_rel_pct, 25),
            "V_cb_star_pull_sigma_vs_pdg2024_incl": fmt(v_cb_star_pull, 20),
            "V_ub_star_rel_pct_vs_pdg2024_incl": fmt(v_ub_star_rel_pct, 25),
            "V_us_error_reduction_vs_bare": fmt(v_us_err_reduction_3x3, 15),
            "V_ud_error_reduction_vs_bare": fmt(v_ud_err_reduction_3x3, 15),
        },
        "correlated_ft_and_tau_n_evaluation": {
            "amplitude_vs_rate_axial_rc_note": (
                "delta_RC_lambda_amp = (alpha_EM/(2*pi))*(C_Born^A - C_Born^V) dresses the amplitude "
                "lambda^* = g_A^* (1 + delta_RC_lambda_amp), equivalent to rate convention "
                "lambda^* = g_A^* (1 + delta_RC_lambda_rate / 2) with delta_RC_lambda_rate = 2 * delta_RC_lambda_amp. "
                "By Siegert's theorem (qou-ac7c), two-body pion/diquark magnetic exchange resolves mu_p/mu_n "
                "(-2.26% -> -0.094% / -0.170%) while holding g_A^*(q^2 = 0) strictly invariant."
            ),
            "superallowed_Ft_comparison": {
                "Ft_exp_hardy_towner2020_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_s"],
                "Ft_exp_hardy_towner2020_unc_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"],
                "bare_2x2_cayley_pr13277": ft_bare_row,
                "ademollo_gatto_2x2_pade_pr13282": ft_ag2_row,
                "skew_cayley_3x3_star": ft_star_3x3_row,
                "Ft_error_reduction_3x3_vs_pr13277": fmt(ft_err_reduction_3x3, 15),
                "mean_beta_plus_atomic_Be_phase_space_shift_pct": fmt(mean_atomic_shift_pct, 18),
                "superallowed_8_emitters_atomic_Be": emitter_summary,
            },
            "free_neutron_tau_n_correlated_matrix": {
                "tau_n_exp_pdg2024_s": COMPARISON_BOUNDARY["pdg2024_tau_n_s"],
                "tau_n_exp_pdg2024_unc_s": COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"],
                "g_A_sym3_siegert_invariant": fmt(g_a_sym3, OUT_DPS),
                "g_A_qcg_siegert_invariant": fmt(g_a_qcg, OUT_DPS),
                "lambda_star_sym3_born_dressed": fmt(lambda_star_sym3, OUT_DPS),
                "lambda_star_qcg_born_dressed": fmt(lambda_star_qcg, OUT_DPS),
                "bare_2x2_with_qcg_dressed_pr13277": tau_bare_qcg_dressed,
                "bare_2x2_with_sym3_dressed_pr13277": tau_bare_sym3_dressed,
                "ag_2x2_pade_with_qcg_correlated": tau_ag2_qcg_dressed,
                "ag_2x2_pade_with_sym3_correlated": tau_ag2_sym3_dressed,
                "skew_cayley_3x3_with_qcg_correlated": tau_3x3_qcg_correlated,
                "skew_cayley_3x3_with_sym3_correlated": tau_3x3_sym3_correlated,
                "skew_cayley_3x3_with_qcg_undressed_gA_diagnostic": tau_3x3_qcg_undressed_ga,
                "skew_cayley_3x3_with_sym3_undressed_gA_diagnostic": tau_3x3_sym3_undressed_ga,
                "ft_tau_n_coupling_cancellation_defect": fmt(ft_tau_cancel_res, 30),
                "simultaneous_update_bilinear_decomposition_defect": fmt(tau_decomp_res, 30),
            },
        },
        "two_coupling_projective_weinberg_running": {
            "selected": "none",
            "external_empirical_alpha_em_mz_used": False,
            "scheme_separation_sirlin1980": {
                "on_shell_sin2_1_minus_MW2_MZ2_qou_85dps": fmt(s2_w_os, OUT_DPS),
                "on_shell_sin2_pdg2024": fmt(pdg_s2_onshell, 25),
                "on_shell_rel_pct_vs_pdg2024": fmt(s2_os_rel_pct, 20),
                "msbar_sin2_pdg2024": COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"],
                "msbar_minus_onshell_pdg2024_shift": fmt(pdg_s2_msbar - pdg_s2_onshell, 20),
            },
            "route_a_pure_uv_to_ir": route_a_rows,
            "route_b_qou_ir_alpha_em_mz_eliminating_alpha_u": route_b_rows,
            "route_a_tew_k17_headline_sin2_MSbar": fmt(s2_route_a_tew_k17, OUT_DPS),
            "max_projective_identity_defect": fmt(max_gqw_proj_defect, 30),
            "max_coupling_triangle_defect": fmt(max_gqw_triangle_defect, 30),
            "honest_non_susy_desert_verdict": (
                "Eliminating external empirical alpha_EM(M_Z) via the exact two-coupling projective "
                "ratio (3 inv_aU + 3 b_2 L)/(8 inv_aU + (5 b_1 + 3 b_2) L) keeps sin^2 theta_W(M_Z)_MSbar "
                f"strictly separated from on-shell 1 - M_W^2/M_Z^2 = {mp.nstr(s2_w_os, 6)} "
                f"({'+' if s2_os_rel_pct >= 0 else '-'}{mp.nstr(abs(s2_os_rel_pct), 3)}% vs PDG on-shell). "
                f"Across Sweedler integer thresholds k = 17..18, Route B brackets PDG MS-bar "
                f"{COMPARISON_BOUNDARY['pdg2024_sin2_msbar_mz']}(4) "
                f"between {mp.nstr(s2_route_b_k17, 5)} ({_pct_vs_pdg_msbar(s2_route_b_k17)}) and "
                f"{mp.nstr(s2_route_b_k18, 5)} ({_pct_vs_pdg_msbar(s2_route_b_k18)}) while Route A "
                f"(T_EW/(2*pi), k=17) gives {mp.nstr(s2_route_a_tew_k17, 5)} "
                f"({_pct_vs_pdg_msbar(s2_route_a_tew_k17)}), and the Stage-T2 coupling-triangle theorem 115 invA1 - 333 invA2 + "
                "218 invA3 = 0 proves that any single-scale 1-loop non-SUSY minimal-SM desert flow in "
                "this window forces invA3(M_Z) > 13 (alpha_s^1-loop(M_Z) in [0.0663, 0.0761] < 0.1180)."
            ),
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    ckm = data["skew_cayley_3x3_ckm_unitarity"]
    ftc = data["correlated_ft_and_tau_n_evaluation"]["superallowed_Ft_comparison"]
    tnc = data["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"]
    gqw = data["two_coupling_projective_weinberg_running"]

    print(f"q0 (proton, 85 dps)          : {data['calibration_and_electroweak_scales']['q0_proton_85dps'][:36]}...")
    print(
        f"3x3 Skew-Cayley |V_ud^*|     : {ckm['V_ud_star_85dps'][:11]} "
        f"(+{ckm['V_ud_star_rel_pct_vs_hardy_towner2020'][:6]}%, +{ckm['V_ud_star_pull_sigma_vs_hardy_towner2020'][:5]} sigma)"
    )
    print(
        f"3x3 Skew-Cayley |V_us^*|     : {ckm['V_us_star_85dps'][:11]} "
        f"(+{ckm['V_us_star_rel_pct_vs_pdg2024'][:6]}%, +{ckm['V_us_star_pull_sigma_vs_pdg2024'][:5]} sigma, "
        f"{ckm['V_us_error_reduction_vs_bare'][:5]}x reduction)"
    )
    print(
        f"3x3 Skew-Cayley |V_cb^*|,V_ub: {ckm['V_cb_star_85dps'][:10]} (+{ckm['V_cb_star_rel_pct_vs_pdg2024_incl'][:5]}%), "
        f"{ckm['V_ub_star_85dps'][:10]}"
    )
    print(
        f"Superallowed Ft^* (#13277->*): {ftc['bare_2x2_cayley_pr13277']['Ft_pred_s'][:9]} s "
        f"({ftc['bare_2x2_cayley_pr13277']['rel_pct'][:7]}%) -> "
        f"{ftc['skew_cayley_3x3_star']['Ft_pred_s'][:9]} s "
        f"(+{ftc['skew_cayley_3x3_star']['rel_pct'][:7]}%, +{ftc['skew_cayley_3x3_star']['pull_exp_sigma'][:5]} sigma)"
    )
    print(
        f"Correlated tau_n^* (q-CG)    : {tnc['skew_cayley_3x3_with_qcg_correlated']['tau_n_pred_s'][:9]} s "
        f"(+{tnc['skew_cayley_3x3_with_qcg_correlated']['rel_pct'][:6]}% vs PDG 878.4 s; "
        f"AG2: {tnc['ag_2x2_pade_with_qcg_correlated']['tau_n_pred_s'][:9]} s, "
        f"+{tnc['ag_2x2_pade_with_qcg_correlated']['rel_pct'][:6]}%)"
    )
    print(
        f"On-shell vs MS-bar sin^2     : OS={gqw['scheme_separation_sirlin1980']['on_shell_sin2_1_minus_MW2_MZ2_qou_85dps'][:9]} "
        f"(+{gqw['scheme_separation_sirlin1980']['on_shell_rel_pct_vs_pdg2024'][:6]}% vs OS) | "
        f"RouteA(T_EW/2pi,k=17)={gqw['route_a_tew_k17_headline_sin2_MSbar'][:9]} | "
        f"RouteB(k=17,18)=[{gqw['route_b_qou_ir_alpha_em_mz_eliminating_alpha_u']['Sweedler_k18']['sin2_thetaW_MZ_MSbar_pred'][:8]}, "
        f"{gqw['route_b_qou_ir_alpha_em_mz_eliminating_alpha_u']['Sweedler_k17']['sin2_thetaW_MZ_MSbar_pred'][:8]}]"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "electroweak-unitarity-triangle",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned witness for Wave-4 Phase 1A (qou-w4e2, RT-02 & RT-03); tau_n^* uses the "
            "literature Wilkinson 1982 f_C (measured Delta m_np, row F25 External input; tier-1 remedy #18): "
            "full 3x3 rational skew-Cayley CKM unitarity (|V_ud^*| = 0.974365 [+0.065%], "
            "|V_us^*| = 0.224920 [+0.272%, +0.72 sigma], |V_cb^*| = 0.042660 [+1.09%], "
            "|V_ub^*| = 0.004862), correlated superallowed Ft^* = 3072.445 s (+0.0067%, +0.11 sigma) "
            "and free-neutron tau_n^* = 882.65 s (+0.48% q-CG), and self-contained two-coupling "
            "projective Georgi-Quinn-Weinberg running (Route A & Route B, zero external alpha_EM(M_Z), "
            "strictly separating on-shell 0.22347 from MS-bar sin^2 theta_W(M_Z))."
        )
        wb.set_content_block("thm:electroweak-unitarity-triangle-and-weinberg-rg")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_electroweak_scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "role": "experimental_comparison_target_only",
                "owner_ruling": "#23 (2026-12-25): published PDG 2024 & Hardy-Towner 2020 electroweak/CKM benchmarks recorded strictly for zero-fit comparison; NEVER fitted.",
                "benchmarks": {
                    "V_ud": {"value": "0.97367", "uncertainty": "0.00032", "unit": "dimensionless", "citation": "PDG 2024 / Hardy & Towner (2020) PRC 102"},
                    "V_us": {"value": "0.22431", "uncertainty": "0.00085", "unit": "dimensionless", "citation": "PDG 2024"},
                    "V_cb": {"value": "0.0411", "uncertainty": "0.0012", "unit": "dimensionless", "citation": "PDG 2024 / HFLAV 2024"},
                    "V_ub": {"value": "0.00382", "uncertainty": "0.00020", "unit": "dimensionless", "citation": "PDG 2024 / HFLAV 2024"},
                    "Ft_superallowed_s": {"value": "3072.24", "uncertainty": "1.85", "unit": "s", "citation": "Hardy & Towner (2020) PRC 102, 045501"},
                    "tau_neutron_s": {"value": "878.4", "uncertainty": "0.5", "unit": "s", "citation": "PDG 2024"},
                    "sin2_thetaW_MSbar_MZ": {"value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"), "uncertainty": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"), "unit": "dimensionless", "citation": "PDG 2024 electroweak review (named input SIN2_THETA_W_MSBAR_PDG2024)"},
                },
            },
        )
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
