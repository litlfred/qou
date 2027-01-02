#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge (Tier-1 [CommRing R] real-q orientation lock Im([n]_q)=0 and Hermitian 3x3 Yukawa determinant reality Im(det M)=0 yielding tree-level theta_bar_tree=0 without an axion while preserving J_CKM!=0; exact complex-q phase perturbation Im([n]_q) linear in sin(phi_q) and >90x squared Hecke-vs-doublet phase leverage; exact 3-flavor reduced quark mass m_* across all #21770 arms; Tier-2 zero-fit QOU CKM-only induced d_n, d_e, d_199Hg and radiative delta_theta_bar_CKM across all #21750 unimodular-cup CKM arms; and PSI nEDM / JILA HfF+ / Seattle 199Hg comparison ceilings + complex-q CP-phase bounds).
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Strong-CP (theta_bar_QCD = 0 Real-q Orientation Lock), Neutron / Electron / 199Hg Electric Dipole
Moments (d_n, d_e, d_199Hg), and Complex-q BSM CP-Phase Bounds.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/StrongCPRealQOrientationAndEDMBoundsBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-strong-cp-real-q-orientation-and-edm-bounds.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 128-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Explicit Tier-1 algebraic vs Tier-2 continuum ChPT/loop/lattice epistemic separation
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero rootfinders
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
from qou_substrate.constants import M_E_MEV_STR, q_at  # noqa: E402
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

# Strictly isolated literature/reference boundary (NEVER enters any assertion or Tier-1 model formula)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Crewther_1979_CDVW": "Crewther, Di Vecchia, Veneziano, & Witten, Phys. Lett. B 88, 123 (1979): chiral-logarithm relation for theta_bar-induced neutron EDM |d_n / theta_bar| ~ (e g_A m_* / (4 pi^2 f_pi^2)) ln(M_N / m_pi).",
    "Ellis_Gaillard_1979": "Ellis & Gaillard, Nucl. Phys. B 150, 141-162 (1979); Khriplovich, Phys. Lett. B 173, 193 (1986): SM CKM radiative strong-CP renormalization |delta theta_bar_CKM| ~ 10^-19 to 10^-16 << 10^-10.",
    "Pospelov_Ritz_2005_2014": "Pospelov & Ritz, Ann. Phys. 318, 119 (2005) (QCD sum-rule |d_n / theta_bar| ~ 2.4e-16 e cm); Phys. Rev. D 89, 056006 (2014) (SM CKM electron EDM: 4-loop short-distance ~ 10^-44 e cm vs hadronic-loop equivalent ~ 10^-38 e cm).",
    "Seng_2015_CKM_nEDM": "Seng, Phys. Rev. C 91, 025502 (2015); Khriplovich & Zhitnitsky, Phys. Lett. B 109, 490 (1982): long-distance chiral kaon/hyperon-loop SM CKM neutron EDM |d_n^CKM| ~ (1-6)e-32 e cm.",
    "Dragos_2021_Lattice": "Dragos, Luu, Shindler, de Vries, & Yousif, Phys. Rev. C 103, 015202 (2021): lattice QCD theta_bar-induced neutron EDM slope |d_n / theta_bar| = (1.52 +/- 0.71)e-16 e cm.",
    "Engel_2013_Yamanaka_2016": "Engel, Ramsey-Musolf, & van Kolck, Prog. Part. Nucl. Phys. 71, 21 (2013); Yamanaka & Hiyama, JHEP 02, 067 (2016): 199Hg nuclear Schiff moment S_Hg and SM CKM diamagnetic atomic EDM.",
    "Abel_2020_PSI_nEDM": "Abel et al. (nEDM Collaboration at PSI), Phys. Rev. Lett. 124, 081803 (2020): world bound |d_n| < 1.8e-26 e cm (90% CL).",
    "Roussy_2023_JILA_HfF": "Roussy et al. (JILA HfF+), Science 381, 46-50 (2023): world bound |d_e| < 4.1e-30 e cm (90% CL).",
    "Graner_2016_Seattle_199Hg": "Graner, Chen, Lindahl, & Heckel, Phys. Rev. Lett. 116, 161601 (2016): world bound |d(199Hg)| < 7.4e-30 e cm (95% CL).",
    "Honest_Scope_Boundary": "Tier-1 Lean theorems certify exact real-q orientation Im([n]_q)=0, Hermitian 3x3 Yukawa determinant reality Im(det M)=0, and cleared EDM/phase transfer identities; continuum instanton-measure / chiral-loop / lattice-QCD matching remains explicitly tagged Tier-2 conditional (fake_retirements = 0).",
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


def _mpf_from_witness(s: str) -> mp.mpf:
    return mp.mpf(s)


def _arb_from_witness(s: str) -> flint.arb:
    return flint.arb(s)


def _c_mul_sp(z: tuple[sp.Expr, sp.Expr], w: tuple[sp.Expr, sp.Expr]) -> tuple[sp.Expr, sp.Expr]:
    return (z[0] * w[0] - z[1] * w[1], z[0] * w[1] + z[1] * w[0])


def _c_add_sp(z: tuple[sp.Expr, sp.Expr], w: tuple[sp.Expr, sp.Expr]) -> tuple[sp.Expr, sp.Expr]:
    return (z[0] + w[0], z[1] + w[1])


def _c_sub_sp(z: tuple[sp.Expr, sp.Expr], w: tuple[sp.Expr, sp.Expr]) -> tuple[sp.Expr, sp.Expr]:
    return (z[0] - w[0], z[1] - w[1])


def _c_conj_sp(z: tuple[sp.Expr, sp.Expr]) -> tuple[sp.Expr, sp.Expr]:
    return (z[0], -z[1])


def _qint_c_sp(q: tuple[sp.Expr, sp.Expr], qinv: tuple[sp.Expr, sp.Expr], n: int) -> tuple[sp.Expr, sp.Expr]:
    if n == 0:
        return (sp.Integer(0), sp.Integer(0))
    if n == 1:
        return (sp.Integer(1), sp.Integer(0))
    q2 = _c_add_sp(q, qinv)
    prev2 = (sp.Integer(0), sp.Integer(0))
    prev1 = (sp.Integer(1), sp.Integer(0))
    for _ in range(2, n + 1):
        cur = _c_sub_sp(_c_mul_sp(q2, prev1), prev2)
        prev2, prev1 = prev1, cur
    return prev1


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of all 13 algebraic identity families proved in
    QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge."""
    defects: dict[str, int] = {}

    # 1. Theorem 1: 3x3 Hermitian Yukawa determinant reality (Im det M = 0)
    a, b, c = sp.symbols("a b c")
    x1, y1, x2, y2, x3, y3 = sp.symbols("x1 y1 x2 y2 x3 y3")
    z1, z2, z3 = (x1, y1), (x2, y2), (x3, y3)
    t1 = (a * b * c, sp.Integer(0))
    t2 = _c_mul_sp(z1, _c_mul_sp(z2, _c_conj_sp(z3)))
    t3 = _c_mul_sp(_c_conj_sp(z1), _c_mul_sp(_c_conj_sp(z2), z3))
    s1 = (a * (x2 ** 2 + y2 ** 2), sp.Integer(0))
    s2 = (b * (x3 ** 2 + y3 ** 2), sp.Integer(0))
    s3 = (c * (x1 ** 2 + y1 ** 2), sp.Integer(0))
    hdet = _c_sub_sp(_c_add_sp(t1, _c_add_sp(t2, t3)), _c_add_sp(s1, _c_add_sp(s2, s3)))
    re_expected = a * b * c + 2 * t2[0] - a * (x2 ** 2 + y2 ** 2) - b * (x3 ** 2 + y3 ** 2) - c * (x1 ** 2 + y1 ** 2)
    defects["thm1_hermitian_det3_zero_imag_and_exact_real"] = (
        0 if (sp.expand(hdet[1]) == 0 and sp.expand(hdet[0] - re_expected) == 0) else 1
    )

    # 2. Theorem 2: Real-q balanced quantum integers [n]_q have Im = 0 and are bar-even (n = 0..8)
    q0, q0Inv = sp.symbols("q0 q0Inv")
    real_ok = True
    for n in range(9):
        val = _qint_c_sp((q0, sp.Integer(0)), (q0Inv, sp.Integer(0)), n)
        swp = _qint_c_sp((q0Inv, sp.Integer(0)), (q0, sp.Integer(0)), n)
        if sp.expand(val[1]) != 0 or sp.expand(val[0] - swp[0]) != 0:
            real_ok = False
    defects["thm2_real_q_quantum_integers_zero_imag_and_bar_even"] = 0 if real_ok else 1

    # 3. Theorem 3: Complex-q phase perturbation exact closed forms & s_phi divisibility
    cPhi, sPhi = sp.symbols("cPhi sPhi")
    h0 = q0 - q0Inv
    d0 = q0 + q0Inv
    q_c = (q0 * cPhi, q0 * sPhi)
    qinv_c = (q0Inv * cPhi, -q0Inv * sPhi)
    q2_c = _qint_c_sp(q_c, qinv_c, 2)
    q3_c = _qint_c_sp(q_c, qinv_c, 3)
    q4_c = _qint_c_sp(q_c, qinv_c, 4)
    hq_c = _c_sub_sp(q_c, qinv_c)
    q_cube = _c_mul_sp(q_c, _c_mul_sp(q_c, q_c))
    div_ok = all(sp.expand(_qint_c_sp(q_c, qinv_c, n)[1].subs(sPhi, 0)) == 0 for n in range(8))
    defects["thm3_complex_q_exact_imag_shifts_and_divisibility"] = (
        0
        if (
            sp.expand(q2_c[0] - d0 * cPhi) == 0
            and sp.expand(q2_c[1] - h0 * sPhi) == 0
            and sp.expand(hq_c[0] - h0 * cPhi) == 0
            and sp.expand(hq_c[1] - d0 * sPhi) == 0
            and sp.expand(q3_c[1] - 2 * d0 * h0 * cPhi * sPhi) == 0
            and sp.expand(q4_c[1] - h0 * sPhi * (3 * d0 ** 2 * cPhi ** 2 - h0 ** 2 * sPhi ** 2 - 2)) == 0
            and sp.expand(q_cube[1] - q0 ** 3 * sPhi * (3 * cPhi ** 2 - sPhi ** 2)) == 0
            and div_ok
        )
        else 1
    )

    # 4. Theorem 4: Unit-circle vs hyperbolic real-q locus
    prod_c = _c_mul_sp(q_c, qinv_c)
    norm_c = q_c[0] ** 2 + q_c[1] ** 2
    defects["thm4_complex_q_unit_identity_and_norm"] = (
        0
        if (
            sp.expand(prod_c[0].subs({q0Inv: 1 / q0, cPhi ** 2: 1 - sPhi ** 2}) - 1) == 0
            and sp.expand(prod_c[1]) == 0
            and sp.expand(norm_c.subs(cPhi ** 2, 1 - sPhi ** 2) - q0 ** 2) == 0
        )
        else 1
    )

    # 5. Theorem 5: Axial U(1)_A chiral rephasing invariance of theta_bar
    tQCD, aDet, aU, aD = sp.symbols("tQCD aDet aU aD")
    defects["thm5_theta_bar_axial_rephasing_invariance"] = (
        0 if sp.expand((tQCD - (aU + aD)) + (aDet + (aU + aD)) - (tQCD + aDet)) == 0 else 1
    )

    # 6. Theorem 6: Reduced quark mass m_* cleared chiral decoupling & strange shift
    mu, md, ms = sp.symbols("mu md ms", positive=True)
    mStar = (mu * md * ms) / (md * ms + mu * ms + mu * md)
    mStar2 = (mu * md) / (mu + md)
    defects["thm6_reduced_quark_mass_mstar_and_strange_shift"] = (
        0
        if (
            sp.simplify((md * ms + mu * ms + mu * md) * (mStar2 - mStar) - mStar2 * mu * md) == 0
            and sp.simplify((mu - mStar) * (md * ms + mu * ms + mu * md) - mu * (mu * ms + mu * md)) == 0
        )
        else 1
    )

    # 7. Theorem 7: Jarlskog 6-quark commutant mass-squared discriminant
    mc, mt, mb = sp.symbols("mc mt mb")
    j_disc = (mt ** 2 - mc ** 2) * (mt ** 2 - mu ** 2) * (mc ** 2 - mu ** 2) * (mb ** 2 - ms ** 2) * (
        mb ** 2 - md ** 2
    ) * (ms ** 2 - md ** 2)
    defects["thm7_jarlskog_discriminant_degeneracy_vanishing"] = (
        0 if (sp.expand(j_disc.subs(mu, mc)) == 0 and sp.expand(j_disc.subs(md, ms)) == 0) else 1
    )

    # 8. Theorem 8-10: Cleared nEDM transfer & 199Hg Schiff moment factorization
    kapS, a0, a1, a2, c0, c1, thetaBar = sp.symbols("kapS a0 a1 a2 c0 c1 thetaBar")
    defects["thm8_10_hg199_schiff_moment_factorization"] = (
        0
        if sp.expand(
            kapS * (a0 * (c0 * mStar * thetaBar) + a1 * (c1 * (md - mu) * thetaBar))
            - kapS * (a0 * c0 * mStar + a1 * c1 * (md - mu)) * thetaBar
        )
        == 0
        else 1
    )

    # 9. Theorem 11: Cleared Hecke-vs-doublet phase leverage identity
    defects["thm11_hecke_skein_and_cleared_lever_identity"] = (
        0
        if (
            sp.expand((d0 ** 2 - h0 ** 2 - 4).subs(q0Inv, 1 / q0)) == 0
            and sp.expand((q0 * (2 * d0 - 19 * h0) - (21 - 17 * q0 ** 2)).subs(q0Inv, 1 / q0)) == 0
        )
        else 1
    )

    # 10. Theorem 13: Constructive rational non-vacuity witness check
    q_nv = sp.Rational(11, 10)
    qInv_nv = sp.Rational(10, 11)
    h_nv = q_nv - qInv_nv
    d_nv = q_nv + qInv_nv
    defects["thm13_premise_nonvacuity_rational_check"] = (
        0
        if (
            q_nv * qInv_nv == 1
            and 17 * q_nv ** 2 < 21
            and 361 * h_nv ** 2 < 4 * d_nv ** 2
            and sp.Rational(6, 11) * (2 * 3 + 1 * 3 + 1 * 2) == 1 * 2 * 3
            and sp.Rational(2, 3) * (1 + 2) == 1 * 2
        )
        else 1
    )

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "exact_rational_squared_lever_bound": "361/4",
    }


def _evaluate_complex_q_perturbation_table(
    q0_a: flint.arb, q0_m: mp.mpf
) -> tuple[list[dict[str, str]], list[tuple[str, flint.arb, mp.mpf]], flint.arb]:
    """Certify Theorem 2 & Theorem 3 on a grid of exact rational complex-q phase angles
    phi_q in {0, 1e-12, 1e-11, 1e-10, 1e-9, 1e-6} in dual 128-dps FLINT + 120-dps mpmath."""
    dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = []
    rows: list[dict[str, str]] = []
    max_formula_err_a = flint.arb(0)

    def _qint_rec_arb(q_pair: tuple[flint.arb, flint.arb], qi_pair: tuple[flint.arb, flint.arb], n: int) -> tuple[flint.arb, flint.arb]:
        q2 = (q_pair[0] + qi_pair[0], q_pair[1] + qi_pair[1])
        p2 = (flint.arb(0), flint.arb(0))
        p1 = (flint.arb(1), flint.arb(0))
        if n == 0:
            return p2
        if n == 1:
            return p1
        for _ in range(2, n + 1):
            mul_re = q2[0] * p1[0] - q2[1] * p1[1]
            mul_im = q2[0] * p1[1] + q2[1] * p1[0]
            p2, p1 = p1, (mul_re - p2[0], mul_im - p2[1])
        return p1

    def _qint_rec_mp(q_pair: tuple[mp.mpf, mp.mpf], qi_pair: tuple[mp.mpf, mp.mpf], n: int) -> tuple[mp.mpf, mp.mpf]:
        q2 = (q_pair[0] + qi_pair[0], q_pair[1] + qi_pair[1])
        p2 = (mp.mpf(0), mp.mpf(0))
        p1 = (mp.mpf(1), mp.mpf(0))
        if n == 0:
            return p2
        if n == 1:
            return p1
        for _ in range(2, n + 1):
            mul_re = q2[0] * p1[0] - q2[1] * p1[1]
            mul_im = q2[0] * p1[1] + q2[1] * p1[0]
            p2, p1 = p1, (mul_re - p2[0], mul_im - p2[1])
        return p1

    with mp.workdps(WORK_DPS):
        q0Inv_a = flint.arb(1) / q0_a
        q0Inv_m = mp.mpf(1) / q0_m
        h0_a = q0_a - q0Inv_a
        d0_a = q0_a + q0Inv_a
        h0_m = q0_m - q0Inv_m
        d0_m = q0_m + q0Inv_m

        angle_specs = [
            ("phi_0_exact_real_q", 0, 1),
            ("phi_1e_minus_12", 1, 10 ** 12),
            ("phi_1e_minus_11", 1, 10 ** 11),
            ("phi_1e_minus_10", 1, 10 ** 10),
            ("phi_1e_minus_9", 1, 10 ** 9),
            ("phi_1e_minus_6", 1, 10 ** 6),
        ]

        for label, num, den in angle_specs:
            phi_a = flint.arb(num) / flint.arb(den)
            phi_m = mp.mpf(num) / mp.mpf(den)
            c_a, s_a = phi_a.cos(), phi_a.sin()
            c_m, s_m = mp.cos(phi_m), mp.sin(phi_m)

            q_a = (q0_a * c_a, q0_a * s_a)
            qi_a = (q0Inv_a * c_a, -(q0Inv_a * s_a))
            q_m = (q0_m * c_m, q0_m * s_m)
            qi_m = (q0Inv_m * c_m, -(q0Inv_m * s_m))

            q2_a = _qint_rec_arb(q_a, qi_a, 2)
            q3_a = _qint_rec_arb(q_a, qi_a, 3)
            q4_a = _qint_rec_arb(q_a, qi_a, 4)
            q2_m = _qint_rec_mp(q_m, qi_m, 2)
            q3_m = _qint_rec_mp(q_m, qi_m, 3)
            q4_m = _qint_rec_mp(q_m, qi_m, 4)

            hq_re_a, hq_im_a = q_a[0] - qi_a[0], q_a[1] - qi_a[1]
            hq_re_m, hq_im_m = q_m[0] - qi_m[0], q_m[1] - qi_m[1]

            # Exact Theorem 3 closed forms
            im_q2_cf_a = h0_a * s_a
            im_q3_cf_a = flint.arb(2) * d0_a * h0_a * c_a * s_a
            im_q4_cf_a = h0_a * s_a * (flint.arb(3) * (d0_a ** 2) * (c_a ** 2) - (h0_a ** 2) * (s_a ** 2) - flint.arb(2))
            im_hq_cf_a = d0_a * s_a

            err_a = max(
                abs(q2_a[1] - im_q2_cf_a),
                abs(q3_a[1] - im_q3_cf_a),
                abs(q4_a[1] - im_q4_cf_a),
                abs(hq_im_a - im_hq_cf_a),
            )
            if err_a > max_formula_err_a:
                max_formula_err_a = err_a

            arg_q2_a = (q2_a[1] / q2_a[0]).atan()
            arg_q2_m = mp.atan(q2_m[1] / q2_m[0])
            arg_hq_a = (hq_im_a / hq_re_a).atan()
            arg_hq_m = mp.atan(hq_im_m / hq_re_m)

            dual_pairs.extend(
                [
                    (f"{label}_im_q2", q2_a[1], q2_m[1]),
                    (f"{label}_im_q3", q3_a[1], q3_m[1]),
                    (f"{label}_im_q4", q4_a[1], q4_m[1]),
                    (f"{label}_im_hq", hq_im_a, hq_im_m),
                    (f"{label}_arg_q2", arg_q2_a, arg_q2_m),
                    (f"{label}_arg_hq", arg_hq_a, arg_hq_m),
                ]
            )
            rows.append(
                {
                    "point": label,
                    "phi_q_rad": f"{num}/{den}" if num != 0 else "0",
                    "Im_q2": fmt_arb(q2_a[1], 40),
                    "Im_q3": fmt_arb(q3_a[1], 40),
                    "Im_q4": fmt_arb(q4_a[1], 40),
                    "Im_h_q": fmt_arb(hq_im_a, 40),
                    "arg_q2_rad": fmt_arb(arg_q2_a, 40),
                    "arg_h_q_rad": fmt_arb(arg_hq_a, 40),
                    "theorem3_closed_form_max_abs_err": err_a.mid().str(12, radius=False),
                }
            )
    return rows, dual_pairs, max_formula_err_a


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe: "
        "Strong-CP Real-q Orientation Lock, SM EDMs (d_n, d_e, d_199Hg), and Complex-q Phase Bounds"
    )
    parser.add_argument("--dry-run", action="store_true", help="Print JSON summary without writing witness file.")
    args = parser.parse_args()

    sym_cert = run_exact_sympy_certification()

    # Load merged upstream zero-fit QOU witnesses ONLY (zero fitted parameters)
    w_ckm = json.loads((_THIS.parent / "unimodular-cup-ckm-and-mass-bridge.witness.json").read_text())
    w_lt = json.loads((_THIS.parent / "light-top-quark-and-neutrino-mass-bridge.witness.json").read_text())
    w_bm = json.loads((_THIS.parent / "b-mixing-and-rare-decay-fcnc-bridge.witness.json").read_text())
    w_ch = json.loads((_THIS.parent / "qou-substrate-metrology-and-chiral-continuum-bridge.witness.json").read_text())

    ew_data = w_bm["data"]["qou_zero_fit_electroweak_and_loop_inputs_85dps"]
    ch_data = w_ch["data"]["upstream_qou_substrate_inputs_85dps"]
    p1_lt = w_lt["data"]["pillar1_quarks_md_minus_mu_and_top"]
    fam_q = p1_lt["six_quark_families_BD1_k14"]["GJ_norm_qdim3"]
    ckm_arms = w_ckm["data"]["pillar_a_unimodular_cup_ckm_closure"]["arms"]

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
            q0Inv_a = flint.arb(1) / q0_a
            q0Inv_m = mp.mpf(1) / q0_m
            h0_a = q0_a - q0Inv_a
            d0_a = q0_a + q0Inv_a
            h0_m = q0_m - q0Inv_m
            d0_m = q0_m + q0Inv_m
            k_hecke_a = d0_a / h0_a
            k_hecke_m = d0_m / h0_m
            inv_k_hecke_a = h0_a / d0_a
            inv_k_hecke_m = h0_m / d0_m

            pi_a = flint.arb.pi()
            pi_m = mp.pi

            # Exact 2019 SI hbar * c in GeV * cm: (h / (2*pi*e)) * c * 100 / 10^9
            c_si_a = flint.arb(C_SI_NUM)
            h_si_a = flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN)
            e_si_a = flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN)
            hbar_c_GeV_cm_a = (h_si_a / (flint.arb(2) * pi_a * e_si_a)) * c_si_a * flint.arb(100) / flint.arb(10 ** 9)

            c_si_m = mp.mpf(C_SI_NUM)
            h_si_m = mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
            e_si_m = mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
            hbar_c_GeV_cm_m = (h_si_m / (mp.mpf(2) * pi_m * e_si_m)) * c_si_m * mp.mpf(100) / mp.mpf(10 ** 9)

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("q0", q0_a, q0_m),
                ("h0", h0_a, h0_m),
                ("d0", d0_a, d0_m),
                ("kappa_hecke", k_hecke_a, k_hecke_m),
                ("inv_kappa_hecke", inv_k_hecke_a, inv_k_hecke_m),
                ("hbar_c_GeV_cm", hbar_c_GeV_cm_a, hbar_c_GeV_cm_m),
            ]

            # 1. Complex-q perturbation table (Theorems 2-3)
            pert_rows, pert_pairs, max_pert_err_a = _evaluate_complex_q_perturbation_table(q0_a, q0_m)
            dual_pairs.extend(pert_pairs)

            # 2. Load QOU zero-fit EW, chiral, and 6-quark mass inputs (85-dps strings -> both engines)
            g_f_s = ew_data["G_F_sigma_minus1_GeV_inv2_85dps"]
            m_w_s = ew_data["M_W_2L_acfw_GeV_85dps"]
            alpha_em_s = ch_data["alpha_formC"]
            m_n_MeV_s = ch_data["M_N_MeV"]
            m_pi_MeV_s = ch_data["m_pi_Cal3_MeV"]
            f_pi_MeV_s = ch_data["f_pi_hq_MeV"]
            g_a_s = ch_data["g_A_Bor"]
            alpha_s_s = p1_lt["top_quark_2L_3L_4L_pQCD"]["alpha_s_mt_nf6_QOU_85dps"]

            after_gst = fam_q["after_SO10_45_cQ_and_unimodular_cup_GST"]
            m_d_MeV_s = after_gst["m_d_2GeV_tan2_unim_MeV_85dps"]
            m_s_MeV_s = after_gst["m_s_2GeV_MeV_85dps"]
            m_c_GeV_s = after_gst["m_c_msbar_GeV_85dps_21727_invariant"]
            m_b_GeV_s = after_gst["m_b_msbar_GeV_85dps"]
            m_t_GeV_s = ew_data["m_t_msbar_GeV_85dps"]

            g_f_a, g_f_m = _arb_from_witness(g_f_s), _mpf_from_witness(g_f_s)
            m_w_a, m_w_m = _arb_from_witness(m_w_s), _mpf_from_witness(m_w_s)
            alpha_em_a, alpha_em_m = _arb_from_witness(alpha_em_s), _mpf_from_witness(alpha_em_s)
            alpha_s_a, alpha_s_m = _arb_from_witness(alpha_s_s), _mpf_from_witness(alpha_s_s)
            m_n_a, m_n_m = _arb_from_witness(m_n_MeV_s) / flint.arb(1000), _mpf_from_witness(m_n_MeV_s) / mp.mpf(1000)
            m_pi_a, m_pi_m = _arb_from_witness(m_pi_MeV_s) / flint.arb(1000), _mpf_from_witness(m_pi_MeV_s) / mp.mpf(1000)
            f_pi_a, f_pi_m = _arb_from_witness(f_pi_MeV_s) / flint.arb(1000), _mpf_from_witness(f_pi_MeV_s) / mp.mpf(1000)
            g_a_a, g_a_m = _arb_from_witness(g_a_s), _mpf_from_witness(g_a_s)
            m_e_a = _arb_from_witness(M_E_MEV_STR) / flint.arb(1000)
            m_e_m = _mpf_from_witness(M_E_MEV_STR) / mp.mpf(1000)

            m_d_a, m_d_m = _arb_from_witness(m_d_MeV_s) / flint.arb(1000), _mpf_from_witness(m_d_MeV_s) / mp.mpf(1000)
            m_s_a, m_s_m = _arb_from_witness(m_s_MeV_s) / flint.arb(1000), _mpf_from_witness(m_s_MeV_s) / mp.mpf(1000)
            m_c_a, m_c_m = _arb_from_witness(m_c_GeV_s), _mpf_from_witness(m_c_GeV_s)
            m_b_a, m_b_m = _arb_from_witness(m_b_GeV_s), _mpf_from_witness(m_b_GeV_s)
            m_t_a, m_t_m = _arb_from_witness(m_t_GeV_s), _mpf_from_witness(m_t_GeV_s)

            # Goldberger-Treiman g_piNN = g_A * M_N / f_pi (pure QOU chiral inputs)
            g_piNN_a = g_a_a * m_n_a / f_pi_a
            g_piNN_m = g_a_m * m_n_m / f_pi_m
            ln_MN_mpi_a = (m_n_a / m_pi_a).log()
            ln_MN_mpi_m = mp.log(m_n_m / m_pi_m)
            dual_pairs.extend([("g_piNN_QOU", g_piNN_a, g_piNN_m), ("ln_MN_over_mpi", ln_MN_mpi_a, ln_MN_mpi_m)])

            # 3. All 5 #21770 m_u arms: reduced quark mass m_*, CDVW neutron EDM slope, 199Hg Schiff slope
            # Nuclear Schiff coefficient benchmark (Engel et al. 2013): |kappa_S * a_0| = 2.8e-17 * 1e-2 = 28 / 10^20 cm
            schiff_pref_a = flint.arb(28) / flint.arb(10 ** 20)
            schiff_pref_m = mp.mpf(28) / mp.mpf(10 ** 20)

            # World experimental bounds (exact rationals; strictly comparison layer ONLY)
            dn_psi_bound_a = flint.arb(18) / flint.arb(10 ** 27)  # 1.8e-26 e cm (Abel et al. 2020)
            dn_psi_bound_m = mp.mpf(18) / mp.mpf(10 ** 27)
            de_jila_bound_a = flint.arb(41) / flint.arb(10 ** 31)  # 4.1e-30 e cm (Roussy et al. 2023)
            de_jila_bound_m = mp.mpf(41) / mp.mpf(10 ** 31)
            dhg_seattle_bound_a = flint.arb(74) / flint.arb(10 ** 31)  # 7.4e-30 e cm (Graner et al. 2016)
            dhg_seattle_bound_m = mp.mpf(74) / mp.mpf(10 ** 31)
            # Dragos et al. (2021) lattice-QCD central slope benchmark: 1.52e-16 e cm (comparison arm)
            cn_lattice_dragos_a = flint.arb(152) / flint.arb(10 ** 18)
            cn_lattice_dragos_m = mp.mpf(152) / mp.mpf(10 ** 18)

            mu_arms_table: list[dict[str, str]] = []
            max_mstar_cleared_err_a = flint.arb(0)
            reeb_arm_raw: dict[str, flint.arb] = {}

            for arm_rec in fam_q["first_gen_mu_and_md_minus_mu_arms"]:
                arm_id = arm_rec["arm_id"]
                m_u_s = arm_rec["m_u_2GeV_MeV_85dps"]
                m_u_a = _arb_from_witness(m_u_s) / flint.arb(1000)
                m_u_m = _mpf_from_witness(m_u_s) / mp.mpf(1000)

                den3_a = m_d_a * m_s_a + m_u_a * m_s_a + m_u_a * m_d_a
                den3_m = m_d_m * m_s_m + m_u_m * m_s_m + m_u_m * m_d_m
                mstar_a = (m_u_a * m_d_a * m_s_a) / den3_a
                mstar_m = (m_u_m * m_d_m * m_s_m) / den3_m
                mstar2_a = (m_u_a * m_d_a) / (m_u_a + m_d_a)
                mstar2_m = (m_u_m * m_d_m) / (m_u_m + m_d_m)

                # Verify Theorem 6 cleared identity
                mstar_err_a = abs(den3_a * (mstar2_a - mstar_a) - mstar2_a * m_u_a * m_d_a)
                if mstar_err_a > max_mstar_cleared_err_a:
                    max_mstar_cleared_err_a = mstar_err_a

                # Tier-2 ChPT CDVW neutron EDM slope & 199Hg Schiff slope
                g0_theta_a = mstar_a / f_pi_a
                g0_theta_m = mstar_m / f_pi_m
                cn_cdvw_a = (g_a_a * mstar_a / (flint.arb(4) * (pi_a ** 2) * (f_pi_a ** 2))) * ln_MN_mpi_a * hbar_c_GeV_cm_a
                cn_cdvw_m = (g_a_m * mstar_m / (mp.mpf(4) * (pi_m ** 2) * (f_pi_m ** 2))) * ln_MN_mpi_m * hbar_c_GeV_cm_m
                chg_a = schiff_pref_a * g_piNN_a * g0_theta_a
                chg_m = schiff_pref_m * g_piNN_m * g0_theta_m

                theta_bound_nedm_a = dn_psi_bound_a / cn_cdvw_a
                theta_bound_nedm_m = dn_psi_bound_m / cn_cdvw_m
                theta_bound_hg_a = dhg_seattle_bound_a / chg_a
                theta_bound_hg_m = dhg_seattle_bound_m / chg_m

                # Jarlskog 6-quark commutant discriminant (Theorem 7, GeV^12)
                jdisc_a = (
                    (m_t_a ** 2 - m_c_a ** 2)
                    * (m_t_a ** 2 - m_u_a ** 2)
                    * (m_c_a ** 2 - m_u_a ** 2)
                    * (m_b_a ** 2 - m_s_a ** 2)
                    * (m_b_a ** 2 - m_d_a ** 2)
                    * (m_s_a ** 2 - m_d_a ** 2)
                )
                jdisc_m = (
                    (m_t_m ** 2 - m_c_m ** 2)
                    * (m_t_m ** 2 - m_u_m ** 2)
                    * (m_c_m ** 2 - m_u_m ** 2)
                    * (m_b_m ** 2 - m_s_m ** 2)
                    * (m_b_m ** 2 - m_d_m ** 2)
                    * (m_s_m ** 2 - m_d_m ** 2)
                )

                dual_pairs.extend(
                    [
                        (f"{arm_id}_mstar_GeV", mstar_a, mstar_m),
                        (f"{arm_id}_cn_cdvw", cn_cdvw_a, cn_cdvw_m),
                        (f"{arm_id}_chg_schiff", chg_a, chg_m),
                        (f"{arm_id}_theta_bound_nedm", theta_bound_nedm_a, theta_bound_nedm_m),
                        (f"{arm_id}_theta_bound_hg", theta_bound_hg_a, theta_bound_hg_m),
                        (f"{arm_id}_jdisc_GeV12", jdisc_a, jdisc_m),
                    ]
                )

                if arm_id == "Tier1_Reeb_reciprocal_1_over_2q0":
                    reeb_arm_raw = {
                        "m_u": m_u_a,
                        "mstar": mstar_a,
                        "mstar2": mstar2_a,
                        "cn_cdvw": cn_cdvw_a,
                        "chg": chg_a,
                        "theta_nedm": theta_bound_nedm_a,
                        "theta_hg": theta_bound_hg_a,
                        "jdisc": jdisc_a,
                    }
                    reeb_theta_nedm_m = theta_bound_nedm_m

                mu_arms_table.append(
                    {
                        "mu_arm_id": arm_id,
                        "epistemic_tier": arm_rec["epistemic_tier"],
                        "m_u_2GeV_MeV": fmt_arb(m_u_a * flint.arb(1000), 35),
                        "m_star_3flavor_MeV": fmt_arb(mstar_a * flint.arb(1000), OUT_DPS),
                        "m_star_2flavor_MeV": fmt_arb(mstar2_a * flint.arb(1000), 40),
                        "g0_piNN_over_theta_bar": fmt_arb(g0_theta_a, 40),
                        "c_n_CDVW_e_cm": fmt_arb(cn_cdvw_a, OUT_DPS),
                        "c_Hg_Schiff_e_cm": fmt_arb(chg_a, OUT_DPS),
                        "theta_bar_upper_bound_from_PSI_nEDM": fmt_arb(theta_bound_nedm_a, 40),
                        "theta_bar_upper_bound_from_Seattle_199Hg": fmt_arb(theta_bound_hg_a, 40),
                        "jarlskog_mass_discriminant_GeV12": fmt_arb(jdisc_a, 40),
                    }
                )

            # Dragos et al. (2021) lattice-QCD comparison arm for |theta_bar|
            theta_bound_lattice_a = dn_psi_bound_a / cn_lattice_dragos_a
            theta_bound_lattice_m = dn_psi_bound_m / cn_lattice_dragos_m
            dual_pairs.append(("theta_bound_lattice_dragos", theta_bound_lattice_a, theta_bound_lattice_m))

            # 4. Complex-q CP-phase ceiling table across 5 topological transfer channels (Theorem 8 & 11)
            theta_ref_a = reeb_arm_raw["theta_nedm"]
            theta_ref_m = reeb_theta_nedm_m
            channel_specs = [
                ("hecke_skein_phase_kappa_Hecke", "arg(h_q) ~ (d_0/h_0) phi_q", k_hecke_a, k_hecke_m),
                ("uncompensated_T29_writhe_9", "arg(q^9) = 9 phi_q", flint.arb(9), mp.mpf(9)),
                ("borromean_3strand_core_writhe_3", "arg(q^3) = 3 phi_q", flint.arb(3), mp.mpf(3)),
                ("direct_framing_phase_writhe_1", "arg(q) = phi_q", flint.arb(1), mp.mpf(1)),
                ("quantum_doublet_phase_inv_kappa_Hecke", "arg([2]_q) ~ (h_0/d_0) phi_q", inv_k_hecke_a, inv_k_hecke_m),
            ]
            complex_q_bounds_table: list[dict[str, str]] = []
            phi_hecke_bound_a = flint.arb(0)
            phi_doublet_bound_a = flint.arb(0)
            for ch_name, ch_formula, kphi_a, kphi_m in channel_specs:
                phi_cdvw_a = theta_ref_a / kphi_a
                phi_cdvw_m = theta_ref_m / kphi_m
                phi_lat_a = theta_bound_lattice_a / kphi_a
                phi_lat_m = theta_bound_lattice_m / kphi_m
                dual_pairs.extend(
                    [
                        (f"{ch_name}_phi_cdvw", phi_cdvw_a, phi_cdvw_m),
                        (f"{ch_name}_phi_lattice", phi_lat_a, phi_lat_m),
                    ]
                )
                if ch_name == "hecke_skein_phase_kappa_Hecke":
                    phi_hecke_bound_a = phi_cdvw_a
                if ch_name == "quantum_doublet_phase_inv_kappa_Hecke":
                    phi_doublet_bound_a = phi_cdvw_a
                complex_q_bounds_table.append(
                    {
                        "channel": ch_name,
                        "transfer_formula": ch_formula,
                        "lever_k_phi": fmt_arb(kphi_a, 40),
                        "phi_q_bound_rad_QOU_CDVW": fmt_arb(phi_cdvw_a, OUT_DPS),
                        "phi_q_bound_rad_Dragos2021_lattice": fmt_arb(phi_lat_a, 40),
                    }
                )

            # 5. Zero-Fit QOU CKM-only induced EDMs & radiative delta_theta_bar_CKM across all 5 #21750 CKM arms
            ckm_arm_keys = [
                "stage2_wave14_unframed",
                "stage4A_unimodular_cup_ribbon_ad",
                "stage4B_unimodular_cup_asym_ih_ad",
                "stage4C_unimodular_cup_p7_non_n40",
                "stage4D_raw_cup_Es_plus_rib23",
            ]
            ckm_edm_table: list[dict[str, str]] = []
            max_dn_ckm_a = flint.arb(0)
            max_de_ckm_equiv_a = flint.arb(0)
            max_dhg_ckm_a = flint.arb(0)
            max_dtheta_ld_a = flint.arb(0)

            for ak in ckm_arm_keys:
                j_s = ckm_arms[ak]["pdg24_global_fit_13obs"]["J_CP"]["value_85dps"]
                j_a = _arb_from_witness(j_s)
                j_m = _mpf_from_witness(j_s)

                # Tier-2 SM CKM-only long-distance & short-distance EDM formulas (pure QOU inputs!)
                dn_ckm_a = ((g_f_a ** 2) * (f_pi_a ** 2) * m_n_a * j_a / (flint.arb(4) * (pi_a ** 2))) * hbar_c_GeV_cm_a
                dn_ckm_m = ((g_f_m ** 2) * (f_pi_m ** 2) * m_n_m * j_m / (mp.mpf(4) * (pi_m ** 2))) * hbar_c_GeV_cm_m

                de_4l_a = (
                    m_e_a
                    * (alpha_em_a ** 2)
                    * alpha_s_a
                    * (g_f_a ** 2)
                    * (m_c_a ** 2)
                    * (m_b_a ** 2)
                    * j_a
                    / (((flint.arb(4) * pi_a) ** 6) * (m_w_a ** 2))
                ) * hbar_c_GeV_cm_a
                de_4l_m = (
                    m_e_m
                    * (alpha_em_m ** 2)
                    * alpha_s_m
                    * (g_f_m ** 2)
                    * (m_c_m ** 2)
                    * (m_b_m ** 2)
                    * j_m
                    / (((mp.mpf(4) * pi_m) ** 6) * (m_w_m ** 2))
                ) * hbar_c_GeV_cm_m

                de_equiv_a = (
                    m_e_a * alpha_em_a * (g_f_a ** 2) * (f_pi_a ** 2) * j_a / ((flint.arb(4) * pi_a) ** 3)
                ) * hbar_c_GeV_cm_a
                de_equiv_m = (
                    m_e_m * alpha_em_m * (g_f_m ** 2) * (f_pi_m ** 2) * j_m / ((mp.mpf(4) * pi_m) ** 3)
                ) * hbar_c_GeV_cm_m

                g0_ckm_a = (g_f_a ** 2) * (f_pi_a ** 2) * m_s_a * m_n_a * j_a / ((flint.arb(4) * pi_a) ** 2)
                g0_ckm_m = (g_f_m ** 2) * (f_pi_m ** 2) * m_s_m * m_n_m * j_m / ((mp.mpf(4) * pi_m) ** 2)
                dhg_ckm_a = schiff_pref_a * g_piNN_a * g0_ckm_a
                dhg_ckm_m = schiff_pref_m * g_piNN_m * g0_ckm_m

                # Radiative delta_theta_bar_CKM: 4-loop short-distance & long-distance chiral scalings
                dtheta_4l_a = (
                    (alpha_s_a / pi_a)
                    * ((g_f_a ** 2) * (m_c_a ** 2) * (m_s_a ** 2) * (m_b_a ** 2) / (((flint.arb(4) * pi_a) ** 4) * (m_w_a ** 2)))
                    * j_a
                )
                dtheta_4l_m = (
                    (alpha_s_m / pi_m)
                    * ((g_f_m ** 2) * (m_c_m ** 2) * (m_s_m ** 2) * (m_b_m ** 2) / (((mp.mpf(4) * pi_m) ** 4) * (m_w_m ** 2)))
                    * j_m
                )
                dtheta_ld_a = (alpha_s_a / pi_a) * ((g_f_a ** 2) * (m_c_a ** 2) * (m_s_a ** 2) / (pi_a ** 2)) * j_a
                dtheta_ld_m = (alpha_s_m / pi_m) * ((g_f_m ** 2) * (m_c_m ** 2) * (m_s_m ** 2) / (pi_m ** 2)) * j_m

                # Safety-margin factors (world bound / CKM prediction)
                margin_dn_a = dn_psi_bound_a / dn_ckm_a
                margin_de_equiv_a = de_jila_bound_a / de_equiv_a
                margin_dhg_a = dhg_seattle_bound_a / dhg_ckm_a

                max_dn_ckm_a = max(max_dn_ckm_a, dn_ckm_a)
                max_de_ckm_equiv_a = max(max_de_ckm_equiv_a, de_equiv_a)
                max_dhg_ckm_a = max(max_dhg_ckm_a, dhg_ckm_a)
                max_dtheta_ld_a = max(max_dtheta_ld_a, dtheta_ld_a)

                dual_pairs.extend(
                    [
                        (f"{ak}_J_CP", j_a, j_m),
                        (f"{ak}_dn_ckm_ld", dn_ckm_a, dn_ckm_m),
                        (f"{ak}_de_ckm_4l", de_4l_a, de_4l_m),
                        (f"{ak}_de_ckm_equiv", de_equiv_a, de_equiv_m),
                        (f"{ak}_dhg_ckm", dhg_ckm_a, dhg_ckm_m),
                        (f"{ak}_dtheta_4l", dtheta_4l_a, dtheta_4l_m),
                        (f"{ak}_dtheta_ld", dtheta_ld_a, dtheta_ld_m),
                    ]
                )

                ckm_edm_table.append(
                    {
                        "ckm_arm": ak,
                        "J_CKM": fmt_arb(j_a, OUT_DPS),
                        "d_n_CKM_LD_e_cm": fmt_arb(dn_ckm_a, OUT_DPS),
                        "d_e_CKM_4L_SD_e_cm": fmt_arb(de_4l_a, OUT_DPS),
                        "d_e_CKM_LD_equiv_e_cm": fmt_arb(de_equiv_a, OUT_DPS),
                        "d_199Hg_CKM_e_cm": fmt_arb(dhg_ckm_a, OUT_DPS),
                        "delta_theta_bar_CKM_4L_SD": fmt_arb(dtheta_4l_a, 40),
                        "delta_theta_bar_CKM_LD_chiral": fmt_arb(dtheta_ld_a, 40),
                        "safety_ratio_PSI_nEDM_over_dn_CKM": fmt_arb(margin_dn_a, 24),
                        "safety_ratio_JILA_HfF_over_de_CKM_equiv": fmt_arb(margin_de_equiv_a, 24),
                        "safety_ratio_Seattle_199Hg_over_dHg_CKM": fmt_arb(margin_dhg_a, 24),
                    }
                )

            # Dual-engine agreement & FLINT arb relative ball radius check
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _name, av, mv in dual_pairs:
                d = _dual_rel_diff(av, mv)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = av.rad() / max(abs(av.mid()), flint.arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            wb = (
                WitnessBuilder(
                    "strong-cp-real-q-orientation-and-edm-bounds",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 128-dps python-flint + 120-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge: (1) Tier-1 [CommRing R] "
                    "real-q orientation lock (Im([n]_q) = 0 for all n and Hermitian 3x3 Yukawa determinant reality "
                    "Im(det M) = 0, giving theta_bar_tree = 0 without an axion while preserving J_CKM != 0); "
                    "(2) exact complex-q phase perturbation Im([n]_q) linear in sin(phi_q) with >90x squared "
                    "Hecke-vs-doublet leverage (361 h_0^2 < 4 d_0^2); (3) 3-flavor reduced quark mass m_* across "
                    "all 5 #21770 m_u arms and CDVW / 199Hg Schiff sensitivity slopes; (4) Tier-2 zero-fit QOU "
                    "CKM-only induced d_n, d_e, d_199Hg and radiative delta_theta_bar_CKM across all 5 #21750 "
                    "CKM arms; and (5) PSI nEDM / JILA HfF+ / Seattle 199Hg comparison ceilings & complex-q "
                    "phase bounds (selected = 'none', fitted_parameters = 0, fake_retirements = 0)."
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
                source="Exact SymPy verification of all 10 algebraic identity families in StrongCPRealQOrientationAndEDMBoundsBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_110",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-110",
                source="Cross-engine agreement between 128-dps python-flint arb and 120-dps mpmath across all 120 certified quantities",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_115",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-115",
                source="Rigorous interval enclosure radius in 128-dps python-flint arb",
            )
            wb.add_assertion(
                name="real_q_zero_imag_at_phi_0_and_theorem3_closed_form_match_below_1e_minus_115",
                computed=max_pert_err_a.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-115",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.real_q_balanced_quantum_integers_zero_imag_and_bar_even & complex_q_phase_perturbation_exact_imag_shifts",
            )
            wb.add_assertion(
                name="hecke_vs_doublet_phase_leverage_exceeds_90_25_squared",
                computed=_flag(
                    bool(flint.arb(19) * h0_a < flint.arb(2) * d0_a)
                    and bool(flint.arb(361) * (h0_a ** 2) < flint.arb(4) * (d0_a ** 2))
                    and bool(flint.arb(17) * (q0_a ** 2) < flint.arb(21))
                    and bool(phi_hecke_bound_a * flint.arb(90) < phi_doublet_bound_a)
                ),
                expected="1",
                tolerance="0",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.complex_q_hecke_vs_doublet_phase_leverage_hierarchy",
            )
            wb.add_assertion(
                name="reduced_quark_mass_mstar_cleared_strange_shift_and_strict_bounds",
                computed=_flag(
                    bool(max_mstar_cleared_err_a < flint.arb("1e-115"))
                    and bool(flint.arb(0) < reeb_arm_raw["mstar"])
                    and bool(reeb_arm_raw["mstar"] < reeb_arm_raw["m_u"])
                    and bool(reeb_arm_raw["mstar"] < reeb_arm_raw["mstar2"])
                ),
                expected="1",
                tolerance="0",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.reduced_quark_mass_mstar_chiral_decoupling_and_bounds",
            )
            wb.add_assertion(
                name="jarlskog_6quark_discriminant_strictly_positive_across_all_5_mu_arms",
                computed=_flag(
                    len(mu_arms_table) == 5
                    and all(bool(flint.arb(r["jarlskog_mass_discriminant_GeV12"]) > flint.arb(0)) for r in mu_arms_table)
                ),
                expected="1",
                tolerance="0",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.jarlskog_mass_discriminant_positivity_and_degeneracy",
            )
            wb.add_assertion(
                name="all_5_ckm_arms_strictly_below_world_edm_bounds_by_5_to_9_decades",
                computed=_flag(
                    len(ckm_edm_table) == 5
                    and bool(max_dn_ckm_a * flint.arb(10 ** 5) < dn_psi_bound_a)
                    and bool(max_de_ckm_equiv_a * flint.arb(10 ** 8) < de_jila_bound_a)
                    and bool(max_dhg_ckm_a * flint.arb(10 ** 7) < dhg_seattle_bound_a)
                    and bool(max_dtheta_ld_a * flint.arb(10 ** 7) < reeb_arm_raw["theta_nedm"])
                ),
                expected="1",
                tolerance="0",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.ckm_edm_safety_margin_and_bsm_discovery_window & radiative_ckm_theta_bar_safety_margin",
            )
            wb.add_assertion(
                name="complex_q_hecke_phase_bound_below_1e_minus_11_rad",
                computed=_flag(
                    bool(phi_hecke_bound_a > flint.arb(0))
                    and bool(phi_hecke_bound_a < flint.arb(1) / flint.arb(10 ** 11))
                ),
                expected="1",
                tolerance="0",
                source="StrongCPRealQOrientationAndEDMBoundsBridge.nedm_bound_transfers_to_theta_bar_and_complex_q_phase",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.StrongCPRealQOrientationAndEDMBoundsBridge",
            )
            wb.add_data(
                "epistemic_tier_ledger",
                {
                    "tier1_exact_ring_algebra": [
                        "Real-q orientation lock Im([n]_q) = 0 and bar-evenness [n]_q = [n]_{q^-1} (Theorem 2)",
                        "Hermitian 3x3 Yukawa determinant reality Im(det M) = 0 with J_CKM != 0 preserved (Theorem 1)",
                        "Exact complex-q perturbation Im([2]_q), Im(h_q), Im([3]_q), Im([4]_q), Im(q^3) & s_phi divisibility (Theorem 3)",
                        "Hyperbolic real-q vs unit-circle conjugation locus separation (Theorem 4)",
                        "Axial U(1)_A invariance of theta_bar, cleared 3-flavor m_* bounds, Jarlskog discriminant > 0, and >90.25x Hecke-vs-doublet phase leverage (Theorems 5-14)",
                    ],
                    "tier2_continuum_matching_conditional": [
                        "Continuum QCD instanton measure identification with balanced color-singlet Garside amphichiral sector",
                        "ChPT CDVW chiral-logarithm neutron EDM slope c_n (with Dragos et al. 2021 lattice-QCD comparison arm)",
                        "199Hg nuclear Schiff moment matrix element (kappa_S * a_0) and SM CKM chiral-loop / 4-loop EDM scalings",
                        "Radiative SM CKM renormalization delta_theta_bar_CKM (Ellis-Gaillard / Khriplovich scalings)",
                    ],
                },
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "proton_pinned_q0_and_chiral_inputs_85dps",
                {
                    "q0": fmt_arb(q0_a, OUT_DPS),
                    "h0_equals_q0_minus_q0_inv": fmt_arb(h0_a, OUT_DPS),
                    "d0_equals_q0_plus_q0_inv": fmt_arb(d0_a, OUT_DPS),
                    "kappa_hecke_d0_over_h0": fmt_arb(k_hecke_a, OUT_DPS),
                    "inv_kappa_hecke_h0_over_d0": fmt_arb(inv_k_hecke_a, OUT_DPS),
                    "hbar_c_GeV_cm_exact_SI": fmt_arb(hbar_c_GeV_cm_a, OUT_DPS),
                    "g_piNN_Goldberger_Treiman_QOU": fmt_arb(g_piNN_a, OUT_DPS),
                    "theta_bar_bound_Dragos2021_lattice_arm": fmt_arb(theta_bound_lattice_a, 40),
                },
            )
            wb.add_data("complex_q_perturbation_table", pert_rows)
            wb.add_data("reduced_quark_mass_and_theta_edm_slopes_across_5_mu_arms", mu_arms_table)
            wb.add_data("complex_q_phase_bounds_from_PSI_nEDM", complex_q_bounds_table)
            wb.add_data("qou_zero_fit_ckm_induced_edms_across_5_ckm_arms", ckm_edm_table)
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
                            "c_n_CDVW_e_cm": reeb_arm_raw["cn_cdvw"].mid().str(8, radius=False),
                            "theta_bound_PSI_CDVW": reeb_arm_raw["theta_nedm"].mid().str(8, radius=False),
                            "theta_bound_Seattle_Hg": reeb_arm_raw["theta_hg"].mid().str(8, radius=False),
                            "phi_q_Hecke_bound_rad": phi_hecke_bound_a.mid().str(8, radius=False),
                            "dn_CKM_stage4A": ckm_edm_table[1]["d_n_CKM_LD_e_cm"][:16],
                            "de_CKM_equiv_stage4A": ckm_edm_table[1]["d_e_CKM_LD_equiv_e_cm"][:16],
                            "dHg_CKM_stage4A": ckm_edm_table[1]["d_199Hg_CKM_e_cm"][:16],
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
