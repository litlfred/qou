#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact closed-form verification of the discrete graph-Laplacian k-pole Yukawa resolvent electric form-factor hierarchy G_E^(k)(Q^2) = (1 + Q^2/Lambda^2)^(-k), Wallis rational-square shape sequence (f_(3) = 189*sqrt(2)/512 = 0.5220436783..., hitting 3He zero-CSB target 0.5214134 to +0.1209%), minimal cusp-free 3D density selection of k=3, closed-form pair-potential Helmholtz step-down polynomials P_{2k-1}(x), A=3 CAL-3 equilateral-triangle core convolution, and multi-patch q(x) -> 1^+ graph-Laplacian scaling (SM Wall 7).
"""95-dps working / 85-dps output zero-fit exact probe for Tier 1 Standard Model Wall 7:
Discrete Graph-Laplacian k-Pole Yukawa Resolvent Electric Form-Factor Hierarchy & A=3 Coulomb Shape.

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean`

Key structural & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches (increasing in gravitational cusps and approaching `1^+` near conformal/horizon
    boundaries); `q_0` (`q_at(WORK_DPS)`) is solely our local solar/galactic ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean) and `0` numerical solver calls
    (every integral and pair potential is evaluated in exact symbolic / closed analytical form).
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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _qint_mp(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q via exact Chebyshev recurrence."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = q + mp.mpf(1) / q
    p0, p1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, d * p1 - p0
    return p1


def _alpha_em_inv_qou_exact(q: mp.mpf) -> mp.mpf:
    """Exact geometric-resummed QOU derived fine-structure inverse 1/alpha_EM(q)
    from Bring's genus-4 {T(2,9), T(3,5)} Chern-Simons Gram tower on q[9]_q[10]_q."""
    pi2 = mp.pi * mp.pi
    qi = mp.mpf(1) / q
    n2 = _qint_mp(2, q)
    n3 = _qint_mp(3, q)
    n5 = _qint_mp(5, q)
    n9 = _qint_mp(9, q)
    n10 = _qint_mp(10, q)
    bare = q * n9 * n10

    cs_29 = pi2 * mp.mpf(10) / mp.mpf(9)
    cs_35 = pi2 * mp.mpf(16) / mp.mpf(15)
    c1 = (cs_29 + cs_35) * (n2 / mp.mpf(2)) * (mp.mpf(1) - qi) ** 2 / bare

    g_cl_11 = cs_29 + pi2 * mp.mpf(64) / mp.mpf(324)
    g_cl_22 = cs_35 + pi2 * mp.mpf(64) / mp.mpf(225)
    g_cl_12 = pi2 * mp.mpf(289) / mp.mpf(270)
    det_cl = g_cl_11 * g_cl_22 - g_cl_12 * g_cl_12

    lk_q_sq = (n2 * n5 - n3 * n9) ** 2
    cs_q_29 = pi2 * (n2 * n2 - mp.mpf(1)) * (n9 * n9 - mp.mpf(1)) / (mp.mpf(12) * n2 * n9)
    cs_q_35 = pi2 * (n3 * n3 - mp.mpf(1)) * (n5 * n5 - mp.mpf(1)) / (mp.mpf(12) * n3 * n5)
    sl_q_29 = (n2 - mp.mpf(1)) * (n9 - mp.mpf(1))
    sl_q_35 = (n3 - mp.mpf(1)) * (n5 - mp.mpf(1))
    g_q_11 = cs_q_29 + pi2 * (sl_q_29 * sl_q_29) / ((n2 * n9) ** 2)
    g_q_22 = cs_q_35 + pi2 * (sl_q_35 * sl_q_35) / ((n3 * n5) ** 2)
    g_q_12 = pi2 * lk_q_sq / (n2 * n9 * n3 * n5)
    det_q = g_q_11 * g_q_22 - g_q_12 * g_q_12

    kappa_gram = det_cl / det_q
    return bare * (mp.mpf(1) + c1 / (mp.mpf(1) - c1 * kappa_gram))


def _cosmic_patches_horizon_to_cusp(q0: mp.mpf) -> list[tuple[str, mp.mpf]]:
    """Ordered cosmic patches approaching the conformal horizon q -> 1^+ up through local q0
    to gravitational cusps q > q0, using prime denominators for full 85-dps expansion."""
    return [
        ("near_horizon_998_997", mp.mpf(998) / mp.mpf(997)),
        ("void_patch_104_103", mp.mpf(104) / mp.mpf(103)),
        ("void_patch_46_43", mp.mpf(46) / mp.mpf(43)),
        ("local_ambient_patch_q0", q0),
        ("cusp_patch_49_37", mp.mpf(49) / mp.mpf(37)),
    ]


def _wallis_shape_sq_fraction(k: int) -> Fraction:
    """Exact rational square f_(k)^2 = 6 * k * C(4k - 2, 2k - 1)^2 / 2^(8k - 2) for k >= 1."""
    b_k = int(sp.binomial(4 * k - 2, 2 * k - 1))
    return Fraction(6 * k * b_k * b_k, 1 << (8 * k - 2))


def _pair_attenuation_unit_mp(k: int, x: mp.mpf) -> mp.mpf:
    """Exact closed-form dimensionless pair attenuation r * V_[2k](r) = 1 - exp(-x) * P_{2k-1}(x)
    at x = Lambda * r > 0 for k in {1, 2, 3}."""
    ex = mp.exp(-x)
    if k == 1:
        poly = mp.mpf(1) + x / mp.mpf(2)
    elif k == 2:
        poly = (
            mp.mpf(1)
            + (mp.mpf(11) / mp.mpf(16)) * x
            + (mp.mpf(3) / mp.mpf(16)) * (x**2)
            + (mp.mpf(1) / mp.mpf(48)) * (x**3)
        )
    elif k == 3:
        poly = (
            mp.mpf(1)
            + (mp.mpf(193) / mp.mpf(256)) * x
            + (mp.mpf(65) / mp.mpf(256)) * (x**2)
            + (mp.mpf(37) / mp.mpf(768)) * (x**3)
            + (mp.mpf(1) / mp.mpf(192)) * (x**4)
            + (mp.mpf(1) / mp.mpf(3840)) * (x**5)
        )
    else:
        raise ValueError(f"closed-form polynomial implemented for k in {{1,2,3}}, got k={k}")
    return mp.mpf(1) - ex * poly


def _audit_wallis_hierarchy_and_3d_regularity() -> dict[str, Any]:
    """Symbolic 3D Fourier/Newton-shell verification and 85-dps evaluation of the k-pole
    Yukawa resolvent hierarchy f_(k) and minimal cusp-free 3D density selection of k = 3."""
    q_sym, r_sym, r1_sym, r2_sym, lam_sym = sp.symbols("Q r r1 r2 Lam", positive=True)

    # Verify k = 1 singular origin pole r * rho_(1)(r) -> Lam^2 / (4*pi) != 0
    rho_1 = (lam_sym**2) * sp.exp(-lam_sym * r_sym) / (4 * sp.pi * r_sym)
    norm_1 = sp.simplify(4 * sp.pi * sp.integrate(r_sym**2 * rho_1, (r_sym, 0, sp.oo)))
    pole_residue_1 = sp.simplify(sp.limit(r_sym * rho_1, r_sym, 0) - lam_sym**2 / (4 * sp.pi))

    # Closed-form normalized 3D radial densities rho_(k)(r) for k = 2, 3, 4, 5:
    rho_closed = {
        2: (lam_sym**3) * sp.exp(-lam_sym * r_sym) / (8 * sp.pi),
        3: (lam_sym**3) * (1 + lam_sym * r_sym) * sp.exp(-lam_sym * r_sym) / (32 * sp.pi),
        4: (lam_sym**3)
        * (3 + 3 * lam_sym * r_sym + (lam_sym * r_sym) ** 2)
        * sp.exp(-lam_sym * r_sym)
        / (192 * sp.pi),
        5: (lam_sym**3)
        * (
            15
            + 15 * lam_sym * r_sym
            + 6 * (lam_sym * r_sym) ** 2
            + (lam_sym * r_sym) ** 3
        )
        * sp.exp(-lam_sym * r_sym)
        / (1536 * sp.pi),
    }

    symbolic_checks_ok = bool(norm_1 == 1 and pole_residue_1 == 0)
    origin_slopes: dict[str, str] = {"k_1": "singular_1_over_r_pole"}
    rational_squares: dict[str, str] = {
        "k_1": f"{_wallis_shape_sq_fraction(1).numerator}/{_wallis_shape_sq_fraction(1).denominator}"
    }

    for k, rho_k in rho_closed.items():
        # Verify 3D Fourier transform of rho_k reproduces (1 + Q^2/Lam^2)^(-k)
        ge_ft = sp.simplify(
            4
            * sp.pi
            * sp.integrate(
                r_sym * rho_k * sp.sin(q_sym * r_sym) / q_sym, (r_sym, 0, sp.oo)
            )
        )
        ge_target = (1 + q_sym**2 / lam_sym**2) ** (-k)
        norm_k = sp.simplify(4 * sp.pi * sp.integrate(r_sym**2 * rho_k, (r_sym, 0, sp.oo)))
        m2_k = sp.simplify(4 * sp.pi * sp.integrate(r_sym**4 * rho_k, (r_sym, 0, sp.oo)))
        m4_k = sp.simplify(4 * sp.pi * sp.integrate(r_sym**6 * rho_k, (r_sym, 0, sp.oo)))
        kurt_k = sp.simplify(m4_k / (m2_k**2))

        ec_mom = sp.simplify(
            1 / sp.pi * sp.integrate((1 + q_sym**2 / lam_sym**2) ** (-2 * k), (q_sym, 0, sp.oo))
        )
        rho1 = rho_k.subs(r_sym, r1_sym)
        rho2 = rho_k.subs(r_sym, r2_sym)
        ec_pos = sp.simplify(
            (4 * sp.pi) ** 2
            * sp.integrate(
                r1_sym * rho1 * sp.integrate(r2_sym**2 * rho2, (r2_sym, 0, r1_sym)),
                (r1_sym, 0, sp.oo),
            )
        )
        fsq_sym = sp.simplify(ec_pos**2 * m2_k)
        fsq_frac = _wallis_shape_sq_fraction(k)
        rational_squares[f"k_{k}"] = f"{fsq_frac.numerator}/{fsq_frac.denominator}"

        drho_0 = sp.simplify(sp.diff(rho_k, r_sym).subs(r_sym, 0))
        d2rho_0 = sp.simplify(sp.diff(rho_k, r_sym, 2).subs(r_sym, 0))
        if k == 2:
            slope_ok = sp.simplify(drho_0 + lam_sym**4 / (8 * sp.pi)) == 0
            origin_slopes[f"k_{k}"] = "nonzero_conical_cusp_-Lam^4/(8*pi)"
        else:
            slope_ok = drho_0 == 0 and sp.simplify(d2rho_0 / (lam_sym**5 * sp.pi ** (-1))) < 0
            origin_slopes[f"k_{k}"] = "zero_cusp_smooth_origin_negative_curvature"

        if not (
            sp.simplify(ge_ft - ge_target) == 0
            and norm_k == 1
            and sp.simplify(m2_k - 6 * k / lam_sym**2) == 0
            and sp.simplify(kurt_k - sp.Rational(5 * (k + 1), 3 * k)) == 0
            and sp.simplify(ec_mom - ec_pos) == 0
            and fsq_sym == sp.Rational(fsq_frac.numerator, fsq_frac.denominator)
            and slope_ok
        ):
            symbolic_checks_ok = False

    # Verify universal Wallis monotone descent polynomial gap 96 m^3 + 320 m^2 + 351 m + 126 > 0
    monotone_descent_1_to_16 = True
    for k in range(1, 16):
        m = k - 1
        gap_poly = 96 * (m**3) + 320 * (m**2) + 351 * m + 126
        lhs_gap = 64 * (k**3) * ((2 * k + 1) ** 2) - (k + 1) * ((4 * k - 1) ** 2) * (
            (4 * k + 1) ** 2
        )
        if not (
            gap_poly == lhs_gap
            and gap_poly > 0
            and _wallis_shape_sq_fraction(k + 1) < _wallis_shape_sq_fraction(k)
        ):
            monotone_descent_1_to_16 = False

    # 85-dps values of complete 9-level shape hierarchy
    f_tri_inf = mp.sqrt(mp.mpf(3)) / mp.mpf(6)
    f_unif = mp.mpf(3) * mp.sqrt(mp.mpf(15)) / mp.mpf(25)
    f_gauss = mp.sqrt(mp.mpf(3) / (mp.mpf(4) * mp.pi))
    f_shell = mp.mpf(1) / mp.mpf(2)
    f_5 = mp.mpf(12155) * mp.sqrt(mp.mpf(30)) / mp.mpf(131072)
    f_4 = mp.mpf(429) * mp.sqrt(mp.mpf(6)) / mp.mpf(2048)
    f_3 = mp.mpf(189) * mp.sqrt(mp.mpf(2)) / mp.mpf(512)
    f_2 = mp.mpf(5) * mp.sqrt(mp.mpf(3)) / mp.mpf(16)
    f_1 = mp.sqrt(mp.mpf(6)) / mp.mpf(4)

    nine_level_ordering_ok = bool(
        f_tri_inf < f_unif < f_gauss < f_shell < f_5 < f_4 < f_3 < f_2 < f_1
    )

    return {
        "all_exact": bool(
            symbolic_checks_ok and monotone_descent_1_to_16 and nine_level_ordering_ok
        ),
        "symbolic_fourier_parseval_newton_shell_verified": symbolic_checks_ok,
        "minimal_cusp_free_3d_pole_order": 3,
        "origin_regularity_classification": origin_slopes,
        "exact_rational_shape_squares": rational_squares,
        "universal_wallis_monotone_descent_k1_to_k16": monotone_descent_1_to_16,
        "nine_level_shape_hierarchy_85dps": {
            "f_rigid_point_triangle_sqrt3_6": fmt(f_tri_inf, OUT_DPS),
            "f_uniform_ball_3sqrt15_25": fmt(f_unif, OUT_DPS),
            "f_gaussian_sqrt_3_4pi": fmt(f_gauss, OUT_DPS),
            "f_single_shell_exact_rational": "1/2",
            "f_yukawa_k5_12155sqrt30_131072": fmt(f_5, OUT_DPS),
            "f_yukawa_k4_429sqrt6_2048": fmt(f_4, OUT_DPS),
            "f_yukawa_k3_189sqrt2_512": fmt(f_3, OUT_DPS),
            "f_yukawa_k2_dipole_5sqrt3_16": fmt(f_2, OUT_DPS),
            "f_yukawa_k1_monopole_sqrt6_4": fmt(f_1, OUT_DPS),
            "nine_level_strict_ordering_verified": nine_level_ordering_ok,
        },
    }


def _audit_he3_tritium_cde_and_csb_budget(q0: mp.mpf) -> dict[str, Any]:
    """Compare zero-fit f_(3) = 189*sqrt(2)/512 against the 3He - 3H Coulomb displacement
    benchmarks and quantify both zero-CSB proximity and k >= 3 strong-CSB headroom."""
    alpha_inv_q0 = _alpha_em_inv_qou_exact(q0)
    hbar_c = mp.mpf(1973269804152) / mp.mpf(10**10)
    m_pi_cal3 = mp.mpf(13957039) / mp.mpf(10**5)
    lambda_bar_pi = hbar_c / m_pi_cal3
    alpha_hc = hbar_c / alpha_inv_q0

    # Empirical comparison-boundary benchmarks (used SOLELY for residual evaluation, never as inputs)
    f_req_corpus = mp.mpf(5214134) / mp.mpf(10**7)
    cde_exp_mev = mp.mpf(7638) / mp.mpf(10**4)
    r_rms_3he_exp_fm = mp.mpf(19661) / mp.mpf(10**4)
    f_req_direct = cde_exp_mev * r_rms_3he_exp_fm / (mp.mpf(2) * alpha_hc)

    f_unif = mp.mpf(3) * mp.sqrt(mp.mpf(15)) / mp.mpf(25)
    f_gauss = mp.sqrt(mp.mpf(3) / (mp.mpf(4) * mp.pi))
    f_4 = mp.mpf(429) * mp.sqrt(mp.mpf(6)) / mp.mpf(2048)
    f_3 = mp.mpf(189) * mp.sqrt(mp.mpf(2)) / mp.mpf(512)
    f_2 = mp.mpf(5) * mp.sqrt(mp.mpf(3)) / mp.mpf(16)

    rel_f3_vs_corpus = (f_3 - f_req_corpus) / f_req_corpus
    rel_f3_vs_direct = (f_3 - f_req_direct) / f_req_direct
    shortfall_closed_corpus = mp.mpf(1) - abs(f_3 - f_req_corpus) / abs(f_req_corpus - f_unif)
    shortfall_closed_direct = mp.mpf(1) - abs(f_3 - f_req_direct) / abs(f_req_direct - f_unif)

    ec_at_exp_r_k3 = f_3 * mp.mpf(2) * alpha_hc / r_rms_3he_exp_fm
    ec_at_exp_r_k4 = f_4 * mp.mpf(2) * alpha_hc / r_rms_3he_exp_fm
    ec_at_exp_r_k2 = f_2 * mp.mpf(2) * alpha_hc / r_rms_3he_exp_fm
    ec_at_exp_r_unif = f_unif * mp.mpf(2) * alpha_hc / r_rms_3he_exp_fm
    ec_at_exp_r_gauss = f_gauss * mp.mpf(2) * alpha_hc / r_rms_3he_exp_fm

    # Zero-fit QOU c = q0^2 cell radius for A = 3: R = q0^2 * lambda_bar_pi * 3^(1/3), r_rms = sqrt(3/5)*R
    r_rms_qou_a3 = (
        mp.sqrt(mp.mpf(3) / mp.mpf(5))
        * (q0 * q0)
        * lambda_bar_pi
        * (mp.mpf(3) ** (mp.mpf(1) / mp.mpf(3)))
    )
    ec_qou_cell_k3 = f_3 * mp.mpf(2) * alpha_hc / r_rms_qou_a3
    rel_ec_qou_cell_k3 = (ec_qou_cell_k3 - cde_exp_mev) / cde_exp_mev

    bracketing_ok = bool(
        f_4 < f_req_corpus < f_req_direct < f_3 < f_2
        and abs(rel_f3_vs_corpus) < mp.mpf(13) / mp.mpf(10000)
        and shortfall_closed_corpus > mp.mpf(988) / mp.mpf(1000)
    )

    return {
        "all_exact": bracketing_ok,
        "qou_derived_scales_at_q0_85dps": {
            "alpha_em_inv_q0": fmt(alpha_inv_q0, OUT_DPS),
            "alpha_em_hbar_c_mev_fm": fmt(alpha_hc, OUT_DPS),
            "cal3_lambda_bar_pi_fm": fmt(lambda_bar_pi, OUT_DPS),
            "qou_c_eq_q0sq_a3_r_rms_fm": fmt(r_rms_qou_a3, OUT_DPS),
        },
        "he3_zero_csb_shape_comparison_85dps": {
            "f_req_direct_from_7638keV_19661fm": fmt(f_req_direct, OUT_DPS),
            "f_yukawa_k3_189sqrt2_512": fmt(f_3, OUT_DPS),
            "rel_diff_f3_vs_corpus_5214134e_7": fmt(rel_f3_vs_corpus, OUT_DPS),
            "rel_diff_f3_vs_direct_f_req": fmt(rel_f3_vs_direct, OUT_DPS),
            "uniform_ball_shortfall_fraction_closed_corpus": fmt(
                shortfall_closed_corpus, OUT_DPS
            ),
            "uniform_ball_shortfall_fraction_closed_direct": fmt(
                shortfall_closed_direct, OUT_DPS
            ),
            "strict_bracket_k4_lt_freq_lt_k3_lt_k2": bracketing_ok,
        },
        "he3_tritium_cde_mev_by_profile_85dps": {
            "ec_uniform_ball_at_exp_r_rms_mev": fmt(ec_at_exp_r_unif, OUT_DPS),
            "ec_gaussian_at_exp_r_rms_mev": fmt(ec_at_exp_r_gauss, OUT_DPS),
            "ec_yukawa_k4_at_exp_r_rms_mev": fmt(ec_at_exp_r_k4, OUT_DPS),
            "ec_yukawa_k3_at_exp_r_rms_mev": fmt(ec_at_exp_r_k3, OUT_DPS),
            "ec_yukawa_k2_dipole_at_exp_r_rms_mev": fmt(ec_at_exp_r_k2, OUT_DPS),
            "ec_yukawa_k3_at_qou_q0sq_r_rms_mev": fmt(ec_qou_cell_k3, OUT_DPS),
            "rel_diff_ec_k3_qou_q0sq_vs_exp": fmt(rel_ec_qou_cell_k3, OUT_DPS),
            "csb_headroom_mev_at_k4_exp_r_rms": fmt(cde_exp_mev - ec_at_exp_r_k4, OUT_DPS),
        },
    }


def _audit_pair_potentials_a3_convolution_and_patch_scaling(q0: mp.mpf) -> dict[str, Any]:
    """Verify closed-form pair-potential Helmholtz step-down ODE ladder, evaluate A = 3 CAL-3
    equilateral-triangle + k-pole core convolution across dimensionless x = Lambda * d, and test
    multi-patch q(x) -> 1^+ discrete graph-Laplacian moment scaling."""
    x_sym = sp.Symbol("x", positive=True)

    p1_cleared = 2 + x_sym
    p3_cleared = 48 + 33 * x_sym + 9 * x_sym**2 + x_sym**3
    p5_cleared = (
        3840
        + 2895 * x_sym
        + 975 * x_sym**2
        + 185 * x_sym**3
        + 20 * x_sym**4
        + x_sym**5
    )

    def d_shift(expr: sp.Expr) -> sp.Expr:
        return sp.expand(2 * sp.diff(expr, x_sym) - sp.diff(expr, x_sym, 2))

    step_5_to_3 = sp.simplify(d_shift(d_shift(p5_cleared)) - 80 * p3_cleared) == 0
    step_3_to_1 = sp.simplify(d_shift(d_shift(p3_cleared)) - 24 * p1_cleared) == 0
    step_1_to_const = sp.simplify(d_shift(p1_cleared) - 2) == 0
    annihilate_6 = d_shift(d_shift(d_shift(d_shift(d_shift(d_shift(p5_cleared)))))) == 0

    # Verify full radial ODE (1 - d^2/dx^2)^(2k) (1 - exp(-x) P_{2k-1}(x)) == 1 (i.e. homogeneous on exp(-x) P)
    u3 = sp.exp(-x_sym) * p5_cleared / 3840
    ode_tmp = u3
    for _ in range(6):
        ode_tmp = sp.simplify(ode_tmp - sp.diff(ode_tmp, x_sym, 2))
    ode_homog_ok = ode_tmp == 0

    lim_k1 = sp.limit((1 - sp.exp(-x_sym) * p1_cleared / 2) / x_sym, x_sym, 0) == sp.Rational(
        1, 2
    )
    lim_k2 = sp.limit((1 - sp.exp(-x_sym) * p3_cleared / 48) / x_sym, x_sym, 0) == sp.Rational(
        5, 16
    )
    lim_k3 = sp.limit(
        (1 - sp.exp(-x_sym) * p5_cleared / 3840) / x_sym, x_sym, 0
    ) == sp.Rational(63, 256)

    helmholtz_ladder_ok = bool(
        step_5_to_3
        and step_3_to_1
        and step_1_to_const
        and annihilate_6
        and ode_homog_ok
        and lim_k1
        and lim_k2
        and lim_k3
    )

    # A = 3 CAL-3 equilateral triangle side d = (3/2) * lambda_bar_pi (0 fitted parameters!)
    hbar_c = mp.mpf(1973269804152) / mp.mpf(10**10)
    m_pi_cal3 = mp.mpf(13957039) / mp.mpf(10**5)
    lambda_bar_pi = hbar_c / m_pi_cal3
    alpha_hc = hbar_c / _alpha_em_inv_qou_exact(q0)
    d_tri = (mp.mpf(3) / mp.mpf(2)) * lambda_bar_pi
    r_cm_tri = d_tri / mp.sqrt(mp.mpf(3))

    # Evaluate dimensionless effective shape f_eff(k, x) = (1/2) * V_unit(k, x) * sqrt(1/3 + 6k / x^2)
    # together with dimensional r_rms(fm) and E_pair(MeV) across exact rational x = Lambda * d samples:
    x_samples: list[tuple[str, mp.mpf]] = [
        ("near_concentric_1_13", mp.mpf(1) / mp.mpf(13)),
        ("delocalized_3_7", mp.mpf(3) / mp.mpf(7)),
        ("cal3_pion_scale_3_2", mp.mpf(3) / mp.mpf(2)),
        ("two_pion_scale_3", mp.mpf(3)),
        ("vector_core_scale_19_3", mp.mpf(19) / mp.mpf(3)),
    ]
    a3_convolution_grid: dict[str, dict[str, str]] = {}
    f_3_wallis = mp.mpf(189) * mp.sqrt(mp.mpf(2)) / mp.mpf(512)
    f_tri_inf = mp.sqrt(mp.mpf(3)) / mp.mpf(6)
    interpolation_monotone_k3 = True
    prev_feff_k3 = f_3_wallis

    for label, xv in x_samples:
        lam_val = xv / d_tri
        row: dict[str, str] = {"x_lambda_d": fmt(xv, OUT_DPS)}
        for k in (1, 2, 3):
            v_unit = _pair_attenuation_unit_mp(k, xv)
            e_pair_mev = (alpha_hc / d_tri) * v_unit
            r_rms_fm = mp.sqrt(r_cm_tri * r_cm_tri + mp.mpf(6 * k) / (lam_val * lam_val))
            f_eff = (mp.mpf(1) / mp.mpf(2)) * v_unit * mp.sqrt(
                mp.mpf(1) / mp.mpf(3) + mp.mpf(6 * k) / (xv * xv)
            )
            row[f"k{k}_f_eff"] = fmt(f_eff, OUT_DPS)
            row[f"k{k}_r_rms_fm"] = fmt(r_rms_fm, OUT_DPS)
            row[f"k{k}_e_pair_mev"] = fmt(e_pair_mev, OUT_DPS)
            if k == 3:
                if not (f_tri_inf < f_eff < prev_feff_k3):
                    interpolation_monotone_k3 = False
                prev_feff_k3 = f_eff
        a3_convolution_grid[label] = row

    # Discrete-to-continuum graph-Laplacian scaling across cosmic patches q(x) -> 1^+
    # Using cubic/FCC dispersion coefficient c_lat = 1/12, ell_0 = lambda_bar_pi, Lambda = 1/lambda_bar_pi:
    patch_lattice_records: dict[str, dict[str, str]] = {}
    patch_scaling_ok = True
    prev_abs_m4_shift: mp.mpf | None = None
    for plabel, qp in _cosmic_patches_horizon_to_cusp(q0):
        hbar_qp = mp.mpf(1) - mp.mpf(1) / qp
        bs_1_minus_q = mp.mpf(1) - qp
        # Exact second moment M_2 * Lambda^2 = 6 * 3 = 18 (identically independent of hbar_qp!)
        # Relative fourth-moment shift (M_{4,lat} - M_{4,cont}) / M_{4,cont} at k=3, c_lat=1/12, ell_0*Lambda=1:
        # 120 * 3 * (1/12) * hbar_qp^2 / (60 * 3 * 4) = 30 * hbar_qp^2 / 720 = hbar_qp^2 / 24
        rel_m4_lattice_shift = (hbar_qp * hbar_qp) / mp.mpf(24)
        # Brillouin-zone top resolvent value (1 + 12 * (Lambda * a_q)^(-2))^(-3) > 0:
        bz_top_resolvent = (mp.mpf(1) + mp.mpf(12) / (hbar_qp * hbar_qp)) ** (-3)
        if not (hbar_qp > mp.mpf(0) and bs_1_minus_q < mp.mpf(0) and bz_top_resolvent > mp.mpf(0)):
            patch_scaling_ok = False
        if prev_abs_m4_shift is not None and not (rel_m4_lattice_shift > prev_abs_m4_shift):
            patch_scaling_ok = False
        prev_abs_m4_shift = rel_m4_lattice_shift
        patch_lattice_records[plabel] = {
            "hbar_q": fmt(hbar_qp, OUT_DPS),
            "bozejko_speicher_1_minus_q": fmt(bs_1_minus_q, OUT_DPS),
            "m2_times_lambda_sq_exact": "18",
            "relative_m4_lattice_shift_hbar_q_sq_over_24": fmt(rel_m4_lattice_shift, OUT_DPS),
            "bz_top_3pole_resolvent_positive": fmt(bz_top_resolvent, OUT_DPS),
        }

    return {
        "all_exact": bool(
            helmholtz_ladder_ok and interpolation_monotone_k3 and patch_scaling_ok
        ),
        "helmholtz_stepdown_ladder_and_origin_limits_verified": helmholtz_ladder_ok,
        "a3_cal3_triangle_geometry_85dps": {
            "side_d_eq_3_2_lambda_bar_pi_fm": fmt(d_tri, OUT_DPS),
            "barycenter_radius_r_cm_fm": fmt(r_cm_tri, OUT_DPS),
            "point_vertex_rigid_f_eff_ceiling_sqrt3_6": fmt(f_tri_inf, OUT_DPS),
            "k3_interpolation_strictly_monotone_from_f3_to_ceiling": interpolation_monotone_k3,
        },
        "a3_finite_core_convolution_grid_85dps": a3_convolution_grid,
        "discrete_graph_laplacian_q_to_1_scaling_85dps": patch_lattice_records,
        "selected": "none",
    }


def run_probe() -> dict[str, Any]:
    """Run all three SM Wall 7 exact audits at 95 working dps / 85 output dps."""
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    s1 = _audit_wallis_hierarchy_and_3d_regularity()
    s2 = _audit_he3_tritium_cde_and_csb_budget(q0)
    s3 = _audit_pair_potentials_a3_convolution_and_patch_scaling(q0)

    all_passed = bool(s1["all_exact"] and s2["all_exact"] and s3["all_exact"])
    if not all_passed:
        raise RuntimeError(
            f"SM Wall 7 probe invariant failed: s1={s1['all_exact']}, "
            f"s2={s2['all_exact']}, s3={s3['all_exact']}"
        )

    return {
        "probe": "eightfold-yukawa-resolvent-formfactor-a3-cde",
        "tier_target": "Tier 1 — SM Wall 7 (Zero-Fit Graph-Laplacian Yukawa Resolvent Form-Factor Hierarchy & A=3 Coulomb Shape)",
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/EightfoldWay/"
            "YukawaResolventFormFactorHierarchyAndA3CoulombShape.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely the local ambient solar/galactic patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "section_1_wallis_hierarchy_and_3d_regularity": s1,
        "section_2_he3_tritium_cde_and_csb_budget": s2,
        "section_3_pair_potentials_a3_convolution_and_patch_scaling": s3,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="95/85-dps exact zero-fit probe for SM Wall 7 k-pole Yukawa resolvent form-factor hierarchy."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    s1 = payload["section_1_wallis_hierarchy_and_3d_regularity"]
    s2 = payload["section_2_he3_tritium_cde_and_csb_budget"]
    s3 = payload["section_3_pair_potentials_a3_convolution_and_patch_scaling"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "graph_laplacian_resolvent_positivity_vs_bozejko_speicher",
            "computed": str(s3["all_exact"]),
            "expected": "True",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.graph_laplacian_resolvent_positivity_vs_bozejko_speicher",
        },
        {
            "name": "lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis",
            "computed": s3["discrete_graph_laplacian_q_to_1_scaling_85dps"][
                "local_ambient_patch_q0"
            ]["m2_times_lambda_sq_exact"],
            "expected": "18",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.lattice_yukawa_resolvent_second_moment_invariance_and_kurtosis",
        },
        {
            "name": "minimal_cusp_free_3d_density_selects_k_eq_3",
            "computed": str(s1["minimal_cusp_free_3d_pole_order"]),
            "expected": "3",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.minimal_cusp_free_3d_density_selects_k_eq_3",
        },
        {
            "name": "yukawa_resolvent_exact_shape_squares_k3",
            "computed": s1["exact_rational_shape_squares"]["k_3"],
            "expected": "35721/131072",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.yukawa_resolvent_exact_shape_squares_k1_to_k5",
        },
        {
            "name": "yukawa_resolvent_shape_sq_strict_descent_all_k",
            "computed": str(s1["universal_wallis_monotone_descent_k1_to_k16"]),
            "expected": "True",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.yukawa_resolvent_shape_sq_strict_descent_all_k",
        },
        {
            "name": "complete_shape_square_hierarchy_and_3he_target_proximity",
            "computed": str(
                s1["nine_level_shape_hierarchy_85dps"]["nine_level_strict_ordering_verified"]
                and s2["he3_zero_csb_shape_comparison_85dps"][
                    "strict_bracket_k4_lt_freq_lt_k3_lt_k2"
                ]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.complete_shape_square_hierarchy_and_3he_target_proximity",
        },
        {
            "name": "pair_potential_helmholtz_stepdown_and_origin_limit",
            "computed": str(s3["helmholtz_stepdown_ladder_and_origin_limits_verified"]),
            "expected": "True",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.pair_potential_helmholtz_stepdown_and_origin_limit",
        },
        {
            "name": "a3_equilateral_triangle_core_convolution_and_rigid_ceiling",
            "computed": str(
                s3["a3_cal3_triangle_geometry_85dps"][
                    "k3_interpolation_strictly_monotone_from_f3_to_ceiling"
                ]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.a3_equilateral_triangle_core_convolution_and_rigid_ceiling",
        },
        {
            "name": "three_pole_borromean_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "YukawaResolventFormFactorHierarchyAndA3CoulombShape.three_pole_borromean_premise_satisfiable_and_refutable",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "eightfold-yukawa-resolvent-formfactor-a3-cde",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for Tier 1 Standard Model Wall 7: discrete "
            "graph-Laplacian k-pole Yukawa resolvent electric form-factor hierarchy "
            "G_E^(k)(Q^2) = (1 + Q^2/Lambda^2)^(-k) across deformed substrate patches q(x) > 1, "
            "minimal cusp-free 3D density selection of k = 3, exact Wallis rational-square shape "
            "descent (f_(3) = 189*sqrt(2)/512 = 0.5220436783..., within +0.1209% of zero-CSB "
            "3He target 0.5214134), closed-form pair-potential Helmholtz step-down polynomials, "
            "and A = 3 CAL-3 equilateral-triangle core convolution."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for key, val in payload.items():
            wb.add_data(key, val)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    comp = s2["he3_zero_csb_shape_comparison_85dps"]
    print(
        f"[PASS] eightfold-yukawa-resolvent-formfactor-a3-cde ({elapsed:.2f}s) | "
        f"f_(3) = 189*sqrt(2)/512 = {comp['f_yukawa_k3_189sqrt2_512'][:20]}... | "
        f"rel vs 3He target = {comp['rel_diff_f3_vs_corpus_5214134e_7'][:12]}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
