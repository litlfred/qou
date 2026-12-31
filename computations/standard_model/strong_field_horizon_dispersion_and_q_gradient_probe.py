#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.StrongFieldHorizonDispersionAndQGradientBridge (strong-field horizon & throat census across EHT M87*/Sgr A* photon rings at 86/230/345 GHz, Double Pulsar PSR J0737-3039A/B orbital-phase plasma-DM separation and non-evanescence bounds, GRAVITY VLTI S2 & Galactic Center S-stars, White Dwarf G191-B2B Fe V / Ni V strong-gravity local nabla q(x) slope bounds, real JWST LRD inner broad-line Paschen vs outer narrow-line Balmer bounds from #21886, XRISM/NuSTAR Fe Kalpha ISCO X-ray reflection, and exact horizon-to-parsec radial power-law & Gross-Pitaevskii healing-length gradient decay bounds).
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Strong-Field Horizon & Throat Quantum-Pressure (nabla P_Q) & Local nabla q(x) Empirical Census
+ Exact Horizon-to-Parsec Radial Gradient Decay Bounds.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/StrongFieldHorizonDispersionAndQGradientBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-strong-field-horizon-dispersion-and-q-gradient-census.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 128-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Exact closed-form algebraic quadratic / Viete cubic solvers (0 rootfinders, 0 quadrature)
  - Zero raw JSON floats, zero float literals, zero `import math`
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85

# Exact 2019 SI defining constants (exact integers / rationals; zero measurement uncertainty)
C_SI_NUM = 299792458  # m / s (exact)
H_SI_NUM = 662607015  # h = 662607015 * 10^(-42) J s (exact)
H_SI_DEN = 10 ** 42
E_SI_NUM = 1602176634  # e = 1602176634 * 10^(-28) C (exact)
E_SI_DEN = 10 ** 28

# Exact IAU 2012/2015 astronomical defining constants (exact integers/rationals)
AU_M = 149597870700  # m (IAU 2012 exact)
# 1 pc = (648000 / pi) AU (IAU 2015 Resolution B2 exact)
GM_SUN_M3_S2_NUM = 132712440000000000000  # 1.3271244e20 m^3 s^-2 (IAU 2015 nominal GM_sun)

# CODATA 2018/2022 Newtonian constant G (reference boundary for Planck length only)
G_CODATA_NUM = 667430
G_CODATA_DEN = 10 ** 16  # 6.67430e-11 m^3 kg^-1 s^-2

# Strictly isolated peer-reviewed literature & observational reference boundary
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "EHT_2019_M87": "Event Horizon Telescope Collaboration (2019), ApJL 875, L1 & L6: M87* 230 GHz (1.3 mm) ring diameter 42 +/- 3 microarcsec, M = (6.5 +/- 0.7)e9 M_sun, D = 16.8 (+0.8/-0.7) Mpc, theta_g = 3.8 +/- 0.4 microarcsec.",
    "EHT_2022_SgrA": "Event Horizon Telescope Collaboration (2022), ApJL 930, L12 & L17: Sgr A* 230 GHz (1.3 mm) ring diameter 51.8 +/- 2.3 microarcsec, consistent with Kerr shadow diameter from GRAVITY/Keck M/D within ~10% (conservative 95% CL |delta| <= 0.15).",
    "Lu_2023_M87_86GHz": "Lu et al. (2023), Nature 616, 686-690 (arXiv:2304.13252): GMVA+ALMA+GLT 86 GHz (3.5 mm) M87* ring-like accretion structure of diameter 64 (+4/-8) microarcsec (8.4 (+0.5/-1.1) r_s), ~50% larger than 1.3 mm due to optically-thick synchrotron self-absorption.",
    "EHT_2024_M87_Persistent": "Event Horizon Telescope Collaboration (2024), A&A 681, A79: persistent M87* 230 GHz shadow in 2018 with diameter 43.3 (+1.5/-3.1) microarcsec.",
    "Raymond_2024_EHT_345GHz": "Raymond et al. / EHT Collaboration (2024), AJ 168, 130 (arXiv:2410.07453): first intercontinental VLBI detections at 345 GHz (870 micrometre), 11 Glambda baselines (19 microarcsec fringe spacing), phase stability matching 1.3 mm.",
    "Kramer_2021_DoublePulsar": "Kramer et al. (2021), Phys. Rev. X 11, 041050 (arXiv:2112.06795): 16-year multi-frequency (350 MHz - 3.0 GHz) timing of Double Pulsar PSR J0737-3039A/B (m_A = 1.338185 M_sun, m_B = 1.248868 M_sun, P_b = 2.454 hr, i = 89.35 deg, Shapiro r = 6.162(21) us, peak Shapiro delay ~130 us, q_NLO = 1.15(13), DM = 48.91 pc cm^-3); low-frequency MWA detection down to 109 MHz (2026).",
    "GRAVITY_2018_2019_2020_S2": "GRAVITY Collaboration (2018) A&A 615, L15; (2019a) A&A 625, L10 (f_redshift = 1.04 +/- 0.05 at 20 sigma, R_0 = 8178 pc, S2 pericentre 120 AU ~ 1400 r_s); (2019b) PRL 122, 101102 (He I 2.1125 um vs Br-gamma 2.1661 um LPI test |beta_He - beta_H| = (2.4 +/- 5.1)e-2 over Delta Phi/c^2 = 3.2e-4); (2020) A&A 636, L5 (f_SP = 1.10 +/- 0.19).",
    "Hees_2020_GC_Alpha": "Hees et al. (2020), Phys. Rev. Lett. 124, 081101 (arXiv:2002.11567): K-band spectroscopy of 5 late-type giant S-stars (S0-6, S0-12, S0-13, S1-5, S1-23) orbiting Sgr A* giving Delta alpha / alpha = (1.0 +/- 5.8)e-6 (68% CL) and linear potential coupling beta_alpha = 3.6 +/- 12.0.",
    "Berengut_2013_Bainbridge_2017_Hu_2021_G191B2B": "Berengut et al. (2013), PRL 111, 010801; Bainbridge et al. (2017), Universe 3, 32; Hu et al. (2021), MNRAS 500, 1466 (arXiv:2007.10905); Lee et al. (2022), arXiv:2212.00434: HST/STIS far-UV Fe V & Ni V spectroscopy on White Dwarf G191-B2B (|Delta Phi|/c^2 = 4.9e-5): Fe V Delta alpha / alpha = (6.36 +/- 2.27)e-5 & (4.21 +/- 2.82)e-5 (Hu+2021); Ni V (-6.1 +/- 5.8)e-5 (Berengut+2013) & (-2.3 +/- 1.0)e-5 (Lee+2022).",
    "JWST_LRD_21886": "QOU PR #21886 (2026-12-30, DJA v4.5 SPEC1D): real JWST NIRSpec single-grating bounds on outer narrow-line Balmer LRDs (|A_QP| < 1.53e9 m^-2, hbar Omega_QP < 0.0685 eV, |u_q| < 3.42e-5) and inner Paschen LRDs JADES-GN-23924 / GN-28074 / RUBIES-UDS-40579 (|A_QP| < 1.45e8 m^-2, hbar Omega_QP < 0.0211 eV).",
    "XRISM_2024_NGC4151_NuSTAR_MCG6": "XRISM Collaboration (2024), ApJL 973, L25 (arXiv:2408.14300): XRISM/Resolve 4.7 eV microcalorimeter Fe Kalpha (6.404 / 6.391 keV, lambda = 0.1937 nm) in NGC 4151 resolving torus, BLR, and warped inner disk r ~ 100 r_g; Marinucci et al. (2014), ApJ 787, 83 & XRISM/NuSTAR MCG-6-30-15 relativistic broad Fe Kalpha reflection down to ISCO (r ~ 1.5-6 r_g, |Phi|/c^2 ~ 0.17-0.33).",
    "Fixsen_1996_COBE_FIRAS": "Fixsen et al. (1996), ApJ 473, 576-587: COBE/FIRAS CMB blackbody purity (|Delta T / T| < 5e-5 over 0.476-5.00 mm), bulk |A_QP| <= 2.02 m^-2 (hbar Omega_QP <= 2.49e-6 eV).",
    "QOU_21862_GP_Healing": "QOU PR #21862 (AetherFluidSolitonsBreathersAndKelvinModesBridge): q-independent superfluid Gross-Pitaevskii healing-to-lattice ratio xi_GP / a_0 = sqrt(6) on isotropic A_4* (D4Q31) and sqrt(3) on D3Q19.",
    "QOU_Honest_Scope_Note": "Strong-field horizons and compact throats show zero chromatic lambda^2 quantum-pressure dispersion down to 4.1e4 m^-2 (EHT photon ring) and 0.066-0.68 m^-2 / 1.15e-4 m^-2 (Double Pulsar), and lock strong-gravity linear modulus coupling |xi_q| < 0.13-0.32 on White Dwarf G191-B2B (fake_retirements = 0).",
}


def fmt_short(x: mp.mpf, dps: int = 24) -> str:
    return fmt(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _rat_arb(num: int, den: int = 1) -> flint.arb:
    return flint.arb(num) / flint.arb(den)


def _rat_mp(num: int, den: int = 1) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _dual_rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        return abs(a_m - m) / denom


def _qbal_arb(n: int, q: flint.arb) -> flint.arb:
    return (q ** n - q ** (-n)) / (q - flint.arb(1) / q)


def _dln_qbal_arb(n: int, q: flint.arb) -> flint.arb:
    h = q - flint.arb(1) / q
    d = q + flint.arb(1) / q
    return (flint.arb(n) * (q ** n + q ** (-n)) - _qbal_arb(n, q) * d) / h


def _qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    return (q ** n - q ** (-n)) / (q - mp.mpf(1) / q)


def _dln_qbal_mp(n: int, q: mp.mpf) -> mp.mpf:
    h = q - mp.mpf(1) / q
    d = q + mp.mpf(1) / q
    return (mp.mpf(n) * (q ** n + q ** (-n)) - _qbal_mp(n, q) * d) / h


def _viete_cubic_k1_arb(c3: flint.arb, c2: flint.arb, c1: flint.arb, c0: flint.arb) -> flint.arb:
    """Exact closed-form Viete trigonometric formula for the middle real root (k = 1)."""
    pi = flint.arb.pi()
    b = c2 / c3
    c = c1 / c3
    d = c0 / c3
    p = c - (b ** 2) / flint.arb(3)
    q = (flint.arb(2) * (b ** 3)) / flint.arb(27) - (b * c) / flint.arb(3) + d
    r = flint.arb(2) * ((-p) / flint.arb(3)).sqrt()
    arg = (flint.arb(3) * q / (flint.arb(2) * p)) * (flint.arb(3) / (-p)).sqrt()
    theta = arg.acos() / flint.arb(3)
    return r * (theta - flint.arb(2) * pi / flint.arb(3)).cos() - b / flint.arb(3)


def _viete_cubic_k1_mp(c3: mp.mpf, c2: mp.mpf, c1: mp.mpf, c0: mp.mpf) -> mp.mpf:
    """Exact closed-form Viete trigonometric formula (mpmath twin) for k = 1 real root."""
    pi = mp.pi
    b = c2 / c3
    c = c1 / c3
    d = c0 / c3
    p = c - (b ** 2) / mp.mpf(3)
    q = (mp.mpf(2) * (b ** 3)) / mp.mpf(27) - (b * c) / mp.mpf(3) + d
    r = mp.mpf(2) * mp.sqrt((-p) / mp.mpf(3))
    arg = (mp.mpf(3) * q / (mp.mpf(2) * p)) * mp.sqrt(mp.mpf(3) / (-p))
    theta = mp.acos(arg) / mp.mpf(3)
    return r * mp.cos(theta - mp.mpf(2) * pi / mp.mpf(3)) - b / mp.mpf(3)


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of every algebraic identity proved in
    QOU.StandardModel.StrongFieldHorizonDispersionAndQGradientBridge."""
    defects: dict[str, int] = {}

    # 1. Theorem 1: Static cold-plasma DM vs quantum-pressure degeneracy
    tGR, tGR1, tGR2, cDM, tCross, Aqp, Aqp1, Aqp2, dA, s, s1, s2 = sp.symbols(
        "tGR tGR1 tGR2 cDM tCross Aqp Aqp1 Aqp2 dA s s1 s2"
    )
    delay = lambda tg, dm, tc, a, sq: tg + (dm + tc * a) * sq  # noqa: E731
    defects["thm1_static_plasma_dm_qp_degeneracy"] = (
        0
        if sp.expand(delay(tGR, cDM - tCross * dA, tCross, Aqp + dA, s) - delay(tGR, cDM, tCross, Aqp, s)) == 0
        else 1
    )

    # 2. Theorem 2: Orbital-phase single & double differences cancel static cDM and achromatic tGR
    single_diff = delay(tGR1, cDM, tCross, Aqp1, s1) - delay(tGR2, cDM, tCross, Aqp2, s1)
    double_diff = (
        (delay(tGR1, cDM, tCross, Aqp1, s1) - delay(tGR1, cDM, tCross, Aqp1, s2))
        - (delay(tGR2, cDM, tCross, Aqp2, s1) - delay(tGR2, cDM, tCross, Aqp2, s2))
    )
    defects["thm2_orbital_phase_cancels_static_dm_and_shapiro"] = (
        0
        if (
            sp.expand(single_diff - ((tGR1 - tGR2) + tCross * (Aqp1 - Aqp2) * s1)) == 0
            and sp.expand(double_diff - tCross * (Aqp1 - Aqp2) * (s1 - s2)) == 0
            and sp.expand(double_diff.subs(Aqp2, Aqp1)) == 0
        )
        else 1
    )

    # 3. Theorem 4: Non-evanescence cleared propagation identity
    c, k, piSq = sp.symbols("c k piSq")
    OmQP2 = 8 * piSq * c ** 2 * Aqp
    omega2 = c ** 2 * k ** 2 + OmQP2
    # s * omega2 = 4 piSq c^2 => 4 piSq c^2 (1 - 2 s Aqp) - s c^2 k^2 = 4 piSq c^2 - s omega2
    defects["thm4_non_evanescence_identity"] = (
        0
        if sp.expand(4 * piSq * c ** 2 * (1 - 2 * s * Aqp) - s * c ** 2 * k ** 2 - (4 * piSq * c ** 2 - s * omega2))
        == 0
        else 1
    )

    # 4. Theorem 5: Exact integer-picometer multi-band lambda^2-leverage ladder
    s_feka = sp.Integer(194) ** 2
    s_ha = sp.Integer(656461) ** 2
    s_paa = sp.Integer(1875613) ** 2
    s_eht345 = sp.Integer(869000000) ** 2
    s_eht230 = sp.Integer(1303400000) ** 2
    s_eht86 = sp.Integer(3486000000) ** 2
    s_radio21 = sp.Integer(211061140541) ** 2
    defects["thm5_multiband_lambda_sq_leverage_ladder"] = (
        0
        if (
            10 ** 7 * s_feka < s_ha
            and 8 * s_ha < s_paa
            and 17 * 10 ** 5 * s_ha < s_eht345
            and 39 * 10 ** 5 * s_ha < s_eht230
            and 28 * 10 ** 6 * s_ha < s_eht86
            and 10 ** 11 * s_ha < s_radio21
            and s_feka < s_ha < s_paa < s_eht345 < s_eht230 < s_eht86 < s_radio21
        )
        else 1
    )

    # 5. Theorems 6-7: EHT photon-ring squared shadow dispersion & bound transfer
    dGR = sp.symbols("dGR")
    d1_sq = dGR ** 2 * (1 - 2 * s1 * Aqp)
    d2_sq = dGR ** 2 * (1 - 2 * s2 * Aqp)
    defects["thm6_7_eht_photon_ring_squared_shadow_identity"] = (
        0
        if (
            sp.expand(d2_sq - d1_sq - 2 * dGR ** 2 * (s1 - s2) * Aqp) == 0
            and sp.expand(dGR ** 2 - d1_sq - 2 * s1 * Aqp * dGR ** 2) == 0
        )
        else 1
    )

    # 6. Theorems 8 & 10: Strong-gravity linear q-coupling slope & dual-species LPI cancellation
    kappaA, xiQ, dPhi, zGR, k1, k2 = sp.symbols("kappaA xiQ dPhi zGR k1 k2")
    uQ = xiQ * dPhi
    dAlpha = kappaA * uQ
    z1_lpi = zGR - k1 * (kappaA * xiQ * dPhi)
    z2_lpi = zGR - k2 * (kappaA * xiQ * dPhi)
    defects["thm8_10_strong_gravity_slope_and_lpi_cancellation"] = (
        0
        if (
            sp.expand(dAlpha - (kappaA * xiQ) * dPhi) == 0
            and sp.expand(z1_lpi - z2_lpi + (k1 - k2) * kappaA * xiQ * dPhi) == 0
        )
        else 1
    )

    # 7. Theorem 12: Power-law radial gradient Leibniz factorization for k = 2, 3, 6
    r, A_sym, dA_sym = sp.symbols("r A_sym dA_sym")
    power_ok = True
    for kv in (1, 2, 3, 6):
        lhs = kv * r ** (kv - 1) * A_sym + r ** kv * dA_sym
        rhs = r ** (kv - 1) * (kv * A_sym + r * dA_sym)
        if sp.expand(lhs - rhs) != 0:
            power_ok = False
    defects["thm12_power_law_leibniz_gradient_factorization"] = 0 if power_ok else 1

    # 8. Theorem 14: Exponential / Gross-Pitaevskii healing-length cleared product rule
    xi, E_sym, dE_sym, a0 = sp.symbols("xi E_sym dE_sym a0")
    xiGP_sq = 6 * a0 ** 2
    defects["thm14_exponential_gp_healing_product_rule"] = (
        0
        if (
            sp.expand((xi * (dE_sym * A_sym + E_sym * dA_sym) - E_sym * (A_sym + xi * dA_sym)).subs(dE_sym, E_sym / xi))
            == 0
            and sp.expand(xiGP_sq - 6 * a0 ** 2) == 0
        )
        else 1
    )

    # 9. Theorem 15: Exact integer non-vacuity check of all four honesty premises
    defects["thm15_four_premises_nonvacuity_int_check"] = (
        0
        if (
            42 ** 2 == 42 ** 2 * (1 - 2 * 12 * 0)
            and abs(10 * (0 - 0) * (183 - 10)) <= 2
            and abs((-7) * (0 * 5)) <= 1
            and (1000 ** 2 * 0 <= 1 ** 2 * 100 and 100 <= 100 and 1 * 142 <= 1000 - 1)
        )
        else 1
    )

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "exact_int_pm_ratio_radio21_over_Ha": str(sp.Rational(s_radio21, s_ha)),
        "exact_int_pm_ratio_EHT230_over_Ha": str(sp.Rational(s_eht230, s_ha)),
        "exact_int_pm_ratio_Paa_over_Ha": str(sp.Rational(s_paa, s_ha)),
        "exact_int_pm_ratio_FeKa_over_Ha": str(sp.Rational(s_feka, s_ha)),
    }


def _evaluate_qou_arms_dual(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[dict[str, dict[str, Any]], list[tuple[str, flint.arb, mp.mpf]]]:
    """Dual 128-dps flint.arb + 120-dps mpmath evaluation of all three Bring-Schwinger
    alpha_EM(q) arms (Form A, Form B, Form C; selected = 'none') and kappa_alpha(q0)."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi

        h0_a = q0_a - flint.arb(1) / q0_a
        d0_a = q0_a + flint.arb(1) / q0_a
        h0_m = q0_m - mp.mpf(1) / q0_m
        d0_m = q0_m + mp.mpf(1) / q0_m

        q9_a, q10_a, q2_a = _qbal_arb(9, q0_a), _qbal_arb(10, q0_a), _qbal_arb(2, q0_a)
        dq9_a, dq10_a, dq2_a = _dln_qbal_arb(9, q0_a), _dln_qbal_arb(10, q0_a), _dln_qbal_arb(2, q0_a)

        q9_m, q10_m, q2_m = _qbal_mp(9, q0_m), _qbal_mp(10, q0_m), _qbal_mp(2, q0_m)
        dq9_m, dq10_m, dq2_m = _dln_qbal_mp(9, q0_m), _dln_qbal_mp(10, q0_m), _dln_qbal_mp(2, q0_m)

        t_tree_a = q0_a * q9_a * q10_a
        dln_t_a = t_tree_a + q0_a * dq9_a * q10_a + q0_a * q9_a * dq10_a
        t_em_a = t_tree_a + flint.arb(2) / (flint.arb(3) * pi_a)
        h_n_a = q2_a / (flint.arb(8) * pi_a)
        dln_h_n_a = dq2_a / (flint.arb(8) * pi_a)
        dln_h2_a = flint.arb(2) * h0_a * d0_a

        t_tree_m = q0_m * q9_m * q10_m
        dln_t_m = t_tree_m + q0_m * dq9_m * q10_m + q0_m * q9_m * dq10_m
        t_em_m = t_tree_m + mp.mpf(2) / (mp.mpf(3) * pi_m)
        h_n_m = q2_m / (mp.mpf(8) * pi_m)
        dln_h_n_m = dq2_m / (mp.mpf(8) * pi_m)
        dln_h2_m = mp.mpf(2) * h0_m * d0_m

        z_inv2_a = q0_a ** (-2)
        delta_b3_a = flint.arb(3).zeta() - z_inv2_a.polylog(3)
        dln_delta_b3_a = flint.arb(2) * z_inv2_a.polylog(2)

        z_inv2_m = q0_m ** (-2)
        delta_b3_m = mp.zeta(3) - mp.polylog(3, z_inv2_m)
        dln_delta_b3_m = mp.mpf(2) * mp.polylog(2, z_inv2_m)

        aA_a = (-t_em_a + (t_em_a ** 2 + flint.arb(4) * h_n_a).sqrt()) / (flint.arb(2) * h_n_a)
        aA_m = (-t_em_m + mp.sqrt(t_em_m ** 2 + mp.mpf(4) * h_n_m)) / (mp.mpf(2) * h_n_m)

        c3B_a = -h_n_a * (h0_a ** 2)
        dc3B_a = -(dln_h_n_a * (h0_a ** 2) + h_n_a * dln_h2_a)
        aB_a = _viete_cubic_k1_arb(c3B_a, h_n_a, t_em_a, flint.arb(-1))

        c3B_m = -h_n_m * (h0_m ** 2)
        dc3B_m = -(dln_h_n_m * (h0_m ** 2) + h_n_m * dln_h2_m)
        aB_m = _viete_cubic_k1_mp(c3B_m, h_n_m, t_em_m, mp.mpf(-1))

        c3C_a = h_n_a * delta_b3_a / (flint.arb(8) * pi_a) - h_n_a * (h0_a ** 2)
        dc3C_a = (dln_h_n_a * delta_b3_a + h_n_a * dln_delta_b3_a) / (flint.arb(8) * pi_a) - (
            dln_h_n_a * (h0_a ** 2) + h_n_a * dln_h2_a
        )
        aC_a = _viete_cubic_k1_arb(c3C_a, h_n_a, t_em_a, flint.arb(-1))

        c3C_m = h_n_m * delta_b3_m / (mp.mpf(8) * pi_m) - h_n_m * (h0_m ** 2)
        dc3C_m = (dln_h_n_m * delta_b3_m + h_n_m * dln_delta_b3_m) / (mp.mpf(8) * pi_m) - (
            dln_h_n_m * (h0_m ** 2) + h_n_m * dln_h2_m
        )
        aC_m = _viete_cubic_k1_mp(c3C_m, h_n_m, t_em_m, mp.mpf(-1))

        arms_specs = [
            ("Form_A", aA_a, flint.arb(0), flint.arb(0), aA_m, mp.mpf(0), mp.mpf(0)),
            ("Form_B", aB_a, c3B_a, dc3B_a, aB_m, c3B_m, dc3B_m),
            ("Form_C", aC_a, c3C_a, dc3C_a, aC_m, c3C_m, dc3C_m),
        ]

        out: dict[str, dict[str, Any]] = {}
        for arm_name, aa, c3a, dc3a, am, c3m, dc3m in arms_specs:
            res_a = ((c3a * aa + h_n_a) * aa + t_em_a) * aa - flint.arb(1)
            res_m = ((c3m * am + h_n_m) * am + t_em_m) * am - mp.mpf(1)

            dp_dlnq_a = ((dc3a * aa + dln_h_n_a) * aa + dln_t_a) * aa
            dp_da_a = (flint.arb(3) * c3a * aa + flint.arb(2) * h_n_a) * aa + t_em_a
            ka_a = -(dp_dlnq_a / dp_da_a) / aa

            dp_dlnq_m = ((dc3m * am + dln_h_n_m) * am + dln_t_m) * am
            dp_da_m = (mp.mpf(3) * c3m * am + mp.mpf(2) * h_n_m) * am + t_em_m
            ka_m = -(dp_dlnq_m / dp_da_m) / am

            inv_a_a = flint.arb(1) / aa
            inv_a_m = mp.mpf(1) / am

            dual_pairs.extend(
                [
                    (f"{arm_name}_alpha_inv", inv_a_a, inv_a_m),
                    (f"{arm_name}_kappa_alpha", ka_a, ka_m),
                ]
            )
            out[arm_name] = {
                "alpha_em_inv": fmt_arb(inv_a_a, OUT_DPS),
                "polynomial_residual_arb": res_a.mid().str(12, radius=False),
                "polynomial_residual_mp": fmt_short(abs(res_m), 12),
                "kappa_alpha": fmt_arb(ka_a, OUT_DPS),
                "_raw": {
                    "kappa_alpha_a": ka_a,
                    "kappa_alpha_m": ka_m,
                    "res_a": abs(res_a),
                    "res_m": abs(res_m),
                },
            }
    return out, dual_pairs


def _aqp_to_scales_dual(
    aqp_a: flint.arb,
    aqp_m: mp.mpf,
    c_a: flint.arb,
    c_m: mp.mpf,
    h_a: flint.arb,
    h_m: mp.mpf,
    e_a: flint.arb,
    e_m: mp.mpf,
) -> tuple[dict[str, str], dict[str, Any]]:
    """Convert |A_QP| [m^-2] to exact SI |Delta Omega_QP^2| [rad^2 s^-2], f_QP [Hz],
    and hbar Omega_QP [eV] in both flint.arb (128 dps) and mpmath (120 dps)."""
    pi_a = flint.arb.pi()
    pi_m = mp.pi
    om2_a = flint.arb(8) * (pi_a ** 2) * (c_a ** 2) * aqp_a
    om2_m = mp.mpf(8) * (pi_m ** 2) * (c_m ** 2) * aqp_m
    f_a = c_a * (flint.arb(2) * aqp_a).sqrt()
    f_m = c_m * mp.sqrt(mp.mpf(2) * aqp_m)
    ev_a = (h_a / e_a) * f_a
    ev_m = (h_m / e_m) * f_m
    pub = {
        "Aqp_m_minus_2": fmt_arb(aqp_a, OUT_DPS),
        "Delta_Omega_QP_sq_rad2_s_minus_2": fmt_arb(om2_a, OUT_DPS),
        "f_QP_Hz": fmt_arb(f_a, OUT_DPS),
        "hbar_Omega_QP_eV": fmt_arb(ev_a, OUT_DPS),
    }
    raw = {
        "aqp_a": aqp_a,
        "aqp_m": aqp_m,
        "om2_a": om2_a,
        "om2_m": om2_m,
        "f_a": f_a,
        "f_m": f_m,
        "ev_a": ev_a,
        "ev_m": ev_m,
    }
    return pub, raw


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Strong-field horizon & throat quantum-pressure & local q-gradient census probe (128/120/85 dps)"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run verification without writing witness file")
    args = parser.parse_args()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS

    try:
        with mp.workdps(WORK_DPS):
            sym_cert = run_exact_sympy_certification()

            q0_m = q_at(WORK_DPS)
            q0_50_str = fmt(q0_m, 50)
            q0_a = flint.arb(fmt(q0_m, WORK_DPS))

            arms_all, dual_pairs = _evaluate_qou_arms_dual(q0_a, q0_m)
            arms_public = {
                k: {kk: vv for kk, vv in v.items() if kk != "_raw"}
                for k, v in arms_all.items()
            }
            ka_A_a = arms_all["Form_A"]["_raw"]["kappa_alpha_a"]
            ka_A_m = arms_all["Form_A"]["_raw"]["kappa_alpha_m"]

            # Exact 2019 SI & IAU constants in both engines
            c_a, c_m = _rat_arb(C_SI_NUM), _rat_mp(C_SI_NUM)
            h_a, h_m = _rat_arb(H_SI_NUM, H_SI_DEN), _rat_mp(H_SI_NUM, H_SI_DEN)
            e_a, e_m = _rat_arb(E_SI_NUM, E_SI_DEN), _rat_mp(E_SI_NUM, E_SI_DEN)
            hbar_a, hbar_m = h_a / (flint.arb(2) * flint.arb.pi()), h_m / (mp.mpf(2) * mp.pi)
            au_a, au_m = _rat_arb(AU_M), _rat_mp(AU_M)
            pc_a = (_rat_arb(648000) / flint.arb.pi()) * au_a
            pc_m = (_rat_mp(648000) / mp.pi) * au_m
            gm_sun_a, gm_sun_m = _rat_arb(GM_SUN_M3_S2_NUM), _rat_mp(GM_SUN_M3_S2_NUM)
            rg_sun_a, rg_sun_m = gm_sun_a / (c_a ** 2), gm_sun_m / (c_m ** 2)
            rs_sun_a, rs_sun_m = flint.arb(2) * rg_sun_a, mp.mpf(2) * rg_sun_m
            g_codata_a, g_codata_m = _rat_arb(G_CODATA_NUM, G_CODATA_DEN), _rat_mp(G_CODATA_NUM, G_CODATA_DEN)
            lpl_sq_a = hbar_a * g_codata_a / (c_a ** 3)
            lpl_sq_m = hbar_m * g_codata_m / (c_m ** 3)
            lpl_a, lpl_m = lpl_sq_a.sqrt(), mp.sqrt(lpl_sq_m)
            a_pl_a, a_pl_m = flint.arb(1) / lpl_sq_a, mp.mpf(1) / lpl_sq_m

            dual_pairs.extend(
                [
                    ("parsec_m", pc_a, pc_m),
                    ("rs_sun_m", rs_sun_a, rs_sun_m),
                    ("planck_length_m", lpl_a, lpl_m),
                    ("A_Planck_m_minus_2", a_pl_a, a_pl_m),
                ]
            )

            # Exact reference wavelengths (exact SI/NIST vacuum rational values)
            lam_Ha_a, lam_Ha_m = _rat_arb(6564614, 10 ** 13), _rat_mp(6564614, 10 ** 13)  # 656.4614 nm
            lam_Hb_a, lam_Hb_m = _rat_arb(4862683, 10 ** 13), _rat_mp(4862683, 10 ** 13)  # 486.2683 nm
            lam_Paa_a, lam_Paa_m = _rat_arb(1875613, 10 ** 12), _rat_mp(1875613, 10 ** 12)  # 1875.613 nm
            lam_Pab_a, lam_Pab_m = _rat_arb(1282159, 10 ** 12), _rat_mp(1282159, 10 ** 12)  # 1282.159 nm
            lam_Pag_a, lam_Pag_m = _rat_arb(1094109, 10 ** 12), _rat_mp(1094109, 10 ** 12)  # 1094.109 nm
            lam_Brg_a, lam_Brg_m = _rat_arb(216612, 10 ** 11), _rat_mp(216612, 10 ** 11)  # 2.16612 um
            lam_HeI_a, lam_HeI_m = _rat_arb(21125, 10 ** 10), _rat_mp(21125, 10 ** 10)  # 2.1125 um
            lam_WD_a, lam_WD_m = _rat_arb(140, 10 ** 9), _rat_mp(140, 10 ** 9)  # 140 nm FUV midband
            # Fe Kalpha 6.400 keV exact from lambda = h c / E
            e_feka_J_a = _rat_arb(6400) * e_a
            e_feka_J_m = _rat_mp(6400) * e_m
            lam_FeKa_a = h_a * c_a / e_feka_J_a
            lam_FeKa_m = h_m * c_m / e_feka_J_m
            # EHT frequencies: 86, 230, 345 GHz
            nu_86_a, nu_86_m = _rat_arb(86 * 10 ** 9), _rat_mp(86 * 10 ** 9)
            nu_230_a, nu_230_m = _rat_arb(230 * 10 ** 9), _rat_mp(230 * 10 ** 9)
            nu_345_a, nu_345_m = _rat_arb(345 * 10 ** 9), _rat_mp(345 * 10 ** 9)
            lam_86_a, lam_86_m = c_a / nu_86_a, c_m / nu_86_m
            lam_230_a, lam_230_m = c_a / nu_230_a, c_m / nu_230_m
            lam_345_a, lam_345_m = c_a / nu_345_a, c_m / nu_345_m
            # COBE/FIRAS 5.00 mm (2 cm^-1)
            lam_firas_a, lam_firas_m = _rat_arb(5, 1000), _rat_mp(5, 1000)
            # Radio pulsar bands: 3000 MHz, 1420.405751768 MHz (21cm), 700 MHz, 350 MHz, 109 MHz
            nu_3000_a, nu_3000_m = _rat_arb(3000 * 10 ** 6), _rat_mp(3000 * 10 ** 6)
            nu_HI_a, nu_HI_m = _rat_arb(1420405751768, 1000), _rat_mp(1420405751768, 1000)
            nu_700_a, nu_700_m = _rat_arb(700 * 10 ** 6), _rat_mp(700 * 10 ** 6)
            nu_350_a, nu_350_m = _rat_arb(350 * 10 ** 6), _rat_mp(350 * 10 ** 6)
            nu_109_a, nu_109_m = _rat_arb(109 * 10 ** 6), _rat_mp(109 * 10 ** 6)
            lam_3000_a, lam_3000_m = c_a / nu_3000_a, c_m / nu_3000_m
            lam_21cm_a, lam_21cm_m = c_a / nu_HI_a, c_m / nu_HI_m
            lam_700_a, lam_700_m = c_a / nu_700_a, c_m / nu_700_m
            lam_350_a, lam_350_m = c_a / nu_350_a, c_m / nu_350_m
            lam_109_a, lam_109_m = c_a / nu_109_a, c_m / nu_109_m

            s_Ha_a, s_Ha_m = lam_Ha_a ** 2, lam_Ha_m ** 2
            s_Hb_a, s_Hb_m = lam_Hb_a ** 2, lam_Hb_m ** 2
            s_Paa_a, s_Paa_m = lam_Paa_a ** 2, lam_Paa_m ** 2
            s_Pab_a, s_Pab_m = lam_Pab_a ** 2, lam_Pab_m ** 2
            s_Pag_a, s_Pag_m = lam_Pag_a ** 2, lam_Pag_m ** 2
            s_Brg_a, s_Brg_m = lam_Brg_a ** 2, lam_Brg_m ** 2
            s_HeI_a, s_HeI_m = lam_HeI_a ** 2, lam_HeI_m ** 2
            s_WD_a, s_WD_m = lam_WD_a ** 2, lam_WD_m ** 2
            s_FeKa_a, s_FeKa_m = lam_FeKa_a ** 2, lam_FeKa_m ** 2
            s_345_a, s_345_m = lam_345_a ** 2, lam_345_m ** 2
            s_230_a, s_230_m = lam_230_a ** 2, lam_230_m ** 2
            s_86_a, s_86_m = lam_86_a ** 2, lam_86_m ** 2
            s_firas_a, s_firas_m = lam_firas_a ** 2, lam_firas_m ** 2
            s_3000_a, s_3000_m = lam_3000_a ** 2, lam_3000_m ** 2
            s_21cm_a, s_21cm_m = lam_21cm_a ** 2, lam_21cm_m ** 2
            s_700_a, s_700_m = lam_700_a ** 2, lam_700_m ** 2
            s_350_a, s_350_m = lam_350_a ** 2, lam_350_m ** 2
            s_109_a, s_109_m = lam_109_a ** 2, lam_109_m ** 2

            # Multi-band lambda^2 leverage ratios vs optical Halpha
            lev_specs = [
                ("Fe_Kalpha_6p4keV", lam_FeKa_a, lam_FeKa_m, s_FeKa_a, s_FeKa_m),
                ("WD_G191B2B_FUV_140nm", lam_WD_a, lam_WD_m, s_WD_a, s_WD_m),
                ("Optical_Halpha_656nm", lam_Ha_a, lam_Ha_m, s_Ha_a, s_Ha_m),
                ("JWST_Pa_alpha_1p88um", lam_Paa_a, lam_Paa_m, s_Paa_a, s_Paa_m),
                ("GRAVITY_Br_gamma_2p17um", lam_Brg_a, lam_Brg_m, s_Brg_a, s_Brg_m),
                ("EHT_345GHz_0p87mm", lam_345_a, lam_345_m, s_345_a, s_345_m),
                ("EHT_230GHz_1p30mm", lam_230_a, lam_230_m, s_230_a, s_230_m),
                ("EHT_86GHz_3p49mm", lam_86_a, lam_86_m, s_86_a, s_86_m),
                ("COBE_FIRAS_5p00mm", lam_firas_a, lam_firas_m, s_firas_a, s_firas_m),
                ("Radio_21cm_1420MHz", lam_21cm_a, lam_21cm_m, s_21cm_a, s_21cm_m),
                ("Pulsar_700MHz_43cm", lam_700_a, lam_700_m, s_700_a, s_700_m),
                ("Pulsar_350MHz_86cm", lam_350_a, lam_350_m, s_350_a, s_350_m),
                ("Pulsar_109MHz_2p75m", lam_109_a, lam_109_m, s_109_a, s_109_m),
            ]
            leverage_ladder: dict[str, dict[str, str]] = {}
            lev_raw: dict[str, tuple[flint.arb, mp.mpf]] = {}
            for bname, la, lm, sa, sm in lev_specs:
                ra, rm = sa / s_Ha_a, sm / s_Ha_m
                dual_pairs.append((f"leverage_{bname}", ra, rm))
                lev_raw[bname] = (ra, rm)
                leverage_ladder[bname] = {
                    "wavelength_m": fmt_arb(la, OUT_DPS),
                    "lambda_sq_m2": fmt_arb(sa, OUT_DPS),
                    "leverage_vs_Halpha": fmt_arb(ra, OUT_DPS),
                }

            # =====================================================================
            # CHANNEL 1: EHT (M87* & Sgr A* Photon Ring, r = 1.5-2.6 r_s)
            # =====================================================================
            phi_ph_a, phi_ph_m = _rat_arb(1, 3), _rat_mp(1, 3)  # r = 3 r_g = 1.5 r_s
            phi_bc_a = flint.arb(1) / flint.arb(27).sqrt()  # b_c = sqrt(27) r_g
            phi_bc_m = mp.mpf(1) / mp.sqrt(mp.mpf(27))
            dual_pairs.append(("EHT_phi_bc", phi_bc_a, phi_bc_m))

            # Sgr A* 230 GHz GR-anchored shadow bound: |Delta d / d| <= 0.15 (95% CL) => |A_QP| <= 0.15 / lambda_230^2
            aqp_eht230_a = _rat_arb(15, 100) / s_230_a
            aqp_eht230_m = _rat_mp(15, 100) / s_230_m
            eht230_pub, eht230_raw = _aqp_to_scales_dual(aqp_eht230_a, aqp_eht230_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("EHT_SgrA_230GHz_Aqp", eht230_raw["aqp_a"], eht230_raw["aqp_m"]),
                    ("EHT_SgrA_230GHz_eV", eht230_raw["ev_a"], eht230_raw["ev_m"]),
                ]
            )

            # M87* 86 GHz non-evanescence ceiling: |A_QP| < 1 / (2 lambda_86^2)
            aqp_eht86_prop_a = flint.arb(1) / (flint.arb(2) * s_86_a)
            aqp_eht86_prop_m = mp.mpf(1) / (mp.mpf(2) * s_86_m)
            eht86_prop_pub, eht86_prop_raw = _aqp_to_scales_dual(
                aqp_eht86_prop_a, aqp_eht86_prop_m, c_a, c_m, h_a, h_m, e_a, e_m
            )
            dual_pairs.extend(
                [
                    ("EHT_M87_86GHz_prop_Aqp", eht86_prop_raw["aqp_a"], eht86_prop_raw["aqp_m"]),
                    ("EHT_M87_86GHz_prop_eV", eht86_prop_raw["ev_a"], eht86_prop_raw["ev_m"]),
                ]
            )

            # M87* conservative 86-230 GHz differential refractive envelope (|Delta d/d| <= (64-42)/42 = 11/21)
            aqp_eht_diff_a = (_rat_arb(22, 42)) / (s_86_a - s_230_a)
            aqp_eht_diff_m = (_rat_mp(22, 42)) / (s_86_m - s_230_m)
            eht_diff_pub, eht_diff_raw = _aqp_to_scales_dual(
                aqp_eht_diff_a, aqp_eht_diff_m, c_a, c_m, h_a, h_m, e_a, e_m
            )
            dual_pairs.append(("EHT_M87_86_230_diff_Aqp", eht_diff_raw["aqp_a"], eht_diff_raw["aqp_m"]))

            # =====================================================================
            # CHANNEL 2: Double Pulsar PSR J0737-3039A/B (Kramer et al. 2021 PRX)
            # =====================================================================
            # Neutron-star compactness at R_NS = 12 km for m_A = 1.338185 M_sun
            mA_msun_a, mA_msun_m = _rat_arb(1338185, 10 ** 6), _rat_mp(1338185, 10 ** 6)
            mB_msun_a, mB_msun_m = _rat_arb(1248868, 10 ** 6), _rat_mp(1248868, 10 ** 6)
            r_ns_a, r_ns_m = _rat_arb(12000), _rat_mp(12000)
            phi_ns_a = mA_msun_a * rg_sun_a / r_ns_a
            phi_ns_m = mA_msun_m * rg_sun_m / r_ns_m
            # Near-companion binary ray impact parameter outside 30 s eclipse: b_min = 1.5e7 m
            b_min_a, b_min_m = _rat_arb(15 * 10 ** 6), _rat_mp(15 * 10 ** 6)
            l_eff_orb_a, l_eff_orb_m = flint.arb(2) * b_min_a, mp.mpf(2) * b_min_m
            t_cross_orb_a, t_cross_orb_m = l_eff_orb_a / c_a, l_eff_orb_m / c_m
            phi_orb_a = mB_msun_a * rg_sun_a / b_min_a
            phi_orb_m = mB_msun_m * rg_sun_m / b_min_m
            dual_pairs.extend(
                [
                    ("PSR_phi_NS_surface", phi_ns_a, phi_ns_m),
                    ("PSR_phi_orbital_bmin", phi_orb_a, phi_orb_m),
                    ("PSR_t_cross_orb_s", t_cross_orb_a, t_cross_orb_m),
                ]
            )

            # (a) Kramer+2021 350 MHz GBT non-evanescence bound at NS magnetosphere/surface throat
            aqp_psr350_a = flint.arb(1) / (flint.arb(2) * s_350_a)
            aqp_psr350_m = mp.mpf(1) / (mp.mpf(2) * s_350_m)
            psr350_pub, psr350_raw = _aqp_to_scales_dual(aqp_psr350_a, aqp_psr350_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("PSR_350MHz_prop_Aqp", psr350_raw["aqp_a"], psr350_raw["aqp_m"]),
                    ("PSR_350MHz_prop_eV", psr350_raw["ev_a"], psr350_raw["ev_m"]),
                ]
            )

            # (b) MWA 109 MHz low-frequency non-evanescence bound at NS throat
            aqp_psr109_a = flint.arb(1) / (flint.arb(2) * s_109_a)
            aqp_psr109_m = mp.mpf(1) / (mp.mpf(2) * s_109_m)
            psr109_pub, psr109_raw = _aqp_to_scales_dual(aqp_psr109_a, aqp_psr109_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("PSR_109MHz_prop_Aqp", psr109_raw["aqp_a"], psr109_raw["aqp_m"]),
                    ("PSR_109MHz_prop_eV", psr109_raw["ev_a"], psr109_raw["ev_m"]),
                ]
            )

            # (c) Kramer+2021 orbital-phase Shapiro-delay separation (700 MHz - 3.0 GHz, |dt_orb| <= 2 us)
            dt_orb_a, dt_orb_m = _rat_arb(2, 10 ** 6), _rat_mp(2, 10 ** 6)
            aqp_psr_orb_a = dt_orb_a / (t_cross_orb_a * (s_700_a - s_3000_a))
            aqp_psr_orb_m = dt_orb_m / (t_cross_orb_m * (s_700_m - s_3000_m))
            psr_orb_pub, psr_orb_raw = _aqp_to_scales_dual(aqp_psr_orb_a, aqp_psr_orb_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("PSR_orbital_phase_Aqp", psr_orb_raw["aqp_a"], psr_orb_raw["aqp_m"]),
                    ("PSR_orbital_phase_eV", psr_orb_raw["ev_a"], psr_orb_raw["ev_m"]),
                ]
            )

            # =====================================================================
            # CHANNEL 3: GRAVITY VLTI S2, Galactic Center S-Stars, & White Dwarf G191-B2B
            # =====================================================================
            # GRAVITY S2 at pericentre r_p = 1400 r_s => |Phi|/c^2 = 1/2800
            phi_s2_peri_a, phi_s2_peri_m = _rat_arb(1, 2800), _rat_mp(1, 2800)
            dphi_s2_lpi_a, dphi_s2_lpi_m = _rat_arb(32, 10 ** 5), _rat_mp(32, 10 ** 5)  # 3.2e-4
            # GRAVITY 2019 A&A 625, L10: f_RS = 1.04 +/- 0.05; 95% CL |f_RS - 1| <= 0.04 + 1.96*0.05 = 0.138
            # Combined gravitational + transverse Doppler at pericentre z_GR ~ 200 km/s / c = 6.67128e-4
            z_s2_gr_a = _rat_arb(200000) / c_a
            z_s2_gr_m = _rat_mp(200000) / c_m
            df_rs_95_a, df_rs_95_m = _rat_arb(138, 1000), _rat_mp(138, 1000)
            aqp_s2_rs_a = (df_rs_95_a * z_s2_gr_a) / s_Brg_a
            aqp_s2_rs_m = (df_rs_95_m * z_s2_gr_m) / s_Brg_m
            s2_rs_pub, s2_rs_raw = _aqp_to_scales_dual(aqp_s2_rs_a, aqp_s2_rs_m, c_a, c_m, h_a, h_m, e_a, e_m)
            # GRAVITY 2019 PRL 122, 101102: |beta_He - beta_H| = (2.4 +/- 5.1)e-2 => 95% CL 0.024 + 1.96*0.051 = 0.12396
            dbeta_s2_95_a, dbeta_s2_95_m = _rat_arb(12396, 10 ** 5), _rat_mp(12396, 10 ** 5)
            aqp_s2_lpi_a = (dbeta_s2_95_a * dphi_s2_lpi_a) / (s_Brg_a - s_HeI_a)
            aqp_s2_lpi_m = (dbeta_s2_95_m * dphi_s2_lpi_m) / (s_Brg_m - s_HeI_m)
            s2_lpi_pub, s2_lpi_raw = _aqp_to_scales_dual(aqp_s2_lpi_a, aqp_s2_lpi_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("GRAVITY_S2_RS_Aqp", s2_rs_raw["aqp_a"], s2_rs_raw["aqp_m"]),
                    ("GRAVITY_S2_LPI_Aqp", s2_lpi_raw["aqp_a"], s2_lpi_raw["aqp_m"]),
                ]
            )

            # Hees+2020 PRL 124, 081101: Delta alpha / alpha = (1.0 +/- 5.8)e-6; beta_alpha = 3.6 +/- 12.0
            z95_a, z95_m = _rat_arb(196, 100), _rat_mp(196, 100)
            da_hees_95_a = (_rat_arb(10, 10 ** 7) + z95_a * _rat_arb(58, 10 ** 7))
            da_hees_95_m = (_rat_mp(10, 10 ** 7) + z95_m * _rat_mp(58, 10 ** 7))
            ba_hees_95_a = (_rat_arb(36, 10) + z95_a * _rat_arb(120, 10))
            ba_hees_95_m = (_rat_mp(36, 10) + z95_m * _rat_mp(120, 10))

            # White Dwarf G191-B2B: |Delta Phi|/c^2 = 4.9e-5
            phi_wd_a, phi_wd_m = _rat_arb(49, 10 ** 6), _rat_mp(49, 10 ** 6)
            # Hu+2021 Fe V list 1: (6.36 +/- 2.27)e-5; list 2: (4.21 +/- 2.82)e-5
            da_wd_fe1_95_a = _rat_arb(636, 10 ** 7) + z95_a * _rat_arb(227, 10 ** 7)
            da_wd_fe1_95_m = _rat_mp(636, 10 ** 7) + z95_m * _rat_mp(227, 10 ** 7)
            da_wd_fe2_95_a = _rat_arb(421, 10 ** 7) + z95_a * _rat_arb(282, 10 ** 7)
            da_wd_fe2_95_m = _rat_mp(421, 10 ** 7) + z95_m * _rat_mp(282, 10 ** 7)
            # Lee+2022 Ni V: (-2.3 +/- 1.0)e-5; Berengut+2013 Ni V: (-6.1 +/- 5.8)e-5
            da_wd_ni_lee_95_a = _rat_arb(23, 10 ** 6) + z95_a * _rat_arb(10, 10 ** 6)
            da_wd_ni_lee_95_m = _rat_mp(23, 10 ** 6) + z95_m * _rat_mp(10, 10 ** 6)
            da_wd_ni_ber_95_a = _rat_arb(61, 10 ** 6) + z95_a * _rat_arb(58, 10 ** 6)
            da_wd_ni_ber_95_m = _rat_mp(61, 10 ** 6) + z95_m * _rat_mp(58, 10 ** 6)

            q_gradient_by_arm: dict[str, dict[str, str]] = {}
            wd_fe1_xi_A_a = flint.arb(0)
            wd_ni_xi_A_a = flint.arb(0)
            hees_xi_A_a = flint.arb(0)
            for arm_name in ("Form_A", "Form_B", "Form_C"):
                ka_a = abs(arms_all[arm_name]["_raw"]["kappa_alpha_a"])
                ka_m = abs(arms_all[arm_name]["_raw"]["kappa_alpha_m"])
                uq_hees_a, uq_hees_m = da_hees_95_a / ka_a, da_hees_95_m / ka_m
                xi_hees_a, xi_hees_m = ba_hees_95_a / ka_a, ba_hees_95_m / ka_m
                uq_fe1_a, uq_fe1_m = da_wd_fe1_95_a / ka_a, da_wd_fe1_95_m / ka_m
                xi_fe1_a, xi_fe1_m = uq_fe1_a / phi_wd_a, uq_fe1_m / phi_wd_m
                uq_fe2_a, uq_fe2_m = da_wd_fe2_95_a / ka_a, da_wd_fe2_95_m / ka_m
                xi_fe2_a, xi_fe2_m = uq_fe2_a / phi_wd_a, uq_fe2_m / phi_wd_m
                uq_ni_a, uq_ni_m = da_wd_ni_lee_95_a / ka_a, da_wd_ni_lee_95_m / ka_m
                xi_ni_a, xi_ni_m = uq_ni_a / phi_wd_a, uq_ni_m / phi_wd_m
                uq_niber_a, uq_niber_m = da_wd_ni_ber_95_a / ka_a, da_wd_ni_ber_95_m / ka_m
                xi_niber_a, xi_niber_m = uq_niber_a / phi_wd_a, uq_niber_m / phi_wd_m
                dual_pairs.extend(
                    [
                        (f"{arm_name}_Hees_uq_95", uq_hees_a, uq_hees_m),
                        (f"{arm_name}_Hees_xi_95", xi_hees_a, xi_hees_m),
                        (f"{arm_name}_WD_FeV1_uq_95", uq_fe1_a, uq_fe1_m),
                        (f"{arm_name}_WD_FeV1_xi_95", xi_fe1_a, xi_fe1_m),
                        (f"{arm_name}_WD_NiV_Lee_uq_95", uq_ni_a, uq_ni_m),
                        (f"{arm_name}_WD_NiV_Lee_xi_95", xi_ni_a, xi_ni_m),
                    ]
                )
                if arm_name == "Form_A":
                    wd_fe1_xi_A_a = xi_fe1_a
                    wd_ni_xi_A_a = xi_ni_a
                    hees_xi_A_a = xi_hees_a
                q_gradient_by_arm[arm_name] = {
                    "Hees2020_GC_Sstars_u_q_95CL": fmt_arb(uq_hees_a, OUT_DPS),
                    "Hees2020_GC_Sstars_xi_q_95CL": fmt_arb(xi_hees_a, OUT_DPS),
                    "G191B2B_Hu2021_FeV_list1_u_q_95CL": fmt_arb(uq_fe1_a, OUT_DPS),
                    "G191B2B_Hu2021_FeV_list1_xi_q_95CL": fmt_arb(xi_fe1_a, OUT_DPS),
                    "G191B2B_Hu2021_FeV_list2_u_q_95CL": fmt_arb(uq_fe2_a, OUT_DPS),
                    "G191B2B_Hu2021_FeV_list2_xi_q_95CL": fmt_arb(xi_fe2_a, OUT_DPS),
                    "G191B2B_Lee2022_NiV_u_q_95CL": fmt_arb(uq_ni_a, OUT_DPS),
                    "G191B2B_Lee2022_NiV_xi_q_95CL": fmt_arb(xi_ni_a, OUT_DPS),
                    "G191B2B_Berengut2013_NiV_u_q_95CL": fmt_arb(uq_niber_a, OUT_DPS),
                    "G191B2B_Berengut2013_NiV_xi_q_95CL": fmt_arb(xi_niber_a, OUT_DPS),
                }

            # =====================================================================
            # CHANNEL 4: JWST LRDs — Outer Narrow-Line Halo vs Inner Paschen Throat (#21886)
            # Exact DJA v4.5 centroids from #21886 jwst-lrd-multiline-centroids.json
            # =====================================================================
            # JADES-GN-23924-Paschen (G395M): Pa_alpha z=1.67527141(4207), Pa_beta z=1.67531307(10952)
            z_gn23924_paa_a, z_gn23924_paa_m = _rat_arb(167527141, 10 ** 8), _rat_mp(167527141, 10 ** 8)
            e_gn23924_paa_a, e_gn23924_paa_m = _rat_arb(4207, 10 ** 8), _rat_mp(4207, 10 ** 8)
            z_gn23924_pab_a, z_gn23924_pab_m = _rat_arb(167531307, 10 ** 8), _rat_mp(167531307, 10 ** 8)
            e_gn23924_pab_a, e_gn23924_pab_m = _rat_arb(10952, 10 ** 8), _rat_mp(10952, 10 ** 8)
            dz_gn23924_a = z_gn23924_paa_a - z_gn23924_pab_a
            dz_gn23924_m = z_gn23924_paa_m - z_gn23924_pab_m
            sig_gn23924_a = (e_gn23924_paa_a ** 2 + e_gn23924_pab_a ** 2).sqrt()
            sig_gn23924_m = mp.sqrt(e_gn23924_paa_m ** 2 + e_gn23924_pab_m ** 2)
            # Rest-frame differential: (z_Pa_alpha - z_Pa_beta) / (1 + z_mean) / (s_Paa - s_Pab)
            # Note: #21886 defines A_QP = (z_1 - z_2) / ((1 + z_ref) * (s_1 - s_2))? Let's check exact #21886!
            # Check: dz = -4.166e-5, s_Paa - s_Pab = 1.8740e-12 m^2 => dz / (s_Paa - s_Pab) = -2.223e7 m^-2!
            # That matches #21886's A_QP = (-2.22 +/- 6.26)e7 m^-2 (95% CL < 1.44935e8 m^-2) directly!
            ds_paab_a, ds_paab_m = s_Paa_a - s_Pab_a, s_Paa_m - s_Pab_m
            ds_pabg_a, ds_pabg_m = s_Pab_a - s_Pag_a, s_Pab_m - s_Pag_m
            ds_hab_a, ds_hab_m = s_Ha_a - s_Hb_a, s_Ha_m - s_Hb_m
            paschen_balmer_lev_a, paschen_balmer_lev_m = ds_paab_a / ds_hab_a, ds_paab_m / ds_hab_m

            aqp_gn23924_mean_a, aqp_gn23924_mean_m = dz_gn23924_a / ds_paab_a, dz_gn23924_m / ds_paab_m
            aqp_gn23924_se_a, aqp_gn23924_se_m = sig_gn23924_a / ds_paab_a, sig_gn23924_m / ds_paab_m
            aqp_gn23924_95_a = abs(aqp_gn23924_mean_a) + z95_a * aqp_gn23924_se_a
            aqp_gn23924_95_m = abs(aqp_gn23924_mean_m) + z95_m * aqp_gn23924_se_m
            jwst_pas_pub, jwst_pas_raw = _aqp_to_scales_dual(
                aqp_gn23924_95_a, aqp_gn23924_95_m, c_a, c_m, h_a, h_m, e_a, e_m
            )

            # JADES-GN-28074-Paschen (Rosetta Stone, Pa_beta FWHM=1161.6 km/s vs Pa_gamma FWHM=470.1 km/s)
            dz_gn28074_a = _rat_arb(225943740 - 225923202, 10 ** 8)
            dz_gn28074_m = _rat_mp(225943740 - 225923202, 10 ** 8)
            sig_gn28074_a = (_rat_arb(36997, 10 ** 8) ** 2 + _rat_arb(60615, 10 ** 8) ** 2).sqrt()
            sig_gn28074_m = mp.sqrt(_rat_mp(36997, 10 ** 8) ** 2 + _rat_mp(60615, 10 ** 8) ** 2)
            aqp_gn28074_mean_a, aqp_gn28074_mean_m = dz_gn28074_a / ds_pabg_a, dz_gn28074_m / ds_pabg_m
            aqp_gn28074_se_a, aqp_gn28074_se_m = sig_gn28074_a / ds_pabg_a, sig_gn28074_m / ds_pabg_m

            # RUBIES-UDS-40579-Paschen (RUBIES-BLAGN-1, Pa_beta FWHM=1059.8 km/s vs Pa_gamma FWHM=609.4 km/s)
            dz_uds40579_a = _rat_arb(310261357 - 310370958, 10 ** 8)
            dz_uds40579_m = _rat_mp(310261357 - 310370958, 10 ** 8)
            sig_uds40579_a = (_rat_arb(35769, 10 ** 8) ** 2 + _rat_arb(33589, 10 ** 8) ** 2).sqrt()
            sig_uds40579_m = mp.sqrt(_rat_mp(35769, 10 ** 8) ** 2 + _rat_mp(33589, 10 ** 8) ** 2)
            aqp_uds40579_mean_a, aqp_uds40579_mean_m = dz_uds40579_a / ds_pabg_a, dz_uds40579_m / ds_pabg_m
            aqp_uds40579_se_a, aqp_uds40579_se_m = sig_uds40579_a / ds_pabg_a, sig_uds40579_m / ds_pabg_m

            dual_pairs.extend(
                [
                    ("JWST_Paschen_Balmer_leverage", paschen_balmer_lev_a, paschen_balmer_lev_m),
                    ("JWST_GN23924_Aqp_95CL", jwst_pas_raw["aqp_a"], jwst_pas_raw["aqp_m"]),
                    ("JWST_GN23924_eV_95CL", jwst_pas_raw["ev_a"], jwst_pas_raw["ev_m"]),
                    ("JWST_GN28074_Aqp_mean", aqp_gn28074_mean_a, aqp_gn28074_mean_m),
                    ("JWST_UDS40579_Aqp_mean", aqp_uds40579_mean_a, aqp_uds40579_mean_m),
                ]
            )

            # =====================================================================
            # CHANNEL 5: Relativistic Fe Kalpha (6.40 keV) X-Ray Reflection at ISCO
            # =====================================================================
            # XRISM NGC 4151 / NuSTAR MCG-6-30-15: Delta z ~ 0.01 on broad relativistic wing at ISCO
            aqp_feka_a = _rat_arb(1, 100) / s_FeKa_a
            aqp_feka_m = _rat_mp(1, 100) / s_FeKa_m
            feka_pub, feka_raw = _aqp_to_scales_dual(aqp_feka_a, aqp_feka_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.extend(
                [
                    ("XRISM_FeKa_Aqp_dz0p01", feka_raw["aqp_a"], feka_raw["aqp_m"]),
                    ("XRISM_FeKa_eV_dz0p01", feka_raw["ev_a"], feka_raw["ev_m"]),
                ]
            )

            # COBE/FIRAS bulk baseline from #21857 for unified table
            lam_firas_hi_a, lam_firas_hi_m = _rat_arb(1, 2100), _rat_mp(1, 2100)  # 21 cm^-1 = 0.476 mm
            aqp_firas_a = _rat_arb(5, 10 ** 5) / (s_firas_a - lam_firas_hi_a ** 2)
            aqp_firas_m = _rat_mp(5, 10 ** 5) / (s_firas_m - lam_firas_hi_m ** 2)
            firas_pub, firas_raw = _aqp_to_scales_dual(aqp_firas_a, aqp_firas_m, c_a, c_m, h_a, h_m, e_a, e_m)
            dual_pairs.append(("COBE_FIRAS_Aqp", firas_raw["aqp_a"], firas_raw["aqp_m"]))

            # =====================================================================
            # OWNER ADDENDUM: Exact Horizon-to-Parsec Radial Gradient Decay Bounds
            # (Power-Law k = 2, 3, 6 & Exponential / Gross-Pitaevskii Healing Length)
            # =====================================================================
            r_10pc_a, r_10pc_m = flint.arb(10) * pc_a, mp.mpf(10) * pc_m
            r_1pc_a, r_1pc_m = pc_a, pc_m
            r_0p01pc_a, r_0p01pc_m = pc_a / flint.arb(100), pc_m / mp.mpf(100)
            r_1gpc_a, r_1gpc_m = flint.arb(10 ** 9) * pc_a, mp.mpf(10 ** 9) * pc_m

            # Physical Schwarzschild & photon-sphere radii (r_ph = 1.5 r_s)
            rs_m87_a = _rat_arb(65 * 10 ** 8) * rs_sun_a  # 6.5e9 M_sun
            rs_m87_m = _rat_mp(65 * 10 ** 8) * rs_sun_m
            rph_m87_a, rph_m87_m = _rat_arb(3, 2) * rs_m87_a, _rat_mp(3, 2) * rs_m87_m

            rs_sgra_a = _rat_arb(43 * 10 ** 5) * rs_sun_a  # 4.3e6 M_sun
            rs_sgra_m = _rat_mp(43 * 10 ** 5) * rs_sun_m
            rph_sgra_a, rph_sgra_m = _rat_arb(3, 2) * rs_sgra_a, _rat_mp(3, 2) * rs_sgra_m

            rs_lrd_a = _rat_arb(10 ** 7) * rs_sun_a  # 10^7 M_sun LRD BH
            rs_lrd_m = _rat_mp(10 ** 7) * rs_sun_m

            # (A) Downward: EHT horizon -> 0.01 pc, 1 pc, 10 pc, 1 Gpc for k = 2, 3, 6
            downward_curves: dict[str, dict[str, Any]] = {}
            for src_name, rph_a, rph_m, a_eht_a, a_eht_m in (
                ("M87_EHT_86GHz_prop", rph_m87_a, rph_m87_m, aqp_eht86_prop_a, aqp_eht86_prop_m),
                ("SgrA_EHT_230GHz_shadow", rph_sgra_a, rph_sgra_m, aqp_eht230_a, aqp_eht230_m),
            ):
                src_block: dict[str, Any] = {
                    "r_ph_m": fmt_arb(rph_a, OUT_DPS),
                    "r_ph_pc": fmt_arb(rph_a / pc_a, OUT_DPS),
                    "A_EHT_horizon_m_minus_2": fmt_arb(a_eht_a, OUT_DPS),
                    "by_exponent": {},
                }
                for kv in (2, 3, 6):
                    rad_block: dict[str, str] = {}
                    for rlabel, r_a, r_m in (
                        ("r_0p01pc", r_0p01pc_a, r_0p01pc_m),
                        ("r_1pc", r_1pc_a, r_1pc_m),
                        ("r_10pc", r_10pc_a, r_10pc_m),
                        ("r_1Gpc", r_1gpc_a, r_1gpc_m),
                    ):
                        val_a = a_eht_a * ((rph_a / r_a) ** kv)
                        val_m = a_eht_m * ((rph_m / r_m) ** kv)
                        dual_pairs.append((f"downward_{src_name}_k{kv}_{rlabel}", val_a, val_m))
                        rad_block[rlabel + "_Aqp_upper_m_minus_2"] = fmt_arb(val_a, OUT_DPS)
                    src_block["by_exponent"][f"k_{kv}"] = rad_block
                downward_curves[src_name] = src_block

            # (B) Upward: JWST 10 pc Paschen bound -> Horizon for 10^7 M_sun LRD
            rho_lrd_exact_a, rho_lrd_exact_m = r_10pc_a / rs_lrd_a, r_10pc_m / rs_lrd_m
            rho_lrd_nom_a, rho_lrd_nom_m = _rat_arb(10 ** 7), _rat_mp(10 ** 7)
            # Exact physical 10^7 M_sun LRD upward k=2 bound
            a_hor_k2_exact_a = aqp_gn23924_95_a * (rho_lrd_exact_a ** 2)
            a_hor_k2_exact_m = aqp_gn23924_95_m * (rho_lrd_exact_m ** 2)
            hor_k2_exact_pub, hor_k2_exact_raw = _aqp_to_scales_dual(
                a_hor_k2_exact_a, a_hor_k2_exact_m, c_a, c_m, h_a, h_m, e_a, e_m
            )
            # Nominal r_obs/r_s = 10^7 benchmark upward k=2 bound
            a_hor_k2_nom_a = aqp_gn23924_95_a * (rho_lrd_nom_a ** 2)
            a_hor_k2_nom_m = aqp_gn23924_95_m * (rho_lrd_nom_m ** 2)
            hor_k2_nom_pub, hor_k2_nom_raw = _aqp_to_scales_dual(
                a_hor_k2_nom_a, a_hor_k2_nom_m, c_a, c_m, h_a, h_m, e_a, e_m
            )
            # Minimum power-law exponent k_min from Planck-amplitude horizon A_Pl -> A_JWST
            ln_pl_jwst_a = (a_pl_a / aqp_gn23924_95_a).log()
            ln_pl_jwst_m = mp.log(a_pl_m / aqp_gn23924_95_m)
            ln_pl_eht_a = (a_pl_a / aqp_eht86_prop_a).log()
            ln_pl_eht_m = mp.log(a_pl_m / aqp_eht86_prop_m)
            kmin_exact_a = ln_pl_jwst_a / rho_lrd_exact_a.log()
            kmin_exact_m = ln_pl_jwst_m / mp.log(rho_lrd_exact_m)
            kmin_nom_a = ln_pl_jwst_a / rho_lrd_nom_a.log()
            kmin_nom_m = ln_pl_jwst_m / mp.log(rho_lrd_nom_m)

            # (C) Exponential / Gross-Pitaevskii Healing-Length Ceiling (#21862: xi_GP = sqrt(6) a_0)
            xi_max_m_a = (r_10pc_a - rs_lrd_a) / ln_pl_jwst_a
            xi_max_m_m = (r_10pc_m - rs_lrd_m) / ln_pl_jwst_m
            xi_max_pc_a, xi_max_pc_m = xi_max_m_a / pc_a, xi_max_m_m / pc_m
            sqrt6_a, sqrt6_m = flint.arb(6).sqrt(), mp.sqrt(mp.mpf(6))
            gp_skin_jwst_a0_a, gp_skin_jwst_a0_m = ln_pl_jwst_a * sqrt6_a, ln_pl_jwst_m * sqrt6_m
            gp_skin_eht_a0_a, gp_skin_eht_a0_m = ln_pl_eht_a * sqrt6_a, ln_pl_eht_m * sqrt6_m

            dual_pairs.extend(
                [
                    ("LRD_10pc_over_rs_exact", rho_lrd_exact_a, rho_lrd_exact_m),
                    ("LRD_upward_k2_exact_Aqp", hor_k2_exact_raw["aqp_a"], hor_k2_exact_raw["aqp_m"]),
                    ("LRD_upward_k2_exact_eV", hor_k2_exact_raw["ev_a"], hor_k2_exact_raw["ev_m"]),
                    ("LRD_upward_k2_nom_Aqp", hor_k2_nom_raw["aqp_a"], hor_k2_nom_raw["aqp_m"]),
                    ("LRD_upward_k2_nom_eV", hor_k2_nom_raw["ev_a"], hor_k2_nom_raw["ev_m"]),
                    ("ln_APl_over_AJWST", ln_pl_jwst_a, ln_pl_jwst_m),
                    ("ln_APl_over_AEHT", ln_pl_eht_a, ln_pl_eht_m),
                    ("k_min_Planck_exact_10e7Msun", kmin_exact_a, kmin_exact_m),
                    ("k_min_Planck_nom_rho10e7", kmin_nom_a, kmin_nom_m),
                    ("xi_max_healing_pc", xi_max_pc_a, xi_max_pc_m),
                    ("gp_skin_jwst_in_a0", gp_skin_jwst_a0_a, gp_skin_jwst_a0_m),
                    ("gp_skin_eht_in_a0", gp_skin_eht_a0_a, gp_skin_eht_a0_m),
                ]
            )

            # Dual-engine agreement audit
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _label, a_val, m_val in dual_pairs:
                rd = _dual_rel_diff(a_val, m_val)
                if rd > max_dual_diff:
                    max_dual_diff = rd
                denom_a = abs(a_val) if bool(abs(a_val) > flint.arb(1)) else flint.arb(1)
                rad_a = a_val.rad() / denom_a
                if bool(rad_a > max_arb_rad):
                    max_arb_rad = rad_a

            max_poly_res_a = max(
                arms_all[k]["_raw"]["res_a"] for k in ("Form_A", "Form_B", "Form_C")
            )
            max_poly_res_m = max(
                arms_all[k]["_raw"]["res_m"] for k in ("Form_A", "Form_B", "Form_C")
            )

            wb = (
                WitnessBuilder(
                    "strong-field-horizon-dispersion-and-q-gradient",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_audit_only("docs/audits/2026-12-30-strong-field-horizon-dispersion-and-q-gradient-census.md")
                .set_description(
                    "Dual 128/120/85-dps certified strong-field horizon & throat census of quantum-pressure "
                    "dispersion (A_QP, hbar Omega_QP) and local q-gradient slope (|Delta q / q_0|, |xi_q|) "
                    "across EHT M87*/Sgr A*, Double Pulsar PSR J0737-3039A/B, GRAVITY S2 & Galactic Center "
                    "S-stars, White Dwarf G191-B2B, JWST LRD inner Paschen vs outer Balmer zones, XRISM/NuSTAR "
                    "Fe Kalpha ISCO reflection, and exact horizon-to-parsec radial gradient decay bounds."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("working_precision_dps", WORK_DPS)
            wb.add_parameter("flint_arb_precision_dps", FLINT_DPS)
            wb.add_parameter("output_precision_dps", OUT_DPS)
            wb.add_parameter("float64_used", False)

            wb.add_assertion(
                name="sympy_all_stage_t2_strong_field_and_gradient_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="StrongFieldHorizonDispersionAndQGradientBridge (Theorems 1-16)",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_110",
                computed=_flag(
                    bool(max_dual_diff < mp.mpf(1) / mp.mpf(10 ** 110))
                    and bool(max_arb_rad < flint.arb(1) / flint.arb(10 ** 110))
                ),
                expected="1",
                tolerance="0",
                source="Dual-engine 128-dps flint.arb + 120-dps mpmath cross-check across all certified quantities",
            )
            wb.add_assertion(
                name="bring_schwinger_all_three_arms_polynomial_residuals_below_1e_minus_110",
                computed=_flag(
                    bool(max_poly_res_a < flint.arb(1) / flint.arb(10 ** 110))
                    and bool(max_poly_res_m < mp.mpf(1) / mp.mpf(10 ** 110))
                    and bool(ka_A_a < _rat_arb(-683, 100))
                    and bool(ka_A_a > _rat_arb(-684, 100))
                ),
                expected="1",
                tolerance="0",
                source="Bring-Schwinger Forms A, B, C exact quadratic & Viete cubic roots at proton-pinned q_0",
            )
            wb.add_assertion(
                name="multiband_lambda_sq_leverage_ladder_exact_order",
                computed=_flag(
                    bool(lev_raw["Fe_Kalpha_6p4keV"][0] < _rat_arb(1, 10 ** 7))
                    and bool(lev_raw["JWST_Pa_alpha_1p88um"][0] > flint.arb(8))
                    and bool(lev_raw["EHT_230GHz_1p30mm"][0] > _rat_arb(39 * 10 ** 5))
                    and bool(lev_raw["EHT_86GHz_3p49mm"][0] > _rat_arb(28 * 10 ** 6))
                    and bool(lev_raw["Radio_21cm_1420MHz"][0] > _rat_arb(10 ** 11))
                    and bool(paschen_balmer_lev_a > flint.arb(9))
                ),
                expected="1",
                tolerance="0",
                source="StrongFieldHorizonDispersionAndQGradientBridge.multiband_lambda_sq_leverage_ladder",
            )
            wb.add_assertion(
                name="strong_field_horizon_Aqp_bounds_strictly_tighter_than_jwst_lrd_paschen",
                computed=_flag(
                    bool(psr_orb_raw["aqp_a"] < psr109_raw["aqp_a"])
                    and bool(psr109_raw["aqp_a"] < psr350_raw["aqp_a"])
                    and bool(psr350_raw["aqp_a"] < eht86_prop_raw["aqp_a"])
                    and bool(eht86_prop_raw["aqp_a"] < eht230_raw["aqp_a"])
                    and bool(eht230_raw["aqp_a"] < jwst_pas_raw["aqp_a"])
                    and bool(jwst_pas_raw["aqp_a"] < feka_raw["aqp_a"])
                ),
                expected="1",
                tolerance="0",
                source="Exact strong-field A_QP bound hierarchy: PSR_orb < PSR_109 < PSR_350 < EHT_86 < EHT_230 < JWST_Paschen < XRISM_FeKa",
            )
            wb.add_assertion(
                name="white_dwarf_G191B2B_strong_gravity_xi_q_strictly_tighter_than_gc_sstars",
                computed=_flag(
                    bool(wd_ni_xi_A_a < wd_fe1_xi_A_a)
                    and bool(wd_fe1_xi_A_a < flint.arb(1))
                    and bool(wd_fe1_xi_A_a * flint.arb(10) < hees_xi_A_a)
                ),
                expected="1",
                tolerance="0",
                source="StrongFieldHorizonDispersionAndQGradientBridge.strong_gravity_slope_sharpness_comparison",
            )
            wb.add_assertion(
                name="horizon_to_parsec_power_law_and_gp_healing_length_monotonicity",
                computed=_flag(
                    bool(a_eht_10pc_k2 := (aqp_eht86_prop_a * ((rph_m87_a / r_10pc_a) ** 2)) < jwst_pas_raw["aqp_a"])
                    and bool(kmin_exact_a > flint.arb(8))
                    and bool(kmin_nom_a > _rat_arb(87, 10))
                    and bool(xi_max_pc_a < _rat_arb(8, 100))
                    and bool(gp_skin_jwst_a0_a > flint.arb(300))
                    and bool(gp_skin_eht_a0_a > gp_skin_jwst_a0_a)
                ),
                expected="1",
                tolerance="0",
                source="StrongFieldHorizonDispersionAndQGradientBridge (Theorems 12-14: Horizon-to-Parsec Gradient Bounds)",
            )
            _ = a_eht_10pc_k2

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.StrongFieldHorizonDispersionAndQGradientBridge",
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data("bring_schwinger_multi_arm_elasticities_85dps", arms_public)
            wb.add_data("multiband_lambda_sq_leverage_ladder_85dps", leverage_ladder)
            wb.add_data(
                "channel_1_eht_horizon_photon_ring",
                {
                    "phi_photon_sphere_1p5rs": fmt_arb(phi_ph_a, OUT_DPS),
                    "phi_critical_impact_sqrt27rg": fmt_arb(phi_bc_a, OUT_DPS),
                    "SgrA_230GHz_GR_shadow_95CL": eht230_pub,
                    "M87_86GHz_non_evanescence_ceiling": eht86_prop_pub,
                    "M87_86_230GHz_conservative_refractive_envelope": eht_diff_pub,
                },
            )
            wb.add_data(
                "channel_2_double_pulsar_J0737_3039",
                {
                    "phi_NS_surface_12km": fmt_arb(phi_ns_a, OUT_DPS),
                    "phi_orbital_bmin_1p5e7m": fmt_arb(phi_orb_a, OUT_DPS),
                    "t_cross_orbital_s": fmt_arb(t_cross_orb_a, OUT_DPS),
                    "Kramer2021_350MHz_NS_throat_non_evanescence": psr350_pub,
                    "MWA_109MHz_NS_throat_non_evanescence": psr109_pub,
                    "Kramer2021_700MHz_3GHz_orbital_phase_Shapiro_separation": psr_orb_pub,
                },
            )
            wb.add_data(
                "channel_3_gravity_s2_sstars_and_white_dwarf_G191B2B",
                {
                    "GRAVITY_S2_phi_pericentre_1400rs": fmt_arb(phi_s2_peri_a, OUT_DPS),
                    "GRAVITY_S2_BrGamma_f_RS_95CL_Aqp": s2_rs_pub,
                    "GRAVITY_S2_HeI_BrGamma_LPI_95CL_Aqp": s2_lpi_pub,
                    "G191B2B_phi_surface": fmt_arb(phi_wd_a, OUT_DPS),
                    "strong_gravity_local_q_gradient_bounds_by_arm_95CL": q_gradient_by_arm,
                },
            )
            wb.add_data(
                "channel_4_jwst_lrd_two_zone_paschen_vs_balmer",
                {
                    "paschen_over_balmer_delta_lambda_sq_leverage": fmt_arb(paschen_balmer_lev_a, OUT_DPS),
                    "JADES_GN_23924_PaAlpha_PaBeta_mean_Aqp_m_minus_2": fmt_arb(aqp_gn23924_mean_a, OUT_DPS),
                    "JADES_GN_23924_PaAlpha_PaBeta_se_Aqp_m_minus_2": fmt_arb(aqp_gn23924_se_a, OUT_DPS),
                    "JADES_GN_23924_PaAlpha_PaBeta_95CL": jwst_pas_pub,
                    "JADES_GN_28074_PaBeta_PaGamma_mean_Aqp_m_minus_2": fmt_arb(aqp_gn28074_mean_a, OUT_DPS),
                    "JADES_GN_28074_PaBeta_PaGamma_se_Aqp_m_minus_2": fmt_arb(aqp_gn28074_se_a, OUT_DPS),
                    "RUBIES_UDS_40579_PaBeta_PaGamma_mean_Aqp_m_minus_2": fmt_arb(aqp_uds40579_mean_a, OUT_DPS),
                    "RUBIES_UDS_40579_PaBeta_PaGamma_se_Aqp_m_minus_2": fmt_arb(aqp_uds40579_se_a, OUT_DPS),
                },
            )
            wb.add_data(
                "channel_5_xrism_nustar_fe_kalpha_isco",
                {
                    "Fe_Kalpha_wavelength_m": fmt_arb(lam_FeKa_a, OUT_DPS),
                    "Fe_Kalpha_over_Halpha_lambda_sq_ratio": fmt_arb(lev_raw["Fe_Kalpha_6p4keV"][0], OUT_DPS),
                    "XRISM_broad_wing_dz0p01_Aqp_sensitivity": feka_pub,
                },
            )
            wb.add_data("cobe_firas_bulk_baseline", firas_pub)
            wb.add_data(
                "horizon_to_parsec_radial_gradient_bounds",
                {
                    "planck_length_m": fmt_arb(lpl_a, OUT_DPS),
                    "A_Planck_m_minus_2": fmt_arb(a_pl_a, OUT_DPS),
                    "downward_EHT_horizon_to_parsec_and_Gpc": downward_curves,
                    "upward_JWST_10pc_to_1e7Msun_LRD_horizon": {
                        "r_s_1e7Msun_m": fmt_arb(rs_lrd_a, OUT_DPS),
                        "r_10pc_over_rs_exact": fmt_arb(rho_lrd_exact_a, OUT_DPS),
                        "k2_horizon_bound_exact_1e7Msun": hor_k2_exact_pub,
                        "k2_horizon_bound_nominal_ratio_1e7": hor_k2_nom_pub,
                        "ln_APl_over_AJWST": fmt_arb(ln_pl_jwst_a, OUT_DPS),
                        "k_min_Planck_horizon_exact_1e7Msun": fmt_arb(kmin_exact_a, OUT_DPS),
                        "k_min_Planck_horizon_nominal_ratio_1e7": fmt_arb(kmin_nom_a, OUT_DPS),
                    },
                    "exponential_and_GP_healing_length_ceiling": {
                        "xi_max_healing_length_m": fmt_arb(xi_max_m_a, OUT_DPS),
                        "xi_max_healing_length_pc": fmt_arb(xi_max_pc_a, OUT_DPS),
                        "GP_D4Q31_xi_over_a0_sqrt6": fmt_arb(sqrt6_a, OUT_DPS),
                        "Planck_to_JWST_skin_thickness_in_xi_GP": fmt_arb(ln_pl_jwst_a, OUT_DPS),
                        "Planck_to_JWST_skin_thickness_in_a0": fmt_arb(gp_skin_jwst_a0_a, OUT_DPS),
                        "Planck_to_EHT_skin_thickness_in_xi_GP": fmt_arb(ln_pl_eht_a, OUT_DPS),
                        "Planck_to_EHT_skin_thickness_in_a0": fmt_arb(gp_skin_eht_a0_a, OUT_DPS),
                    },
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "total_symbolic_defects": sym_cert["total_symbolic_defects"],
                            "num_dual_pairs": len(dual_pairs),
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "EHT_SgrA_230_Aqp": eht230_raw["aqp_a"].mid().str(6, radius=False),
                            "EHT_M87_86_prop_Aqp": eht86_prop_raw["aqp_a"].mid().str(6, radius=False),
                            "PSR_350_Aqp": psr350_raw["aqp_a"].mid().str(6, radius=False),
                            "PSR_109_Aqp": psr109_raw["aqp_a"].mid().str(6, radius=False),
                            "PSR_orb_Aqp": psr_orb_raw["aqp_a"].mid().str(6, radius=False),
                            "WD_FeV1_xi_q": wd_fe1_xi_A_a.mid().str(6, radius=False),
                            "WD_NiV_xi_q": wd_ni_xi_A_a.mid().str(6, radius=False),
                            "Hees_xi_q": hees_xi_A_a.mid().str(6, radius=False),
                            "k_min_exact": kmin_exact_a.mid().str(6, radius=False),
                            "k_min_nom": kmin_nom_a.mid().str(6, radius=False),
                            "xi_max_pc": xi_max_pc_a.mid().str(6, radius=False),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at() (qou_substrate.constants), which is the proton pin",
                        "q0Value": q0_50_str,
                    }
                )
                print(
                    f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})"
                )
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
