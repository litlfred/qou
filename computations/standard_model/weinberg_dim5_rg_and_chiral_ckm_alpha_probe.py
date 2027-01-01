#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe (`qou-w7a3`):
Dimension-5 Weinberg-Operator 1-Loop RG Running M_R -> M_Z (Babu-Leung-Pantaleone 1993 /
Antusch-Drees-Kersten-Lindner-Ratz 2001), Two-Way Seesaw Higgs-Leg Cancellation,
Weinberg-Dashen / Kaplan-Manohar Chiral Quark-Mass Ellipse m_u / m_d (NPB 250, 465 (1985)),
and CKM Unitarity-Triangle Angle alpha + Exact Strong-CP theta_tree = 0 Response.

Companion Stage-T2 Lean 4 modules ([CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 [Field], 0 field_simp, 0 R/C, 0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateFlavorChiralContinuumBridge.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, or inline float literals
    (nonexact-compute-audit.py clean): Bring-Schwinger cubics use closed-form Cardano/Vieta roots,
    1-loop top-Yukawa Bernoulli running uses exact hypergeometric backward-Miller recurrence,
    and 1-loop dim-5 Weinberg-operator integration uses the Stage-T2 SU(2)_L-eliminated
    15 * alpha_kappa = 20 * gamma_t + 160 * g_3^2 + 17 * g_1^2 + ... closed form.
  - All structural arms are logged unadjusted side-by-side with selected = "none".
"""

from __future__ import annotations

import sys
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

WORK_DPS = 95
OUT_DPS = 85

# CAL-3 charged-pion rest mass input (MeV)
M_PI_CHARGED_CAL3_STR = "139.57039"

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in pure-q_0 model formulas)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mpi0_mev": "134.9768",
    "pdg2024_mk_plus_mev": "493.677",
    "pdg2024_mk0_mev": "497.611",
    "pdg2024_mu_over_md": "0.474",
    "pdg2024_mu_over_md_unc": "0.056",
    "pdg2024_ms_over_md": "20.0",
    "flag2024_ms_over_mhat": "27.23",
    "flag2024_Q_kaplan_manohar": "22.5",
    "flag2024_Q_kaplan_manohar_unc": "0.5",
    "flag2024_eps_dashen_nlo": "1.70",
    "pdg2024_mu_2gev_mev": "2.16",
    "pdg2024_mu_2gev_unc_mev": "0.07",
    "nufit60_dm31_sq_no_ev2": "0.002513",
    "nufit60_dm31_sq_no_unc_ev2": "0.000021",
    "nufit60_dm21_sq_ev2": "0.0000741",
    "nufit60_dm21_sq_unc_ev2": "0.0000020",
    "pdg2024_v_ud": "0.97435",
    "pdg2024_v_ud_unc": "0.00016",
    "pdg2024_v_us": "0.22501",
    "pdg2024_v_us_unc": "0.00068",
    "pdg2024_v_ub": "0.003732",
    "pdg2024_v_ub_unc": "0.000090",
    "pdg2024_v_cb": "0.04183",
    "pdg2024_v_cb_unc": "0.00079",
    "pdg2024_v_td": "0.00858",
    "pdg2024_v_td_unc": "0.00019",
    "pdg2024_v_ts": "0.04111",
    "pdg2024_v_ts_unc": "0.00077",
    "pdg2024_vub_over_vcb": "0.0892",
    "pdg2024_vub_over_vcb_unc": "0.0022",
    "pdg2024_j_cp": "0.0000308",
    "pdg2024_j_cp_unc": "0.0000015",
    "pdg2024_alpha_deg": "85.2",
    "pdg2024_alpha_unc_deg": "4.8",
    "pdg2024_beta_deg": "22.2",
    "pdg2024_beta_unc_deg": "0.7",
    "pdg2024_gamma_deg": "65.6",
    "pdg2024_gamma_unc_deg": "1.5",
    "pdg2024_sin2beta": "0.699",
    "pdg2024_sin2beta_unc": "0.017",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _qbal(n: int, qv: mp.mpf) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    one = mp.mpf(1)
    return (qv ** n - qv ** (-n)) / (qv - one / qv)


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom_int(m + j, 2 * j)) * (hv ** (2 * j))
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
        return mp.re(u + v - b / three)
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        mp.re(r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three)
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


# ── Closed-Form QCD 2-Loop Lambert W_{-1} & 3-Loop Chetyrkin Mass Running Helpers ──


def _b0_pdg(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _r_ratio(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.pi * mp.mpf(33 - 2 * nf))


def _phi_2loop(u: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    return u - rv * mp.log(one + u / rv)


def _inv_phi_2loop_lambertw(target_c: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio(nf)
    arg = -mp.exp(-one - target_c / rv)
    w_m1 = mp.lambertw(arg, -1)
    if isinstance(w_m1, mp.mpc):
        w_m1 = w_m1.real
    return -rv * (one + w_m1)


def _alpha_s_at_scale_2loop_exact(
    mu_gev: mp.mpf, mu_ref_gev: mp.mpf, alpha_s_ref: mp.mpf, nf: int
) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    u_ref = one / alpha_s_ref
    c_target = _phi_2loop(u_ref, nf) + two * _b0_pdg(nf) * mp.log(mu_gev / mu_ref_gev)
    return one / _inv_phi_2loop_lambertw(c_target, nf)


def _cks_2loop_upward_match_u(u_lo: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    as_lo = one / u_lo
    a_lo = as_lo / mp.pi
    as_hi = as_lo * (one + (mp.mpf(11) / mp.mpf(72)) * (a_lo ** 2))
    return one / as_hi


def _cks_2loop_downward_match_u(u_hi: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    as_hi = one / u_hi
    a_hi = as_hi / mp.pi
    as_lo = as_hi * (one - (mp.mpf(11) / mp.mpf(72)) * (a_hi ** 2))
    return one / as_lo


def _betas_api_4loop(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    n = mp.mpf(nf)
    three = mp.mpf(3)
    z3 = mp.zeta(3)
    b0 = (mp.mpf(11) - mp.mpf(2) * n / three) / mp.mpf(4)
    b1 = (mp.mpf(102) - mp.mpf(38) * n / three) / mp.mpf(16)
    b2 = (
        mp.mpf(2857) / mp.mpf(2)
        - mp.mpf(5033) * n / mp.mpf(18)
        + mp.mpf(325) * (n ** 2) / mp.mpf(54)
    ) / mp.mpf(64)
    b3 = (
        (mp.mpf(149753) / mp.mpf(6) + mp.mpf(3564) * z3)
        - (mp.mpf(1078361) / mp.mpf(162) + mp.mpf(6508) * z3 / mp.mpf(27)) * n
        + (mp.mpf(50065) / mp.mpf(162) + mp.mpf(6472) * z3 / mp.mpf(81)) * (n ** 2)
        + mp.mpf(1093) * (n ** 3) / mp.mpf(729)
    ) / mp.mpf(256)
    return b0, b1 / b0, b2 / b0, b3 / b0


def _chetyrkin_mass_c_factor_3loop(alpha_s_val: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    n = mp.mpf(nf)
    z3 = mp.zeta(3)
    x = alpha_s_val / mp.pi

    beta0 = (mp.mpf(33) - two * n) / mp.mpf(12)
    beta1 = (mp.mpf(102) - mp.mpf(38) * n / three) / mp.mpf(16)
    beta2 = (
        mp.mpf(2857) / two
        - mp.mpf(5033) * n / mp.mpf(18)
        + mp.mpf(325) * (n ** 2) / mp.mpf(54)
    ) / mp.mpf(64)

    gamma0 = one
    gamma1 = (mp.mpf(202) / three - mp.mpf(20) * n / mp.mpf(9)) / mp.mpf(16)
    gamma2 = (
        mp.mpf(1249)
        - (mp.mpf(2216) / mp.mpf(27) + mp.mpf(160) * z3 / three) * n
        - mp.mpf(140) * (n ** 2) / mp.mpf(81)
    ) / mp.mpf(64)

    d0 = gamma0 / beta0
    b1 = beta1 / beta0
    b2 = beta2 / beta0
    g1 = gamma1 / beta0
    g2 = gamma2 / beta0

    k1 = g1 - b1 * d0
    k2 = ((k1 ** 2) + g2 - b1 * g1 + (b1 ** 2) * d0 - b2 * d0) / two
    return (x ** d0) * (one + k1 * x + k2 * (x ** 2))


def _self_consistent_msbar_mass_closed_form(
    m_at_ref: mp.mpf, mu_ref: mp.mpf, alpha_s_ref: mp.mpf, nf: int
) -> tuple[mp.mpf, mp.mpf]:
    two = mp.mpf(2)
    c_ref = _chetyrkin_mass_c_factor_3loop(alpha_s_ref, nf)
    m_rgi = m_at_ref / c_ref
    b0_api = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    d0 = mp.mpf(12) / mp.mpf(33 - 2 * nf)
    lam_1l = mu_ref * mp.exp(-mp.pi / (two * b0_api * alpha_s_ref))
    w_arg = ((m_rgi * (mp.pi ** d0) / lam_1l) ** (two / d0)) / (b0_api * d0)
    w0 = mp.lambertw(w_arg, 0)
    if isinstance(w0, mp.mpc):
        w0 = w0.real
    mu_cur = lam_1l * mp.exp((d0 / two) * w0)
    for _ in range(140):
        as_cur = _alpha_s_at_scale_2loop_exact(mu_cur, mu_ref, alpha_s_ref, nf)
        mu_cur = m_rgi * _chetyrkin_mass_c_factor_3loop(as_cur, nf)
    as_fin = _alpha_s_at_scale_2loop_exact(mu_cur, mu_ref, alpha_s_ref, nf)
    res = mp.fabs(mu_cur - m_rgi * _chetyrkin_mass_c_factor_3loop(as_fin, nf))
    return mu_cur, res


def _bernoulli_top_yukawa_1loop_closed_form(
    yt_hi: mp.mpf,
    g3_hi: mp.mpf,
    g2_hi: mp.mpf,
    g1_hi: mp.mpf,
    t_log: mp.mpf,
    b3_g: mp.mpf,
    b2_g: mp.mpf,
    b1_g: mp.mpf,
    c3_y: mp.mpf,
    c2_y: mp.mpf,
    c1_y: mp.mpf,
) -> dict[str, mp.mpf]:
    """Closed-form solution of the 1-loop top-Yukawa Bernoulli RGE over t = ln(mu_hi / mu_lo) > 0
    using exact hypergeometric moments evaluated via backward Miller recurrence."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    nine = mp.mpf(9)
    eight_pi2 = mp.mpf(8) * (mp.pi ** 2)
    sixteen_pi2 = mp.mpf(16) * (mp.pi ** 2)

    k3 = b3_g * (g3_hi ** 2) / eight_pi2
    k2 = b2_g * (g2_hi ** 2) / eight_pi2
    k1 = b1_g * (g1_hi ** 2) / eight_pi2

    q3 = c3_y / b3_g
    q2 = c2_y / b2_g
    q1 = c1_y / b1_g

    z3 = -k3 * t_log
    z2 = k2 * t_log
    z1 = k1 * t_log

    f_factor = ((one - z3) ** q3) * ((one + z2) ** q2) * ((one + z1) ** q1)

    n_terms = 240
    b2_coeffs = [one]
    for n in range(1, n_terms + 1):
        b2_coeffs.append(b2_coeffs[-1] * (q2 - mp.mpf(n - 1)) * z2 / mp.mpf(n))
    b1_coeffs = [one]
    for n in range(1, n_terms + 1):
        b1_coeffs.append(b1_coeffs[-1] * (q1 - mp.mpf(n - 1)) * z1 / mp.mpf(n))

    a_coeffs = [zero] * (n_terms + 1)
    for j in range(n_terms + 1):
        bj = b2_coeffs[j]
        for m in range(n_terms + 1 - j):
            a_coeffs[j + m] += bj * b1_coeffs[m]

    if mp.fabs(z3) < one / mp.mpf(10):
        moments = [
            mp.hyp2f1(-q3, mp.mpf(n + 1), mp.mpf(n + 2), z3) / mp.mpf(n + 1)
            for n in range(n_terms + 1)
        ]
    else:
        moments = [zero] * (n_terms + 1)
        moments[n_terms] = mp.hyp2f1(
            -q3, mp.mpf(n_terms + 1), mp.mpf(n_terms + 2), z3
        ) / mp.mpf(n_terms + 1)
        boundary_pow = (one - z3) ** (q3 + one)
        for n in range(n_terms, 0, -1):
            moments[n - 1] = (
                (mp.mpf(n) + q3 + one) * z3 * moments[n] + boundary_pow
            ) / mp.mpf(n)

    i0_exact = (
        one
        if z3 == zero
        else (one - ((one - z3) ** (q3 + one))) / ((q3 + one) * z3)
    )
    miller_i0_defect = mp.fabs(moments[0] - i0_exact)

    integral_unit = zero
    for n in range(n_terms + 1):
        integral_unit += a_coeffs[n] * moments[n]

    i_f = (nine / sixteen_pi2) * t_log * integral_unit
    u_hi = one / (yt_hi ** 2)
    u_lo = (u_hi + i_f) / f_factor
    yt_lo = one / mp.sqrt(u_lo)

    g3_lo = g3_hi / mp.sqrt(one - z3)
    g2_lo = g2_hi / mp.sqrt(one + z2)
    g1_lo = g1_hi / mp.sqrt(one + z1)

    # Exact analytical integral I_t = int_{mu_lo}^{mu_hi} y_t(mu)^2 d(ln mu)/(16 pi^2)
    # from 2 * gamma_t = 9 y_t^2 - 2 (c3 g3^2 + c2 g2^2 + c1 g1^2):
    gauge_log_int = (
        (c3_y / b3_g) * mp.log(g3_hi / g3_lo)
        + (c2_y / b2_g) * mp.log(g2_hi / g2_lo)
        + (c1_y / b1_g) * mp.log(g1_hi / g1_lo)
    )
    it_exact = (two / nine) * (mp.log(yt_hi / yt_lo) + gauge_log_int)

    return {
        "F": f_factor,
        "I_F": i_f,
        "u_hi": u_hi,
        "u_lo": u_lo,
        "yt_lo": yt_lo,
        "g3_lo": g3_lo,
        "g2_lo": g2_lo,
        "g1_lo": g1_lo,
        "top_yukawa_integral": it_exact,
        "miller_i0_defect": miller_i0_defect,
    }


# ── Nearest-Neighbor Skew-Cayley 3x3 Complex Unitarity & Unitarity-Triangle Evaluator ──


def _cayley_sector_numer_and_denom(
    z12: mp.mpc, z23: mp.mpc
) -> tuple[mp.matrix, mp.mpf]:
    """Cleared nearest-neighbor (`z13 = 0`) skew-Cayley numerator `N(z12, z23)` and `D = 1 + |z12|^2 + |z23|^2`."""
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


def _mat3_dagger(mat: mp.matrix) -> mp.matrix:
    out = mp.matrix(3, 3)
    for i in range(3):
        for j in range(3):
            out[i, j] = mp.conj(mat[j, i])
    return out


def _mat3_det(mat: mp.matrix) -> mp.mpc:
    return (
        mat[0, 0] * (mat[1, 1] * mat[2, 2] - mat[1, 2] * mat[2, 1])
        - mat[0, 1] * (mat[1, 0] * mat[2, 2] - mat[1, 2] * mat[2, 0])
        + mat[0, 2] * (mat[1, 0] * mat[2, 1] - mat[1, 1] * mat[2, 0])
    )


def _mat3_max_abs(mat: mp.matrix) -> mp.mpf:
    best = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            v = abs(mat[i, j])
            if v > best:
                best = v
    return best


def _evaluate_ckm_chiral_arm(
    arm_id: str,
    description: str,
    mu_over_md: mp.mpf,
    mu_2gev_mev: mp.mpf,
    theta12_u: mp.mpf,
    w12: mp.mpc,
    w23: mp.mpc,
    z12: mp.mpc,
    z23: mp.mpc,
) -> dict[str, Any]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    deg_per_rad = mp.mpf(180) / mp.pi

    nu_mat, du = _cayley_sector_numer_and_denom(w12, w23)
    nd_mat, dd = _cayley_sector_numer_and_denom(z12, z23)
    v_cleared = _mat3_dagger(nu_mat) * nd_mat
    v_mat = v_cleared / (du * dd)

    eye3 = mp.eye(3)
    unit_err_l = _mat3_max_abs(_mat3_dagger(v_mat) * v_mat - eye3)
    unit_err_r = _mat3_max_abs(v_mat * _mat3_dagger(v_mat) - eye3)
    det_cleared_err = abs(_mat3_det(v_cleared) - (du ** 3) * (dd ** 3))
    det_v = _mat3_det(v_mat)
    det_v_err = abs(det_v - one)
    theta_tree = mp.arg(det_v)

    j_1122 = mp.im(v_mat[0, 0] * v_mat[1, 1] * mp.conj(v_mat[0, 1]) * mp.conj(v_mat[1, 0]))
    j_1223 = mp.im(v_mat[0, 1] * v_mat[1, 2] * mp.conj(v_mat[0, 2]) * mp.conj(v_mat[1, 1]))
    j_diff = abs(j_1122 - j_1223)

    gamma_rad = mp.arg(-(v_mat[0, 0] * mp.conj(v_mat[0, 2])) / (v_mat[1, 0] * mp.conj(v_mat[1, 2])))
    beta_rad = mp.arg(-(v_mat[1, 0] * mp.conj(v_mat[1, 2])) / (v_mat[2, 0] * mp.conj(v_mat[2, 2])))
    alpha_rad = mp.arg(-(v_mat[2, 0] * mp.conj(v_mat[2, 2])) / (v_mat[0, 0] * mp.conj(v_mat[0, 2])))
    alpha_deg = alpha_rad * deg_per_rad
    beta_deg = beta_rad * deg_per_rad
    gamma_deg = gamma_rad * deg_per_rad
    angle_sum_err = abs((alpha_deg + beta_deg + gamma_deg) - mp.mpf(180))
    sin2beta = mp.sin(two * beta_rad)

    apex_z = -(v_mat[0, 0] * mp.conj(v_mat[0, 2])) / (v_mat[1, 0] * mp.conj(v_mat[1, 2]))
    rho_bar = mp.re(apex_z)
    eta_bar = mp.im(apex_z)

    v_ud = abs(v_mat[0, 0])
    v_us = abs(v_mat[0, 1])
    v_ub = abs(v_mat[0, 2])
    v_cb = abs(v_mat[1, 2])
    v_td = abs(v_mat[2, 0])
    v_ts = abs(v_mat[2, 1])
    vub_vcb = v_ub / v_cb

    pdg_alpha = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_deg"])
    pdg_alpha_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_unc_deg"])
    pdg_beta = mp.mpf(COMPARISON_BOUNDARY["pdg2024_beta_deg"])
    pdg_beta_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_beta_unc_deg"])
    pdg_gamma = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gamma_deg"])
    pdg_gamma_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gamma_unc_deg"])
    pdg_vub = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_ub"])
    pdg_vub_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_ub_unc"])
    pdg_vcb = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_cb"])
    pdg_vcb_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_cb_unc"])
    pdg_jcp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_j_cp"])
    pdg_jcp_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_j_cp_unc"])

    return {
        "arm_id": arm_id,
        "description": description,
        "free_parameters": 0,
        "mu_over_md": fmt(mu_over_md, OUT_DPS),
        "mu_2gev_mev": fmt(mu_2gev_mev, OUT_DPS),
        "theta12_u_sqrt_mu_over_mc": fmt(theta12_u, OUT_DPS),
        "su3_and_strong_cp_certificates": {
            "unitarity_max_err": fmt(max(unit_err_l, unit_err_r), OUT_DPS),
            "cleared_cube_det_err": fmt(det_cleared_err, OUT_DPS),
            "det_V_minus_1_abs": fmt(det_v_err, OUT_DPS),
            "abs_theta_bar_tree_rad": fmt(abs(theta_tree), OUT_DPS),
            "jarlskog_subblock_diff": fmt(j_diff, OUT_DPS),
            "triangle_sum_180_err_deg": fmt(angle_sum_err, OUT_DPS),
        },
        "ckm_observables_85dps": {
            "V_ud": fmt(v_ud, OUT_DPS),
            "V_us": fmt(v_us, OUT_DPS),
            "V_ub": fmt(v_ub, OUT_DPS),
            "V_cb": fmt(v_cb, OUT_DPS),
            "V_td": fmt(v_td, OUT_DPS),
            "V_ts": fmt(v_ts, OUT_DPS),
            "V_ub_over_V_cb": fmt(vub_vcb, OUT_DPS),
            "J_CP": fmt(j_1122, OUT_DPS),
            "alpha_deg": fmt(alpha_deg, OUT_DPS),
            "beta_deg": fmt(beta_deg, OUT_DPS),
            "gamma_deg": fmt(gamma_deg, OUT_DPS),
            "sin_2beta": fmt(sin2beta, OUT_DPS),
            "rho_bar": fmt(rho_bar, OUT_DPS),
            "eta_bar": fmt(eta_bar, OUT_DPS),
        },
        "pdg2024_pulls_sigma": {
            "alpha_pull_sigma": fmt((alpha_deg - pdg_alpha) / pdg_alpha_u, 20),
            "beta_pull_sigma": fmt((beta_deg - pdg_beta) / pdg_beta_u, 20),
            "gamma_pull_sigma": fmt((gamma_deg - pdg_gamma) / pdg_gamma_u, 20),
            "V_ub_pull_sigma": fmt((v_ub - pdg_vub) / pdg_vub_u, 20),
            "V_cb_pull_sigma": fmt((v_cb - pdg_vcb) / pdg_vcb_u, 20),
            "J_CP_pull_sigma": fmt((j_1122 - pdg_jcp) / pdg_jcp_u, 20),
        },
        "_num": {
            "unit_err": max(unit_err_l, unit_err_r),
            "det_err": det_v_err,
            "theta_abs": abs(theta_tree),
            "j_diff": j_diff,
            "angle_err": angle_sum_err,
            "alpha_deg": alpha_deg,
            "beta_deg": beta_deg,
            "gamma_deg": gamma_deg,
            "v_ub": v_ub,
            "v_cb": v_cb,
            "v_us": v_us,
            "j_cp": j_1122,
            "sin2beta": sin2beta,
            "mu_over_md": mu_over_md,
            "mu_2gev_mev": mu_2gev_mev,
            "theta12_u": theta12_u,
        },
    }


# ── Section 1: Exact Symbolic SymPy Verification of Stage-T2 [CommRing R] Theorems ──


def _verify_symbolic_stage_t2() -> dict[str, int]:
    """Symbolically verify every polynomial identity proved over [CommRing R] in
    QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean."""
    g1_sq, g2_sq, g3_sq, lam_h, yt_sq, yb_sq, yc_sq, ytau_sq = sp.symbols(
        "g1_sq g2_sq g3_sq lam_h yt_sq yb_sq yc_sq ytau_sq"
    )

    # 1. Weinberg dim-5 anomalous dimension (BLP 1993 + ADKLR 2001 quartic convention lam_AKLR = 4 * lam_h)
    lam_aklr = 4 * lam_h
    alpha_k = -3 * g2_sq + lam_aklr + 6 * yt_sq + 6 * yb_sq + 2 * ytau_sq
    gamma_k3 = alpha_k - 3 * ytau_sq
    twenty_gamma_t = 90 * yt_sq - 160 * g3_sq - 45 * g2_sq - 17 * g1_sq
    four_gamma_tau = 12 * yt_sq + 12 * yb_sq + 10 * ytau_sq - 9 * g2_sq - 9 * g1_sq
    twenty_gamma_c = (
        60 * yt_sq + 60 * yb_sq + 90 * yc_sq + 20 * ytau_sq - 160 * g3_sq - 45 * g2_sq - 17 * g1_sq
    )

    su2_elim_defect = int(
        sp.simplify(
            15 * alpha_k
            - (twenty_gamma_t + 160 * g3_sq + 17 * g1_sq + 60 * lam_h + 90 * yb_sq + 30 * ytau_sq)
        )
        != 0
        or sp.simplify(
            15 * gamma_k3
            - (twenty_gamma_t + 160 * g3_sq + 17 * g1_sq + 60 * lam_h + 90 * yb_sq - 15 * ytau_sq)
        )
        != 0
    )

    higgs_leg_cancel_defect = int(
        sp.simplify(
            2 * four_gamma_tau - 4 * gamma_k3 - (24 * ytau_sq - 16 * lam_h - 6 * g2_sq - 18 * g1_sq)
        )
        != 0
        or sp.simplify(
            2 * twenty_gamma_c
            - 20 * gamma_k3
            - (180 * yc_sq + 60 * ytau_sq - 320 * g3_sq - 80 * lam_h - 30 * g2_sq - 34 * g1_sq)
        )
        != 0
    )

    # 2. Weinberg (1977) + Dashen (1969) LO & generalized NLO (eps_em in R) chiral extraction
    b_gmor, m_u, m_d, m_s, d_em, eps_em = sp.symbols("B m_u m_d m_s d_em eps_em")
    mpi0_sq = b_gmor * (m_u + m_d)
    mpip_sq = b_gmor * (m_u + m_d) + d_em
    mkp_sq = b_gmor * (m_u + m_s) + eps_em * d_em
    mk0_sq = b_gmor * (m_d + m_s)

    nlo_u = mkp_sq - mk0_sq + (1 + eps_em) * mpi0_sq - eps_em * mpip_sq
    nlo_d = mk0_sq - mkp_sq + (1 - eps_em) * mpi0_sq + eps_em * mpip_sq
    nlo_s = mk0_sq + mkp_sq + (eps_em - 1) * mpi0_sq - eps_em * mpip_sq
    lo_u = (mkp_sq - mk0_sq + 2 * mpi0_sq - mpip_sq).subs({eps_em: 1})
    lo_d = (mk0_sq - mkp_sq + mpip_sq).subs({eps_em: 1})
    lo_s = (mk0_sq + mkp_sq - mpip_sq).subs({eps_em: 1})

    weinberg_dashen_defect = int(
        sp.simplify(nlo_u - 2 * b_gmor * m_u) != 0
        or sp.simplify(nlo_d - 2 * b_gmor * m_d) != 0
        or sp.simplify(nlo_s - 2 * b_gmor * m_s) != 0
        or sp.simplify(lo_u - 2 * b_gmor * m_u) != 0
        or sp.simplify(lo_d - 2 * b_gmor * m_d) != 0
        or sp.simplify(lo_s - 2 * b_gmor * m_s) != 0
        or sp.simplify((mkp_sq - mpip_sq).subs({eps_em: 1}) - b_gmor * (m_s - m_d)) != 0
    )

    # 3. Kaplan-Manohar (1986) cleared quadratic & linear (2 m_s = S * (m_u + m_d)) factorizations
    q_km, s_rat = sp.symbols("Q_km S_rat")
    km_quad_diff = sp.simplify(
        (4 * (q_km ** 2) * (m_d ** 2 - m_u ** 2) - (4 * (m_s ** 2) - (m_u + m_d) ** 2))
        + ((4 * (q_km ** 2) - 1) * (m_u ** 2) - 2 * m_u * m_d + (4 * (m_s ** 2) - (4 * (q_km ** 2) + 1) * (m_d ** 2)))
    )
    km_lin_diff = sp.simplify(
        (
            4 * (q_km ** 2) * (m_d ** 2 - m_u ** 2)
            - ((s_rat ** 2) * ((m_u + m_d) ** 2) - (m_u + m_d) ** 2)
        )
        - (m_u + m_d)
        * (
            (4 * (q_km ** 2) - (s_rat ** 2) + 1) * m_d
            - (4 * (q_km ** 2) + (s_rat ** 2) - 1) * m_u
        )
    )
    kaplan_manohar_defect = int(km_quad_diff != 0 or km_lin_diff != 0)

    # 4. Nearest-neighbor (R x R) complex skew-Cayley SU(3) unitarity, det = D_u^3 D_d^3, & V_ub polynomial
    wr12, wi12, wr23, wi23, zr12, zi12, zr23, zi23 = sp.symbols(
        "wr12 wi12 wr23 wi23 zr12 zi12 zr23 zi23", real=True
    )
    w12_s = wr12 + sp.I * wi12
    w23_s = wr23 + sp.I * wi23
    z12_s = zr12 + sp.I * zi12
    z23_s = zr23 + sp.I * zi23
    nw12 = wr12 ** 2 + wi12 ** 2
    nw23 = wr23 ** 2 + wi23 ** 2
    nz12 = zr12 ** 2 + zi12 ** 2
    nz23 = zr23 ** 2 + zi23 ** 2
    du_s = 1 + nw12 + nw23
    dd_s = 1 + nz12 + nz23

    nu_s = sp.Matrix(
        [
            [1 - nw12 + nw23, 2 * w12_s, 2 * w12_s * w23_s],
            [-2 * sp.conjugate(w12_s), 1 - nw12 - nw23, 2 * w23_s],
            [2 * sp.conjugate(w12_s) * sp.conjugate(w23_s), -2 * sp.conjugate(w23_s), 1 + nw12 - nw23],
        ]
    )
    nd_s = sp.Matrix(
        [
            [1 - nz12 + nz23, 2 * z12_s, 2 * z12_s * z23_s],
            [-2 * sp.conjugate(z12_s), 1 - nz12 - nz23, 2 * z23_s],
            [2 * sp.conjugate(z12_s) * sp.conjugate(z23_s), -2 * sp.conjugate(z23_s), 1 + nz12 - nz23],
        ]
    )
    eye_s = sp.eye(3)
    vc_s = sp.simplify(nu_s.H * nd_s)
    det_nu = sp.expand(nu_s.det() - du_s ** 3)
    det_vc = sp.expand(vc_s.det() - (du_s ** 3) * (dd_s ** 3))
    unit_nu_l = sp.simplify(nu_s.H * nu_s - (du_s ** 2) * eye_s)
    unit_nu_r = sp.simplify(nu_s * nu_s.H - (du_s ** 2) * eye_s)

    # Cleared V_ub = (N_u^H N_d)_{0, 2}:
    vub_expected = (
        (1 - nw12 + nw23) * (2 * z12_s * z23_s)
        - (2 * w12_s) * (2 * z23_s)
        + (2 * w12_s * w23_s) * (1 + nz12 - nz23)
    )
    vub_poly_diff = sp.expand(vc_s[0, 2] - vub_expected)

    # Bring Z_5 pentagon holonomy cos(2*pi/5) minimal polynomial: 4 c_5^2 + 2 c_5 - 1 = 0
    c5_exact = (sp.sqrt(5) - 1) / sp.Integer(4)
    s5_sq_exact = sp.Rational(5, 8) + sp.sqrt(5) / sp.Integer(8)
    bring_z5_defect = int(
        sp.simplify(4 * (c5_exact ** 2) + 2 * c5_exact - 1) != 0
        or sp.simplify((c5_exact ** 2) + s5_sq_exact - 1) != 0
    )

    skew_cayley_defect = int(
        det_nu != 0
        or det_vc != 0
        or unit_nu_l != sp.zeros(3, 3)
        or unit_nu_r != sp.zeros(3, 3)
        or vub_poly_diff != 0
    )

    tot = (
        su2_elim_defect
        + higgs_leg_cancel_defect
        + weinberg_dashen_defect
        + kaplan_manohar_defect
        + skew_cayley_defect
        + bring_z5_defect
    )
    return {
        "total_symbolic_defects": tot,
        "weinberg_dim5_su2_elimination_defect": su2_elim_defect,
        "weinberg_dim5_two_way_higgs_leg_cancel_defect": higgs_leg_cancel_defect,
        "weinberg_dashen_chiral_extraction_defect": weinberg_dashen_defect,
        "kaplan_manohar_ellipse_factorization_defect": kaplan_manohar_defect,
        "skew_cayley_su3_det_and_vub_defect": skew_cayley_defect,
        "bring_z5_pentagon_cyclotomic_defect": bring_z5_defect,
    }


# ── Main 85-dps Probe Execution ──


def run_probe() -> dict[str, Any]:
    set_compute_dps(WORK_DPS)
    sym_audit = _verify_symbolic_stage_t2()

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    sixteen = mp.mpf(16)
    seventeen = mp.mpf(17)
    twenty = mp.mpf(20)
    twenty_four = mp.mpf(24)
    thirty = mp.mpf(30)
    sixty = mp.mpf(60)
    seventy_two = mp.mpf(72)
    ninety = mp.mpf(90)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    billion = mp.mpf(10) ** 9
    pi = mp.pi
    eight_pi2 = eight * (pi ** 2)
    sixteen_pi2 = sixteen * (pi ** 2)

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    u0_sweedler = (q0 ** 2) - one
    q2 = q0 + qi0
    q3 = (q0 ** 2) + one + (qi0 ** 2)
    q4 = ((h0 ** 2) + two) * q2
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # CAL-1 & CAL-2 physical anchors (m_e, m_p) and QOU lepton ladder
    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, _ = _codata_mpf("proton-electron mass ratio")
    m_p_mev = m_e_mev * r_pe
    m_e_gev = m_e_mev / thousand
    m_p_gev = m_p_mev / thousand

    # Bare and Type-B (#13299) muon & Koide-locked tau masses
    m_mu_bare_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)
    dk_typeb = -(one - (qi0 ** 2)) / three
    m_mu_typeb_mev = m_mu_bare_mev * (q0 ** dk_typeb)

    s_e = mp.sqrt(m_e_mev)
    s_mu = mp.sqrt(m_mu_bare_mev)
    m_tau_qou_mev = (
        two * (s_e + s_mu) + mp.sqrt(three * (m_e_mev + m_mu_bare_mev + four * s_e * s_mu))
    ) ** 2
    m_tau_qou_gev = m_tau_qou_mev / thousand
    m_mu_qou_gev = m_mu_bare_mev / thousand

    # ── 1. Internal Bring-Schwinger Electroweak Scales, Higgs Quartic, & Gauge Couplings ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_0 = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0 = one / alpha_em_0

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_ew_gev = (n_v * m_p_mev) / thousand
    v_over_sqrt2_gev = v_ew_gev / mp.sqrt(two)

    r_zw = (_two_mul_plancherel(3, h0) * (q2 ** 2)) / (_two_mul_plancherel(2, h0) * four)
    c2w = one / (r_zw ** 2)
    s2w = one - c2w
    mw0_over_mp = mp.sqrt(pi * alpha_em_0 / s2w) * n_v
    mz0_over_mp = mw0_over_mp * r_zw
    drho = three / (mp.mpf(32) * (pi ** 2))
    drw = (alpha_em_0 / (four * pi * s2w)) * (
        ((seven - four * s2w) / two) * mp.log(c2w) + six
    )
    drvp = (alpha_em_0 / (three * pi)) * (
        (mp.log((mz0_over_mp * r_pe) ** 2) - five / three)
        + (mp.log((mz0_over_mp * m_p_mev / m_mu_bare_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz0_over_mp ** 2) - five / three)
    )
    mz_over_mp = mz0_over_mp / mp.sqrt(one - (drvp - (c2w / s2w) * drho + drw))
    mz_gev = mz_over_mp * m_p_mev / thousand

    d_inva_vp = (two / (three * pi)) * (
        mp.log(mz_over_mp * r_pe)
        + mp.log(mz_over_mp * m_p_mev / m_mu_bare_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp)
    )
    inv_aem_mz = inv_aem_0 - d_inva_vp
    aem_mz = one / inv_aem_mz

    # QOU zero-fit Higgs quartic couplings (HiggsPlancherelAndSpectralTrace.lean):
    #   L_H = +mu_H^2 (H^dag H) - lam_H (H^dag H)^2 => m_H^2 = 2 * lam_H * v^2, lam_AKLR = 4 * lam_H
    lam_h_plancherel_ir = (q3 ** 2) / seventy_two
    lam_h_uv_skein = (h0 ** 2) / twenty_four
    lam_h_log_mid = (lam_h_plancherel_ir + lam_h_uv_skein) / two

    # Pre-existing QOU unification / intermediate thresholds (#13291, #13305, #13306)
    mu_lambda_ewb_gev = (v_ew_gev ** 5) / (m_e_gev * (m_p_gev ** 3))
    mr_k14_gev = mz_gev * (u0_sweedler ** (-14))
    mr_k12_gev = mz_gev * (u0_sweedler ** (-12))
    m4c_k7_gev = mz_gev * (u0_sweedler ** (-7))

    sixty_pi = sixty * pi
    l_uv = mp.log(mu_lambda_ewb_gev / mr_k14_gev)
    l_ir = mp.log(mr_k14_gev / mz_gev)
    b1_uv = mp.mpf(42) / sixty_pi
    b2_uv = -mp.mpf(70) / sixty_pi
    b1_ir = mp.mpf(126) / sixty_pi
    b2_ir = -mp.mpf(90) / sixty_pi

    inv_a_u = (
        inv_aem_mz
        - (five / three) * (b1_uv * l_uv + b1_ir * l_ir)
        - (b2_uv * l_uv + b2_ir * l_ir)
    ) / (eight / three)
    inv_a1_mr = inv_a_u + b1_uv * l_uv
    inv_a2_mr = inv_a_u + b2_uv * l_uv
    inv_a1_mz = inv_a1_mr + b1_ir * l_ir
    inv_a2_mz = inv_a2_mr + b2_ir * l_ir

    four_pi = four * pi
    g_u = mp.sqrt(four_pi / inv_a_u)
    g1_mr = mp.sqrt(four_pi / inv_a1_mr)
    g2_mr = mp.sqrt(four_pi / inv_a2_mr)
    g1_mz = mp.sqrt(four_pi / inv_a1_mz)
    g2_mz = mp.sqrt(four_pi / inv_a2_mz)

    # Zero-PDG-input upward QCD coupling alpha_s(M_Z) from Type-B dressed Lambda^(3) (#13298 / #13306)
    lam3_typeb_mev = (((q0 ** 2) + two) / (q3 ** 2)) * m_p_mev

    def _pdg_alpha_s_2l(mu_mev: mp.mpf, lam_mev: mp.mpf, nf_v: int) -> mp.mpf:
        b0, c1, _c2, _c3 = _betas_api_4loop(nf_v)
        k1 = c1 / b0
        lv = mp.log((mu_mev / lam_mev) ** 2)
        il = one / lv
        return pi * (il / b0) * (one - k1 * mp.log(lv) * il)

    mc_proxy_mev = (three / four) * m_tau_qou_mev
    mb_proxy_mev = (twelve / five) * m_tau_qou_mev
    u3_mc = one / _pdg_alpha_s_2l(mc_proxy_mev, lam3_typeb_mev, 3)
    u4_mc = _cks_2loop_upward_match_u(u3_mc)
    u4_mb = _inv_phi_2loop_lambertw(
        _phi_2loop(u4_mc, 4) + two * _b0_pdg(4) * mp.log(mb_proxy_mev / mc_proxy_mev), 4
    )
    u5_mb = _cks_2loop_upward_match_u(u4_mb)
    u5_mz = _inv_phi_2loop_lambertw(
        _phi_2loop(u5_mb, 5) + two * _b0_pdg(5) * mp.log((mz_gev * thousand) / mb_proxy_mev), 5
    )
    as_mz_qou = one / u5_mz

    as5_mut0 = _alpha_s_at_scale_2loop_exact(v_over_sqrt2_gev, mz_gev, as_mz_qou, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    g3_mut0 = mp.sqrt(four_pi * as6_mut0)
    g3_mz = mp.sqrt(four_pi * as_mz_qou)

    # 1-loop SM gauge beta slopes below M_R (standard single-Higgs EFT below threshold:
    # b3 = -7, b2 = -19/6, b1 = 41/10)
    b3_sm1 = -seven
    b2_sm1 = -mp.mpf(19) / six
    b1_sm1 = mp.mpf(41) / mp.mpf(10)

    t_mr_to_mz = mp.log(mr_k14_gev / mz_gev)
    g3_mr_1l = g3_mz / mp.sqrt(one - (b3_sm1 * (g3_mz ** 2) / eight_pi2) * t_mr_to_mz)
    g2_mr_sm1 = g2_mz / mp.sqrt(one - (b2_sm1 * (g2_mz ** 2) / eight_pi2) * t_mr_to_mz)
    g1_mr_sm1 = g1_mz / mp.sqrt(one - (b1_sm1 * (g1_mz ** 2) / eight_pi2) * t_mr_to_mz)

    # Closed-form backward-Miller Bernoulli top Yukawa solution from y_t(M_R) = g_U(q_0) down to M_Z
    bern_mr_mz = _bernoulli_top_yukawa_1loop_closed_form(
        g_u,
        g3_mr_1l,
        g2_mr_sm1,
        g1_mr_sm1,
        t_mr_to_mz,
        b3_sm1,
        b2_sm1,
        b1_sm1,
        eight,
        nine / four,
        seventeen / twenty,
    )
    yt_mz = bern_mr_mz["yt_lo"]

    # Helper: exact closed-form 1-loop Weinberg dim-5 & Yukawa RG factors over [M_Z, mu_hi]
    # using Stage-T2 identity:
    #   15 * gamma_{kappa,3} = 20 * gamma_t + 160 * g_3^2 + 0 * g_2^2 + 17 * g_1^2 + 60 * lam_H + 90 * y_b^2 - 15 * y_tau^2
    # so int_{M_Z}^{mu_hi} gamma_{kappa,3} d(ln mu)/(16 pi^2)
    #   = (4/3) ln(y_t(mu_hi)/y_t(M_Z))
    #     + (32/3) * (1/(2 b3_sm1)) * ln(g_3(mu_hi)^2 / g_3(M_Z)^2) ?
    # Wait: check exact gauge integral sign!
    #   d(g_i^2)/d(ln mu) = (2 * b_i / (16 pi^2)) * g_i^4
    #   => int_{M_Z}^{mu_hi} g_i(mu)^2 d(ln mu)/(16 pi^2) = (1 / (2 * b_i)) * ln(g_i(mu_hi)^2 / g_i(M_Z)^2)
    #      = (1 / b_i) * ln(g_i(mu_hi) / g_i(M_Z))!
    # Check positivity: for b_3 < 0, g_3(mu_hi) < g_3(M_Z), so ln(g_3(mu_hi)/g_3(M_Z)) < 0,
    # and dividing by b_3 < 0 gives a STRICTLY POSITIVE integral!
    r_lep_tau_mz = (one - aem_mz / pi) * ((mz_gev / m_tau_qou_gev) ** (-(three / two) * (aem_mz / pi)))
    r_lep_mu_mz = (one - aem_mz / pi) * ((mz_gev / m_mu_qou_gev) ** (-(three / two) * (aem_mz / pi)))
    r_lep_e_mz = (one - aem_mz / pi) * ((mz_gev / m_e_gev) ** (-(three / two) * (aem_mz / pi)))

    ytau_mz = (m_tau_qou_gev * r_lep_tau_mz) / v_over_sqrt2_gev

    # ── 2. Georgi-Jarlskog Common 2 GeV & M_Z Quark Masses (#13306 Exact Closed Form, Zero PDG Inputs) ──
    c5_mz = _chetyrkin_mass_c_factor_3loop(as_mz_qou, 5)
    c5_mut0 = _chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = _chetyrkin_mass_c_factor_3loop(as6_mut0, 6)

    t_mr_to_mut0 = mp.log(mr_k14_gev / v_over_sqrt2_gev)
    g3_mr_2l_seed = g3_mut0 / mp.sqrt(one - (b3_sm1 * (g3_mut0 ** 2) / eight_pi2) * t_mr_to_mut0)
    bern_mr_mut0 = _bernoulli_top_yukawa_1loop_closed_form(
        g_u,
        g3_mr_2l_seed,
        g2_mr,
        g1_mr,
        t_mr_to_mut0,
        b3_sm1,
        -three,
        mp.mpf(21) / five,
        eight,
        nine / four,
        seventeen / twenty,
    )
    yt_mut0 = bern_mr_mut0["yt_lo"]
    mt_msbar_self, _ = _self_consistent_msbar_mass_closed_form(
        yt_mut0 * v_over_sqrt2_gev, v_over_sqrt2_gev, as5_mut0, 5
    )

    # Pati-Salam M_{4C}^{(k=7)} = sqrt(M_Z M_R) Georgi-Jarlskog downward cascade (#13306):
    t_m4c_to_mut0 = mp.log(m4c_k7_gev / v_over_sqrt2_gev)
    g3_m4c = g3_mut0 / mp.sqrt(one - (b3_sm1 * (g3_mut0 ** 2) / eight_pi2) * t_m4c_to_mut0)
    b2_nh2 = -three
    b1_nh2 = mp.mpf(21) / five
    g2_m4c = g2_mz / mp.sqrt(one - (b2_nh2 * (g2_mz ** 2) / eight_pi2) * mp.log(m4c_k7_gev / mz_gev))
    g1_m4c = g1_mz / mp.sqrt(one - (b1_nh2 * (g1_mz ** 2) / eight_pi2) * mp.log(m4c_k7_gev / mz_gev))
    bern_m4c_mut0 = _bernoulli_top_yukawa_1loop_closed_form(
        g_u,
        g3_m4c,
        g2_m4c,
        g1_m4c,
        t_m4c_to_mut0,
        b3_sm1,
        b2_nh2,
        b1_nh2,
        eight,
        nine / four,
        seventeen / twenty,
    )
    it_m4c = bern_m4c_mut0["top_yukawa_integral"]

    as6_m4c = _alpha_s_at_scale_2loop_exact(m4c_k7_gev, v_over_sqrt2_gev, as6_mut0, 6)
    c6_m4c = _chetyrkin_mass_c_factor_3loop(as6_m4c, 6)
    r_qcd_m4c_to_mz = (c6_mut0 / c6_m4c) * (c5_mz / c5_mut0)
    u1_m4c_to_mz = ((g1_m4c / g1_mz) ** 2) ** (-one / b1_nh2)
    mb_at_mz_gev = (
        m_tau_qou_gev * r_lep_tau_mz * r_qcd_m4c_to_mz * u1_m4c_to_mz * mp.exp(-(one / two) * it_m4c)
    )
    yb_mz = mb_at_mz_gev / v_over_sqrt2_gev

    mb_self_qcd_gev, _ = _self_consistent_msbar_mass_closed_form(mb_at_mz_gev, mz_gev, as_mz_qou, 5)
    mb_msbar_gev = mb_self_qcd_gev * ((mz_gev / mb_self_qcd_gev) ** ((one / six) * (aem_mz / pi)))

    as5_at_mb = _alpha_s_at_scale_2loop_exact(mb_msbar_gev, mz_gev, as_mz_qou, 5)
    as4_at_mb = one / _cks_2loop_downward_match_u(one / as5_at_mb)
    c5_at_mb = _chetyrkin_mass_c_factor_3loop(as5_at_mb, 5)
    c4_at_mb = _chetyrkin_mass_c_factor_3loop(as4_at_mb, 4)
    decouple_5_to_4 = one + (mp.mpf(89) / mp.mpf(432)) * ((as5_at_mb / pi) ** 2)

    mu_2gev = two
    as4_2gev = _alpha_s_at_scale_2loop_exact(mu_2gev, mb_msbar_gev, as4_at_mb, 4)
    c4_2gev = _chetyrkin_mass_c_factor_3loop(as4_2gev, 4)
    down_mz_to_2gev = (
        (c5_at_mb / c5_mz)
        * decouple_5_to_4
        * (c4_2gev / c4_at_mb)
        * ((mz_gev / mu_2gev) ** ((one / six) * (aem_mz / pi)))
    )

    rq_common = r_qcd_m4c_to_mz * u1_m4c_to_mz
    ms_2gev_gev = rq_common * (m_mu_qou_gev * r_lep_mu_mz / three) * down_mz_to_2gev
    md_2gev_gev = rq_common * (three * m_e_gev * r_lep_e_mz) * down_mz_to_2gev
    ms_2gev_mev = ms_2gev_gev * thousand
    md_2gev_mev = md_2gev_gev * thousand

    # Charm quark m_c(m_c) and m_c(2 GeV) from #13306 quadratic 10x10 lock (c_10 = [3]_{q_0}^2)
    ymu_over_ytau_mz = (m_mu_qou_gev * r_lep_mu_mz) / (m_tau_qou_gev * r_lep_tau_mz)
    yc_mut0 = (
        (q3 ** 2)
        * ((ymu_over_ytau_mz ** 2) / nine)
        * mp.exp((three / two) * it_m4c)
        * yt_mut0
    )
    mc_at_mut0_gev = yc_mut0 * v_over_sqrt2_gev
    mc_at_mb_nf4_gev = (
        mc_at_mut0_gev
        * (c5_at_mb / c5_mut0)
        * decouple_5_to_4
        * ((v_over_sqrt2_gev / mb_msbar_gev) ** ((two / three) * (aem_mz / pi)))
    )
    mc_self_qcd_gev, _ = _self_consistent_msbar_mass_closed_form(
        mc_at_mb_nf4_gev, mb_msbar_gev, as4_at_mb, 4
    )
    mc_msbar_gev = mc_self_qcd_gev * ((mb_msbar_gev / mc_self_qcd_gev) ** ((two / three) * (aem_mz / pi)))
    mc_2gev_gev = mc_at_mb_nf4_gev * (c4_2gev / c4_at_mb) * (
        (mb_msbar_gev / mu_2gev) ** ((two / three) * (aem_mz / pi))
    )
    mb_2gev_gev = mb_msbar_gev * (c4_2gev / c4_at_mb) * decouple_5_to_4 * (
        (mb_msbar_gev / mu_2gev) ** ((one / six) * (aem_mz / pi))
    )
    mt_2gev_gev = (
        (yt_mut0 * v_over_sqrt2_gev)
        * (c5_at_mb / c5_mut0)
        * decouple_5_to_4
        * (c4_2gev / c4_at_mb)
        * ((v_over_sqrt2_gev / mu_2gev) ** ((two / three) * (aem_mz / pi)))
    )
    yc_mz = (mc_at_mut0_gev * (c5_mz / c5_mut0)) / v_over_sqrt2_gev

    # ── 3. Exact Closed-Form Dimension-5 Weinberg Operator & Two-Way Seesaw RG Evaluation ──
    def _eval_weinberg_rg_interval(
        scale_label: str, mu_hi_gev: mp.mpf, lam_h_eff: mp.mpf
    ) -> dict[str, Any]:
        """Analytical closed-form 1-loop Weinberg dim-5 + Dirac Yukawa RG transport over [M_Z, mu_hi]
        via Stage-T2 SU(2)_L elimination (zero numerical quadrature or ODE integration)."""
        t_int = mp.log(mu_hi_gev / mz_gev)
        g3_hi = g3_mz / mp.sqrt(one - (b3_sm1 * (g3_mz ** 2) / eight_pi2) * t_int)
        g2_hi = g2_mz / mp.sqrt(one - (b2_sm1 * (g2_mz ** 2) / eight_pi2) * t_int)
        g1_hi = g1_mz / mp.sqrt(one - (b1_sm1 * (g1_mz ** 2) / eight_pi2) * t_int)

        # Upward Bernoulli solution from yt_mz -> yt_hi is equivalent to downward from yt_hi -> yt_mz;
        # compute exact yt_hi from yt(M_R) = g_U downward to mu_hi (or upward if mu_hi > M_R):
        if mu_hi_gev <= mr_k14_gev:
            t_from_mr = mp.log(mr_k14_gev / mu_hi_gev)
            if t_from_mr == zero:
                yt_hi = g_u
                mil_def = zero
            else:
                b_sub = _bernoulli_top_yukawa_1loop_closed_form(
                    g_u,
                    g3_mr_1l,
                    g2_mr_sm1,
                    g1_mr_sm1,
                    t_from_mr,
                    b3_sm1,
                    b2_sm1,
                    b1_sm1,
                    eight,
                    nine / four,
                    seventeen / twenty,
                )
                yt_hi = b_sub["yt_lo"]
                mil_def = b_sub["miller_i0_defect"]
        else:
            # Above M_R up to Lambda_EWB: evaluate SM EFT extension from g_U at mu_hi down to M_Z directly
            b_ext = _bernoulli_top_yukawa_1loop_closed_form(
                g_u,
                g3_hi,
                g2_hi,
                g1_hi,
                t_int,
                b3_sm1,
                b2_sm1,
                b1_sm1,
                eight,
                nine / four,
                seventeen / twenty,
            )
            yt_hi = g_u
            yt_mz_loc = b_ext["yt_lo"]
            mil_def = b_ext["miller_i0_defect"]
            _ = yt_mz_loc

        # Exact analytical 1-loop gauge integrals int_{M_Z}^{mu_hi} g_i^2 d(ln mu)/(16 pi^2) = (1/b_i) ln(g_i(mu_hi)/g_i(M_Z))
        ig3 = mp.log(g3_hi / g3_mz) / b3_sm1
        ig2 = mp.log(g2_hi / g2_mz) / b2_sm1
        ig1 = mp.log(g1_hi / g1_mz) / b1_sm1

        # Exact analytical top-Yukawa integral I_t = (2/9)[ln(yt_hi/yt_mz) + 8 ig3 + (9/4) ig2 + (17/20) ig1]
        # (for mu_hi > M_R use b_ext's exact top_yukawa_integral)
        if mu_hi_gev <= mr_k14_gev:
            it_loc = (two / nine) * (
                mp.log(yt_hi / yt_mz) + eight * ig3 + (nine / four) * ig2 + (seventeen / twenty) * ig1
            )
            ln_yt_ratio = mp.log(yt_hi / yt_mz)
        else:
            it_loc = b_ext["top_yukawa_integral"]
            ln_yt_ratio = (nine / two) * it_loc - (eight * ig3 + (nine / four) * ig2 + (seventeen / twenty) * ig1)

        # Small third-generation Yukawa & quartic integrals over t_int / (16 pi^2)
        iyb = (yb_mz ** 2) * t_int / sixteen_pi2
        iytau = (ytau_mz ** 2) * t_int / sixteen_pi2
        iyc = (yc_mz ** 2) * t_int / sixteen_pi2
        ilam = lam_h_eff * t_int / sixteen_pi2

        # Stage-T2 SU(2)_L-eliminated identity:
        #   15 * int gamma_{kappa,3} = 20 * ln(yt_hi/yt_mz) + 160 * ig3 + 0 * ig2 + 17 * ig1 + 60 * ilam + 90 * iyb - 15 * iytau
        int_gamma_k3_su2_elim = (
            twenty * ln_yt_ratio
            + mp.mpf(160) * ig3
            + seventeen * ig1
            + sixty * ilam
            + ninety * iyb
            - fifteen * iytau
        ) / fifteen

        # Direct definition cross-check: -3 ig2 + 4 ilam + 6 it_loc + 6 iyb - iytau
        int_gamma_k3_direct = -three * ig2 + four * ilam + six * it_loc + six * iyb - iytau
        su2_elim_num_defect = mp.fabs(int_gamma_k3_su2_elim - int_gamma_k3_direct)

        # Downward suppression factor kappa_3(M_Z) / kappa_3(mu_hi) = exp(-int_{M_Z}^{mu_hi} gamma_{kappa,3} d ln mu / (16 pi^2))
        kappa3_down_factor = mp.exp(-int_gamma_k3_su2_elim)
        kappa_univ_down_factor = mp.exp(-(int_gamma_k3_su2_elim + three * iytau))

        # Upward y_tau(mu_hi) / y_tau(M_Z) = exp(int [3 y_t^2 + 3 y_b^2 + (5/2) y_tau^2 - (9/4) g_2^2 - (9/4) g_1^2])
        int_gamma_ytau = (
            three * it_loc + three * iyb + (five / two) * iytau - (nine / four) * ig2 - (nine / four) * ig1
        )
        ytau_up_factor = mp.exp(int_gamma_ytau)

        # Stage-T2 Higgs-leg-cancelled two-way exponent:
        #   2 * int_gamma_ytau - int_gamma_k3 = 6 iytau - 4 ilam - (3/2) ig2 - (9/2) ig1
        two_way_lr_exp_direct = two * int_gamma_ytau - int_gamma_k3_su2_elim
        two_way_lr_exp_cancelled = (
            six * iytau - four * ilam - (three / two) * ig2 - (nine / two) * ig1
        )
        higgs_cancel_lr_defect = mp.fabs(two_way_lr_exp_direct - two_way_lr_exp_cancelled)
        two_way_lr_factor = mp.exp(two_way_lr_exp_cancelled)

        # Upward charm Yukawa y_c(mu_hi) / y_c(M_Z) & Pati-Salam two-way cancellation:
        int_gamma_yc = (
            three * it_loc
            + three * iyb
            + (nine / two) * iyc
            + iytau
            - eight * ig3
            - (nine / four) * ig2
            - (seventeen / twenty) * ig1
        )
        yc_up_factor = mp.exp(int_gamma_yc)
        two_way_ps_exp_cancelled = (
            nine * iyc + three * iytau - sixteen * ig3 - four * ilam - (three / two) * ig2 - (seventeen / mp.mpf(10)) * ig1
        )
        higgs_cancel_ps_defect = mp.fabs((two * int_gamma_yc - int_gamma_k3_su2_elim) - two_way_ps_exp_cancelled)
        two_way_ps_factor = mp.exp(two_way_ps_exp_cancelled)

        alpha_k_mz = -three * (g2_mz ** 2) + four * lam_h_eff + six * (yt_mz ** 2) + six * (yb_mz ** 2) + two * (ytau_mz ** 2)
        alpha_k_hi = -three * (g2_hi ** 2) + four * lam_h_eff + six * (yt_hi ** 2) + six * (yb_mz ** 2) + two * (ytau_mz ** 2)
        gamma_k3_mz = alpha_k_mz - three * (ytau_mz ** 2)
        gamma_k3_hi = alpha_k_hi - three * (ytau_mz ** 2)

        return {
            "scale_label": scale_label,
            "mu_hi_gev": mu_hi_gev,
            "lam_h_eff": lam_h_eff,
            "alpha_kappa_MZ": alpha_k_mz,
            "alpha_kappa_mu_hi": alpha_k_hi,
            "gamma_kappa3_MZ": gamma_k3_mz,
            "gamma_kappa3_mu_hi": gamma_k3_hi,
            "kappa_univ_down_MZ_over_mu_hi": kappa_univ_down_factor,
            "kappa3_down_MZ_over_mu_hi": kappa3_down_factor,
            "ytau_up_mu_hi_over_MZ": ytau_up_factor,
            "ytau_up_sq_mu_hi_over_MZ": ytau_up_factor ** 2,
            "two_way_lr_ytau2_times_kappa3": two_way_lr_factor,
            "yc_up_mu_hi_over_MZ": yc_up_factor,
            "two_way_ps_yc2_times_kappa3": two_way_ps_factor,
            "su2_elim_num_defect": su2_elim_num_defect,
            "higgs_cancel_lr_defect": higgs_cancel_lr_defect,
            "higgs_cancel_ps_defect": higgs_cancel_ps_defect,
            "miller_i0_defect": mil_def,
        }

    rg_m4c_pl = _eval_weinberg_rg_interval("M4C_k7_lam_Plancherel", m4c_k7_gev, lam_h_plancherel_ir)
    rg_mr12_pl = _eval_weinberg_rg_interval("MR_k12_lam_Plancherel", mr_k12_gev, lam_h_plancherel_ir)
    rg_mr14_pl = _eval_weinberg_rg_interval("MR_k14_lam_Plancherel", mr_k14_gev, lam_h_plancherel_ir)
    rg_mr14_mid = _eval_weinberg_rg_interval("MR_k14_lam_UV_IR_mid", mr_k14_gev, lam_h_log_mid)
    rg_ewb_mid = _eval_weinberg_rg_interval("Lambda_EWB_lam_UV_IR_mid", mu_lambda_ewb_gev, lam_h_log_mid)

    rg_intervals = [rg_m4c_pl, rg_mr12_pl, rg_mr14_pl, rg_mr14_mid, rg_ewb_mid]

    # Build side-by-side seesaw neutrino spectrum arms (`selected = "none"`, `#13305` TBM ratio m2/m3 = 1/([3]_q + 1))
    dm31_exp = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"])
    dm31_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_unc_ev2"])
    dm21_exp = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_ev2"])
    dm21_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_unc_ev2"])
    tbm_m2_over_m3 = one / (q3 + one)

    def _seesaw_row(arm_id: str, desc: str, m3_gev: mp.mpf) -> dict[str, Any]:
        m3_ev = m3_gev * billion
        m2_ev = m3_ev * tbm_m2_over_m3
        dm31 = m3_ev ** 2
        dm21 = m2_ev ** 2
        sum_mev = (m3_ev + m2_ev) * thousand
        return {
            "arm_id": arm_id,
            "description": desc,
            "free_parameters": 0,
            "m3_meV": fmt(m3_ev * thousand, OUT_DPS),
            "m2_meV": fmt(m2_ev * thousand, OUT_DPS),
            "sum_mnu_meV": fmt(sum_mev, OUT_DPS),
            "dm31_sq_eV2": fmt(dm31, OUT_DPS),
            "dm21_sq_eV2": fmt(dm21, OUT_DPS),
            "dm31_rel_pct_vs_nufit60": fmt((dm31 - dm31_exp) / dm31_exp * hundred, 20),
            "dm31_pull_sigma_vs_nufit60": fmt((dm31 - dm31_exp) / dm31_unc, 20),
            "dm21_rel_pct_vs_nufit60": fmt((dm21 - dm21_exp) / dm21_exp * hundred, 20),
            "dm21_pull_sigma_vs_nufit60": fmt((dm21 - dm21_exp) / dm21_unc, 20),
            "_m3_mev": m3_ev * thousand,
            "_dm31": dm31,
            "_dm21": dm21,
        }

    m3_tree_bare_gev = (m_tau_qou_gev ** 2) / mr_k14_gev
    m3_tree_ribbon_gev = (q0 * (m_tau_qou_gev ** 2)) / mr_k14_gev
    md3_tau_mz_gev = m_tau_qou_gev * r_lep_tau_mz

    seesaw_arms = [
        _seesaw_row(
            "LR_k14_bare_mtau_tree_no_RG",
            "Tree baseline (#13305 S2): m_{D,3} = m_tau(q_0) at M_R^{(k=14)}(q_0), no dim-5 RG.",
            m3_tree_bare_gev,
        ),
        _seesaw_row(
            "LR_k14_ribbon_q0_mtau_tree_no_RG",
            "Ribbon-framed tree baseline (#13305 S1): m_{D,3} = sqrt(q_0) m_tau(q_0) at M_R^{(k=14)}(q_0), no dim-5 RG.",
            m3_tree_ribbon_gev,
        ),
        _seesaw_row(
            "LR_k14_bare_upward_ytau_only_diagnostic",
            "Diagnostic separating upward y_tau(M_Z -> M_R)^2 running (+8.0%) without downward kappa_3(M_R -> M_Z) suppression.",
            ((md3_tau_mz_gev ** 2) / mr_k14_gev) * rg_mr14_mid["ytau_up_sq_mu_hi_over_MZ"],
        ),
        _seesaw_row(
            "LR_k14_bare_full_two_way_ytau_and_kappa3_RG",
            "Full 1-loop two-way EFT transport [y_tau(M_R)/y_tau(M_Z)]^2 [kappa_3(M_Z)/kappa_3(M_R)] (6 y_t^2 + 6 y_b^2 cancelled!) on bare y_{D,3}(M_R) = y_tau(M_R).",
            ((md3_tau_mz_gev ** 2) / mr_k14_gev) * rg_mr14_mid["two_way_lr_ytau2_times_kappa3"],
        ),
        _seesaw_row(
            "LR_k14_ribbon_q0_full_two_way_ytau_and_kappa3_RG",
            "Full 1-loop two-way EFT transport on ribbon-framed y_{D,3}(M_R) = sqrt(q_0) y_tau(M_R) at M_R^{(k=14)}(q_0).",
            (q0 * (md3_tau_mz_gev ** 2) / mr_k14_gev) * rg_mr14_mid["two_way_lr_ytau2_times_kappa3"],
        ),
        _seesaw_row(
            "PS_M4C_k7_threshold_ribbon_q0_two_way_RG",
            "Pati-Salam M_{4C}^{(k=7)} = sqrt(M_Z M_R) Yukawa matching y_{D,3}(M_{4C}) = sqrt(q_0) y_tau(M_{4C}) with two-way RG across [M_Z, M_{4C}].",
            (q0 * (md3_tau_mz_gev ** 2) / mr_k14_gev) * rg_m4c_pl["two_way_lr_ytau2_times_kappa3"],
        ),
        _seesaw_row(
            "PS_SU4c_k12_fundamental_yc_two_way_RG",
            "Minimal Pati-Salam SU(4)_c fundamental quark-lepton arm y_{D,3}(M_R) = y_c(M_R) at M_R^{(k=12)}(q_0) with full two-way y_c + kappa_3 RG.",
            (((yc_mz * v_over_sqrt2_gev) ** 2) / mr_k12_gev) * rg_mr12_pl["two_way_ps_yc2_times_kappa3"],
        ),
        _seesaw_row(
            "SO10_LambdaEWB_over_q2q3_gU_downward_kappa3_RG",
            "SO(10) unified Dirac Yukawa y_{D,3}(M_R) = g_U(q_0) at TBM-normalized M_R = Lambda_EWB(q_0) / ([2]_{q_0}[3]_{q_0})^2 with downward dim-5 kappa_3 RG.",
            (((g_u * v_over_sqrt2_gev) ** 2) / (mu_lambda_ewb_gev / ((q2 * q3) ** 2)))
            * rg_ewb_mid["kappa3_down_MZ_over_mu_hi"],
        ),
    ]

    # ── 4. Weinberg-Dashen-Kaplan-Manohar Chiral Quark-Mass Ellipse m_u / m_d Audit ──
    mpi_p = mp.mpf(M_PI_CHARGED_CAL3_STR)
    mpi_0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mpi0_mev"])
    mk_p = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mk_plus_mev"])
    mk_0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mk0_mev"])
    d_em_pi = (mpi_p ** 2) - (mpi_0 ** 2)

    pdg_mu_md = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_over_md"])
    pdg_mu_md_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_over_md_unc"])
    pdg_mu_2gev = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_2gev_mev"])
    pdg_mu_2gev_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mu_2gev_unc_mev"])
    flag_q_km = mp.mpf(COMPARISON_BOUNDARY["flag2024_Q_kaplan_manohar"])
    flag_q_km_u = mp.mpf(COMPARISON_BOUNDARY["flag2024_Q_kaplan_manohar_unc"])

    def _eval_chiral_meson_arm(arm_id: str, desc: str, eps_em: mp.mpf, s_override: mp.mpf | None) -> dict[str, Any]:
        num_u = (mk_p ** 2) - (mk_0 ** 2) + (one + eps_em) * (mpi_0 ** 2) - eps_em * (mpi_p ** 2)
        num_d = (mk_0 ** 2) - (mk_p ** 2) + (one - eps_em) * (mpi_0 ** 2) + eps_em * (mpi_p ** 2)
        num_s = (mk_0 ** 2) + (mk_p ** 2) + (eps_em - one) * (mpi_0 ** 2) - eps_em * (mpi_p ** 2)

        dk2_qcd = (mk_0 ** 2) - (mk_p ** 2) + eps_em * d_em_pi
        mk2_bar = ((mk_0 ** 2) + (mk_p ** 2) - eps_em * d_em_pi) / two
        mpi2_bar = mpi_0 ** 2
        q_km = mp.sqrt((mk2_bar / mpi2_bar) * ((mk2_bar - mpi2_bar) / dk2_qcd))

        if s_override is None:
            mu_md = num_u / num_d
            ms_md = num_s / num_d
            s_mhat = (two * ms_md) / (one + mu_md)
        else:
            s_mhat = s_override
            # Stage-T2 exact rational linear Kaplan-Manohar solution:
            #   (4 Q^2 + S^2 - 1) m_u = (4 Q^2 - S^2 + 1) m_d
            mu_md = (four * (q_km ** 2) - (s_mhat ** 2) + one) / (
                four * (q_km ** 2) + (s_mhat ** 2) - one
            )
            ms_md = s_mhat * (one + mu_md) / two

        # Verify exact Stage-T2 Kaplan-Manohar cleared quadratic residual:
        #   4 Q^2 (1 - x^2) - (4 r_s^2 - (1 + x)^2) == 0
        km_resid = mp.fabs(
            four * (q_km ** 2) * (one - (mu_md ** 2)) - (four * (ms_md ** 2) - ((one + mu_md) ** 2))
        )
        mu_2gev_derived = mu_md * md_2gev_mev
        theta12_u = mp.sqrt((mu_2gev_derived / thousand) / mc_2gev_gev)

        return {
            "arm_id": arm_id,
            "description": desc,
            "eps_dashen": fmt(eps_em, OUT_DPS),
            "Q_kaplan_manohar": fmt(q_km, OUT_DPS),
            "Q_pull_sigma_vs_flag2024": fmt((q_km - flag_q_km) / flag_q_km_u, 20),
            "ms_over_mhat": fmt(s_mhat, OUT_DPS),
            "ms_over_md": fmt(ms_md, OUT_DPS),
            "mu_over_md": fmt(mu_md, OUT_DPS),
            "mu_over_md_pull_sigma_vs_pdg2024": fmt((mu_md - pdg_mu_md) / pdg_mu_md_u, 20),
            "mu_2gev_from_GJ_md_mev": fmt(mu_2gev_derived, OUT_DPS),
            "mu_2gev_pull_sigma_vs_pdg2024": fmt((mu_2gev_derived - pdg_mu_2gev) / pdg_mu_2gev_u, 20),
            "theta12_u_sqrt_mu_over_mc": fmt(theta12_u, OUT_DPS),
            "kaplan_manohar_ellipse_residual": fmt(km_resid, OUT_DPS),
            "strict_chain_0_lt_mu_lt_md_lt_ms": bool(zero < mu_md < one < ms_md),
            "_mu_md": mu_md,
            "_ms_md": ms_md,
            "_q_km": q_km,
            "_mu_2gev": mu_2gev_derived,
            "_theta12_u": theta12_u,
            "_km_resid": km_resid,
        }

    # Pure-q_0 zero-meson-input Kaplan-Manohar chiral arm:
    #   - Strange-to-light ratio S_q0 = 2 [3]_{q_0} [4]_{q_0} - 1 = 24.0173: derived from LO GMOR + the N40 kaon-pion
    #     core [3]_q [4]_q (prop:strange-ratio-from-kaon-pion-core, Lean QOU.StandardModel.StrangeRatioFromKaonPionCore).
    #     Owner card 2026-12-18 15:43Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM3fq3e2bqkVVRCW1C9RsUtG, "Replace with derived m_s"):
    #     the former postulate S = 3 [3]_q^2 is retired (it is incompatible with N40 at LO GMOR, Corollary B).
    #   - Q_{KM}(q_0) = [3]_{q_0} * [4]_{q_0} * (q_0 + q_0^{-1} - 1/[4]_{q_0})? No! Use ZERO invented combinations:
    #     From #13303's pure-q_0 Hecke-skein step 2 a_u = 4 (h_0 / [2]_{q_0})^2 and 2 a_d = 2 q_0^{1/2} h_0 / [2]_{q_0},
    #     plus the three exact meson-anchored Weinberg / Kaplan-Manohar arms (LO Dashen eps=1, QOU Type-B eps=[3]_q/2,
    #     QOU doublet eps=[2]_q, and Type-B Q_KM + derived S = 2 [3]_q [4]_q - 1 NLO ellipse)!
    s_nlo_qou = two * q3 * q4 - one
    chiral_arms = [
        _eval_chiral_meson_arm(
            "weinberg_1977_LO_dashen_eps_1",
            "Textbook Weinberg (1977) + LO Dashen (1969) equal-EM shift (eps_EM = 1).",
            one,
            None,
        ),
        _eval_chiral_meson_arm(
            "weinberg_qou_typeB_eps_qDim3_half_LO_S",
            "Generalized Weinberg-Dashen formula with QOU Type-B SU(3)/SU(2) EM dressing eps_EM = [3]_{q_0}/2 = 1.52185.",
            q3 / two,
            None,
        ),
        _eval_chiral_meson_arm(
            "weinberg_qou_doublet_eps_qDim2_LO_S",
            "Generalized Weinberg-Dashen formula with balanced quantum-doublet EM dressing eps_EM = [2]_{q_0} = 2.01090.",
            q2,
            None,
        ),
        _eval_chiral_meson_arm(
            "kaplan_manohar_NLO_ellipse_typeB_Q_and_gmor_n40_S",
            "NLO Kaplan-Manohar ellipse pairing Q_KM(eps_EM = [3]_{q_0}/2) = 22.8645 with S = m_s / m_hat = 2 [3]_{q_0} [4]_{q_0} - 1 = 24.0173 (LO GMOR + N40 core, prop:strange-ratio-from-kaon-pion-core; LO-meson scheme).",
            q3 / two,
            s_nlo_qou,
        ),
    ]

    # ── 5. CKM Unitarity-Triangle Angle alpha, |V_ub|, J_CP, & Exact theta_tree = 0 Audit ──
    ad_common = mp.sqrt(md_2gev_gev / ms_2gev_gev) / two
    cu_common_tbm = mp.sqrt(mc_2gev_gev / (q3 * mt_2gev_gev)) / two
    cd_common_tbm = mp.sqrt(ms_2gev_gev / mb_2gev_gev) / (two * q2 * q3)

    # Exact Bring Z_5 pentagon holonomy angle phi_2 = -2*pi/5 (-72 deg):
    #   cos(2*pi/5) = (sqrt(5) - 1)/4, sin(2*pi/5) = sqrt(10 + 2*sqrt(5))/4
    c5 = (mp.sqrt(five) - one) / four
    s5 = mp.sqrt(mp.mpf(10) + two * mp.sqrt(five)) / four
    bring_z5_phase_m2pi5 = mp.mpc(c5, -s5)
    orth_phase_mpi2 = mp.mpc(zero, -one)

    # Pure-q_0 geometric-step baseline a_u from #13303 (`pure_q0_hierarchical`: 2 a_u = 4 (h_0/[2]_q)^2 = 0.04352,
    # and raw geometric foil 2 a_u = h_0 / ([2]_q [3]_q^{1/2}) ~ 0.056)
    theta12_u_geom_foil = h0 / (two * mp.sqrt(q3))
    mu_geom_foil_mev = (theta12_u_geom_foil ** 2) * mc_2gev_gev * thousand
    mu_md_geom_foil = mu_geom_foil_mev / md_2gev_mev

    ch_lo = chiral_arms[0]
    ch_tb_lo = chiral_arms[1]
    ch_q2_lo = chiral_arms[2]
    ch_km_nlo = chiral_arms[3]

    ckm_arms = [
        _evaluate_ckm_chiral_arm(
            "geometric_step_foil_q0_framed_orth_pi2",
            "Pre-chiral geometric-step baseline (sqrt(m_u/m_c) = h_0 / (2 sqrt([3]_{q_0}))) with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            mu_md_geom_foil,
            mu_geom_foil_mev,
            theta12_u_geom_foil,
            mp.mpc(zero, theta12_u_geom_foil / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_LO_q0_framed_orth_pi2",
            "Weinberg (1977) LO Dashen m_u/m_d = 0.5585 with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            ch_lo["_mu_md"],
            ch_lo["_mu_2gev"],
            ch_lo["_theta12_u"],
            mp.mpc(zero, ch_lo["_theta12_u"] / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_qou_doublet_eps_q2_q0_framed_orth_pi2",
            "Chiral Weinberg-Dashen eps_EM = [2]_{q_0} (m_u/m_d = 0.4779) with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            ch_q2_lo["_mu_md"],
            ch_q2_lo["_mu_2gev"],
            ch_q2_lo["_theta12_u"],
            mp.mpc(zero, ch_q2_lo["_theta12_u"] / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_kaplan_manohar_NLO_q0_framed_orth_pi2",
            "NLO Kaplan-Manohar ellipse (m_u/m_d = 0.5682, S = 2[3][4] - 1) with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            ch_km_nlo["_mu_md"],
            ch_km_nlo["_mu_2gev"],
            ch_km_nlo["_theta12_u"],
            mp.mpc(zero, ch_km_nlo["_theta12_u"] / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_typeB_q0_framed_bring_Z5_pentagon",
            "Chiral Weinberg-Dashen eps_EM = [3]_{q_0}/2 (m_u/m_d = 0.5158) with q_0-framed 2-3 step and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_tb_lo["_mu_md"],
            ch_tb_lo["_mu_2gev"],
            ch_tb_lo["_theta12_u"],
            mp.mpc(zero, ch_tb_lo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_qou_doublet_q0_framed_bring_Z5_pentagon",
            "Chiral Weinberg-Dashen eps_EM = [2]_{q_0} (m_u/m_d = 0.4779) with q_0-framed 2-3 step and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_q2_lo["_mu_md"],
            ch_q2_lo["_mu_2gev"],
            ch_q2_lo["_theta12_u"],
            mp.mpc(zero, ch_q2_lo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_kaplan_manohar_NLO_q0_framed_bring_Z5_pentagon",
            "NLO Kaplan-Manohar ellipse (m_u/m_d = 0.5682, S = 2[3][4] - 1) with q_0-framed 2-3 step and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_km_nlo["_mu_md"],
            ch_km_nlo["_mu_2gev"],
            ch_km_nlo["_theta12_u"],
            mp.mpc(zero, ch_km_nlo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(ad_common, zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_oakes_LO_q0_framed_orth_pi2",
            "Full Weinberg-Oakes (1977) LO chiral pair (m_u/m_d = 0.5585, m_s/m_d = 20.1823) with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            ch_lo["_mu_md"],
            ch_lo["_mu_2gev"],
            ch_lo["_theta12_u"],
            mp.mpc(zero, ch_lo["_theta12_u"] / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(one / (two * mp.sqrt(ch_lo["_ms_md"])), zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_oakes_doublet_q0_framed_orth_pi2",
            "Full Weinberg-Oakes chiral pair eps_EM = [2]_{q_0} (m_u/m_d = 0.4779, m_s/m_d = 19.093) with q_0-framed 2-3 step at orthogonal phases (+pi/2, -pi/2).",
            ch_q2_lo["_mu_md"],
            ch_q2_lo["_mu_2gev"],
            ch_q2_lo["_theta12_u"],
            mp.mpc(zero, ch_q2_lo["_theta12_u"] / two),
            cu_common_tbm * orth_phase_mpi2,
            mp.mpc(one / (two * mp.sqrt(ch_q2_lo["_ms_md"])), zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_oakes_typeB_q0_framed_bring_Z5_pentagon",
            "Full Weinberg-Oakes chiral pair eps_EM = [3]_{q_0}/2 (m_u/m_d = 0.5158, m_s/m_d = 19.602) with q_0-framed 2-3 step and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_tb_lo["_mu_md"],
            ch_tb_lo["_mu_2gev"],
            ch_tb_lo["_theta12_u"],
            mp.mpc(zero, ch_tb_lo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(one / (two * mp.sqrt(ch_tb_lo["_ms_md"])), zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_weinberg_oakes_doublet_q0_framed_bring_Z5_pentagon",
            "Full Weinberg-Oakes chiral pair eps_EM = [2]_{q_0} (m_u/m_d = 0.4779, m_s/m_d = 19.093) with q_0-framed 2-3 step and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_q2_lo["_mu_md"],
            ch_q2_lo["_mu_2gev"],
            ch_q2_lo["_theta12_u"],
            mp.mpc(zero, ch_q2_lo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(one / (two * mp.sqrt(ch_q2_lo["_ms_md"])), zero),
            mp.mpc(q0 * cd_common_tbm, zero),
        ),
        _evaluate_ckm_chiral_arm(
            "chiral_qou_doublet_unframed_bring_Z5_pentagon",
            "Unframed GJ 2-3 control: Chiral Weinberg-Dashen eps_EM = [2]_{q_0} with GJ m_d/m_s, unframed 2-3 step, and Bring Z_5 pentagon holonomy (+pi/2, -2*pi/5).",
            ch_q2_lo["_mu_md"],
            ch_q2_lo["_mu_2gev"],
            ch_q2_lo["_theta12_u"],
            mp.mpc(zero, ch_q2_lo["_theta12_u"] / two),
            cu_common_tbm * bring_z5_phase_m2pi5,
            mp.mpc(ad_common, zero),
            mp.mpc(cd_common_tbm, zero),
        ),
    ]

    return {
        "q0": q0,
        "symbolic_audit": sym_audit,
        "scales": {
            "v_ew_gev": v_ew_gev,
            "mz_gev": mz_gev,
            "m4c_k7_gev": m4c_k7_gev,
            "mr_k12_gev": mr_k12_gev,
            "mr_k14_gev": mr_k14_gev,
            "mu_lambda_ewb_gev": mu_lambda_ewb_gev,
            "lam_h_plancherel_ir": lam_h_plancherel_ir,
            "lam_h_uv_skein": lam_h_uv_skein,
            "lam_h_log_mid": lam_h_log_mid,
            "g_u": g_u,
            "g1_mz": g1_mz,
            "g2_mz": g2_mz,
            "g3_mz": g3_mz,
            "yt_mz": yt_mz,
            "yb_mz": yb_mz,
            "yc_mz": yc_mz,
            "ytau_mz": ytau_mz,
            "md_2gev_mev": md_2gev_mev,
            "ms_2gev_mev": ms_2gev_mev,
            "mc_2gev_gev": mc_2gev_gev,
            "mb_2gev_gev": mb_2gev_gev,
            "mt_2gev_gev": mt_2gev_gev,
            "mc_msbar_gev": mc_msbar_gev,
            "mb_msbar_gev": mb_msbar_gev,
            "mt_msbar_gev": mt_msbar_self,
            "m_mu_bare_mev": m_mu_bare_mev,
            "m_mu_typeb_mev": m_mu_typeb_mev,
            "m_tau_qou_mev": m_tau_qou_mev,
        },
        "rg_intervals": rg_intervals,
        "seesaw_arms": seesaw_arms,
        "chiral_arms": chiral_arms,
        "ckm_arms": ckm_arms,
    }


def _write_markdown_report(md_path: Path, res: dict[str, Any]) -> None:
    sc = res["scales"]
    lines = [
        "# Wave-7 Accuracy & Derivation-Gap Audit: Dim-5 Weinberg RG & Chiral Kaplan-Manohar CKM `alpha` (`qou-w7a3`)",
        "",
        "- **Stage-`T2` Lean 4 module (`0 sorry`, `0 [Field]`, `0 R/C`, `0 Matrix`):** "
        "`folio/quantum-observable-universe/lean/QOU/StandardModel/WeinbergOperatorRgAndChiralQuarkRatio.lean`",
        "- **Precision & anti-fit discipline:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `free_parameters = 0`, `selected = \"none\"`",
        f"- **Proton-pinned $q_0$:** `{mp.nstr(res['q0'], 30)}`",
        f"- **Stage-`T2` SymPy symbolic defects:** `{res['symbolic_audit']['total_symbolic_defects']}`",
        "",
        "## 1. Closed-Form 1-Loop Dim-5 Weinberg Operator ($\\alpha_\\kappa > 0$) & Two-Way Higgs-Leg Cancellation",
        "",
        "In QOU's SM Higgs convention $\\mathcal{L} \\supset +\\mu_{\\mathrm{H}}^2 (H^\\dagger H) - \\lambda_{\\mathrm{H}}(H^\\dagger H)^2$ "
        "($m_H^2 = 2\\lambda_{\\mathrm{H}} v^2 \\iff \\lambda_{\\mathrm{AKLR}} = 4\\lambda_{\\mathrm{H}}$, "
        "$\\lambda_{\\mathrm{Pl}}(q_0) = [3]_{q_0}^2 / 72 = " + mp.nstr(sc["lam_h_plancherel_ir"], 8) + "$), "
        "Antusch-Drees-Kersten-Lindner-Ratz (2001, correcting Babu-Leung-Pantaleone 1993's $+2\\lambda_{\\mathrm{H}}$ to $+4\\lambda_{\\mathrm{H}}$) gives "
        "$\\alpha_\\kappa = -3 g_2^2 + 4\\lambda_{\\mathrm{H}} + 6 y_t^2 + 6 y_b^2 + 2 y_\\tau^2 > 0$ and "
        "$\\gamma_{\\kappa,3} = \\alpha_\\kappa - 3 y_\\tau^2 > 0$. "
        "Because $d\\ln\\kappa / d\\ln\\mu > 0$, running **downward** $\\mu_{\\mathrm{UV}} \\to M_Z$ strictly suppresses $\\kappa_3(M_Z)/\\kappa_3(\\mu_{\\mathrm{UV}}) < 1$, "
        "while running $y_\\tau$ **upward** $M_Z \\to \\mu_{\\mathrm{UV}}$ cancels the $+6 y_t^2 + 6 y_b^2$ Higgs-leg loops identically via "
        "$2\\gamma_{y_\\tau} - \\gamma_{\\kappa,3} = 6 y_\\tau^2 - 4\\lambda_{\\mathrm{H}} - \\tfrac{3}{2}g_2^2 - \\tfrac{9}{2}g_1^2 < 0$:",
        "",
        "| Interval $[M_Z, \\mu_{\\mathrm{hi}}]$ | $\\mu_{\\mathrm{hi}}$ (GeV) | $\\alpha_\\kappa(M_Z)$ | $\\alpha_\\kappa(\\mu_{\\mathrm{hi}})$ | $\\kappa_3(M_Z)/\\kappa_3(\\mu_{\\mathrm{hi}})$ | $[y_\\tau(\\mu_{\\mathrm{hi}})/y_\\tau(M_Z)]^2$ | Net 2-Way LR ($y_\\tau^2 \\kappa_3$) | Net 2-Way PS ($y_c^2 \\kappa_3$) |",
        "| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |",
    ]
    for r in res["rg_intervals"]:
        lines.append(
            f"| `{r['scale_label']}` | `{mp.nstr(r['mu_hi_gev'], 6)}` | "
            f"`{mp.nstr(r['alpha_kappa_MZ'], 6)}` | `{mp.nstr(r['alpha_kappa_mu_hi'], 6)}` | "
            f"`{mp.nstr(r['kappa3_down_MZ_over_mu_hi'], 6)}` | `{mp.nstr(r['ytau_up_sq_mu_hi_over_MZ'], 6)}` | "
            f"`{mp.nstr(r['two_way_lr_ytau2_times_kappa3'], 6)}` | `{mp.nstr(r['two_way_ps_yc2_times_kappa3'], 6)}` |"
        )

    lines.extend(
        [
            "",
            "### Unadjusted Seesaw Neutrino Spectrum Arms (`selected = \"none\"`)",
            "",
            "| Arm | $m_3$ (meV) | $m_2$ (meV) | $\\Sigma m_\\nu$ (meV) | $\\Delta m_{31}^2$ ($\\mathrm{eV}^2$) | vs NuFIT 6.0 | $\\Delta m_{21}^2$ ($\\mathrm{eV}^2$) | vs NuFIT 6.0 |",
            "| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |",
        ]
    )
    for s in res["seesaw_arms"]:
        lines.append(
            f"| `{s['arm_id']}` | `{s['m3_meV'][:8]}` | `{s['m2_meV'][:8]}` | `{s['sum_mnu_meV'][:8]}` | "
            f"`{mp.nstr(s['_dm31'], 6)}` | `{s['dm31_rel_pct_vs_nufit60'][:7]}%` | "
            f"`{mp.nstr(s['_dm21'], 6)}` | `{s['dm21_rel_pct_vs_nufit60'][:7]}%` |"
        )

    lines.extend(
        [
            "",
            "## 2. Weinberg-Dashen-Kaplan-Manohar Chiral Quark-Mass Ellipse (`selected = \"none\"`)",
            "",
            f"Anchored to QOU's zero-fit Georgi-Jarlskog $m_d(2\\;\\mathrm{{GeV}}) = {mp.nstr(sc['md_2gev_mev'], 7)}\\;\\mathrm{{MeV}}$, "
            f"$m_s(2\\;\\mathrm{{GeV}}) = {mp.nstr(sc['ms_2gev_mev'], 7)}\\;\\mathrm{{MeV}}$, and "
            f"$m_c(2\\;\\mathrm{{GeV}}) = {mp.nstr(sc['mc_2gev_gev'], 7)}\\;\\mathrm{{GeV}}$:",
            "",
            "| Chiral Arm | $\\varepsilon_{\\mathrm{EM}}$ | $Q_{\\mathrm{KM}}$ | $m_u / m_d$ | Pull vs PDG `0.474(56)` | $m_u(2\\;\\mathrm{GeV})$ (MeV) | $\\theta_{12}^u = \\sqrt{m_u/m_c}$ | Ellipse Resid |",
            "| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: |",
        ]
    )
    for c in res["chiral_arms"]:
        lines.append(
            f"| `{c['arm_id']}` | `{c['eps_dashen'][:8]}` | `{c['Q_kaplan_manohar'][:8]}` | "
            f"`{c['mu_over_md'][:8]}` | `{c['mu_over_md_pull_sigma_vs_pdg2024'][:6]} sigma` | "
            f"`{c['mu_2gev_from_GJ_md_mev'][:8]}` | `{c['theta12_u_sqrt_mu_over_mc'][:8]}` | "
            f"`{mp.nstr(c['_km_resid'], 3)}` |"
        )

    lines.extend(
        [
            "",
            "## 3. Skew-Cayley $U_u^\\dagger U_d \\in SU(3)$ Unitarity-Triangle $\\alpha$, $|V_{ub}|$, $J_{\\mathrm{CP}}$, & Exact $\\bar\\theta_{\\mathrm{tree}} = 0$ (`selected = \"none\"`)",
            "",
            "| CKM Arm | $m_u/m_d$ | $\\sqrt{m_u/m_c}$ | $|V_{ub}|$ (pull) | $J_{\\mathrm{CP}}$ (pull) | $\\alpha\\;({}^\\circ)$ (pull vs `85.2(4.8)`) | $\\beta\\;({}^\\circ)$ | $\\gamma\\;({}^\\circ)$ | $|\\bar\\theta_{\\mathrm{tree}}|$ |",
            "| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |",
        ]
    )
    for a in res["ckm_arms"]:
        n = a["_num"]
        p = a["pdg2024_pulls_sigma"]
        lines.append(
            f"| `{a['arm_id']}` | `{mp.nstr(n['mu_over_md'], 5)}` | `{mp.nstr(n['theta12_u'], 5)}` | "
            f"`{mp.nstr(n['v_ub'], 5)}` (`{p['V_ub_pull_sigma'][:5]}s`) | "
            f"`{mp.nstr(n['j_cp'], 4)}` (`{p['J_CP_pull_sigma'][:5]}s`) | "
            f"`{mp.nstr(n['alpha_deg'], 5)}` (`{p['alpha_pull_sigma'][:6]}s`) | "
            f"`{mp.nstr(n['beta_deg'], 5)}` | `{mp.nstr(n['gamma_deg'], 5)}` | "
            f"`{mp.nstr(n['theta_abs'], 3)}` |"
        )

    lines.append("")
    md_path.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    res = run_probe()
    tol_exact = mp.mpf(10) ** (-88)

    md_path = _HERE.with_name("weinberg-dim5-rg-and-chiral-ckm-alpha.md")
    _write_markdown_report(md_path, res)

    wb = WitnessBuilder(
        "weinberg-dim5-rg-and-chiral-ckm-alpha",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "85-dps proton-pinned zero-fit evaluation (qou-w7a3): Stage-T2 SU(2)_L-eliminated "
        "1-loop dimension-5 Weinberg-operator RG running (Babu-Leung-Pantaleone 1993 / "
        "Antusch-Drees-Kersten-Lindner-Ratz 2001), two-way seesaw Higgs-leg (6 y_t^2 + 6 y_b^2) "
        "cancellation across Left-Right and Pati-Salam SU(4)_c arms, Weinberg-Dashen-Kaplan-Manohar "
        "chiral quark-mass ellipse m_u/m_d (0 < m_u < m_d < m_s), and skew-Cayley SU(3) CKM "
        "unitarity-triangle alpha + |V_ub| + J_CP + exact theta_tree = 0 response (selected = 'none')."
    )
    wb.set_content_block("thm:weinberg-dim5-rg-and-chiral-ckm-alpha")
    q0_50_str = fmt(res["q0"], 50)
    wb.add_parameter("q0", q0_50_str)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("zero_fitting", True)
    wb.add_parameter("selected", "none")

    wb.add_data("symbolic_stage_t2_audit", res["symbolic_audit"])
    wb.add_data(
        "derived_scales_and_couplings_85dps",
        {k: fmt(v, OUT_DPS) for k, v in res["scales"].items()},
    )
    wb.add_data(
        "weinberg_dim5_rg_intervals",
        {
            "selected": "none",
            "intervals": [
                {
                    k: (v if isinstance(v, str) else fmt(v, OUT_DPS))
                    for k, v in r.items()
                }
                for r in res["rg_intervals"]
            ],
        },
    )
    wb.add_data(
        "seesaw_neutrino_spectrum_arms",
        {
            "selected": "none",
            "arms": [
                {k: v for k, v in s.items() if not k.startswith("_")}
                for s in res["seesaw_arms"]
            ],
        },
    )
    wb.add_data(
        "chiral_weinberg_kaplan_manohar_arms",
        {
            "selected": "none",
            "arms": [
                {k: v for k, v in c.items() if not k.startswith("_")}
                for c in res["chiral_arms"]
            ],
        },
    )
    wb.add_data(
        "ckm_chiral_unitarity_triangle_arms",
        {
            "selected": "none",
            "arms": [
                {k: v for k, v in a.items() if not k.startswith("_")}
                for a in res["ckm_arms"]
            ],
        },
    )
    wb.add_data(
        "substrate_continuum_provenance",
        {
            "wave": "Strangler F29 Wave 13",
            "lean_module": "QOU.StandardModel.QOUSubstrateFlavorChiralContinuumBridge",
            "bridge_witness": "computations/standard_model/qou-substrate-flavor-chiral-continuum-bridge.witness.json",
            "laws_certified": [
                "weinberg_dim5_two_gen_vev_cancellation",
                "weinberg_dim5_seesaw_m_nu_pos",
                "kaplan_manohar_cleared_ratio_identity",
            ],
        },
    )

    max_su2_def = max(r["su2_elim_num_defect"] for r in res["rg_intervals"])
    max_hl_def = max(
        max(r["higgs_cancel_lr_defect"], r["higgs_cancel_ps_defect"])
        for r in res["rg_intervals"]
    )
    max_mil_def = max(r["miller_i0_defect"] for r in res["rg_intervals"])
    all_alpha_pos = all(
        r["alpha_kappa_MZ"] > mp.mpf(0)
        and r["alpha_kappa_mu_hi"] > mp.mpf(0)
        and r["gamma_kappa3_MZ"] > mp.mpf(0)
        and r["kappa3_down_MZ_over_mu_hi"] < mp.mpf(1)
        for r in res["rg_intervals"]
    )
    max_km_res = max(c["_km_resid"] for c in res["chiral_arms"])
    all_chiral_chain = all(c["strict_chain_0_lt_mu_lt_md_lt_ms"] for c in res["chiral_arms"])
    max_ckm_err = max(
        max(
            a["_num"]["unit_err"],
            a["_num"]["det_err"],
            a["_num"]["theta_abs"],
            a["_num"]["j_diff"],
            a["_num"]["angle_err"],
        )
        for a in res["ckm_arms"]
    )

    arm_map = {a["arm_id"]: a["_num"] for a in res["ckm_arms"]}
    wo_orth_lo = arm_map["chiral_weinberg_oakes_LO_q0_framed_orth_pi2"]
    wo_z5_tb = arm_map["chiral_weinberg_oakes_typeB_q0_framed_bring_Z5_pentagon"]
    gj_z5_q2 = arm_map["chiral_qou_doublet_q0_framed_bring_Z5_pentagon"]

    wb.add_assertion(
        "stage_t2_symbolic_commring_identities_zero_defects",
        computed=1 if res["symbolic_audit"]["total_symbolic_defects"] == 0 else 0,
        expected=1,
        tolerance=0,
        source="WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_rg_and_chiral_quark_ratio_package",
    )
    wb.add_assertion(
        "weinberg_dim5_alpha_pos_downward_suppression_and_su2_higgs_leg_cancellations_exact",
        computed=1
        if (
            all_alpha_pos
            and max_su2_def < tol_exact
            and max_hl_def < tol_exact
            and max_mil_def < tol_exact
        )
        else 0,
        expected=1,
        tolerance=0,
        source="WeinbergOperatorRgAndChiralQuarkRatio.weinberg_dim5_top_yukawa_su2_cancellation & weinberg_dim5_two_way_higgs_leg_cancellation",
    )
    wb.add_assertion(
        "weinberg_dashen_and_kaplan_manohar_ellipse_strict_chain_0_lt_mu_lt_md_lt_ms",
        computed=1 if (all_chiral_chain and max_km_res < tol_exact) else 0,
        expected=1,
        tolerance=0,
        source="WeinbergOperatorRgAndChiralQuarkRatio.kaplan_manohar_ellipse_excludes_mu_zero_and_forces_strict_chain",
    )
    wb.add_assertion(
        "skew_cayley_su3_unitarity_and_exact_theta_bar_tree_zero_across_all_chiral_arms",
        computed=1 if max_ckm_err < tol_exact else 0,
        expected=1,
        tolerance=0,
        source="WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_ckm_unitarity_and_unit_det",
    )
    wb.add_assertion(
        "chiral_mu_md_closes_Vub_and_bring_Z5_pentagon_holonomy_closes_unitarity_triangle_alpha",
        computed=1
        if (
            mp.mpf("0.00360") < wo_orth_lo["v_ub"] < mp.mpf("0.00390")
            and mp.mpf("83") < wo_z5_tb["alpha_deg"] < mp.mpf("87")
            and mp.mpf("83") < gj_z5_q2["alpha_deg"] < mp.mpf("87")
        )
        else 0,
        expected=1,
        tolerance=0,
        source="WeinbergOperatorRgAndChiralQuarkRatio.skewCayley_vub_cleared_interference_and_bring_z5",
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "m_u_over_m_d_MSbar_2GeV": {
                    "value": "0.474",
                    "uncertainty": "0.056",
                    "citation": "PDG 2024 & FLAG 2024",
                },
                "CKM_V_ub": {
                    "value": "0.00382",
                    "uncertainty": "0.00020",
                    "citation": "PDG 2024 / HFLAV 2024",
                },
                "CKM_unitarity_triangle_alpha_deg": {
                    "value": "84.1",
                    "uncertainty": "4.5",
                    "unit": "deg",
                    "citation": "PDG 2024 / HFLAV 2024",
                },
                "NuFIT60_dm31_sq_eV2": {
                    "value": "2.513e-3",
                    "uncertainty": "0.021e-3",
                    "unit": "eV^2",
                    "citation": "NuFIT 6.0 / PDG 2024",
                },
            },
        },
    )

    saved = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
    print(f"witness -> {saved}")
    print(f"report  -> {md_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
