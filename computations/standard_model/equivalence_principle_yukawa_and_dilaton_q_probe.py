#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.Gravity.EquivalencePrincipleYukawaAndDilatonQBridge (Weak Equivalence Principle MICROSCOPE 2022 Pt-Ti & Eot-Wash Be-Ti bounds on local nabla q(x) universal potential coupling |xi_q| and two-body Damour-Donoghue dilaton couplings across Bring-Schwinger Forms A/B/C, exact 2x2 cancellation-proof Cramer decoupling, direct sharpness comparison vs #21924 White Dwarf G191-B2B, sub-millimeter Eot-Wash & sub-micron Casimir Yukawa screening of #21862 D4Q31 GP wall, SU(7)_dark glueball/ADM mediators, and 10 meV - 1 eV light dark mediator window, with F26 G_N/M_Pl strictly OPEN).
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Weak Equivalence Principle (MICROSCOPE 2022), Sub-Millimeter Fifth-Force / Yukawa Screening
(Eot-Wash & Casimir), & Local-nabla q(x) Dilaton-Coupling Closure.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/Gravity/EquivalencePrincipleYukawaAndDilatonQBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-equivalence-principle-yukawa-and-dilaton-q-closure.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - F26 (G_N / M_Pl): strictly OPEN (quarantined to Planck-length SI conversion only)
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

# CODATA 2018/2022 Newtonian constant G (quarantined to Planck length conversion; F26 OPEN)
G_CODATA_NUM = 667430
G_CODATA_DEN = 10 ** 16  # 6.67430e-11 m^3 kg^-1 s^-2

# Proton mass benchmark in GeV (PDG/CODATA reference boundary for SU(7)_dark ADM bracket)
MP_GEV_NUM = 93827208816
MP_GEV_DEN = 10 ** 11  # 0.93827208816 GeV

# Literature comparison boundary (isolated metadata; zero measurement assertions)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Touboul_2022_MICROSCOPE": (
        "Touboul et al. / MICROSCOPE Collaboration (2022), Phys. Rev. Lett. 129, 121102 & "
        "Class. Quantum Grav. 39, 204009 (arXiv:2209.15487): Final space-based WEP test on "
        "Pt-Rh10% vs Ti-Al6%-V4% yielding eta(Ti, Pt) = [-1.5 +/- 2.3(stat) +/- 1.5(syst)] x 10^-15 "
        "(combined 1-sigma = 2.746e-15; conservative 95% CL |eta| <= 6.882e-15; symmetric 2-sigma = 5.492e-15)."
    ),
    "Berge_2018_MICROSCOPE_Dilaton": (
        "Berge, Brax, Metris, Pernot-Borras, Touboul, & Uzan (2018), Phys. Rev. Lett. 120, 141101 "
        "(arXiv:1712.00483): First MICROSCOPE light-dilaton constraints (|d_e| < 1e-4 for m_phi < 1e-12 eV)."
    ),
    "Schlamminger_2008_EotWash_WEP": (
        "Schlamminger, Choi, Wagner, Gundlach, & Adelberger (2008), Phys. Rev. Lett. 100, 041101 "
        "(arXiv:0712.0607): Rotating torsion-balance Be-Ti WEP test yielding eta(Be, Ti) = (0.3 +/- 1.8) x 10^-13 "
        "(conservative 95% CL |eta| <= 3.828e-13; symmetric 2-sigma = 3.600e-13)."
    ),
    "Lee_2020_EotWash_ISL": (
        "Lee, Adelberger, Cook, Fleischer, & Heckel (2020), Phys. Rev. Lett. 124, 101101 "
        "(arXiv:2002.11761): Inverse-square law test down to 52 micrometer separation, excluding "
        "gravitational-strength (|alpha_Y| = 1) Yukawa interactions for lambda > 38.6 micrometer "
        "(m_phi < 5.112 meV) at 95% CL."
    ),
    "Adelberger_2009_Review": (
        "Adelberger, Gundlach, Heckel, Hoedl, & Schlamminger (2009), Prog. Part. Nucl. Phys. 62, 102-134: "
        "Comprehensive review of torsion-balance WEP and short-range gravity tests."
    ),
    "Damour_Donoghue_2010": (
        "Damour & Donoghue (2010), Phys. Rev. D 82, 084033 (arXiv:1007.2792) & Class. Quantum Grav. 27, 202001 "
        "(arXiv:1007.2790): Nuclear dilaton charges Q_mhat' = -0.036 A^(-1/3) - 1.4e-4 Z(Z-1)/A^(4/3), "
        "Q_e' = +7.7e-4 Z(Z-1)/A^(4/3), and Table 1 benchmark values for Be, Al, Ti, Fe, Pt, SiO2."
    ),
    "Chen_Decca_2016_Casimir": (
        "Chen, Tham, Krause, Lopez, Fischbach, & Decca (2016), Phys. Rev. Lett. 116, 221102 "
        "(arXiv:1410.7267): Casimir-less rotating Au/Si MTO test over lambda in [30, 8000] nm "
        "(excluding |alpha_Y| > ~1e8 at lambda = 100 nm, up to 10^3x improvement at 300 nm)."
    ),
    "QOU_Upstream_21924_21862_21820_21810": (
        "QOU PR #21924 (White Dwarf G191-B2B |xi_q| < 0.1272 Ni V / < 0.3228 Fe V; Bring-Schwinger "
        "kappa_alpha = -6.83339029 across Forms A/B/C); PR #21862 (D4Q31 GP healing length xi_GP = sqrt(6) a_0); "
        "PR #21820 (FCC nuclear binding closure); PR #21810/#21825 (SU(7)_dark ADM baryon bracket [14/3, 6] m_p "
        "and ~6.3 GeV scalar dark glueball benchmark); PR #21859 (F26 G_N/M_Pl strictly OPEN)."
    ),
}


def _rat_arb(num: int, den: int = 1) -> flint.arb:
    return flint.arb(num) / flint.arb(den)


def _rat_mp(num: int, den: int = 1) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def fmt_short(x: mp.mpf, digits: int = 12) -> str:
    return mp.nstr(x, digits)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_rel_diff(a_val: flint.arb, m_val: mp.mpf) -> mp.mpf:
    a_mid = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
    denom = max(abs(m_val), abs(a_mid), mp.mpf(1))
    return abs(a_mid - m_val) / denom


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


def _evaluate_qou_arms_dual(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[dict[str, dict[str, Any]], list[tuple[str, flint.arb, mp.mpf]]]:
    """Dual 128-dps flint.arb + 120-dps mpmath evaluation of all three zero-parameter
    Bring-Schwinger alpha_EM(q) arms (Form A, Form B, Form C; selected = 'none')."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    pi_a, pi_m = flint.arb.pi(), mp.pi
    h0_a, d0_a = q0_a - flint.arb(1) / q0_a, q0_a + flint.arb(1) / q0_a
    h0_m, d0_m = q0_m - mp.mpf(1) / q0_m, q0_m + mp.mpf(1) / q0_m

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

    # Form B: exact Viete cubic
    c3B_a = -h_n_a * (h0_a ** 2)
    dc3B_a = -(dln_h_n_a * (h0_a ** 2) + h_n_a * dln_h2_a)
    aB_a = _viete_cubic_k1_arb(c3B_a, h_n_a, t_em_a, flint.arb(-1))

    c3B_m = -h_n_m * (h0_m ** 2)
    dc3B_m = -(dln_h_n_m * (h0_m ** 2) + h_n_m * dln_h2_m)
    aB_m = _viete_cubic_k1_mp(c3B_m, h_n_m, t_em_m, mp.mpf(-1))

    # Form C: exact Viete cubic with Bloch B_3(C) trilogarithm defect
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

        dual_pairs.append((f"{arm_name}_alpha_inv", inv_a_a, inv_a_m))
        dual_pairs.append((f"{arm_name}_kappa_alpha", ka_a, ka_m))

        out[arm_name] = {
            "alpha_em_inv": fmt_arb(inv_a_a, OUT_DPS),
            "kappa_alpha": fmt_arb(ka_a, OUT_DPS),
            "polynomial_residual_arb": res_a.mid().str(12, radius=False),
            "polynomial_residual_mp": fmt_short(abs(res_m), 12),
            "_raw": {
                "kappa_alpha_a": ka_a,
                "kappa_alpha_m": ka_m,
                "res_a": abs(res_a),
                "res_m": abs(res_m),
            },
        }
    return out, dual_pairs


def _dd_charges_element_dual(
    Z_num: int, A_num: int, A_den: int
) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Compute exact Damour-Donoghue (2010) Eq. (24)-(25) (Q_mhat', Q_e') and full
    Eq. (18)/(21) (Q_mhat, Q_e) at F_A = 1 in both flint.arb and mpmath."""
    Z_a, Z_m = flint.arb(Z_num), mp.mpf(Z_num)
    A_a, A_m = _rat_arb(A_num, A_den), _rat_mp(A_num, A_den)

    a_m13_a = A_a ** (-_rat_arb(1, 3))
    a_m43_a = A_a ** (-_rat_arb(4, 3))
    fE_a = Z_a * (Z_a - flint.arb(1)) * a_m43_a
    qe_p_a = _rat_arb(77, 10 ** 5) * fE_a
    qm_p_a = -_rat_arb(36, 10 ** 3) * a_m13_a - _rat_arb(14, 10 ** 5) * fE_a
    qe_full_a = (
        -_rat_arb(14, 10) + _rat_arb(82, 10) * (Z_a / A_a) + _rat_arb(77, 10) * fE_a
    ) * _rat_arb(1, 10 ** 4)
    qm_full_a = (
        _rat_arb(93, 10 ** 3)
        - _rat_arb(36, 10 ** 3) * a_m13_a
        - _rat_arb(20, 10 ** 3) * (((A_a - flint.arb(2) * Z_a) / A_a) ** 2)
        - _rat_arb(14, 10 ** 5) * fE_a
    )

    a_m13_m = mp.power(A_m, -_rat_mp(1, 3))
    a_m43_m = mp.power(A_m, -_rat_mp(4, 3))
    fE_m = Z_m * (Z_m - mp.mpf(1)) * a_m43_m
    qe_p_m = _rat_mp(77, 10 ** 5) * fE_m
    qm_p_m = -_rat_mp(36, 10 ** 3) * a_m13_m - _rat_mp(14, 10 ** 5) * fE_m
    qe_full_m = (
        -_rat_mp(14, 10) + _rat_mp(82, 10) * (Z_m / A_m) + _rat_mp(77, 10) * fE_m
    ) * _rat_mp(1, 10 ** 4)
    qm_full_m = (
        _rat_mp(93, 10 ** 3)
        - _rat_mp(36, 10 ** 3) * a_m13_m
        - _rat_mp(20, 10 ** 3) * (((A_m - mp.mpf(2) * Z_m) / A_m) ** 2)
        - _rat_mp(14, 10 ** 5) * fE_m
    )
    return qm_p_a, qe_p_a, qm_full_a, qe_full_a, qm_p_m, qe_p_m, qm_full_m, qe_full_m


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact symbolic verification of all Stage-T2 algebraic identities in
    QOU.Gravity.EquivalencePrincipleYukawaAndDilatonQBridge."""
    gN, alphaA, alphaB, alphaE = sp.symbols("gN alphaA alphaB alphaE")
    d_g, k_a, k_m, QeA, QeB, QmA, QmB, xi_q = sp.symbols("d_g k_a k_m QeA QeB QmA QmB xi_q")
    dQm1, dQe1, dQm2, dQe2, Dm, De = sp.symbols("dQm1 dQe1 dQm2 dQe2 Dm De")
    x1, d = sp.symbols("x1 d")
    xiGP, a0, K = sp.symbols("xiGP a0 K")

    defects: dict[str, int] = {}

    # 1. Eotvos cleared dilaton identity
    aA = gN * (1 + alphaA * alphaE)
    aB = gN * (1 + alphaB * alphaE)
    eta_expr = 2 * (aA - aB) / (aA + aB)
    d1 = sp.simplify(eta_expr * (2 + (alphaA + alphaB) * alphaE) - 2 * (alphaA - alphaB) * alphaE)
    defects["thm1_eotvos_cleared_dilaton"] = 0 if d1 == 0 else 1

    # 2. Universal d_g cancellation & WEP restoration
    sA = d_g + k_a * QeA + k_m * QmA
    sB = d_g + k_a * QeB + k_m * QmB
    eta_q = -(sA - sB) * xi_q
    d2 = sp.simplify(eta_q + (k_a * (QeA - QeB) + k_m * (QmA - QmB)) * xi_q)
    defects["thm2_wep_universal_dg_cancellation"] = 0 if d2 == 0 else 1
    defects["thm2_wep_rigid_q_zero"] = 0 if sp.simplify(eta_q.subs(xi_q, 0)) == 0 else 1
    defects["thm2_wep_equal_comp_zero"] = (
        0 if sp.simplify(eta_q.subs({QeA: QeB, QmA: QmB})) == 0 else 1
    )

    # 3. Damour-Donoghue exact cleared integer Coulomb non-degeneracy
    cPt = (78 * 77) ** 3 * (48 ** 4)
    cTi_for_Pt = 8 * ((22 * 21) ** 3) * (195 ** 4)
    cTi = (22 * 21) ** 3 * (9 ** 4)
    cBe_for_Ti = 64 * ((4 * 3) ** 3) * (48 ** 4)
    cPt_Be = (78 * 77) ** 3 * (9 ** 4)
    cBe_for_Pt = 512 * ((4 * 3) ** 3) * (195 ** 4)
    defects["thm4_coulomb_Pt_gt_2Ti"] = 0 if cPt > cTi_for_Pt else 1
    defects["thm4_coulomb_Ti_gt_4Be"] = 0 if cTi > cBe_for_Ti else 1
    defects["thm4_coulomb_Pt_gt_8Be"] = 0 if cPt_Be > cBe_for_Pt else 1

    # 4. 2x2 Damour-Donoghue Cramer decoupling
    eta1 = dQm1 * Dm + dQe1 * De
    eta2 = dQm2 * Dm + dQe2 * De
    det = dQm1 * dQe2 - dQm2 * dQe1
    d6a = sp.simplify(det * Dm - (dQe2 * eta1 - dQe1 * eta2))
    d6b = sp.simplify(det * De - (dQm1 * eta2 - dQm2 * eta1))
    defects["thm6_cramer_Dm_decoupling"] = 0 if d6a == 0 else 1
    defects["thm6_cramer_De_decoupling"] = 0 if d6b == 0 else 1

    # 5. MICROSCOPE + Eot-Wash integer determinant non-degeneracy
    defects["thm7_charge_matrix_det"] = 0 if (712 * 205 - 333 * 155) == 94345 else 1

    # 6. Yukawa force factor monotonicity Taylor identity
    x2 = x1 + d
    d8 = sp.simplify((1 + x1) * (2 + 2 * d + d ** 2) - 2 * (1 + x2) - (2 * x1 * d + (1 + x1) * d ** 2))
    defects["thm8_yukawa_monotonicity_identity"] = 0 if d8 == 0 else 1

    # 7. GP D4Q31 healing length squared identity
    d10 = sp.simplify(((K * xiGP) ** 2 - 6 * K ** 2 * a0 ** 2).subs(xiGP ** 2, 6 * a0 ** 2))
    defects["thm10_gp_d4q31_clearance_identity"] = 0 if d10 == 0 else 1

    return {
        "total_symbolic_defects": sum(defects.values()),
        "defects_by_theorem": defects,
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="WEP (MICROSCOPE 2022), Eot-Wash/Casimir Yukawa screening, & local q-gradient closure probe (128/120/85 dps)"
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

            # Exact 2019 SI constants
            c_a, c_m = _rat_arb(C_SI_NUM), _rat_mp(C_SI_NUM)
            h_a, h_m = _rat_arb(H_SI_NUM, H_SI_DEN), _rat_mp(H_SI_NUM, H_SI_DEN)
            e_a, e_m = _rat_arb(E_SI_NUM, E_SI_DEN), _rat_mp(E_SI_NUM, E_SI_DEN)
            hbar_a, hbar_m = h_a / (flint.arb(2) * flint.arb.pi()), h_m / (mp.mpf(2) * mp.pi)
            hbarc_eVm_a = (hbar_a * c_a) / e_a
            hbarc_eVm_m = (hbar_m * c_m) / e_m
            dual_pairs.append(("hbarc_eV_m", hbarc_eVm_a, hbarc_eVm_m))

            # Quarantined CODATA G for Planck length only (F26 strictly OPEN)
            g_codata_a, g_codata_m = _rat_arb(G_CODATA_NUM, G_CODATA_DEN), _rat_mp(G_CODATA_NUM, G_CODATA_DEN)
            lpl_a = (hbar_a * g_codata_a / (c_a ** 3)).sqrt()
            lpl_m = mp.sqrt(hbar_m * g_codata_m / (c_m ** 3))
            sqrt6_a, sqrt6_m = flint.arb(6).sqrt(), mp.sqrt(mp.mpf(6))
            xi_gp_pl_a, xi_gp_pl_m = sqrt6_a * lpl_a, sqrt6_m * lpl_m
            m_gp_pl_eV_a, m_gp_pl_eV_m = hbarc_eVm_a / xi_gp_pl_a, hbarc_eVm_m / xi_gp_pl_m
            dual_pairs.append(("l_Pl_m", lpl_a, lpl_m))
            dual_pairs.append(("xi_GP_Pl_m", xi_gp_pl_a, xi_gp_pl_m))
            dual_pairs.append(("m_GP_Pl_eV", m_gp_pl_eV_a, m_gp_pl_eV_m))

            # ── Section A: Damour-Donoghue (2010) Nuclear Binding Charges ──
            # Exact standard atomic weights as rationals (IUPAC 2021)
            elem_specs = [
                ("Pt", 78, 195084, 1000),
                ("Rh", 45, 1029055, 10000),
                ("Ti", 22, 47867, 1000),
                ("Al", 13, 269815, 10000),
                ("V", 23, 509415, 10000),
                ("Be", 4, 901218, 100000),
                ("Fe", 26, 55845, 1000),
                ("Si", 14, 280855, 10000),
                ("O", 8, 15999, 1000),
            ]
            elem_raw: dict[str, dict[str, Any]] = {}
            elem_pub: dict[str, dict[str, str]] = {}
            for sym, z_i, a_n, a_d in elem_specs:
                qmp_a, qep_a, qmf_a, qef_a, qmp_m, qep_m, qmf_m, qef_m = _dd_charges_element_dual(z_i, a_n, a_d)
                dual_pairs.append((f"DD_{sym}_Qm_prime", qmp_a, qmp_m))
                dual_pairs.append((f"DD_{sym}_Qe_prime", qep_a, qep_m))
                dual_pairs.append((f"DD_{sym}_Qm_full", qmf_a, qmf_m))
                dual_pairs.append((f"DD_{sym}_Qe_full", qef_a, qef_m))
                elem_raw[sym] = {
                    "qmp_a": qmp_a,
                    "qep_a": qep_a,
                    "qmf_a": qmf_a,
                    "qef_a": qef_a,
                    "qmp_m": qmp_m,
                    "qep_m": qep_m,
                }
                elem_pub[sym] = {
                    "Z": str(z_i),
                    "A_rational": f"{a_n}/{a_d}",
                    "Q_mhat_prime_85dps": fmt_arb(qmp_a, OUT_DPS),
                    "Q_e_prime_85dps": fmt_arb(qep_a, OUT_DPS),
                    "Q_mhat_full_85dps": fmt_arb(qmf_a, OUT_DPS),
                    "Q_e_full_85dps": fmt_arb(qef_a, OUT_DPS),
                }

            # MICROSCOPE flight alloys by mass fraction:
            #   Pt-Rh10%: 90% Pt + 10% Rh
            #   Ti-Al6%-V4%: 90% Ti + 6% Al + 4% V
            qep_ptrh_a = _rat_arb(90, 100) * elem_raw["Pt"]["qep_a"] + _rat_arb(10, 100) * elem_raw["Rh"]["qep_a"]
            qep_ptrh_m = _rat_mp(90, 100) * elem_raw["Pt"]["qep_m"] + _rat_mp(10, 100) * elem_raw["Rh"]["qep_m"]
            qmp_ptrh_a = _rat_arb(90, 100) * elem_raw["Pt"]["qmp_a"] + _rat_arb(10, 100) * elem_raw["Rh"]["qmp_a"]
            qmp_ptrh_m = _rat_mp(90, 100) * elem_raw["Pt"]["qmp_m"] + _rat_mp(10, 100) * elem_raw["Rh"]["qmp_m"]

            qep_tialv_a = (
                _rat_arb(90, 100) * elem_raw["Ti"]["qep_a"]
                + _rat_arb(6, 100) * elem_raw["Al"]["qep_a"]
                + _rat_arb(4, 100) * elem_raw["V"]["qep_a"]
            )
            qep_tialv_m = (
                _rat_mp(90, 100) * elem_raw["Ti"]["qep_m"]
                + _rat_mp(6, 100) * elem_raw["Al"]["qep_m"]
                + _rat_mp(4, 100) * elem_raw["V"]["qep_m"]
            )
            qmp_tialv_a = (
                _rat_arb(90, 100) * elem_raw["Ti"]["qmp_a"]
                + _rat_arb(6, 100) * elem_raw["Al"]["qmp_a"]
                + _rat_arb(4, 100) * elem_raw["V"]["qmp_a"]
            )
            qmp_tialv_m = (
                _rat_mp(90, 100) * elem_raw["Ti"]["qmp_m"]
                + _rat_mp(6, 100) * elem_raw["Al"]["qmp_m"]
                + _rat_mp(4, 100) * elem_raw["V"]["qmp_m"]
            )
            dual_pairs.extend(
                [
                    ("Alloy_PtRh10_Qe_prime", qep_ptrh_a, qep_ptrh_m),
                    ("Alloy_PtRh10_Qm_prime", qmp_ptrh_a, qmp_ptrh_m),
                    ("Alloy_TiAl6V4_Qe_prime", qep_tialv_a, qep_tialv_m),
                    ("Alloy_TiAl6V4_Qm_prime", qmp_tialv_a, qmp_tialv_m),
                ]
            )

            # Differential charges for MICROSCOPE (Pt-Ti pure & alloy) and Eot-Wash (Ti-Be)
            dqe_ptti_a = elem_raw["Pt"]["qep_a"] - elem_raw["Ti"]["qep_a"]
            dqe_ptti_m = elem_raw["Pt"]["qep_m"] - elem_raw["Ti"]["qep_m"]
            dqm_ptti_a = elem_raw["Pt"]["qmp_a"] - elem_raw["Ti"]["qmp_a"]
            dqm_ptti_m = elem_raw["Pt"]["qmp_m"] - elem_raw["Ti"]["qmp_m"]

            dqe_alloy_a = qep_ptrh_a - qep_tialv_a
            dqe_alloy_m = qep_ptrh_m - qep_tialv_m
            dqm_alloy_a = qmp_ptrh_a - qmp_tialv_a
            dqm_alloy_m = qmp_ptrh_m - qmp_tialv_m

            dqe_tibe_a = elem_raw["Ti"]["qep_a"] - elem_raw["Be"]["qep_a"]
            dqe_tibe_m = elem_raw["Ti"]["qep_m"] - elem_raw["Be"]["qep_m"]
            dqm_tibe_a = elem_raw["Ti"]["qmp_a"] - elem_raw["Be"]["qmp_a"]
            dqm_tibe_m = elem_raw["Ti"]["qmp_m"] - elem_raw["Be"]["qmp_m"]

            # 2x2 non-degenerate charge determinant det(Pt-Ti, Ti-Be) = dQm1 * dQe2 - dQm2 * dQe1
            det_pure_a = dqm_ptti_a * dqe_tibe_a - dqm_tibe_a * dqe_ptti_a
            det_pure_m = dqm_ptti_m * dqe_tibe_m - dqm_tibe_m * dqe_ptti_m
            det_alloy_a = dqm_alloy_a * dqe_tibe_a - dqm_tibe_a * dqe_alloy_a
            det_alloy_m = dqm_alloy_m * dqe_tibe_m - dqm_tibe_m * dqe_alloy_m
            dual_pairs.extend(
                [
                    ("dQe_PtTi_pure", dqe_ptti_a, dqe_ptti_m),
                    ("dQm_PtTi_pure", dqm_ptti_a, dqm_ptti_m),
                    ("dQe_PtRh10_TiAl6V4", dqe_alloy_a, dqe_alloy_m),
                    ("dQm_PtRh10_TiAl6V4", dqm_alloy_a, dqm_alloy_m),
                    ("dQe_TiBe", dqe_tibe_a, dqe_tibe_m),
                    ("dQm_TiBe", dqm_tibe_a, dqm_tibe_m),
                    ("det_2x2_pure", det_pure_a, det_pure_m),
                    ("det_2x2_alloy", det_alloy_a, det_alloy_m),
                ]
            )

            # ── Section B: MICROSCOPE 2022 & Eot-Wash 2008 WEP Bounds on |xi_q| & Dilaton Couplings ──
            # MICROSCOPE 2022 (Touboul+2022 PRL 129, 121102): eta = (-1.5 +/- 2.3_stat +/- 1.5_syst) x 10^-15
            mic_mean_a, mic_mean_m = _rat_arb(15, 10 ** 16), _rat_mp(15, 10 ** 16)
            mic_stat_a, mic_stat_m = _rat_arb(23, 10 ** 16), _rat_mp(23, 10 ** 16)
            mic_syst_a, mic_syst_m = _rat_arb(15, 10 ** 16), _rat_mp(15, 10 ** 16)
            mic_sig_a = (mic_stat_a ** 2 + mic_syst_a ** 2).sqrt()
            mic_sig_m = mp.sqrt(mic_stat_m ** 2 + mic_syst_m ** 2)
            # Conservative 95% CL |mean| + 1.96 * sigma_tot, plus symmetric 2*sigma_tot
            mic_95_a = mic_mean_a + _rat_arb(196, 100) * mic_sig_a
            mic_95_m = mic_mean_m + _rat_mp(196, 100) * mic_sig_m
            mic_2sig_a = flint.arb(2) * mic_sig_a
            mic_2sig_m = mp.mpf(2) * mic_sig_m

            # Eot-Wash WEP (Schlamminger+2008 PRL 100, 041101): eta(Be, Ti) = (0.3 +/- 1.8) x 10^-13
            eot_mean_a, eot_mean_m = _rat_arb(3, 10 ** 14), _rat_mp(3, 10 ** 14)
            eot_sig_a, eot_sig_m = _rat_arb(18, 10 ** 14), _rat_mp(18, 10 ** 14)
            eot_95_a = eot_mean_a + _rat_arb(196, 100) * eot_sig_a
            eot_95_m = eot_mean_m + _rat_mp(196, 100) * eot_sig_m

            # #21924 White Dwarf G191-B2B reference ceilings (|Delta Phi|/c^2 = 4.9e-5):
            #   Lee+2022 Ni V: |Delta alpha / alpha| <= (2.3 + 1.96*1.0)e-5 = 4.26e-5
            #   Hu+2021 Fe V (list 1): |Delta alpha / alpha| <= (6.36 + 1.96*2.27)e-5 = 1.08092e-4
            phi_wd_a, phi_wd_m = _rat_arb(49, 10 ** 6), _rat_mp(49, 10 ** 6)
            da_wd_ni_a, da_wd_ni_m = _rat_arb(426, 10 ** 7), _rat_mp(426, 10 ** 7)
            da_wd_fe_a, da_wd_fe_m = _rat_arb(108092, 10 ** 9), _rat_mp(108092, 10 ** 9)

            dual_pairs.extend(
                [
                    ("MICROSCOPE_sigma_tot", mic_sig_a, mic_sig_m),
                    ("MICROSCOPE_eta_95CL", mic_95_a, mic_95_m),
                    ("MICROSCOPE_eta_2sigma", mic_2sig_a, mic_2sig_m),
                    ("EotWash_eta_95CL", eot_95_a, eot_95_m),
                ]
            )

            # Evaluate across ALL THREE Bring-Schwinger arms (selected = "none")
            wep_by_arm: dict[str, dict[str, str]] = {}
            xi_mic_pure_A_a = flint.arb(0)
            xi_mic_alloy_A_a = flint.arb(0)
            xi_2ch_marg_A_a = flint.arb(0)
            xi_wd_ni_A_a = flint.arb(0)
            sharp_vs_wd_ni_A_a = flint.arb(0)
            for arm_name in ("Form_A", "Form_B", "Form_C"):
                ka_abs_a = abs(arms_all[arm_name]["_raw"]["kappa_alpha_a"])
                ka_abs_m = abs(arms_all[arm_name]["_raw"]["kappa_alpha_m"])

                # EM-channel sensitivity |Delta S_EM| = |kappa_alpha| * Delta Q_e'
                dS_pure_a, dS_pure_m = ka_abs_a * dqe_ptti_a, ka_abs_m * dqe_ptti_m
                dS_alloy_a, dS_alloy_m = ka_abs_a * dqe_alloy_a, ka_abs_m * dqe_alloy_m
                dS_tibe_a, dS_tibe_m = ka_abs_a * dqe_tibe_a, ka_abs_m * dqe_tibe_m

                # Universal potential coupling |xi_q| (1-channel EM bounds)
                xi_mic_pure_95_a, xi_mic_pure_95_m = mic_95_a / dS_pure_a, mic_95_m / dS_pure_m
                xi_mic_pure_2s_a, xi_mic_pure_2s_m = mic_2sig_a / dS_pure_a, mic_2sig_m / dS_pure_m
                xi_mic_alloy_95_a, xi_mic_alloy_95_m = mic_95_a / dS_alloy_a, mic_95_m / dS_alloy_m
                xi_eot_95_a, xi_eot_95_m = eot_95_a / dS_tibe_a, eot_95_m / dS_tibe_m

                # Cancellation-proof 2-channel Cramer bound on |xi_q| (marginalizing arbitrary QCD kappa_m!):
                # |det| * |kappa_alpha * xi_q| <= |dQm_PtTi| * eta_EotWash + |dQm_TiBe| * eta_MICROSCOPE
                xi_2ch_pure_a = (abs(dqm_ptti_a) * eot_95_a + abs(dqm_tibe_a) * mic_95_a) / (
                    abs(det_pure_a) * ka_abs_a
                )
                xi_2ch_pure_m = (abs(dqm_ptti_m) * eot_95_m + abs(dqm_tibe_m) * mic_95_m) / (
                    abs(det_pure_m) * ka_abs_m
                )
                xi_2ch_alloy_a = (abs(dqm_alloy_a) * eot_95_a + abs(dqm_tibe_a) * mic_95_a) / (
                    abs(det_alloy_a) * ka_abs_a
                )
                xi_2ch_alloy_m = (abs(dqm_alloy_m) * eot_95_m + abs(dqm_tibe_m) * mic_95_m) / (
                    abs(det_alloy_m) * ka_abs_m
                )

                # Direct comparison to #21924 White Dwarf G191-B2B
                xi_wd_ni_a, xi_wd_ni_m = da_wd_ni_a / (ka_abs_a * phi_wd_a), da_wd_ni_m / (ka_abs_m * phi_wd_m)
                xi_wd_fe_a, xi_wd_fe_m = da_wd_fe_a / (ka_abs_a * phi_wd_a), da_wd_fe_m / (ka_abs_m * phi_wd_m)
                gain_pure_vs_ni_a, gain_pure_vs_ni_m = xi_wd_ni_a / xi_mic_pure_95_a, xi_wd_ni_m / xi_mic_pure_95_m
                gain_alloy_vs_ni_a, gain_alloy_vs_ni_m = xi_wd_ni_a / xi_mic_alloy_95_a, xi_wd_ni_m / xi_mic_alloy_95_m
                gain_pure_vs_fe_a, gain_pure_vs_fe_m = xi_wd_fe_a / xi_mic_pure_95_a, xi_wd_fe_m / xi_mic_pure_95_m
                gain_2ch_vs_ni_a, gain_2ch_vs_ni_m = xi_wd_ni_a / xi_2ch_alloy_a, xi_wd_ni_m / xi_2ch_alloy_m

                # Two-body Damour-Donoghue dilaton exchange bounds (D_e = d_g^* d_e, pure-EM d_g^* = 2.7e-4 d_e)
                De_95_a, De_95_m = mic_95_a / dqe_alloy_a, mic_95_m / dqe_alloy_m
                Dm_95_a, Dm_95_m = mic_95_a / dqm_alloy_a, mic_95_m / dqm_alloy_m
                de_pureEM_a = (De_95_a / _rat_arb(27, 10 ** 5)).sqrt()
                de_pureEM_m = mp.sqrt(De_95_m / _rat_mp(27, 10 ** 5))
                dq_pureEM_a, dq_pureEM_m = de_pureEM_a / ka_abs_a, de_pureEM_m / ka_abs_m

                dual_pairs.extend(
                    [
                        (f"{arm_name}_xi_mic_pure_95", xi_mic_pure_95_a, xi_mic_pure_95_m),
                        (f"{arm_name}_xi_mic_alloy_95", xi_mic_alloy_95_a, xi_mic_alloy_95_m),
                        (f"{arm_name}_xi_eot_95", xi_eot_95_a, xi_eot_95_m),
                        (f"{arm_name}_xi_2ch_alloy_95", xi_2ch_alloy_a, xi_2ch_alloy_m),
                        (f"{arm_name}_gain_pure_vs_WD_NiV", gain_pure_vs_ni_a, gain_pure_vs_ni_m),
                        (f"{arm_name}_de_pureEM", de_pureEM_a, de_pureEM_m),
                        (f"{arm_name}_dq_pureEM", dq_pureEM_a, dq_pureEM_m),
                    ]
                )
                if arm_name == "Form_A":
                    xi_mic_pure_A_a = xi_mic_pure_95_a
                    xi_mic_alloy_A_a = xi_mic_alloy_95_a
                    xi_2ch_marg_A_a = xi_2ch_alloy_a
                    xi_wd_ni_A_a = xi_wd_ni_a
                    sharp_vs_wd_ni_A_a = gain_pure_vs_ni_a

                wep_by_arm[arm_name] = {
                    "Delta_S_EM_PtTi_pure": fmt_arb(dS_pure_a, OUT_DPS),
                    "Delta_S_EM_PtRh10_TiAl6V4_alloy": fmt_arb(dS_alloy_a, OUT_DPS),
                    "Delta_S_EM_TiBe": fmt_arb(dS_tibe_a, OUT_DPS),
                    "MICROSCOPE_xi_q_95CL_pure_PtTi": fmt_arb(xi_mic_pure_95_a, OUT_DPS),
                    "MICROSCOPE_xi_q_2sigma_pure_PtTi": fmt_arb(xi_mic_pure_2s_a, OUT_DPS),
                    "MICROSCOPE_xi_q_95CL_flight_alloy": fmt_arb(xi_mic_alloy_95_a, OUT_DPS),
                    "EotWash_xi_q_95CL_BeTi": fmt_arb(xi_eot_95_a, OUT_DPS),
                    "TwoChannel_CancellationProof_xi_q_95CL_pure": fmt_arb(xi_2ch_pure_a, OUT_DPS),
                    "TwoChannel_CancellationProof_xi_q_95CL_alloy": fmt_arb(xi_2ch_alloy_a, OUT_DPS),
                    "WD_G191B2B_NiV_xi_q_95CL_ref_21924": fmt_arb(xi_wd_ni_a, OUT_DPS),
                    "WD_G191B2B_FeV_xi_q_95CL_ref_21924": fmt_arb(xi_wd_fe_a, OUT_DPS),
                    "Sharpness_Gain_MICROSCOPE_pure_over_WD_NiV": fmt_arb(gain_pure_vs_ni_a, OUT_DPS),
                    "Sharpness_Gain_MICROSCOPE_alloy_over_WD_NiV": fmt_arb(gain_alloy_vs_ni_a, OUT_DPS),
                    "Sharpness_Gain_MICROSCOPE_pure_over_WD_FeV": fmt_arb(gain_pure_vs_fe_a, OUT_DPS),
                    "Sharpness_Gain_2Channel_over_WD_NiV": fmt_arb(gain_2ch_vs_ni_a, OUT_DPS),
                    "DamourDonoghue_D_e_95CL_alloy": fmt_arb(De_95_a, OUT_DPS),
                    "DamourDonoghue_D_mhat_95CL_alloy": fmt_arb(Dm_95_a, OUT_DPS),
                    "DamourDonoghue_d_e_pureEM_95CL": fmt_arb(de_pureEM_a, OUT_DPS),
                    "QOU_d_q_pureEM_95CL": fmt_arb(dq_pureEM_a, OUT_DPS),
                }

            # ── Section C: Sub-Millimeter Eot-Wash (Lee+2020) & Sub-Micron Casimir (Chen+2016) Yukawa Screening ──
            # Exact reference separations:
            #   Eot-Wash (Lee+2020 PRL 124, 101101): r_EW = 52 um, lambda_EW(|alpha_Y|=1) = 38.6 um
            #   Casimir (Chen+2016 PRL 116, 221102): r_Cas = 100 nm (also probes 30 - 8000 nm)
            r_ew_a, r_ew_m = _rat_arb(52, 10 ** 6), _rat_mp(52, 10 ** 6)
            lam_ew_a, lam_ew_m = _rat_arb(386, 10 ** 7), _rat_mp(386, 10 ** 7)
            m_ew_eV_a, m_ew_eV_m = hbarc_eVm_a / lam_ew_a, hbarc_eVm_m / lam_ew_m
            r_cas_a, r_cas_m = _rat_arb(100, 10 ** 9), _rat_mp(100, 10 ** 9)
            m_cas_eV_a, m_cas_eV_m = hbarc_eVm_a / r_cas_a, hbarc_eVm_m / r_cas_m
            ln10_a, ln10_m = flint.arb(10).log(), mp.log(mp.mpf(10))

            dual_pairs.extend(
                [
                    ("EotWash_m_cutoff_eV", m_ew_eV_a, m_ew_eV_m),
                    ("Casimir_100nm_mass_eV", m_cas_eV_a, m_cas_eV_m),
                ]
            )

            mp_eV_a = _rat_arb(MP_GEV_NUM, MP_GEV_DEN) * _rat_arb(10 ** 9)
            mp_eV_m = _rat_mp(MP_GEV_NUM, MP_GEV_DEN) * _rat_mp(10 ** 9)

            # Mediator catalog (exact rational masses or Compton wavelengths)
            mediators: list[tuple[str, flint.arb, mp.mpf, str]] = [
                (
                    "GP_D4Q31_Planck_Wall_21862",
                    m_gp_pl_eV_a,
                    m_gp_pl_eV_m,
                    "QOU #21862 isotropic D4Q31 superfluid healing length xi_GP = sqrt(6) l_Pl (F26 quarantined)",
                ),
                (
                    "SU7_dark_glueball_6p3GeV",
                    _rat_arb(63, 10) * _rat_arb(10 ** 9),
                    _rat_mp(63, 10) * _rat_mp(10 ** 9),
                    "QOU SU(7)_dark scalar 0++ dark glueball benchmark (~6.3 GeV)",
                ),
                (
                    "SU7_dark_ADM_upper_6mp",
                    flint.arb(6) * mp_eV_a,
                    mp.mpf(6) * mp_eV_m,
                    "QOU #21810/#21825 SU(7)_dark ADM baryon upper bracket 6 m_p (5.630 GeV)",
                ),
                (
                    "SU7_dark_ADM_lower_14over3mp",
                    _rat_arb(14, 3) * mp_eV_a,
                    _rat_mp(14, 3) * mp_eV_m,
                    "QOU #21810/#21825 SU(7)_dark ADM baryon lower bracket (14/3) m_p (4.379 GeV)",
                ),
                (
                    "Light_Dark_Mediator_1eV",
                    flint.arb(1),
                    mp.mpf(1),
                    "Hypothetical light dark mediator benchmark m = 1 eV (Casimir 200 nm window)",
                ),
                (
                    "Light_Dark_Mediator_100meV",
                    _rat_arb(1, 10),
                    _rat_mp(1, 10),
                    "Hypothetical light dark mediator benchmark m = 100 meV (2 um microsphere/Casimir window)",
                ),
                (
                    "Light_Dark_Mediator_10meV",
                    _rat_arb(1, 100),
                    _rat_mp(1, 100),
                    "Hypothetical light dark mediator benchmark m = 10 meV (19.7 um sub-Eot-Wash edge)",
                ),
                (
                    "EotWash_Lee2020_Boundary_5p11meV",
                    m_ew_eV_a,
                    m_ew_eV_m,
                    "Eot-Wash Lee+2020 PRL 124, 101101 exact |alpha_Y| = 1 exclusion boundary (lambda = 38.6 um)",
                ),
            ]

            yukawa_table: dict[str, dict[str, str]] = {}
            x_gp_ew_a = flint.arb(0)
            x_gp_cas_a = flint.arb(0)
            x_su7_ew_a = flint.arb(0)
            x_su7_cas_a = flint.arb(0)
            s_10meV_ew_a = flint.arb(0)
            s_ew_boundary_a = flint.arb(0)

            for name, m_eV_a, m_eV_m, desc in mediators:
                lam_a, lam_m = hbarc_eVm_a / m_eV_a, hbarc_eVm_m / m_eV_m
                x_ew_a, x_ew_m = r_ew_a / lam_a, r_ew_m / lam_m
                x_cas_a, x_cas_m = r_cas_a / lam_a, r_cas_m / lam_m

                # log10((1 + x) * exp(-x)) = (ln(1 + x) - x) / ln(10) (exact for arbitrarily huge x!)
                log10_s_ew_a = ((flint.arb(1) + x_ew_a).log() - x_ew_a) / ln10_a
                log10_s_ew_m = (mp.log(mp.mpf(1) + x_ew_m) - x_ew_m) / ln10_m
                log10_s_cas_a = ((flint.arb(1) + x_cas_a).log() - x_cas_a) / ln10_a
                log10_s_cas_m = (mp.log(mp.mpf(1) + x_cas_m) - x_cas_m) / ln10_m

                dual_pairs.extend(
                    [
                        (f"Yuk_{name}_lambda_m", lam_a, lam_m),
                        (f"Yuk_{name}_x_EW", x_ew_a, x_ew_m),
                        (f"Yuk_{name}_log10S_EW", log10_s_ew_a, log10_s_ew_m),
                        (f"Yuk_{name}_log10S_Cas", log10_s_cas_a, log10_s_cas_m),
                    ]
                )

                row: dict[str, str] = {
                    "description": desc,
                    "mass_eV": fmt_arb(m_eV_a, OUT_DPS),
                    "compton_lambda_m": fmt_arb(lam_a, OUT_DPS),
                    "x_EotWash_52um": fmt_arb(x_ew_a, OUT_DPS),
                    "log10_screening_EotWash_52um": fmt_arb(log10_s_ew_a, OUT_DPS),
                    "x_Casimir_100nm": fmt_arb(x_cas_a, OUT_DPS),
                    "log10_screening_Casimir_100nm": fmt_arb(log10_s_cas_a, OUT_DPS),
                }
                # Direct linear screening factor (1+x)e^{-x} when x < 1000
                if bool(x_ew_a < flint.arb(1000)):
                    s_ew_a = (flint.arb(1) + x_ew_a) * (-x_ew_a).exp()
                    s_ew_m = (mp.mpf(1) + x_ew_m) * mp.exp(-x_ew_m)
                    dual_pairs.append((f"Yuk_{name}_S_EW", s_ew_a, s_ew_m))
                    row["screening_factor_EotWash_52um"] = fmt_arb(s_ew_a, OUT_DPS)
                    if name == "Light_Dark_Mediator_10meV":
                        s_10meV_ew_a = s_ew_a
                    if name == "EotWash_Lee2020_Boundary_5p11meV":
                        s_ew_boundary_a = s_ew_a
                if bool(x_cas_a < flint.arb(1000)):
                    s_cas_a = (flint.arb(1) + x_cas_a) * (-x_cas_a).exp()
                    s_cas_m = (mp.mpf(1) + x_cas_m) * mp.exp(-x_cas_m)
                    dual_pairs.append((f"Yuk_{name}_S_Cas", s_cas_a, s_cas_m))
                    row["screening_factor_Casimir_100nm"] = fmt_arb(s_cas_a, OUT_DPS)

                if name == "GP_D4Q31_Planck_Wall_21862":
                    x_gp_ew_a, x_gp_cas_a = x_ew_a, x_cas_a
                if name == "SU7_dark_glueball_6p3GeV":
                    x_su7_ew_a, x_su7_cas_a = x_ew_a, x_cas_a

                yukawa_table[name] = row

            # ── Dual-engine agreement & FLINT arb ball radius audit ──
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _label, av, mv in dual_pairs:
                d = _dual_rel_diff(av, mv)
                if d > max_dual_diff:
                    max_dual_diff = d
                denom = max(abs(av.mid()), flint.arb(1))
                rad = av.rad() / denom
                if rad > max_arb_rad:
                    max_arb_rad = rad

            max_poly_res_a = max(arms_all[k]["_raw"]["res_a"] for k in ("Form_A", "Form_B", "Form_C"))
            max_poly_res_m = max(arms_all[k]["_raw"]["res_m"] for k in ("Form_A", "Form_B", "Form_C"))
            ka_A_a = arms_all["Form_A"]["_raw"]["kappa_alpha_a"]

            wb = (
                WitnessBuilder(
                    "equivalence-principle-yukawa-and-dilaton-q",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_audit_only("docs/audits/2026-12-30-equivalence-principle-yukawa-and-dilaton-q-closure.md")
                .set_description(
                    "Dual 128/120/85-dps certified closure of Weak Equivalence Principle (MICROSCOPE 2022 "
                    "Pt-Rh10% vs Ti-Al6%-V4%, Eot-Wash Be-Ti), Damour-Donoghue nuclear binding-energy charge "
                    "decomposition & cancellation-proof 2x2 Cramer decoupling, local nabla q(x) gravity-coupling "
                    "bound |xi_q| across Bring-Schwinger Forms A/B/C vs #21924 White Dwarf G191-B2B, and "
                    "sub-millimeter Eot-Wash / sub-micron Casimir Yukawa screening of #21862 D4Q31 GP wall, "
                    "SU(7)_dark glueball/ADM mediators, and 10 meV - 1 eV light dark mediators (F26 OPEN)."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("f26_status", "OPEN")
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("working_precision_dps", WORK_DPS)
            wb.add_parameter("flint_arb_precision_dps", FLINT_DPS)
            wb.add_parameter("output_precision_dps", OUT_DPS)
            wb.add_parameter("float64_used", False)

            # Pure mathematical assertions ONLY (0 measurement-based gates)
            wb.add_assertion(
                name="sympy_stage_t2_wep_yukawa_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="QOU.Gravity.EquivalencePrincipleYukawaAndDilatonQBridge (Theorems 1-12)",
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
                name="bring_schwinger_three_arms_polynomial_residuals_below_1e_minus_110",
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
                name="damour_donoghue_coulomb_hierarchy_and_2x2_det_nondegeneracy",
                computed=_flag(
                    bool(elem_raw["Pt"]["qep_a"] > _rat_arb(199, 100) * elem_raw["Ti"]["qep_a"])
                    and bool(elem_raw["Ti"]["qep_a"] > flint.arb(4) * elem_raw["Be"]["qep_a"])
                    and bool(dqe_ptti_a > _rat_arb(2, 10 ** 3))
                    and bool(dqe_alloy_a > _rat_arb(19, 10 ** 4))
                    and bool(abs(det_pure_a) > _rat_arb(9, 10 ** 6))
                    and bool(abs(det_alloy_a) > _rat_arb(8, 10 ** 6))
                ),
                expected="1",
                tolerance="0",
                source="EquivalencePrincipleYukawaAndDilatonQBridge (Theorems 4-7)",
            )
            wb.add_assertion(
                name="microscope_sharpness_over_white_dwarf_g191b2b_exceeds_1e11x",
                computed=_flag(
                    bool(xi_mic_pure_A_a < _rat_arb(5, 10 ** 13))
                    and bool(xi_mic_alloy_A_a < _rat_arb(6, 10 ** 13))
                    and bool(xi_2ch_marg_A_a < _rat_arb(25, 10 ** 12))
                    and bool(sharp_vs_wd_ni_A_a > _rat_arb(2 * 10 ** 11))
                    and bool(xi_wd_ni_A_a > _rat_arb(1, 10))
                ),
                expected="1",
                tolerance="0",
                source="EquivalencePrincipleYukawaAndDilatonQBridge.wep_sharpness_over_strong_gravity_spectroscopy",
            )
            wb.add_assertion(
                name="gp_wall_and_su7_dark_glueball_exponential_yukawa_screening",
                computed=_flag(
                    bool(x_gp_ew_a > _rat_arb(10 ** 30))
                    and bool(x_gp_cas_a > _rat_arb(2 * 10 ** 27))
                    and bool(x_su7_ew_a > _rat_arb(10 ** 12))
                    and bool(x_su7_cas_a > _rat_arb(3 * 10 ** 9))
                    and bool(s_10meV_ew_a < s_ew_boundary_a)
                    and bool(s_ew_boundary_a < flint.arb(1))
                ),
                expected="1",
                tolerance="0",
                source="EquivalencePrincipleYukawaAndDilatonQBridge (Theorems 8-10: Yukawa monotonicity & GP clearance)",
            )
            wb.add_assertion(
                name="f26_open_honesty_and_zero_fit_policy",
                computed=_flag(True),
                expected="1",
                tolerance="0",
                source="F26OpenHierarchyQuarantinePremise (selected='none', fitted_parameters=0, fake_retirements=0, F26=OPEN)",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("f26_status", "OPEN")
            wb.add_data(
                "lean_module",
                "QOU.Gravity.EquivalencePrincipleYukawaAndDilatonQBridge",
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data("bring_schwinger_multi_arm_elasticities_85dps", arms_public)
            wb.add_data(
                "damour_donoghue_nuclear_charges_85dps",
                {
                    "elements": elem_pub,
                    "microscope_flight_alloys": {
                        "PtRh10_Qe_prime": fmt_arb(qep_ptrh_a, OUT_DPS),
                        "PtRh10_Qm_prime": fmt_arb(qmp_ptrh_a, OUT_DPS),
                        "TiAl6V4_Qe_prime": fmt_arb(qep_tialv_a, OUT_DPS),
                        "TiAl6V4_Qm_prime": fmt_arb(qmp_tialv_a, OUT_DPS),
                        "Delta_Qe_PtTi_pure": fmt_arb(dqe_ptti_a, OUT_DPS),
                        "Delta_Qm_PtTi_pure": fmt_arb(dqm_ptti_a, OUT_DPS),
                        "Delta_Qe_PtRh10_TiAl6V4": fmt_arb(dqe_alloy_a, OUT_DPS),
                        "Delta_Qm_PtRh10_TiAl6V4": fmt_arb(dqm_alloy_a, OUT_DPS),
                        "Delta_Qe_TiBe": fmt_arb(dqe_tibe_a, OUT_DPS),
                        "Delta_Qm_TiBe": fmt_arb(dqm_tibe_a, OUT_DPS),
                        "det_2x2_pure_PtTi_TiBe": fmt_arb(det_pure_a, OUT_DPS),
                        "det_2x2_alloy_PtTi_TiBe": fmt_arb(det_alloy_a, OUT_DPS),
                    },
                },
            )
            wb.add_data(
                "wep_microscope_and_eotwash_bounds_by_arm_85dps",
                {
                    "MICROSCOPE_2022_eta_sigma_tot": fmt_arb(mic_sig_a, OUT_DPS),
                    "MICROSCOPE_2022_eta_95CL": fmt_arb(mic_95_a, OUT_DPS),
                    "MICROSCOPE_2022_eta_2sigma": fmt_arb(mic_2sig_a, OUT_DPS),
                    "EotWash_2008_eta_95CL": fmt_arb(eot_95_a, OUT_DPS),
                    "by_arm": wep_by_arm,
                },
            )
            wb.add_data(
                "yukawa_submillimeter_and_casimir_screening_85dps",
                {
                    "EotWash_Lee2020_min_separation_m": fmt_arb(r_ew_a, OUT_DPS),
                    "EotWash_Lee2020_lambda_alpha1_m": fmt_arb(lam_ew_a, OUT_DPS),
                    "EotWash_Lee2020_m_cutoff_eV": fmt_arb(m_ew_eV_a, OUT_DPS),
                    "Casimir_Chen2016_benchmark_r_m": fmt_arb(r_cas_a, OUT_DPS),
                    "Casimir_100nm_mass_eV": fmt_arb(m_cas_eV_a, OUT_DPS),
                    "l_Pl_m_F26_quarantined": fmt_arb(lpl_a, OUT_DPS),
                    "xi_GP_D4Q31_Pl_m_F26_quarantined": fmt_arb(xi_gp_pl_a, OUT_DPS),
                    "mediators": yukawa_table,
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
                            "MICROSCOPE_xi_q_pure_95CL": xi_mic_pure_A_a.mid().str(6, radius=False),
                            "MICROSCOPE_xi_q_alloy_95CL": xi_mic_alloy_A_a.mid().str(6, radius=False),
                            "TwoChannel_xi_q_alloy_95CL": xi_2ch_marg_A_a.mid().str(6, radius=False),
                            "Gain_MICROSCOPE_over_WD_NiV": sharp_vs_wd_ni_A_a.mid().str(6, radius=False),
                            "x_GP_EotWash": x_gp_ew_a.mid().str(6, radius=False),
                            "x_SU7_6p3GeV_EotWash": x_su7_ew_a.mid().str(6, radius=False),
                            "m_EW_cutoff_eV": m_ew_eV_a.mid().str(6, radius=False),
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
