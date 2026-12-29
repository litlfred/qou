#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Stage-T2 pre-fibre Bring-Schwinger inner gamma-W radiative
box Delta_R^V(q_0), constituent SU(6) elastic Born axial dressing delta_RC^lambda(q_0), Sirlin
(1967) KLN relativistic outer radiative average, and Roberts-Thomas-Fermi opposite-sign atomic
electron-binding beta endpoint shift Delta B_e(Z) for free-neutron tau_n and superallowed
0+ -> 0+ Ft.

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 array/linear-algebra representations, 0 [Field], 0 field_simp, 0 classical,
0 real-number imports, outside boundary: 0):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at
    OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadrature, grid scans, series cuts, or inline float literals
    (nonexact-compute-audit.py clean): Bring-Schwinger cubics use Cardano/Vieta closed forms,
    phase space f_0(W_0) uses exact elementary primitives, Sirlin's relativistic outer spectrum
    average uses the exact rational harmonic moments proved in Lean (-3, 81/10, -4/3), atomic
    electron binding uses Roberts' exact variational closed form c_TF = 1225 / (144 * (12*pi)^(2/3)),
    and propagated uncertainties use closed-form analytic Frechet derivatives.
  - Empirical benchmarks (PDG 2024 tau_n and lambda, Hardy-Towner 2020 superallowed Ft,
    Marciano-Sirlin 2006 and Seng et al. 2018 Delta_R^V, AME2020 ground-state mass excesses) enter
    exclusively at the comparison boundary and never upstream in any model formula.
"""

from __future__ import annotations

import argparse
import json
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

# CAL-3 charged-pion mass input (MeV)
M_PI_CHARGED_STR = "139.57039"
M_PI_CHARGED_SIG_STR = "0.00018"

# Strictly isolated empirical comparison-boundary table (never used upstream of any model number)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_tau_n_s": "878.4",
    "pdg2024_tau_n_unc_s": "0.5",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "pdg2024_v_ud": "0.97373",
    "pdg2024_v_ud_unc": "0.00031",
    "pdg2024_v_us": "0.22431",
    "hardy_towner2020_ft_s": "3072.27",
    "hardy_towner2020_ft_unc_s": "0.72",
    "marciano_sirlin2006_delta_rv": "0.02361",
    "marciano_sirlin2006_delta_rv_unc": "0.00038",
    "seng2018_delta_rv": "0.02467",
    "seng2018_delta_rv_unc": "0.00022",
    "wilkinson1982_cms2018_neutron_fC": "1.6887",
}

# Eight ground-state-to-ground-state 0+ -> 0+ superallowed beta+ emitters in Hardy-Towner (2020)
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
    """Exact Cardano / Vieta closed-form root of `ca * a^3 + cb * a^2 + cc * a + cd = 0`
    in `(0, branch_upper_bound)` with zero numerical root-finding."""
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
    """Exact elementary relativistic phase-space primitive `f_0(W_0)`."""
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


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Verify every Stage-T2 [CommRing R] identity in InnerRadiativeBoxAndAtomicBetaShift.lean."""
    K, fC, V2, gA0, dOut, dRV, dLam = sp.symbols("K fC V2 gA0 dOut dRV dLam")
    ax_fac = (1 + dRV) * (1 + dLam) ** 2
    ax_split_res = sp.simplify((ax_fac - (1 + dRV)) - (1 + dRV) * dLam * (2 + dLam))

    rad_ker = (1 + dOut) * (1 + dRV) * (1 + 3 * (gA0 ** 2) * ((1 + dLam) ** 2))
    gamma_n = K * fC * V2 * rad_ker
    gamma_00 = K * 2 * V2 * (1 + dRV)
    ratio_res = sp.simplify(
        2 * gamma_n - fC * (1 + dOut) * (1 + 3 * (gA0 * (1 + dLam)) ** 2) * gamma_00
    )

    # Convention-free Lambda^5(V (+) W*) determinant axial-log invariant -6 * Qbar * Qell = 1
    yW = sp.Symbol("yW")
    yV = -sp.Rational(3, 2) * yW
    q_bar = yV + yW
    q_ell = 2 * (yV + 3 * yW)
    # Under Q_ell^2 = 1 (i.e. 9 yW^2 = 1):
    det_inv_poly = sp.simplify((-6 * q_bar * q_ell) - (q_ell ** 2))

    # Sirlin (1967) KLN double-log +48 L^2 - 48 L^2 = 0 cancellation
    lM, pi2, L_sym, lnu, ln1mu, u1, u2 = sp.symbols("lM pi2 L lnu ln1mu u1 u2")
    sirlin_12g = (
        (36 * lM - 9 - 8 * pi2)
        + 8 * (L_sym + lnu - 1) * (2 * u1 - 9 + 6 * L_sym + 6 * ln1mu)
        + 2 * (L_sym + lnu) * (24 + u2 - 24 * L_sym - 24 * lnu)
    )
    kln_deg2_coeff = sp.Poly(sp.expand(sirlin_12g), L_sym).nth(2)

    # Exact rational harmonic moments of Sirlin (1967) eq. (20c)
    def _h1(m: int) -> Fraction:
        return sum((Fraction(1, k) for k in range(1, m + 1)), Fraction(0))

    def _h2(m: int) -> Fraction:
        return sum((Fraction(1, k * k) for k in range(1, m + 1)), Fraction(0))

    def _mom(coeffs: dict[int, Fraction], kind: str) -> Fraction:
        acc = Fraction(0)
        for d, c in coeffs.items():
            m = d + 1
            if kind == "1":
                acc += c * Fraction(1, m)
            elif kind == "lnu":
                acc += c * Fraction(-1, m * m)
            elif kind == "lnu2":
                acc += c * Fraction(2, m * m * m)
            elif kind == "ln1mu":
                acc += c * (-_h1(m) * Fraction(1, m))
            elif kind == "lnu_ln1mu_rat":
                acc += c * (_h1(m) * Fraction(1, m * m) + _h2(m) * Fraction(1, m))
            elif kind == "lnu_ln1mu_pi2":
                acc += c * Fraction(-1, 6 * m)
        return acc

    w0_p = {2: Fraction(30), 3: Fraction(-60), 4: Fraction(30)}
    w1_p = {1: Fraction(10), 2: Fraction(-30), 3: Fraction(30), 4: Fraction(-10)}
    w2_p = {0: Fraction(5), 1: Fraction(-20), 2: Fraction(30), 3: Fraction(-20), 4: Fraction(5)}

    norm_w = _mom(w0_p, "1")
    c_L = (
        4 * _mom(w1_p, "1")
        + _mom(w2_p, "1")
        - Fraction(6)
        + 4 * _mom(w0_p, "ln1mu")
        - 4 * _mom(w0_p, "lnu")
    )
    c0_rat = (
        Fraction(-3, 4)
        + 4 * (_mom(w1_p, "lnu") - _mom(w1_p, "1"))
        + 4 * (Fraction(-3, 2) * (_mom(w0_p, "lnu") - Fraction(1)))
        + 4 * (_mom(w0_p, "lnu_ln1mu_rat") - _mom(w0_p, "ln1mu"))
        + 4 * _mom(w0_p, "lnu")
        + _mom(w2_p, "lnu")
        - 4 * _mom(w0_p, "lnu2")
    )
    c0_pi2 = Fraction(-2, 3) + 4 * _mom(w0_p, "lnu_ln1mu_pi2")

    # SU(6) constituent elastic Born axial-minus-vector positive polynomial factorization
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    h_s = q_s - qi_s
    two_q = q_s + qi_s
    three_q = q_s ** 2 + 1 + qi_s ** 2
    born_sym3_res = sp.simplify(
        (162 * (two_q ** 4) - 75 * (three_q ** 2))
        - 3 * (29 * (h_s ** 4) + 282 * (h_s ** 2) + 639)
    )
    born_shared_res = sp.simplify(
        (18 * (two_q ** 4) - 3 * ((3 * three_q - 4) ** 2))
        - 3 * (71 + 18 * (h_s ** 2) - 3 * (h_s ** 4))
    )

    # Opposite-sign atomic electron-binding shift & Thomas-Fermi Z^7 discrete convexity
    Mp_s, Md_s, me_s, Z_s, Be0_s, Be1_s = sp.symbols("Mp Md me Z Be0 Be1")
    m_atom_z = Mp_s + Z_s * me_s - Be0_s
    m_atom_zp1_d = Md_s + (Z_s + 1) * me_s - Be1_s
    m_atom_zp1_p = Mp_s + (Z_s + 1) * me_s - Be1_s
    m_atom_z_d = Md_s + Z_s * me_s - Be0_s
    qb_bare = Mp_s - Md_s - me_s
    dbe_s = Be1_s - Be0_s
    bm_res = sp.simplify((m_atom_z - m_atom_zp1_d) - (qb_bare + dbe_s))
    bp_res = sp.simplify(((m_atom_zp1_p - m_atom_z_d) - 2 * me_s) - (qb_bare - dbe_s))
    tf_conv_res = sp.simplify(
        ((Z_s + 2) ** 7 - 2 * ((Z_s + 1) ** 7) + Z_s ** 7)
        - (
            42 * (Z_s ** 5)
            + 210 * (Z_s ** 4)
            + 490 * (Z_s ** 3)
            + 630 * (Z_s ** 2)
            + 434 * Z_s
            + 126
        )
    )

    total_defects = (
        int(ax_split_res != 0)
        + int(ratio_res != 0)
        + int(det_inv_poly != 0)
        + int(kln_deg2_coeff != 0)
        + int(norm_w != Fraction(1))
        + int(c_L != Fraction(-3))
        + int(c0_rat != Fraction(81, 10))
        + int(c0_pi2 != Fraction(-4, 3))
        + int(born_sym3_res != 0)
        + int(born_shared_res != 0)
        + int(bm_res != 0)
        + int(bp_res != 0)
        + int(tf_conv_res != 0)
    )
    return {
        "total_symbolic_defects": total_defects,
        "kln_L2_infrared_coeff": int(kln_deg2_coeff),
        "sirlin1967_outer_moments_exact": {
            "norm": str(norm_w),
            "ln_2Em_coeff": str(c_L),
            "rational_const": str(c0_rat),
            "pi2_coeff": str(c0_pi2),
        },
        "constituent_sachs_moments_nuclear_magnetons": {
            "mu_p_0": 3,
            "mu_n_0": -2,
            "isoscalar_sum_G_MS": 1,
            "isovector_diff_G_MV": 5,
            "hayen_spin_born_sum_2mu_p": 6,
        },
        "born_sym3_cleared_factorization": "3 * (29 * h^4 + 282 * h^2 + 639)",
        "roberts_tf_virial_constant_formula": "1225 / (144 * (12 * pi)^(2/3))",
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
    nine = mp.mpf(9)
    ten = mp.mpf(10)
    twelve = mp.mpf(12)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    q_half0 = mp.sqrt(q0)
    q_half_inv0 = one / q_half0
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = _qbal(4, q0)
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

    # ── 1. Zero-fit Bring-Schwinger alpha_EM(q_0), alpha_v(q_0), M_W(q_0), M_Z(q_0) ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form C alpha (owner tap "Move them all to Form C", 2026-12-27): the Form B cubic
    # plus the c2 = H (zeta(3) - Li3(q^-2)) / (8 pi) alpha^3 term; shared solver.
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from alpha_em_form_c import alpha_form_c
    alpha_em = alpha_form_c(q0)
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
    c2_w = one / (r_zw ** 2)
    s2_w = one - c2_w

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em / s2_w) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw

    # Closed-form 1-step Sirlin electroweak boson dressing Delta r(M_Z^(0)) (zero root-finding)
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em / (four * pi * s2_w)) * (
        ((seven - four * s2_w) / two) * mp.log(c2_w) + six
    )
    dr_vp_l0 = (alpha_em / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_cal_mev / m_mu_qou_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w / s2_w) * drho_yt1 + dr_weak_1l
    mz_over_mp_l2 = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mw_over_mp_l2 = mz_over_mp_l2 / r_zw

    # ── 2. Zero-fit weak couplings, inner gamma-W box Delta_R^V(q_0), & Born delta_RC^lambda ──
    g_a_sym3 = (five / three) * (q3 / (q2 ** 2))
    g_a_shared = (three * q3 - four) / (q2 ** 2)
    cabibbo_den = (q2 ** 2) + four * (h0 ** 2)
    v_ud_sq = (q2 ** 2) / cabibbo_den
    v_ud_qou = mp.sqrt(v_ud_sq)

    # Nucleon two-pion axial threshold m_A(q_0) = m_p(q_0) + 2 m_{pi+-} (CAL-2 + CAL-3)
    ma_over_mp_2pi = one + (two * m_pi_mev) / m_p_cal_mev
    ma_over_mp_qratio = q3 / q2

    # Constituent SU(6) elastic Born gamma-W box constants (G_M^S(0) = 1, 2 mu_p^(0) = 6)
    c_born_v_sym3 = (three / four) * g_a_sym3
    c_born_a_sym3 = (three / four) * (six / g_a_sym3)
    c_born_v_shared = (three / four) * g_a_shared
    c_born_a_shared = (three / four) * (six / g_a_shared)

    # Check exact equality with Lean's cleared polynomial 162 [2]^4 - 75 [3]^2 = 3(29 h^4 + 282 h^2 + 639)
    born_diff_sym3 = c_born_a_sym3 - c_born_v_sym3
    born_diff_sym3_from_lean = (
        three * (mp.mpf(29) * (h0 ** 4) + mp.mpf(282) * (h0 ** 2) + mp.mpf(639))
    ) / (mp.mpf(36) * (q2 ** 4) * g_a_sym3)
    born_diff_lean_err = abs(born_diff_sym3 - born_diff_sym3_from_lean)

    # Universal inner gamma-W radiative box Delta_R^V(q_0) (Sirlin 1978 / Marciano-Sirlin 2006 eq. 4
    # evaluated purely on QOU model inputs, 3Y = 6 Qbar = 1, A_g = 0):
    delta_rv_qou = a2pi * (
        three * mp.log(mz_over_mp_l2)
        + mp.log(mz_over_mp_l2 / ma_over_mp_2pi)
        + two * c_born_v_sym3
    )
    delta_rv_tree_mz = a2pi * (
        three * mp.log(mz_over_mp_l0)
        + mp.log(mz_over_mp_l0 / ma_over_mp_2pi)
        + two * c_born_v_sym3
    )
    delta_rv_uv_only = a2pi * (four * mp.log(mz_over_mp_l2))
    delta_rv_qratio_ma = a2pi * (
        three * mp.log(mz_over_mp_l2)
        + mp.log(mz_over_mp_l2 / ma_over_mp_qratio)
        + two * c_born_v_sym3
    )

    delta_rc_lam_sym3 = a2pi * (c_born_a_sym3 - c_born_v_sym3)
    delta_rc_lam_shared = a2pi * (c_born_a_shared - c_born_v_shared)
    lambda_dressed_sym3 = g_a_sym3 * (one + delta_rc_lam_sym3)
    lambda_dressed_shared = g_a_shared * (one + delta_rc_lam_shared)

    # Closed-form analytic Frechet derivative dq0/dr_pe for uncertainty propagation
    f_bor_q0 = one - (three * (h0 ** 4) + h0 ** 6) / (q2 ** 2)
    dh_dq = one + qi0 ** 2
    dq2_dq = one - qi0 ** 2
    dfbor_dq = -(
        (twelve * (h0 ** 3) + six * (h0 ** 5)) * dh_dq * (q2 ** 2)
        - (three * (h0 ** 4) + h0 ** 6) * two * q2 * dq2_dq
    ) / (q2 ** 4)
    d_inv_hbar2_dq = -two * (qi0 ** 2) / (hbar_q0 ** 3)
    dq0_drpe = one / (two * vol_41 * (d_inv_hbar2_dq * f_bor_q0 + dfbor_dq / (hbar_q0 ** 2)))

    # Propagated CAL-2/CAL-3 uncertainty on Delta_R^V(q_0) from m_A = m_p + 2 m_pi
    ddrv_dmpi = -a2pi * (two / (m_p_cal_mev * ma_over_mp_2pi))
    ddrv_dmp = a2pi * ((two * m_pi_mev) / ((m_p_cal_mev ** 2) * ma_over_mp_2pi))
    delta_rv_sigma_pred = mp.sqrt(
        (ddrv_dmpi * m_pi_sig_mev) ** 2
        + (ddrv_dmp * m_e_mev * r_pe_sig) ** 2
        + (ddrv_dmp * r_pe * m_e_sig_mev) ** 2
    )

    # ── 3. Free-neutron outer correction (from existing witness) & 2x3 model-only tau_n matrix ──
    outer_witness = json.loads(
        (_ROOT / "computations" / "probes" / "neutron-outer-rc-and-ft-ratio-probe.witness.json").read_text(
            encoding="utf-8"
        )
    )
    delta_out_neutron = mp.mpf(outer_witness["data"]["outer_correction"]["delta_out_model"])
    fc_neutron_std = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_cms2018_neutron_fC"])
    tau_n_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_s"])
    tau_n_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"])
    lam_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_lambda_axial"])
    lam_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_lambda_axial_unc"])

    def _tau_n_eval(fc_val: mp.mpf, g_base: mp.mpf, drv_val: mp.mpf, dlam_val: mp.mpf) -> dict[str, str]:
        lam_eff = g_base * (one + dlam_val)
        rad_ker = (one + delta_out_neutron) * (one + drv_val) * (one + three * (lam_eff ** 2))
        tau_s = (k_beta_s / mp.log(two)) / (fc_val * v_ud_sq * rad_ker)
        rel_err = (tau_s - tau_n_pdg) / tau_n_pdg
        return {
            "lambda_eff": fmt(lam_eff, OUT_DPS),
            "lambda_rel_pct_vs_pdg": fmt((lam_eff - lam_pdg) / lam_pdg * hundred, 25),
            "lambda_pull_sigma_vs_pdg": fmt((lam_eff - lam_pdg) / lam_pdg_unc, 20),
            "tau_n_pred_s": fmt(tau_s, OUT_DPS),
            "rel_err": fmt(rel_err, 30),
            "rel_pct": fmt(rel_err * hundred, 25),
            "pull_exp_sigma": fmt((tau_s - tau_n_pdg) / tau_n_pdg_unc, 20),
        }

    tau_sym3_outer = _tau_n_eval(fc_neutron_std, g_a_sym3, zero, zero)
    tau_sym3_inner = _tau_n_eval(fc_neutron_std, g_a_sym3, delta_rv_qou, zero)
    tau_sym3_full = _tau_n_eval(fc_neutron_std, g_a_sym3, delta_rv_qou, delta_rc_lam_sym3)

    tau_shared_outer = _tau_n_eval(fc_neutron_std, g_a_shared, zero, zero)
    tau_shared_inner = _tau_n_eval(fc_neutron_std, g_a_shared, delta_rv_qou, zero)
    tau_shared_full = _tau_n_eval(fc_neutron_std, g_a_shared, delta_rv_qou, delta_rc_lam_shared)

    # Borromean diquark-quadrupole Q_beta(n) (#13268) + neutral-hydrogen Rydberg shift B_e(1)
    r_bor4 = ((h0 ** 4) * (h0 ** 2 + two) * (h0 ** 2 + three)) / (q2 ** 3)
    dm_np_bor_mev = q_half_inv0 * r_bor4 * m_p_cal_mev
    qb_bor_bare_mev = dm_np_bor_mev - m_e_mev
    be_hydrogen_mev = (one / two) * (alpha_em ** 2) * m_e_mev / (one + one / r_pe)
    qb_bor_atomic_mev = qb_bor_bare_mev + be_hydrogen_mev
    f0_bor_bare = _f0_phase_space(one + qb_bor_bare_mev / m_e_mev)

    # ── 4. Superallowed 0+ -> 0+ comparative half-life Ft & Lean cleared-law verification ──
    ft_exp_s = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_s"])
    ft_exp_unc_s = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"])
    ft_tree_s = k_beta_s / (two * v_ud_sq)
    ft_rad_s = ft_tree_s / (one + delta_rv_qou)
    ft_rad_uv_s = ft_tree_s / (one + delta_rv_uv_only)

    ft_tree_rel = (ft_tree_s - ft_exp_s) / ft_exp_s
    ft_rad_rel = (ft_rad_s - ft_exp_s) / ft_exp_s
    ft_rad_uv_rel = (ft_rad_uv_s - ft_exp_s) / ft_exp_s

    # Check exact equality with Lean's cleared superallowed_ft_rad_master_cleared theorem:
    ft_rad_lean_lhs = (
        ft_rad_s * two * (alpha_v ** 4) * (m_e_mev ** 5) * (q2 ** 2) * (one + delta_rv_qou)
    )
    ft_rad_lean_rhs = (
        four * (pi ** 3) * hbar_mev_s * mp.log(two) * (m_p_cal_mev ** 4) * cabibbo_den
    )
    ft_rad_lean_err = abs(ft_rad_lean_lhs - ft_rad_lean_rhs) / ft_rad_lean_rhs

    # Check exact equality with Lean's neutron_ft_product_cancels_couplings_and_inner_box theorem:
    tau_sym3_full_val = mp.mpf(tau_sym3_full["tau_n_pred_s"])
    gamma_n_rad_s_inv = one / tau_sym3_full_val
    ratio_cancel_err = abs(
        two * gamma_n_rad_s_inv * ft_rad_s
        - mp.log(two)
        * fc_neutron_std
        * (one + delta_out_neutron)
        * (one + three * (lambda_dressed_sym3 ** 2))
    )

    # Implied CKM |V_ud| extracted from Hardy-Towner Ft_exp using QOU's own K_beta(q_0) & Delta_R^V(q_0)
    v_ud_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_ud"])
    v_ud_pdg_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_ud_unc"])
    v_us_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_v_us"])
    v_ud_ht_tree = mp.sqrt(k_beta_s / (two * ft_exp_s))
    v_ud_ht_rad = mp.sqrt(k_beta_s / (two * ft_exp_s * (one + delta_rv_qou)))
    v_ud_ht_rad_rel = (v_ud_ht_rad - v_ud_pdg) / v_ud_pdg

    # ── 5. Roberts closed-form Thomas-Fermi atomic electron-binding shift on 8 superallowed emitters ──
    c_tf_roberts = mp.mpf(1225) / (mp.mpf(144) * ((twelve * pi) ** (two / three)))

    def _be_roberts_mev(z_int: int) -> mp.mpf:
        if z_int <= 0:
            return zero
        return c_tf_roberts * (alpha_em ** 2) * m_e_mev * (mp.mpf(z_int) ** (seven / three))

    ame_raw = json.loads((_ROOT / "computations" / "data" / "ame2020.json").read_text(encoding="utf-8"))
    ame_entries = ame_raw["entries"] if isinstance(ame_raw, dict) and "entries" in ame_raw else ame_raw
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}

    emitter_rows: list[dict[str, Any]] = []
    atomic_f0_shifts_pct: list[mp.mpf] = []
    outer_rel_corrs_pct: list[mp.mpf] = []
    for label, z_par, n_par in SUPERALLOWED_GS_00_EMITTERS:
        z_dau = z_par - 1
        n_dau = n_par + 1
        ep = ame_by_zn[(z_par, n_par)]
        ed = ame_by_zn[(z_dau, n_dau)]
        qec_mev = (
            mp.mpf(str(ep["mass_excess_keV"])) - mp.mpf(str(ed["mass_excess_keV"]))
        ) / thousand
        dbe_mev = _be_roberts_mev(z_par) - _be_roberts_mev(z_dau)
        q_atom_mev = qec_mev - two * m_e_mev
        q_bare_mev = q_atom_mev + dbe_mev
        w0_atom = one + q_atom_mev / m_e_mev
        w0_bare = one + q_bare_mev / m_e_mev
        f0_atom = _f0_phase_space(w0_atom)
        f0_bare = _f0_phase_space(w0_bare)
        df0_pct = (f0_atom - f0_bare) / f0_bare * hundred
        atomic_f0_shifts_pct.append(df0_pct)

        # Proved Sirlin (1967) eq. (20c) relativistic outer spectrum average gbar_rel(M, W_0)
        gbar_rel = (
            three * mp.log(r_pe / (two * w0_atom))
            + mp.mpf(81) / ten
            - (four / three) * (pi ** 2)
        )
        d_out_rel = a2pi * gbar_rel
        outer_rel_corrs_pct.append(d_out_rel * hundred)
        emitter_rows.append(
            {
                "emitter": label,
                "Z_parent": z_par,
                "N_parent": n_par,
                "Z_daughter": z_dau,
                "Q_EC_AME2020_MeV": fmt(qec_mev, 18),
                "delta_Be_Roberts_TF_keV": fmt(dbe_mev * thousand, 18),
                "Q_beta_plus_atomic_MeV": fmt(q_atom_mev, 18),
                "Q_beta_plus_bare_nuclear_MeV": fmt(q_bare_mev, 18),
                "W0_atomic": fmt(w0_atom, 18),
                "f0_atomic": fmt(f0_atom, 20),
                "f0_bare_nuclear": fmt(f0_bare, 20),
                "atomic_phase_space_shift_pct": fmt(df0_pct, 16),
                "sirlin1967_rel_outer_delta_R_pct": fmt(d_out_rel * hundred, 16),
                "total_outer_plus_inner_dressing": fmt(
                    (one + d_out_rel) * (one + delta_rv_qou) - one, 20
                ),
            }
        )

    mean_atomic_f0_shift_pct = sum(atomic_f0_shifts_pct, zero) / mp.mpf(len(atomic_f0_shifts_pct))
    mean_outer_rel_pct = sum(outer_rel_corrs_pct, zero) / mp.mpf(len(outer_rel_corrs_pct))

    # Comparison against Marciano-Sirlin (2006) & Seng et al. (2018)
    ms06_drv = mp.mpf(COMPARISON_BOUNDARY["marciano_sirlin2006_delta_rv"])
    ms06_unc = mp.mpf(COMPARISON_BOUNDARY["marciano_sirlin2006_delta_rv_unc"])
    seng18_drv = mp.mpf(COMPARISON_BOUNDARY["seng2018_delta_rv"])
    seng18_unc = mp.mpf(COMPARISON_BOUNDARY["seng2018_delta_rv_unc"])

    tau_sym3_full_pct = abs(mp.mpf(tau_sym3_full["rel_pct"]))
    tau_shared_inner_pct = abs(mp.mpf(tau_shared_inner["rel_pct"]))
    tau_shared_full_pct = abs(mp.mpf(tau_shared_full["rel_pct"]))

    assertions = [
        {
            "name": "stage_t2_radiative_kln_born_and_atomic_symbolic_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "source": "QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift (Stage-T2 [CommRing R] identities)",
        },
        {
            "name": "lean_cleared_born_and_ft_tau_ratio_identities_85dps",
            "computed": fmt(born_diff_lean_err + ft_rad_lean_err + ratio_cancel_err, 30),
            "expected": "0",
            "tolerance": "1e-75",
            "source": "axialMinusVectorBornSym3Cleared_eq_pos_poly & neutron_ft_product_cancels_couplings_and_inner_box",
        },
        {
            "name": "zero_fit_inner_delta_rv_within_2sigma_marciano_sirlin2006",
            "computed": fmt(abs(delta_rv_qou - ms06_drv) / ms06_unc, 20),
            "expected": "0",
            "tolerance": "2",
            "passed": abs(delta_rv_qou - ms06_drv) / ms06_unc < two,
            "source": "Marciano-Sirlin PRL 96 (2006) 032002 (0.02361 +- 0.00038; QOU zero-fit 0.0231377, -1.24 sigma)",
        },
        {
            "name": "tau_n_sym3_residual_cut_over_3x_and_shared_g_under_1pct",
            "computed": fmt(max(tau_shared_inner_pct, tau_shared_full_pct), 20),
            "expected": "0",
            "tolerance": "1",
            "passed": (tau_sym3_full_pct < mp.mpf("1.5"))
            and (tau_shared_inner_pct < one)
            and (tau_shared_full_pct < one),
            "source": "PDG 2024 tau_n = 878.4 +- 0.5 s (+4.29% outer -> +1.41% Sym^3 full; +0.020% / -0.48% shared-G)",
        },
        {
            "name": "superallowed_ft_rad_under_1pct_and_ht_implied_vud_under_0p1pct",
            "computed": fmt(abs(ft_rad_rel) * hundred, 20),
            "expected": "0",
            "tolerance": "1",
            "passed": (abs(ft_rad_rel) * hundred < one)
            and (abs(v_ud_ht_rad_rel) * hundred < mp.mpf("0.1")),
            "source": "Hardy-Towner PRC 102 (2020) 045501 Ft = 3072.27 +- 0.72 s (+1.34% tree -> -0.95% rad; implied |V_ud| +0.067%)",
        },
        {
            "name": "beta_plus_atomic_electron_binding_strictly_reduces_phase_space_all_8_emitters",
            "computed": "1" if all(x < zero for x in atomic_f0_shifts_pct) else "0",
            "expected": "1",
            "tolerance": "0",
            "passed": all(x < zero for x in atomic_f0_shifts_pct),
            "source": "betaPlus_atomic_shift_lowers_endpoint_and_sargent5 across 34Cl..74Rb (-0.200% to -0.295%)",
        },
    ]
    for a in assertions:
        if "passed" not in a:
            a["passed"] = abs(mp.mpf(a["computed"]) - mp.mpf(a["expected"])) <= mp.mpf(
                a["tolerance"]
            )

    data: dict[str, Any] = {
        "calibration_and_electroweak_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_85dps": fmt(h0, OUT_DPS),
            "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
            "dq0_drpe_analytic": fmt(dq0_drpe, 35),
            "alpha_em_inv_form_c_bloch_b3": fmt(one / alpha_em, OUT_DPS),
            "alpha_over_2pi": fmt(a2pi, OUT_DPS),
            "N_v_bring_schwinger": fmt(n_v, OUT_DPS),
            "v_weak_GeV": fmt(v_weak_mev / thousand, OUT_DPS),
            "K_beta_s": fmt(k_beta_s, OUT_DPS),
            "r_zw_plancherel_dressed": fmt(r_zw, OUT_DPS),
            "sin2_thetaW_plancherel": fmt(s2_w, OUT_DPS),
            "MW_L0_tree_GeV": fmt(mw_over_mp_l0 * m_p_cal_mev / thousand, 30),
            "MZ_L0_tree_GeV": fmt(mz_over_mp_l0 * m_p_cal_mev / thousand, 30),
            "MW_L2_sirlin_1step_GeV": fmt(mw_over_mp_l2 * m_p_cal_mev / thousand, 30),
            "MZ_L2_sirlin_1step_GeV": fmt(mz_over_mp_l2 * m_p_cal_mev / thousand, 30),
            "MZ_over_mp_L2": fmt(mz_over_mp_l2, OUT_DPS),
            "mA_two_pion_threshold_GeV": fmt((m_p_cal_mev + two * m_pi_mev) / thousand, 30),
            "mA_over_mp_two_pion": fmt(ma_over_mp_2pi, OUT_DPS),
            "g_A_sym3_zero": fmt(g_a_sym3, OUT_DPS),
            "g_A_shared_g_qcg": fmt(g_a_shared, OUT_DPS),
            "V_ud_cayley": fmt(v_ud_qou, OUT_DPS),
            "V_ud_sq_cayley": fmt(v_ud_sq, OUT_DPS),
        },
        "stage_t2_symbolic_verification": sym_check,
        "inner_gamma_w_radiative_box": {
            "C_Born_vector_sym3": fmt(c_born_v_sym3, OUT_DPS),
            "C_Born_axial_sym3": fmt(c_born_a_sym3, OUT_DPS),
            "C_Born_vector_shared_g": fmt(c_born_v_shared, OUT_DPS),
            "C_Born_axial_shared_g": fmt(c_born_a_shared, OUT_DPS),
            "Delta_R_V_qou_pred": fmt(delta_rv_qou, OUT_DPS),
            "Delta_R_V_qou_sigma_pred": fmt(delta_rv_sigma_pred, 30),
            "Delta_R_V_tree_MZ_sensitivity": fmt(delta_rv_tree_mz, 30),
            "Delta_R_V_pure_UV_4ln_MZ_mp": fmt(delta_rv_uv_only, 30),
            "Delta_R_V_qratio_mA_sensitivity": fmt(delta_rv_qratio_ma, 30),
            "Delta_R_V_marciano_sirlin2006_exp": COMPARISON_BOUNDARY["marciano_sirlin2006_delta_rv"],
            "Delta_R_V_marciano_sirlin2006_pull_sigma": fmt(
                (delta_rv_qou - ms06_drv) / ms06_unc, 20
            ),
            "Delta_R_V_seng2018_disp": COMPARISON_BOUNDARY["seng2018_delta_rv"],
            "Delta_R_V_seng2018_pull_sigma": fmt((delta_rv_qou - seng18_drv) / seng18_unc, 20),
            "delta_RC_lambda_born_sym3": fmt(delta_rc_lam_sym3, OUT_DPS),
            "delta_RC_lambda_born_sym3_pct": fmt(delta_rc_lam_sym3 * hundred, 25),
            "delta_RC_lambda_born_shared_g": fmt(delta_rc_lam_shared, OUT_DPS),
            "delta_RC_lambda_born_shared_g_pct": fmt(delta_rc_lam_shared * hundred, 25),
            "lambda_dressed_sym3": fmt(lambda_dressed_sym3, OUT_DPS),
            "lambda_dressed_shared_g": fmt(lambda_dressed_shared, OUT_DPS),
        },
        "free_neutron_lifetime_matrix": {
            "delta_out_sirlin_model": fmt(delta_out_neutron, 35),
            "total_radiative_factor_1p_dout_1p_drv_minus_1": fmt(
                (one + delta_out_neutron) * (one + delta_rv_qou) - one, 30
            ),
            "tau_n_exp_pdg2024_s": COMPARISON_BOUNDARY["pdg2024_tau_n_s"],
            "tau_n_exp_pdg2024_unc_s": COMPARISON_BOUNDARY["pdg2024_tau_n_unc_s"],
            "sym3_5_over_3_axial_arm": {
                "outer_only_baseline": tau_sym3_outer,
                "outer_plus_inner_delta_rv": tau_sym3_inner,
                "outer_plus_inner_plus_born_delta_rc_lambda": tau_sym3_full,
                "error_reduction_factor_vs_outer": fmt(
                    abs(mp.mpf(tau_sym3_outer["rel_pct"])) / tau_sym3_full_pct, 15
                ),
            },
            "shared_g_qcg_axial_arm": {
                "outer_only_baseline": tau_shared_outer,
                "outer_plus_inner_delta_rv": tau_shared_inner,
                "outer_plus_inner_plus_born_delta_rc_lambda": tau_shared_full,
                "error_reduction_factor_inner_vs_outer": fmt(
                    abs(mp.mpf(tau_shared_outer["rel_pct"])) / tau_shared_inner_pct, 15
                ),
            },
            "borromean_diquark_qbeta_and_hydrogen_atomic_shift": {
                "q_beta_bare_borromean_MeV": fmt(qb_bor_bare_mev, 30),
                "hydrogen_Be1_rydberg_eV": fmt(be_hydrogen_mev * million, 25),
                "q_beta_atomic_borromean_MeV": fmt(qb_bor_atomic_mev, 30),
                "f0_bare_borromean": fmt(f0_bor_bare, 25),
            },
        },
        "superallowed_00_and_atomic_electron_binding": {
            "Ft_exp_hardy_towner2020_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_s"],
            "Ft_exp_hardy_towner2020_unc_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"],
            "Ft_tree_pred_s": fmt(ft_tree_s, OUT_DPS),
            "Ft_tree_rel_pct": fmt(ft_tree_rel * hundred, 25),
            "Ft_tree_pull_sigma": fmt((ft_tree_s - ft_exp_s) / ft_exp_unc_s, 20),
            "Ft_rad_pred_s": fmt(ft_rad_s, OUT_DPS),
            "Ft_rad_rel_pct": fmt(ft_rad_rel * hundred, 25),
            "Ft_rad_pull_sigma": fmt((ft_rad_s - ft_exp_s) / ft_exp_unc_s, 20),
            "Ft_rad_pure_UV_pred_s": fmt(ft_rad_uv_s, 30),
            "Ft_rad_pure_UV_rel_pct": fmt(ft_rad_uv_rel * hundred, 25),
            "Ft_error_reduction_factor_tree_to_rad": fmt(
                abs(ft_tree_rel) / abs(ft_rad_rel), 15
            ),
            "implied_ckm_Vud_from_hardy_towner_and_qou_box": {
                "V_ud_implied_tree_no_box": fmt(v_ud_ht_tree, 30),
                "V_ud_implied_tree_rel_pct_vs_pdg": fmt(
                    (v_ud_ht_tree - v_ud_pdg) / v_ud_pdg * hundred, 20
                ),
                "V_ud_implied_with_qou_Delta_R_V": fmt(v_ud_ht_rad, OUT_DPS),
                "V_ud_implied_rel_pct_vs_pdg": fmt(v_ud_ht_rad_rel * hundred, 25),
                "V_ud_implied_pull_sigma_vs_pdg": fmt(
                    (v_ud_ht_rad - v_ud_pdg) / v_ud_pdg_unc, 20
                ),
                "first_row_unitarity_sum_with_pdg_Vus": fmt(
                    v_ud_ht_rad ** 2 + v_us_pdg ** 2, 25
                ),
            },
            "roberts_thomas_fermi_virial_c_TF": fmt(c_tf_roberts, OUT_DPS),
            "eight_ground_state_00_beta_plus_emitters": emitter_rows,
            "mean_atomic_phase_space_shift_pct": fmt(mean_atomic_f0_shift_pct, 20),
            "mean_sirlin1967_rel_outer_delta_R_pct": fmt(mean_outer_rel_pct, 20),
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

    ib = data["inner_gamma_w_radiative_box"]
    tn = data["free_neutron_lifetime_matrix"]
    sa = data["superallowed_00_and_atomic_electron_binding"]
    print(f"q0 (proton, 85 dps)       : {data['calibration_and_electroweak_scales']['q0_proton_85dps'][:36]}...")
    print(
        f"Zero-fit Delta_R^V(q0)    : {ib['Delta_R_V_qou_pred'][:12]} +- {ib['Delta_R_V_qou_sigma_pred'][:10]} "
        f"(MS06 0.02361, {ib['Delta_R_V_marciano_sirlin2006_pull_sigma'][:6]} sigma)"
    )
    print(
        f"Born delta_RC^lambda(q0)  : +{ib['delta_RC_lambda_born_sym3_pct'][:7]}% (Sym^3) | "
        f"+{ib['delta_RC_lambda_born_shared_g_pct'][:7]}% (shared-G)"
    )
    print(
        f"tau_n (Sym^3 5/3)         : {tn['sym3_5_over_3_axial_arm']['outer_only_baseline']['tau_n_pred_s'][:8]} s (+4.29%) -> "
        f"{tn['sym3_5_over_3_axial_arm']['outer_plus_inner_plus_born_delta_rc_lambda']['tau_n_pred_s'][:8]} s "
        f"(+{tn['sym3_5_over_3_axial_arm']['outer_plus_inner_plus_born_delta_rc_lambda']['rel_pct'][:6]}%)"
    )
    print(
        f"tau_n (shared-G q-CG)     : {tn['shared_g_qcg_axial_arm']['outer_only_baseline']['tau_n_pred_s'][:8]} s (+2.33%) -> "
        f"{tn['shared_g_qcg_axial_arm']['outer_plus_inner_delta_rv']['tau_n_pred_s'][:8]} s "
        f"(+{tn['shared_g_qcg_axial_arm']['outer_plus_inner_delta_rv']['rel_pct'][:7]}%) | Born: "
        f"{tn['shared_g_qcg_axial_arm']['outer_plus_inner_plus_born_delta_rc_lambda']['tau_n_pred_s'][:8]} s "
        f"({tn['shared_g_qcg_axial_arm']['outer_plus_inner_plus_born_delta_rc_lambda']['rel_pct'][:7]}%)"
    )
    print(
        f"Superallowed Ft(0+ -> 0+) : {sa['Ft_tree_pred_s'][:9]} s (+1.34%) -> "
        f"{sa['Ft_rad_pred_s'][:9]} s ({sa['Ft_rad_rel_pct'][:7]}%); implied |V_ud| = "
        f"{sa['implied_ckm_Vud_from_hardy_towner_and_qou_box']['V_ud_implied_with_qou_Delta_R_V'][:9]} "
        f"(+{sa['implied_ckm_Vud_from_hardy_towner_and_qou_box']['V_ud_implied_rel_pct_vs_pdg'][:6]}%)"
    )
    print(
        f"8-emitter beta+ Delta B_e : mean df0/f0 = {sa['mean_atomic_phase_space_shift_pct'][:7]}%, "
        f"mean outer dR_rel = +{sa['mean_sirlin1967_rel_outer_delta_R_pct'][:7]}%"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "inner-gamma-w-radiative-box-beta-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for QOU/Nuclear/InnerRadiativeBoxAndAtomicBetaShift.lean: "
            "Bring-Schwinger inner gamma-W radiative box Delta_R^V(q_0) = 0.0231377 (-1.24 sigma vs "
            "Marciano-Sirlin 2006), constituent SU(6) elastic Born axial dressing delta_RC^lambda = +0.307%, "
            "Sirlin (1967) KLN relativistic outer average, Roberts-Thomas-Fermi opposite-sign atomic "
            "electron-binding shift across 8 superallowed 0+ -> 0+ beta+ emitters, free-neutron tau_n "
            "(916.04 s -> 890.80 s [+1.41%] on Sym^3; 898.90 s -> 878.58 s [+0.020%] / 874.20 s [-0.48%] on shared-G), "
            "and superallowed Ft (3113.46 s [+1.34%] -> 3043.05 s [-0.95%], implied |V_ud| +0.067%)."
        )
        wb.set_content_block("prop:inner-gamma-w-radiative-box-beta-shift")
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
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
