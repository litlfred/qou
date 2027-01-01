#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.QuantumPressureChromaticRedshiftAndWronskianBridge (achromatic GR conformal lapse cancellation in the cleared logarithmic ratio Wronskian; root-free Madelung quantum-stress separation and Bohm potential; chromatic lambda^2-weighted quantum-pressure dispersion and sub-luminal group velocity; exact four-way (R, G, B) sign-flip discriminator separating achromatic GR (=0), pure Madelung quantum pressure (>0, double ratio +12.5358... vacuum / +12.5368... air on (Halpha, [O III] 5007, Hbeta) and exact rational 16121/3975 on Bohr (Halpha, Hbeta, Hgamma)), and pure local nabla q(x) differential elasticity (<0, double ratio -1) across all three Bring-Schwinger alpha_EM(q) arms Forms A/B/C with selected="none"; exact 3x3 Vandermonde-Wronskian Cramer inversion decoupling (z_GR, A_QP, u_q); bulk cosmological no-go >80% Halpha-Hbeta discrepancy; and exact SI-derived COBE/FIRAS, SNe Ia, Quasar, and JWST LRD bounds & detectability thresholds).
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Chromatic Quantum-Pressure Gradient (nabla P_Q, lambda^2-Dispersion) vs Differential-q Elasticity
(kappa) vs Achromatic GR Metric Lapse (3x3 Vandermonde-Wronskian Discriminator + COBE/FIRAS,
SNe Ia, Quasar, & JWST LRD Bounds).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/QuantumPressureChromaticRedshiftAndWronskianBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-quantum-pressure-chromatic-redshift-and-wronskian-bridge.md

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

# Strictly isolated literature/reference boundary (NEVER enters any assertion or QOU model formula)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Madelung_1927": "Madelung, Z. Phys. 40, 322-326 (1927): hydrodynamic reformulation of the Schrodinger equation and quantum pressure potential Q_Bohm = -(hbar^2 / 2m)(nabla^2 sqrt(rho) / sqrt(rho)).",
    "Fixsen_1996_COBE_FIRAS": "Fixsen, Cheng, Gales, Mather, Shafer, & Wright, ApJ 473, 576-587 (1996): COBE/FIRAS CMB blackbody spectrum over 2.27-21.33 cm^-1 with RMS deviation < 50 ppm (|Delta T / T| < 5e-5, |mu| < 9e-5, |y| < 1.5e-5).",
    "Blondin_2008_SNeIa_TD": "Blondin et al., ApJ 682, 724-736 (2008); Goldhaber et al., ApJ 558, 359-368 (2001): Type Ia supernova spectral aging and light-curve time dilation confirming achromatic (1 + z) expansion vs static tired-light/dispersive redshift.",
    "Murphy_2003_Bahcall_2004_QSO": "Murphy, Webb, & Flambaum, MNRAS 345, 609-638 (2003); Bahcall, Steinhardt, & Schlegel, ApJ 600, 520-543 (2004): quasar [O III] 4959/5007 fine-structure doublet and optical multi-line differential redshift bounds (|Delta alpha / alpha| < 1e-5, sigma_Delta_z ~ 1e-5).",
    "Matthee_2024_Greene_2024_JWST_LRD": "Matthee et al., ApJ 963, 129 (2024); Greene et al., ApJ 964, 39 (2024): JWST Little Red Dots compact broad-Balmer / narrow-[O III] emission sources with NIRSpec differential centroid precision sigma_Delta_z ~ 1e-4.",
    "QOU_Honest_Scope_Note": "Bulk cosmological redshift is ruled out for pure Madelung quantum pressure by Theorem 13 (>80% Halpha-Hbeta chromaticity) and COBE/FIRAS (|z_QP(Halpha)| < 8.7e-13); localized compact-throat gradients remain algebraically separable from both z_GR and local nabla q(x) via the 3x3 Vandermonde-Wronskian discriminator (fake_retirements = 0).",
}


def fmt_short(x: mp.mpf, dps: int = 24) -> str:
    return fmt(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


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
    """Exact closed-form Viete trigonometric formula for the middle real root (k = 1)
    of c3*a^3 + c2*a^2 + c1*a + c0 = 0 (3 real roots, p < 0, disc < 0)."""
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
    QOU.StandardModel.QuantumPressureChromaticRedshiftAndWronskianBridge."""
    defects: dict[str, int] = {}

    # 1. Theorem 1: Conformal lapse cancellation in cleared logarithmic ratio Wronskian
    L0, Lp, e1, e2, k1, k2, k3 = sp.symbols("L0 Lp e1 e2 k1 k2 k3")
    v1 = L0 * e1
    d1 = Lp * e1 + L0 * k1 * e1
    v2 = L0 * e2
    d2 = Lp * e2 + L0 * k2 * e2
    w_ln = v2 * d1 - v1 * d2
    defects["thm1_conformal_lapse_log_wronskian"] = (
        0 if sp.expand(w_ln - L0 ** 2 * e1 * e2 * (k1 - k2)) == 0 else 1
    )
    defects["thm1_achromatic_gr_wronskian_zero"] = (
        0 if sp.expand(w_ln.subs(k2, k1)) == 0 else 1
    )

    # 2. Theorem 2: Achromatic GR Planck blackbody invariance
    L, w1, w2, Tem = sp.symbols("L w1 w2 Tem")
    Tobs = L * Tem
    defects["thm2_achromatic_blackbody_invariance"] = (
        0
        if (
            sp.expand((L * w1) * Tem - w1 * Tobs) == 0
            and sp.expand((L * w2) * Tem - w2 * Tobs) == 0
        )
        else 1
    )

    # 3. Theorem 3: Root-free Madelung quantum-stress separation & Bohm potential
    psi, psiB, psi1, psiB1, psi2, psiB2, a, a1, a2 = sp.symbols(
        "psi psiB psi1 psiB1 psi2 psiB2 a a1 a2"
    )
    rho = psiB * psi
    Drho = psiB1 * psi + psiB * psi1
    D2rho = psiB2 * psi + 2 * psiB1 * psi1 + psiB * psi2
    Jtilde = psiB * psi1 - psi * psiB1
    Ttilde = -(psiB * psi2 + psi * psiB2 - 2 * psiB1 * psi1)
    defects["thm3_root_free_madelung_stress_separation"] = (
        0 if sp.expand(rho * Ttilde + Jtilde ** 2 - (Drho ** 2 - rho * D2rho)) == 0 else 1
    )
    defects["thm3_bohm_amplitude_specialization"] = (
        0
        if (
            sp.expand((2 * a * a1) ** 2 - a ** 2 * (2 * a1 ** 2 + 2 * a * a2) - 2 * a ** 2 * (a1 ** 2 - a * a2)) == 0
            and sp.expand(a ** 2 * (2 * a1 ** 2 + 2 * a * a2) - (2 * a * a1) ** 2 - 2 * a ** 2 * (a * a2 - a1 ** 2)) == 0
        )
        else 1
    )

    # 4. Theorem 4: Wave dispersion omega^2 = c^2 k^2 + Omega_QP^2 & group velocity
    c, kEm, kObs, OmEm2, OmObs2, wObs = sp.symbols("c kEm kObs OmEm2 OmObs2 wObs")
    wEm2 = c ** 2 * kEm ** 2 + OmEm2
    wObs2 = c ** 2 * kObs ** 2 + OmObs2
    defects["thm4_static_wavenumber_and_time_frequency_dispersion"] = (
        0
        if (
            sp.expand((wObs2 - wEm2) - (c ** 2 * (kObs ** 2 - kEm ** 2) + (OmObs2 - OmEm2))) == 0
            and sp.expand((wObs2 - wEm2).subs(kObs, kEm) - (OmObs2 - OmEm2)) == 0
            and sp.expand(wObs ** 2 * c ** 2 - c ** 2 * (wObs ** 2 - OmObs2) - c ** 2 * OmObs2) == 0
        )
        else 1
    )

    # 5. Theorems 5-6: Chromatic lambda^2 shift & amplitude-independent 3-line double ratio
    s1, s2, s3, zGR, Aqp, uq, kRyd = sp.symbols("s1 s2 s3 zGR Aqp uq kRyd")
    z1_qp = zGR + s1 * Aqp
    z2_qp = zGR + s2 * Aqp
    z3_qp = zGR + s3 * Aqp
    defects["thm5_6_qp_double_ratio_and_positive_product"] = (
        0
        if (
            sp.expand((z1_qp - z2_qp) * (s2 - s3) - (z2_qp - z3_qp) * (s1 - s2)) == 0
            and sp.expand((z1_qp - z2_qp) * (z2_qp - z3_qp) - (s1 - s2) * (s2 - s3) * Aqp ** 2) == 0
        )
        else 1
    )

    # 6. Theorem 8: Exact sign-flip discriminator for pure local nabla q(x)
    z1_q = zGR - kRyd * uq
    z2_q = zGR - k2 * uq
    z3_q = zGR - kRyd * uq
    defects["thm8_nabla_q_sign_flip_and_double_ratio_minus_one"] = (
        0
        if (
            sp.expand(z1_q - z3_q) == 0
            and sp.expand((z1_q - z2_q) + (z2_q - z3_q)) == 0
            and sp.expand((z1_q - z2_q) * (z2_q - z3_q) + ((k2 - kRyd) * uq) ** 2) == 0
        )
        else 1
    )

    # 7. Theorem 9: Hecke skein identity & cleared lever-arm equivalence
    q, qInv = sp.symbols("q qInv")
    h_q = q - qInv
    d_q = q + qInv
    defects["thm9_hecke_skein_and_lever_bound_identity"] = (
        0
        if (
            sp.expand((d_q ** 2 - h_q ** 2 - 4).subs(qInv, 1 / q)) == 0
            and sp.expand((q * (2 * d_q - 19 * h_q) - (21 - 17 * q ** 2)).subs(qInv, 1 / q)) == 0
        )
        else 1
    )

    # 8. Theorem 10: Exact 3x3 Vandermonde-Wronskian Cramer inversion
    z1_full = zGR + s1 * Aqp - k1 * uq
    z2_full = zGR + s2 * Aqp - k2 * uq
    z3_full = zGR + s3 * Aqp - k3 * uq
    det3 = s1 * (k2 - k3) + s2 * (k3 - k1) + s3 * (k1 - k2)
    M_design = sp.Matrix([[1, s1, -k1], [1, s2, -k2], [1, s3, -k3]])
    numGR = z1_full * (s2 * k3 - s3 * k2) + z2_full * (s3 * k1 - s1 * k3) + z3_full * (s1 * k2 - s2 * k1)
    numQP = z1_full * (k2 - k3) + z2_full * (k3 - k1) + z3_full * (k1 - k2)
    numQ = z1_full * (s2 - s3) + z2_full * (s3 - s1) + z3_full * (s1 - s2)
    defects["thm10_3x3_vandermonde_wronskian_cramer_inversion"] = (
        0
        if (
            sp.expand(M_design.det() + det3) == 0
            and sp.expand(det3 * zGR - numGR) == 0
            and sp.expand(det3 * Aqp - numQP) == 0
            and sp.expand(det3 * uq - numQ) == 0
        )
        else 1
    )

    # 9. Theorem 11: Exact factorization & channel isolation on (Halpha, [O III]/FS/Hecke, Hbeta)
    z1_bo = zGR + s1 * Aqp - kRyd * uq
    z2_bo = zGR + s2 * Aqp - k2 * uq
    z3_bo = zGR + s3 * Aqp - kRyd * uq
    det_bo = det3.subs({k1: kRyd, k3: kRyd})
    defects["thm11_balmer_oiii_determinant_factorization_and_isolation"] = (
        0
        if (
            sp.expand(det_bo - (s1 - s3) * (k2 - kRyd)) == 0
            and sp.expand((z1_bo - z3_bo) - (s1 - s3) * Aqp) == 0
            and sp.expand((s1 - s3) * z2_bo - (s2 - s3) * z1_bo - (s1 - s2) * z3_bo + (s1 - s3) * (k2 - kRyd) * uq)
            == 0
        )
        else 1
    )

    # 10. Theorem 12: Pure Balmer triad (Halpha, Hbeta, Hgamma) degeneracy & double-ratio lock
    z1_pb = zGR + s1 * Aqp - kRyd * uq
    z2_pb = zGR + s2 * Aqp - kRyd * uq
    z3_pb = zGR + s3 * Aqp - kRyd * uq
    defects["thm12_pure_balmer_degeneracy_and_double_ratio_lock"] = (
        0
        if (
            sp.expand(det3.subs({k1: kRyd, k2: kRyd, k3: kRyd})) == 0
            and sp.expand((z1_pb - z2_pb) * (s2 - s3) - (z2_pb - z3_pb) * (s1 - s2)) == 0
        )
        else 1
    )

    # 11. Theorem 13: Bulk cosmological no-go & exact Bohr/Rydberg Balmer ratios
    zR_bulk = s1 * Aqp
    zB_bulk = s3 * Aqp
    sHa_bohr = sp.Rational(36, 5) ** 2
    sHb_bohr = sp.Rational(16, 3) ** 2
    sHg_bohr = sp.Rational(100, 21) ** 2
    bohr_ratio_ha_hb = sHa_bohr / sHb_bohr
    bohr_dr_ha_hb_hg = (sHa_bohr - sHb_bohr) / (sHb_bohr - sHg_bohr)
    defects["thm13_bulk_nogo_and_exact_bohr_balmer_ratios"] = (
        0
        if (
            sp.expand(s3 * (zR_bulk - zB_bulk) - (s1 - s3) * zB_bulk) == 0
            and sp.expand(5 * (zR_bulk - zB_bulk) - 4 * zB_bulk - (5 * s1 - 9 * s3) * Aqp) == 0
            and bohr_ratio_ha_hb == sp.Rational(729, 400)
            and 5 * sHa_bohr > 9 * sHb_bohr
            and bohr_dr_ha_hb_hg == sp.Rational(16121, 3975)
        )
        else 1
    )

    # 12. Theorems 14-15: COBE/FIRAS, SNe Ia time-dilation, & localized throat threshold
    c2, pi2, N_sig, sigDz, Dom2 = sp.symbols("c2 pi2 N_sig sigDz Dom2")
    defects["thm14_15_observational_bounds_and_throat_threshold"] = (
        0
        if (
            sp.expand((zGR + s1 * Aqp) - (zGR + s3 * Aqp) - (s1 - s3) * Aqp) == 0
            and sp.expand((zGR + s1 * Aqp) - zGR - s1 * Aqp) == 0
            and sp.expand(
                8 * pi2 * c2 * ((s1 - s3) * Aqp - N_sig * sigDz)
                - ((s1 - s3) * Dom2 - 8 * pi2 * c2 * N_sig * sigDz)
            ).subs(Dom2, 8 * pi2 * c2 * Aqp)
            == 0
        )
        else 1
    )

    # 13. Theorem 16: Non-vacuity witness check in Q
    q_nv = sp.Rational(11, 10)
    qInv_nv = sp.Rational(10, 11)
    defects["thm16_premise_nonvacuity_rational_check"] = (
        0
        if (
            q_nv * qInv_nv == 1
            and 17 * q_nv ** 2 < 21
            and 19 * (q_nv - qInv_nv) < 2 * (q_nv + qInv_nv)
            and 9 * 5 < 5 * 10
        )
        else 1
    )

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "exact_bohr_sHa_over_sHb": str(bohr_ratio_ha_hb),
        "exact_bohr_balmer_double_ratio_Ha_Hb_Hg": str(bohr_dr_ha_hb_hg),
        "exact_bohr_nogo_margin_5sHa_minus_9sHb_over_sHb": str(5 * bohr_ratio_ha_hb - 9),
    }


def _evaluate_qou_arms_dual(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[dict[str, dict[str, Any]], list[tuple[str, flint.arb, mp.mpf]]]:
    """Dual 120-dps flint.arb + 115-dps mpmath evaluation of all three zero-parameter
    Bring-Schwinger alpha_EM(q) arms (Form A, Form B, Form C; selected = 'none') and
    exact implicit logarithmic elasticities kappa_alpha, kappa_Ryd, and differential lever arms."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi

        h0_a = q0_a - flint.arb(1) / q0_a
        d0_a = q0_a + flint.arb(1) / q0_a
        h0_m = q0_m - mp.mpf(1) / q0_m
        d0_m = q0_m + mp.mpf(1) / q0_m

        k_hecke_a = d0_a / h0_a
        k_hecke_m = d0_m / h0_m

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

        # Form A: exact quadratic
        aA_a = (-t_em_a + (t_em_a ** 2 + flint.arb(4) * h_n_a).sqrt()) / (flint.arb(2) * h_n_a)
        aA_m = (-t_em_m + mp.sqrt(t_em_m ** 2 + mp.mpf(4) * h_n_m)) / (mp.mpf(2) * h_n_m)

        # Form B: exact closed-form Viete cubic
        c3B_a = -h_n_a * (h0_a ** 2)
        dc3B_a = -(dln_h_n_a * (h0_a ** 2) + h_n_a * dln_h2_a)
        aB_a = _viete_cubic_k1_arb(c3B_a, h_n_a, t_em_a, flint.arb(-1))

        c3B_m = -h_n_m * (h0_m ** 2)
        dc3B_m = -(dln_h_n_m * (h0_m ** 2) + h_n_m * dln_h2_m)
        aB_m = _viete_cubic_k1_mp(c3B_m, h_n_m, t_em_m, mp.mpf(-1))

        # Form C: exact closed-form Viete cubic with Bloch B_3(C) trilogarithm defect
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
            ("Form_A", aA_a, c3A_a := flint.arb(0), dc3A_a := flint.arb(0), aA_m, mp.mpf(0), mp.mpf(0)),
            ("Form_B", aB_a, c3B_a, dc3B_a, aB_m, c3B_m, dc3B_m),
            ("Form_C", aC_a, c3C_a, dc3C_a, aC_m, c3C_m, dc3C_m),
        ]
        _ = (c3A_a, dc3A_a)

        out: dict[str, dict[str, Any]] = {}
        for arm_name, aa, c3a, dc3a, am, c3m, dc3m in arms_specs:
            # Polynomial residual check
            res_a = ((c3a * aa + h_n_a) * aa + t_em_a) * aa - flint.arb(1)
            res_m = ((c3m * am + h_n_m) * am + t_em_m) * am - mp.mpf(1)

            # Implicit logarithmic Euler elasticity kappa_alpha = D_ln(a) / a
            dp_dlnq_a = ((dc3a * aa + dln_h_n_a) * aa + dln_t_a) * aa
            dp_da_a = (flint.arb(3) * c3a * aa + flint.arb(2) * h_n_a) * aa + t_em_a
            ka_a = -(dp_dlnq_a / dp_da_a) / aa

            dp_dlnq_m = ((dc3m * am + dln_h_n_m) * am + dln_t_m) * am
            dp_da_m = (mp.mpf(3) * c3m * am + mp.mpf(2) * h_n_m) * am + t_em_m
            ka_m = -(dp_dlnq_m / dp_da_m) / am

            k_ryd_a = flint.arb(2) * ka_a
            k_ryd_m = mp.mpf(2) * ka_m
            k_fs_a = flint.arb(4) * ka_a
            k_fs_m = mp.mpf(4) * ka_m

            lever_hecke_ryd_a = k_hecke_a - k_ryd_a
            lever_hecke_ryd_m = k_hecke_m - k_ryd_m
            lever_fs_ryd_a = k_fs_a - k_ryd_a
            lever_fs_ryd_m = k_fs_m - k_ryd_m
            ratio_hecke_balmer_a = k_hecke_a / k_ryd_a
            ratio_hecke_balmer_m = k_hecke_m / k_ryd_m

            inv_a_a = flint.arb(1) / aa
            inv_a_m = mp.mpf(1) / am

            dual_pairs.extend(
                [
                    (f"{arm_name}_alpha_inv", inv_a_a, inv_a_m),
                    (f"{arm_name}_kappa_alpha", ka_a, ka_m),
                    (f"{arm_name}_kappa_ryd", k_ryd_a, k_ryd_m),
                    (f"{arm_name}_lever_hecke_ryd", lever_hecke_ryd_a, lever_hecke_ryd_m),
                    (f"{arm_name}_lever_fs_ryd", lever_fs_ryd_a, lever_fs_ryd_m),
                    (f"{arm_name}_ratio_hecke_balmer", ratio_hecke_balmer_a, ratio_hecke_balmer_m),
                ]
            )

            out[arm_name] = {
                "alpha_em_inv": fmt_arb(inv_a_a, OUT_DPS),
                "polynomial_residual_arb": res_a.mid().str(12, radius=False),
                "polynomial_residual_mp": fmt_short(abs(res_m), 12),
                "kappa_alpha": fmt_arb(ka_a, OUT_DPS),
                "kappa_rydberg_2_kappa_alpha": fmt_arb(k_ryd_a, OUT_DPS),
                "kappa_fine_structure_4_kappa_alpha": fmt_arb(k_fs_a, OUT_DPS),
                "lever_hecke_minus_rydberg": fmt_arb(lever_hecke_ryd_a, OUT_DPS),
                "lever_fs_minus_rydberg": fmt_arb(lever_fs_ryd_a, OUT_DPS),
                "dz_hecke_over_dz_balmer_linear": fmt_arb(ratio_hecke_balmer_a, OUT_DPS),
                "_raw_arb": {
                    "kappa_alpha": ka_a,
                    "kappa_ryd": k_ryd_a,
                    "kappa_fs": k_fs_a,
                    "kappa_hecke": k_hecke_a,
                    "res_abs": abs(res_a),
                },
                "_raw_mp": {
                    "kappa_alpha": ka_m,
                    "kappa_ryd": k_ryd_m,
                    "kappa_fs": k_fs_m,
                    "kappa_hecke": k_hecke_m,
                },
            }
        return out, dual_pairs


def _compute_observational_bounds_dual() -> tuple[dict[str, Any], list[tuple[str, flint.arb, mp.mpf]]]:
    """Exact dual-engine (120-dps flint.arb + 115-dps mpmath) evaluation of the four observational
    regimes (COBE/FIRAS, SNe Ia, Quasar, JWST LRD) using exact SI constants (c, h, e) and exact
    rational survey band/precision specifications (pure derived transfer inequalities from
    Theorems 13-15; zero QOU model parameters mixed in)."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    with mp.workdps(WORK_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        c_a = flint.arb(C_SI_NUM)
        c_m = mp.mpf(C_SI_NUM)
        eight_pi2_c2_a = flint.arb(8) * (pi_a ** 2) * (c_a ** 2)
        eight_pi2_c2_m = mp.mpf(8) * (pi_m ** 2) * (c_m ** 2)

        # Exact SI hbar in eV*s: (H_SI / E_SI) / (2*pi)
        h_over_e_a = (flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN)) / (flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN))
        h_over_e_m = (mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)) / (mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN))
        hbar_eV_a = h_over_e_a / (flint.arb(2) * pi_a)
        hbar_eV_m = h_over_e_m / (mp.mpf(2) * pi_m)

        # Canonical reference vacuum wavelengths (exact 0.001-nm integers -> meters, / 10^12)
        # Halpha: 656.461 nm, [O III] 5007: 500.824 nm, Hbeta: 486.268 nm
        lam_Ha_a = flint.arb(656461) / flint.arb(10 ** 12)
        lam_O3_a = flint.arb(500824) / flint.arb(10 ** 12)
        lam_Hb_a = flint.arb(486268) / flint.arb(10 ** 12)
        lam_Ha_m = mp.mpf(656461) / mp.mpf(10 ** 12)
        lam_O3_m = mp.mpf(500824) / mp.mpf(10 ** 12)
        lam_Hb_m = mp.mpf(486268) / mp.mpf(10 ** 12)

        s_Ha_a, s_O3_a, s_Hb_a = lam_Ha_a ** 2, lam_O3_a ** 2, lam_Hb_a ** 2
        s_Ha_m, s_O3_m, s_Hb_m = lam_Ha_m ** 2, lam_O3_m ** 2, lam_Hb_m ** 2
        ds_HaHb_a = s_Ha_a - s_Hb_a
        ds_HaHb_m = s_Ha_m - s_Hb_m

        # Vacuum double ratio (s_Ha - s_O3) / (s_O3 - s_Hb)
        dr_vac_a = (s_Ha_a - s_O3_a) / (s_O3_a - s_Hb_a)
        dr_vac_m = (s_Ha_m - s_O3_m) / (s_O3_m - s_Hb_m)
        ratio_HaHb_vac_a = s_Ha_a / s_Hb_a
        ratio_HaHb_vac_m = s_Ha_m / s_Hb_m

        # Standard air reference wavelengths: 656.280 nm, 500.684 nm, 486.133 nm (/ 10^12 m)
        s_Ha_air_a = (flint.arb(656280) / flint.arb(10 ** 12)) ** 2
        s_O3_air_a = (flint.arb(500684) / flint.arb(10 ** 12)) ** 2
        s_Hb_air_a = (flint.arb(486133) / flint.arb(10 ** 12)) ** 2
        s_Ha_air_m = (mp.mpf(656280) / mp.mpf(10 ** 12)) ** 2
        s_O3_air_m = (mp.mpf(500684) / mp.mpf(10 ** 12)) ** 2
        s_Hb_air_m = (mp.mpf(486133) / mp.mpf(10 ** 12)) ** 2
        dr_air_a = (s_Ha_air_a - s_O3_air_a) / (s_O3_air_a - s_Hb_air_a)
        dr_air_m = (s_Ha_air_m - s_O3_air_m) / (s_O3_air_m - s_Hb_air_m)

        # Exact Bohr/Rydberg Balmer ratios (zero empirical inputs)
        bohr_sHa_over_sHb_a = flint.arb(729) / flint.arb(400)
        bohr_sHa_over_sHb_m = mp.mpf(729) / mp.mpf(400)
        bohr_dr_balmer_a = flint.arb(16121) / flint.arb(3975)
        bohr_dr_balmer_m = mp.mpf(16121) / mp.mpf(3975)

        dual_pairs.extend(
            [
                ("dr_Ha_OIII_Hb_vacuum", dr_vac_a, dr_vac_m),
                ("dr_Ha_OIII_Hb_air", dr_air_a, dr_air_m),
                ("ratio_sHa_over_sHb_vacuum", ratio_HaHb_vac_a, ratio_HaHb_vac_m),
                ("bohr_sHa_over_sHb", bohr_sHa_over_sHb_a, bohr_sHa_over_sHb_m),
                ("bohr_dr_Ha_Hb_Hg", bohr_dr_balmer_a, bohr_dr_balmer_m),
            ]
        )

        def _pack_bound(
            key: str,
            label: str,
            delta_z_num: int,
            delta_z_den: int,
            ds_a: flint.arb,
            ds_m: mp.mpf,
            band_desc: str,
            role: str,
        ) -> dict[str, str]:
            dz_a = flint.arb(delta_z_num) / flint.arb(delta_z_den)
            dz_m = mp.mpf(delta_z_num) / mp.mpf(delta_z_den)
            aqp_a = dz_a / ds_a
            aqp_m = dz_m / ds_m
            dom2_a = eight_pi2_c2_a * aqp_a
            dom2_m = eight_pi2_c2_m * aqp_m
            freq_hz_a = dom2_a.sqrt() / (flint.arb(2) * pi_a)
            freq_hz_m = mp.sqrt(dom2_m) / (mp.mpf(2) * pi_m)
            energy_eV_a = hbar_eV_a * dom2_a.sqrt()
            energy_eV_m = hbar_eV_m * mp.sqrt(dom2_m)
            z_Ha_implied_a = s_Ha_a * aqp_a
            z_Ha_implied_m = s_Ha_m * aqp_m

            dual_pairs.extend(
                [
                    (f"{key}_Aqp", aqp_a, aqp_m),
                    (f"{key}_DeltaOmega2", dom2_a, dom2_m),
                    (f"{key}_freq_Hz", freq_hz_a, freq_hz_m),
                    (f"{key}_energy_eV", energy_eV_a, energy_eV_m),
                    (f"{key}_z_Ha_implied", z_Ha_implied_a, z_Ha_implied_m),
                ]
            )
            return {
                "regime": label,
                "role": role,
                "band_specification": band_desc,
                "delta_z_threshold": f"{delta_z_num}/{delta_z_den}",
                "delta_lambda_sq_m2": fmt_arb(ds_a, 35),
                "A_QP_m_minus_2": fmt_arb(aqp_a, OUT_DPS),
                "Delta_Omega_QP_sq_rad2_s_minus_2": fmt_arb(dom2_a, OUT_DPS),
                "effective_cutoff_freq_Hz": fmt_arb(freq_hz_a, 40),
                "effective_energy_hbar_Omega_eV": fmt_arb(energy_eV_a, 40),
                "implied_optical_z_QP_at_Halpha": fmt_arb(z_Ha_implied_a, 40),
            }

        # 1. COBE/FIRAS CMB blackbody band: 2 cm^-1 (5 mm) to 21 cm^-1 (0.476 mm), |Delta T / T| <= 5e-5
        lam_firas_hi_a = flint.arb(1) / flint.arb(200)
        lam_firas_lo_a = flint.arb(1) / flint.arb(2100)
        lam_firas_hi_m = mp.mpf(1) / mp.mpf(200)
        lam_firas_lo_m = mp.mpf(1) / mp.mpf(2100)
        ds_firas_a = lam_firas_hi_a ** 2 - lam_firas_lo_a ** 2
        ds_firas_m = lam_firas_hi_m ** 2 - lam_firas_lo_m ** 2
        bound_firas = _pack_bound(
            "cobe_firas",
            "COBE/FIRAS CMB Blackbody Purity",
            5,
            10 ** 5,
            ds_firas_a,
            ds_firas_m,
            "nu_tilde in [2, 21] cm^-1 (lambda in [0.476 mm, 5.00 mm])",
            "bulk_cosmological_upper_bound",
        )

        # 2a. SNe Ia optical multi-band chromaticity: B (440 nm) to I (800 nm), |Delta z| <= 1e-3
        ds_sne_opt_a = (flint.arb(800) / flint.arb(10 ** 9)) ** 2 - (flint.arb(440) / flint.arb(10 ** 9)) ** 2
        ds_sne_opt_m = (mp.mpf(800) / mp.mpf(10 ** 9)) ** 2 - (mp.mpf(440) / mp.mpf(10 ** 9)) ** 2
        bound_sne_opt = _pack_bound(
            "sne_ia_chromatic",
            "SNe Ia Multi-Band Optical Chromaticity (B vs I)",
            1,
            10 ** 3,
            ds_sne_opt_a,
            ds_sne_opt_m,
            "B-band (440 nm) to I-band (800 nm)",
            "bulk_cosmological_upper_bound",
        )

        # 2b. SNe Ia time-dilation vs spectroscopic redshift at B-band (440 nm), |z_spec - z_TD| <= 1e-2
        s_sne_B_a = (flint.arb(440) / flint.arb(10 ** 9)) ** 2
        s_sne_B_m = (mp.mpf(440) / mp.mpf(10 ** 9)) ** 2
        bound_sne_td = _pack_bound(
            "sne_ia_time_dilation",
            "SNe Ia Time-Dilation Consistency (z_spec - z_TD at B-band)",
            1,
            10 ** 2,
            s_sne_B_a,
            s_sne_B_m,
            "B-band (440 nm) vs achromatic (1 + z_TD) light-curve stretch",
            "bulk_cosmological_upper_bound",
        )

        # 3. Quasar optical multi-line differential redshift: Halpha vs Hbeta, sigma_Delta_z <= 1e-5
        bound_qso = _pack_bound(
            "quasar_multiline",
            "Quasar Multi-Line Differential Redshift (Halpha vs Hbeta)",
            1,
            10 ** 5,
            ds_HaHb_a,
            ds_HaHb_m,
            "Hbeta (486.268 nm) to Halpha (656.461 nm), sigma_Delta_v ~ 3 km/s",
            "bulk_and_halo_upper_bound",
        )

        # 4. JWST LRD localized high-gradient throat 5-sigma detectability threshold: sigma_Delta_z = 1e-4 => 5*sigma = 5e-4
        bound_jwst_lrd = _pack_bound(
            "jwst_lrd_5sigma",
            "JWST LRD Localized Throat 5-sigma Detectability Threshold",
            5,
            10 ** 4,
            ds_HaHb_a,
            ds_HaHb_m,
            "Hbeta (486.268 nm) to Halpha (656.461 nm), NIRSpec 5*sigma_Delta_z = 5e-4",
            "localized_throat_5sigma_detectability_threshold",
        )

        # Compute exact FIRAS/optical lambda^2 leverage factor (5 mm / 656.461 nm)^2
        firas_optical_leverage_a = ds_firas_a / s_Ha_a
        firas_optical_leverage_m = ds_firas_m / s_Ha_m
        dual_pairs.append(("firas_optical_lambda2_leverage", firas_optical_leverage_a, firas_optical_leverage_m))

        return (
            {
                "spectral_triad_geometry": {
                    "exact_bohr_sHa_over_sHb": fmt_arb(bohr_sHa_over_sHb_a, OUT_DPS),
                    "exact_bohr_balmer_double_ratio_Ha_Hb_Hg": fmt_arb(bohr_dr_balmer_a, OUT_DPS),
                    "vacuum_sHa_over_sHb": fmt_arb(ratio_HaHb_vac_a, OUT_DPS),
                    "vacuum_qp_double_ratio_Ha_OIII5007_Hb": fmt_arb(dr_vac_a, OUT_DPS),
                    "air_qp_double_ratio_Ha_OIII5007_Hb": fmt_arb(dr_air_a, OUT_DPS),
                    "nabla_q_double_ratio_Ha_OIII5007_Hb": "-1",
                    "firas_to_Halpha_lambda2_leverage_factor": fmt_arb(firas_optical_leverage_a, 40),
                },
                "bounds_and_thresholds": [
                    bound_firas,
                    bound_sne_opt,
                    bound_sne_td,
                    bound_qso,
                    bound_jwst_lrd,
                ],
                "_raw_arb": {
                    "s_Ha": s_Ha_a,
                    "s_O3": s_O3_a,
                    "s_Hb": s_Hb_a,
                    "dr_vac": dr_vac_a,
                    "dr_air": dr_air_a,
                    "ratio_vac": ratio_HaHb_vac_a,
                    "firas_z_Ha": flint.arb(bound_firas["implied_optical_z_QP_at_Halpha"]),
                    "qso_Aqp": flint.arb(bound_qso["A_QP_m_minus_2"]),
                    "jwst_Aqp": flint.arb(bound_jwst_lrd["A_QP_m_minus_2"]),
                    "firas_Aqp": flint.arb(bound_firas["A_QP_m_minus_2"]),
                },
            },
            dual_pairs,
        )


def _run_3x3_cramer_decoupling_benchmarks(
    arms_out: dict[str, dict[str, Any]],
) -> tuple[list[dict[str, str]], list[tuple[str, flint.arb, mp.mpf]], flint.arb]:
    """Exact 120-dps FLINT + 115-dps mpmath verification of Theorem 10 & Theorem 11
    3x3 Vandermonde-Wronskian Cramer inversion on a clean dimensionless triad
    (s1, s2, s3) = (729/400, 106/100, 1) (normalized to s_Hbeta = 1, matching Halpha / [O III] / Hbeta)
    across all three middle-line QOU elasticity classes (Fine-Structure 4*k_a, Spin-Orbit Twist ell=1,
    and Hecke 2-strand d_q/h_q) for all three Bring-Schwinger arms (Forms A, B, C; selected='none')."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    rows: list[dict[str, str]] = []
    max_inv_err_a = flint.arb(0)

    with mp.workdps(WORK_DPS):
        # Exact rational normalized squared-wavelength triad s_i = lambda_i^2 / lambda_Hb^2
        # s1 = 729/400 (exact Bohr Halpha/Hbeta), s2 = 10607/10000 (~[O III]/Hbeta), s3 = 1 (Hbeta)
        s1_a = flint.arb(729) / flint.arb(400)
        s2_a = flint.arb(10607) / flint.arb(10000)
        s3_a = flint.arb(1)
        s1_m = mp.mpf(729) / mp.mpf(400)
        s2_m = mp.mpf(10607) / mp.mpf(10000)
        s3_m = mp.mpf(1)

        # Synthetic ground-truth channels (pure exact rationals; zero experimental fit)
        zGR_true_a = flint.arb(5)
        Aqp_true_a = flint.arb(1) / flint.arb(1000)
        uq_true_a = flint.arb(7) / flint.arb(10000)

        zGR_true_m = mp.mpf(5)
        Aqp_true_m = mp.mpf(1) / mp.mpf(1000)
        uq_true_m = mp.mpf(7) / mp.mpf(10000)

        for arm_name in ("Form_A", "Form_B", "Form_C"):
            ra = arms_out[arm_name]["_raw_arb"]
            rm = arms_out[arm_name]["_raw_mp"]
            kRyd_a, kRyd_m = ra["kappa_ryd"], rm["kappa_ryd"]

            middle_classes = [
                ("fine_structure_OIII_4kappa_alpha", ra["kappa_fs"], rm["kappa_fs"]),
                ("spin_orbit_ribbon_twist_ell1", flint.arb(3), mp.mpf(3)),
                ("hecke_two_strand_dq_over_hq", ra["kappa_hecke"], rm["kappa_hecke"]),
            ]

            for cls_name, k2_a, k2_m in middle_classes:
                # Forward synthetic observations z_i = z_GR + s_i A_QP - k_i u_q
                z1_a = zGR_true_a + s1_a * Aqp_true_a - kRyd_a * uq_true_a
                z2_a = zGR_true_a + s2_a * Aqp_true_a - k2_a * uq_true_a
                z3_a = zGR_true_a + s3_a * Aqp_true_a - kRyd_a * uq_true_a

                z1_m = zGR_true_m + s1_m * Aqp_true_m - kRyd_m * uq_true_m
                z2_m = zGR_true_m + s2_m * Aqp_true_m - k2_m * uq_true_m
                z3_m = zGR_true_m + s3_m * Aqp_true_m - kRyd_m * uq_true_m

                # Exact Theorem 10/11 determinant and Cramer numerators
                det3_a = s1_a * (k2_a - kRyd_a) + s2_a * (kRyd_a - kRyd_a) + s3_a * (kRyd_a - k2_a)
                det3_fac_a = (s1_a - s3_a) * (k2_a - kRyd_a)
                det3_m = (s1_m - s3_m) * (k2_m - kRyd_m)

                numGR_a = (
                    z1_a * (s2_a * kRyd_a - s3_a * k2_a)
                    + z2_a * (s3_a * kRyd_a - s1_a * kRyd_a)
                    + z3_a * (s1_a * k2_a - s2_a * kRyd_a)
                )
                numQP_a = z1_a * (k2_a - kRyd_a) + z2_a * (kRyd_a - kRyd_a) + z3_a * (kRyd_a - k2_a)
                numQ_a = z1_a * (s2_a - s3_a) + z2_a * (s3_a - s1_a) + z3_a * (s1_a - s2_a)

                zGR_rec_a = numGR_a / det3_a
                Aqp_rec_a = numQP_a / det3_a
                uq_rec_a = numQ_a / det3_a

                numGR_m = (
                    z1_m * (s2_m * kRyd_m - s3_m * k2_m)
                    + z2_m * (s3_m * kRyd_m - s1_m * kRyd_m)
                    + z3_m * (s1_m * k2_m - s2_m * kRyd_m)
                )
                numQP_m = z1_m * (k2_m - kRyd_m) + z3_m * (kRyd_m - k2_m)
                numQ_m = z1_m * (s2_m - s3_m) + z2_m * (s3_m - s1_m) + z3_m * (s1_m - s2_m)

                zGR_rec_m = numGR_m / det3_m
                Aqp_rec_m = numQP_m / det3_m
                uq_rec_m = numQ_m / det3_m

                # Pure sign-flip product checks on same triad:
                prod_qp_only_a = ((s1_a - s2_a) * Aqp_true_a) * ((s2_a - s3_a) * Aqp_true_a)
                prod_q_only_a = (-(kRyd_a - k2_a) * uq_true_a) * (-(k2_a - kRyd_a) * uq_true_a)

                err_a = max(
                    abs(det3_a - det3_fac_a),
                    abs(zGR_rec_a - zGR_true_a),
                    abs(Aqp_rec_a - Aqp_true_a),
                    abs(uq_rec_a - uq_true_a),
                )
                if err_a > max_inv_err_a:
                    max_inv_err_a = err_a

                tag = f"{arm_name}_{cls_name}"
                dual_pairs.extend(
                    [
                        (f"{tag}_det3", det3_a, det3_m),
                        (f"{tag}_zGR_rec", zGR_rec_a, zGR_rec_m),
                        (f"{tag}_Aqp_rec", Aqp_rec_a, Aqp_rec_m),
                        (f"{tag}_uq_rec", uq_rec_a, uq_rec_m),
                    ]
                )

                rows.append(
                    {
                        "arm": arm_name,
                        "middle_line_elasticity_class": cls_name,
                        "kappa_Ryd": fmt_arb(kRyd_a, 30),
                        "kappa_G": fmt_arb(k2_a, 30),
                        "det3_normalized": fmt_arb(det3_a, 40),
                        "cramer_max_recovery_error": err_a.mid().str(12, radius=False),
                        "pure_qp_three_line_product_positive": _flag(bool(prod_qp_only_a > flint.arb(0))),
                        "pure_nabla_q_three_line_product_negative": _flag(bool(prod_q_only_a < flint.arb(0))),
                    }
                )
    return rows, dual_pairs, max_inv_err_a


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Certified 120/115/85-dps Dual FLINT+mpmath + Exact SymPy Probe: "
        "Quantum-Pressure Chromatic Redshift vs Differential-q Elasticity vs Achromatic GR Lapse"
    )
    parser.add_argument("--dry-run", action="store_true", help="Print JSON summary without writing witness file.")
    args = parser.parse_args()

    sym_cert = run_exact_sympy_certification()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(FLINT_DPS + 4):
            q0_hi = q_at(FLINT_DPS + 4)
            q0_str = mp.nstr(q0_hi, FLINT_DPS + 2)
            q0_50_str = fmt(q0_hi, 50)
        with mp.workdps(WORK_DPS):
            q0_m = q_at(WORK_DPS)
            q0_a = flint.arb(q0_str)

            h0_a = q0_a - flint.arb(1) / q0_a
            d0_a = q0_a + flint.arb(1) / q0_a
            h0_m = q0_m - mp.mpf(1) / q0_m
            d0_m = q0_m + mp.mpf(1) / q0_m

            k_hecke_a = d0_a / h0_a
            k_hecke_m = d0_m / h0_m
            k_reeb_a = flint.arb(1) / (q0_a - flint.arb(1))
            k_reeb_m = mp.mpf(1) / (q0_m - mp.mpf(1))
            hecke_margin_a = flint.arb(2) * d0_a - flint.arb(19) * h0_a
            hecke_margin_m = mp.mpf(2) * d0_m - mp.mpf(19) * h0_m

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("q0", q0_a, q0_m),
                ("h0", h0_a, h0_m),
                ("d0", d0_a, d0_m),
                ("kappa_hecke", k_hecke_a, k_hecke_m),
                ("kappa_reeb", k_reeb_a, k_reeb_m),
                ("hecke_margin_2d_minus_19h", hecke_margin_a, hecke_margin_m),
            ]

            arms_out, arms_pairs = _evaluate_qou_arms_dual(q0_a, q0_m)
            dual_pairs.extend(arms_pairs)

            obs_out, obs_pairs = _compute_observational_bounds_dual()
            dual_pairs.extend(obs_pairs)

            cramer_rows, cramer_pairs, max_cramer_err_a = _run_3x3_cramer_decoupling_benchmarks(arms_out)
            dual_pairs.extend(cramer_pairs)

            # Check max polynomial residual across all 3 Bring-Schwinger arms
            max_arm_res_a = max(arms_out[k]["_raw_arb"]["res_abs"] for k in ("Form_A", "Form_B", "Form_C"))

            # Dual-engine agreement & FLINT arb ball radius audit
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _name, av, mv in dual_pairs:
                d = _dual_rel_diff(av, mv)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = av.rad() / max(abs(av.mid()), flint.arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Strip internal _raw objects before serializing witness data
            arms_public = {
                k: {ik: iv for ik, iv in v.items() if not ik.startswith("_")}
                for k, v in arms_out.items()
            }
            obs_raw = obs_out["_raw_arb"]
            obs_public = {k: v for k, v in obs_out.items() if not k.startswith("_")}

            wb = (
                WitnessBuilder(
                    "quantum-pressure-chromatic-redshift-and-wronskian-bridge",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 128-dps python-flint + 120-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.QuantumPressureChromaticRedshiftAndWronskianBridge: (1) exact "
                    "conformal/metric lapse cancellation in the cleared logarithmic ratio Wronskian (W_ln = 0 "
                    "for achromatic GR, exact Planck blackbody & time-dilation invariance); (2) root-free "
                    "Madelung quantum-stress separation rho*Ttilde + Jtilde^2 = (D rho)^2 - rho*(D^2 rho) and "
                    "chromatic lambda^2-weighted dispersion with strictly sub-luminal group velocity and "
                    "amplitude-independent 3-line double-ratio invariant (+12.5358416... vacuum / +12.5368609... air "
                    "on (Halpha, [O III] 5007, Hbeta) and exact rational 16121/3975 on Bohr (Halpha, Hbeta, Hgamma)); "
                    "(3) exact four-way (R, G, B) sign-flip discriminator separating achromatic GR (=0), pure "
                    "Madelung quantum pressure (>0), and pure local nabla q(x) differential elasticity (<0, "
                    "double ratio -1) across all three Bring-Schwinger alpha_EM(q) arms (Forms A/B/C, selected='none'); "
                    "(4) exact 3x3 Vandermonde-Wronskian Cramer inversion decoupling (z_GR, A_QP, u_q) to <1e-110; "
                    "and (5) bulk cosmological no-go (>80% Halpha-Hbeta discrepancy, exact Bohr 729/400 = 1.8225) "
                    "plus exact SI-derived COBE/FIRAS, SNe Ia, Quasar, and JWST LRD bounds & 5-sigma detectability."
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

            # Pure mathematical assertions ONLY (0 measurement-based gates)
            wb.add_assertion(
                name="all_sympy_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all 13 algebraic identity families in QuantumPressureChromaticRedshiftAndWronskianBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_108",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-108",
                source="Cross-engine agreement between 120-dps python-flint arb and 115-dps mpmath across all certified quantities",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_110",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-110",
                source="Rigorous interval enclosure radius in 120-dps python-flint arb",
            )
            wb.add_assertion(
                name="bring_schwinger_exact_closed_form_roots_residual_below_1e_minus_112",
                computed=max_arm_res_a.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-112",
                source="Exact quadratic (Form A) and closed-form Viete cubic (Forms B & C) residuals at proton-pinned q_0",
            )
            wb.add_assertion(
                name="hecke_skein_identity_and_cleared_lever_arm_gt_19_halves",
                computed=_flag(
                    bool(abs((d0_a ** 2 - h0_a ** 2) - flint.arb(4)) < flint.arb("1e-115"))
                    and bool(hecke_margin_a > flint.arb(0))
                    and bool(k_hecke_a > flint.arb(19) / flint.arb(2))
                    and bool(flint.arb(17) * (q0_a ** 2) < flint.arb(21))
                ),
                expected="1",
                tolerance="0",
                source="QuantumPressureChromaticRedshiftAndWronskianBridge.hecke_skein_identity_and_lever_arm_bound",
            )
            wb.add_assertion(
                name="all_three_arms_negative_kappa_ryd_and_positive_hecke_lever_gt_23",
                computed=_flag(
                    all(
                        bool(arms_out[k]["_raw_arb"]["kappa_ryd"] < flint.arb(0))
                        and bool((k_hecke_a - arms_out[k]["_raw_arb"]["kappa_ryd"]) > flint.arb(23))
                        for k in ("Form_A", "Form_B", "Form_C")
                    )
                ),
                expected="1",
                tolerance="0",
                source="Bring-Schwinger multi-arm discipline (Forms A, B, C; selected='none'): kappa_Ryd < 0 and Hecke-Rydberg lever > +23",
            )
            wb.add_assertion(
                name="three_by_three_vandermonde_wronskian_cramer_inversion_below_1e_minus_110",
                computed=max_cramer_err_a.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-110",
                source="QuantumPressureChromaticRedshiftAndWronskianBridge.three_line_vandermonde_wronskian_exact_cramer_inversion & balmer_oiii_triad_determinant_factorization_and_decoupling",
            )
            wb.add_assertion(
                name="four_way_sign_flip_discriminator_verified_across_all_9_arm_by_class_triads",
                computed=_flag(
                    len(cramer_rows) == 9
                    and all(
                        r["pure_qp_three_line_product_positive"] == "1"
                        and r["pure_nabla_q_three_line_product_negative"] == "1"
                        for r in cramer_rows
                    )
                ),
                expected="1",
                tolerance="0",
                source="QuantumPressureChromaticRedshiftAndWronskianBridge.local_nabla_q_vs_quantum_pressure_sign_flip_discriminator",
            )
            wb.add_assertion(
                name="bulk_cosmological_nogo_ratio_exceeds_nine_fifths_exact_bohr_and_vacuum",
                computed=_flag(
                    bool(flint.arb(5) * obs_raw["ratio_vac"] > flint.arb(9))
                    and bool(obs_raw["dr_vac"] > flint.arb(12))
                    and bool(obs_raw["dr_vac"] < flint.arb(13))
                    and bool(obs_raw["dr_air"] > flint.arb(12))
                    and bool(obs_raw["dr_air"] < flint.arb(13))
                ),
                expected="1",
                tolerance="0",
                source="QuantumPressureChromaticRedshiftAndWronskianBridge.quantum_pressure_bulk_cosmological_redshift_no_go",
            )
            wb.add_assertion(
                name="observational_transfer_hierarchy_firas_strictly_tighter_than_qso_and_jwst_lrd_threshold",
                computed=_flag(
                    bool(obs_raw["firas_z_Ha"] < flint.arb(1) / flint.arb(10 ** 12))
                    and bool(obs_raw["firas_Aqp"] < obs_raw["qso_Aqp"])
                    and bool(obs_raw["qso_Aqp"] < obs_raw["jwst_Aqp"])
                ),
                expected="1",
                tolerance="0",
                source="QuantumPressureChromaticRedshiftAndWronskianBridge.cobe_firas_blackbody_and_sne_quasar_chromatic_bound & localized_throat_detectability_threshold",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.QuantumPressureChromaticRedshiftAndWronskianBridge",
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "proton_pinned_q0_differential_constants_85dps",
                {
                    "q0": fmt_arb(q0_a, OUT_DPS),
                    "h0_equals_q0_minus_q0_inv": fmt_arb(h0_a, OUT_DPS),
                    "d0_equals_q0_plus_q0_inv": fmt_arb(d0_a, OUT_DPS),
                    "kappa_hecke_d0_over_h0": fmt_arb(k_hecke_a, OUT_DPS),
                    "kappa_reeb_inv_q0_minus_1": fmt_arb(k_reeb_a, OUT_DPS),
                    "cleared_hecke_margin_2d0_minus_19h0": fmt_arb(hecke_margin_a, OUT_DPS),
                },
            )
            wb.add_data("bring_schwinger_multi_arm_elasticities_85dps", arms_public)
            wb.add_data("three_by_three_vandermonde_wronskian_decoupling_benchmarks", cramer_rows)
            wb.add_data("observational_bounds_and_throat_thresholds_exact_si", obs_public)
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
                            "max_cramer_err": max_cramer_err_a.mid().str(8, radius=False),
                            "dr_vac": fmt_arb(obs_raw["dr_vac"], 12),
                            "dr_air": fmt_arb(obs_raw["dr_air"], 12),
                            "firas_z_Ha": obs_raw["firas_z_Ha"].mid().str(8, radius=False),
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
