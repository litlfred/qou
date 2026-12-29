#!/usr/bin/env python3
"""85-dps certified flint.arb + SymPy probe for Gap #10: Custodial SU(2)_L x SU(2)_R
Resolution of the Electroweak VEV (+8.92 sigma) Loop Sign & Global Cubic Uniqueness.

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakVevCustodialClosure.lean

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 100 (>= 85 dps) in python-flint `arb` rigorous ball arithmetic
    (plus exact SymPy polynomial verification over Q(q, u, aL, aR, T, H, c, alpha, beta)).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(105) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero inline float literals, zero numeric root-finder / quadrature
    library calls (exact analytic Newton iteration followed by rigorous `flint.arb` sign-change
    bracketing on an interval of width < 10^-88).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 / CODATA 2022 reference values live strictly in COMPARISON_BOUNDARY and NEVER enter
    any model formula.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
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

import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
Q_PIN_DPS = 105

# Strictly isolated empirical comparison-boundary table (NEVER used upstream in any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "codata2022_m_p_mev": "938.27208943",
    "codata2022_m_e_mev": "0.51099895069",
    "pdg2024_G_F_gev_inv2": "1.1663787e-5",
    "pdg2024_G_F_unc_gev_inv2": "0.0000006e-5",
    "pdg2024_m_W_gev": "80.3692",
    "pdg2024_m_Z_gev": _NI.str("M_Z_GEV_PDG2024"),
    "pdg2024_m_H_gev": "125.20",
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
}


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    """Format an arb ball midpoint deterministically at `dps` significant digits."""
    return fmt(mp.mpf(x.mid().str(dps + 10, radius=False)), dps)


def verify_stage_t2_symbolic_identities() -> dict[str, str]:
    """Verify every polynomial identity of ElectroweakVevCustodialClosure symbolically over Q."""
    q, qi, u, ui = sp.symbols("q qi u ui")
    v0, v1, w0, w1 = sp.symbols("v0 v1 w0 w1")
    aL, aR, om, omi, t, ti = sp.symbols("aL aR om omi t ti")
    T, H, c, a, b, s = sp.symbols("T H c a b s")

    # 1. Custodial Cartan hypercharge invariance of epsBilinear on V_R
    eps_raw = -q * v0 * w1 + v1 * w0
    eps_transformed = -q * (u * v0) * (ui * w1) + (ui * v1) * (u * w0)
    cartan_defect = sp.simplify((eps_transformed - eps_raw).subs(u * ui, 1))

    # 2. Custodial Yukawa invariance (c_QbarL * c_Phi * c_QR = 1)
    yukawa_prod = (aL * omi * ti) * (aL * aR) * (aR * om * t)
    yukawa_defect = sp.simplify(
        yukawa_prod.subs({aL**2: 1, aR**2: 1, om * omi: 1, t * ti: 1}) - 1
    )

    # 3. Division-free sum-of-squares completion for custodial sigma = -1 derivative
    deriv_minus = 3 * c * H * a**2 - 2 * H * a + T
    deriv_sos = (3 * c * H * a - H) ** 2 + H * (3 * c * T - H)
    deriv_sos_defect = sp.expand(3 * c * H * deriv_minus - deriv_sos)

    # 4. Division-free sum-of-squares completion for custodial sigma = -1 secant slope
    secant_minus = c * H * (b**2 + a * b + a**2) - H * (b + a) + T
    secant_sos = (
        (3 * c * H * (b + a) - 2 * H) ** 2
        + 3 * c**2 * H**2 * (b - a) ** 2
        + 4 * H * (3 * c * T - H)
    )
    secant_sos_defect = sp.expand(12 * c * H * secant_minus - secant_sos)

    # 5. Exact cubic difference factorization
    cub_b = c * H * b**3 - H * b**2 + T * b - 1
    cub_a = c * H * a**3 - H * a**2 + T * a - 1
    factor_defect = sp.expand((cub_b - cub_a) - (b - a) * secant_minus)

    # 6. Sign-flip difference and midpoint identities
    ap, am = sp.symbols("ap am")
    Np = T + ap * H * (1 - c * ap)
    Nm = T - am * H * (1 - c * am)
    diff_defect = sp.expand((Np - Nm) - H * ((ap + am) - c * (ap**2 + am**2)))
    mid_defect = sp.expand((Np + Nm - 2 * T) - H * (ap - am) * (1 - c * (ap + am)))

    return {
        "cartan_hypercharge_eps_defect": str(cartan_defect),
        "custodial_yukawa_invariance_defect": str(yukawa_defect),
        "deriv_sos_defect": str(deriv_sos_defect),
        "secant_sos_defect": str(secant_sos_defect),
        "cubic_factorization_defect": str(factor_defect),
        "sign_flip_difference_defect": str(diff_defect),
        "midpoint_identity_defect": str(mid_defect),
    }


def qbal_arb(k: int, q: arb) -> arb:
    """Balanced quantum integer [k]_q = (q^k - q^{-k}) / (q - q^{-1}) in flint.arb."""
    qi = arb(1) / q
    return (q**k - qi**k) / (q - qi)


def ew_cubic_arb(T: arb, H: arb, c: arb, s: int, a: arb) -> arb:
    """Cleared cubic ewCubic(T, H, c, s, a) = -s*c*H*a^3 + s*H*a^2 + T*a - 1."""
    sa = arb(s)
    return -sa * c * H * a**3 + sa * H * a**2 + T * a - arb(1)


def ew_cubic_deriv_arb(T: arb, H: arb, c: arb, s: int, a: arb) -> arb:
    """Derivative ewCubicDeriv(T, H, c, s, a) = -3*s*c*H*a^2 + 2*s*H*a + T."""
    sa = arb(s)
    return -arb(3) * sa * c * H * a**2 + arb(2) * sa * H * a + T


def certify_cubic_root_arb(
    T: arb, H: arb, c: arb, s: int, a_init: arb
) -> tuple[arb, arb, arb, bool]:
    """Analytic Newton refinement + rigorous flint.arb sign-change certification.

    Returns (certified_ball, residual_at_mid, bracket_half_width, sign_change_certified).
    Zero numerical library root finders are called.
    """
    a = a_init.mid()
    for _ in range(18):
        f_val = ew_cubic_arb(T, H, c, s, a)
        df_val = ew_cubic_deriv_arb(T, H, c, s, a)
        a = (a - f_val / df_val).mid()

    eps = arb(10) ** (-90)
    a_lo = a - eps
    a_hi = a + eps
    f_lo = ew_cubic_arb(T, H, c, s, a_lo)
    f_hi = ew_cubic_arb(T, H, c, s, a_hi)
    certified = bool((f_lo < 0 and f_hi > 0) or (f_lo > 0 and f_hi < 0))
    # Construct certified ball containing [a_lo, a_hi]
    root_ball = a.union(a_lo).union(a_hi)
    res_mid = abs(ew_cubic_arb(T, H, c, s, a))
    return root_ball, res_mid, eps, certified


def main() -> None:
    parser = argparse.ArgumentParser(
        description="85-dps certified witness for Gap #10 EW VEV custodial closure."
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run all checks without writing the .witness.json file.",
    )
    args = parser.parse_args()

    set_compute_dps(Q_PIN_DPS)
    flint.ctx.dps = WORK_DPS

    sym = verify_stage_t2_symbolic_identities()

    # Proton-pinned substrate parameter q_0 at 105 dps -> rigorous flint.arb ball
    q0_mp = q_at(Q_PIN_DPS)
    q0_str = mp.nstr(q0_mp, Q_PIN_DPS)
    q0 = arb(q0_str)
    q0_inv = arb(1) / q0
    h0 = q0 - q0_inv
    pi_arb = arb.pi()

    q2 = qbal_arb(2, q0)
    q4 = qbal_arb(4, q0)
    q6 = qbal_arb(6, q0)
    q8 = qbal_arb(8, q0)

    # Exact QOU tree, zero-mode, Habiro normalization, and loop contraction (0 fitted params)
    N_tree = q0 * (q2 / arb(2)) * q4 * q6 * q8
    T_zero = arb(1) / pi_arb
    T_EW = N_tree + T_zero
    H_hab = q2 / (arb(8) * pi_arb)
    c_loop = h0**2

    # Certify global monotonicity discriminant 3*c*T - H > 0 for custodial sigma = -1
    disc_margin = arb(3) * c_loop * T_EW - H_hab
    disc_positive = bool(disc_margin > 0)

    # Certify physical root for sigma = +1, sigma = -1, and spurious second root for sigma = +1
    a_plus, res_plus, bw_plus, cert_plus = certify_cubic_root_arb(
        T_EW, H_hab, c_loop, 1, arb(1) / T_EW
    )
    a_minus, res_minus, bw_minus, cert_minus = certify_cubic_root_arb(
        T_EW, H_hab, c_loop, -1, arb(1) / T_EW
    )
    # Spurious second positive root of sigma = +1 cubic near 1 / (c * H)
    a_spurious, res_spurious, bw_spurious, cert_spurious = certify_cubic_root_arb(
        T_EW, H_hab, c_loop, 1, arb(1) / (c_loop * H_hab)
    )

    Nv_plus = arb(1) / a_plus
    Nv_minus = arb(1) / a_minus
    Nv_tree_plus_zero = T_EW

    # Verify exact algebraic sign-flip difference and midpoint identities in flint.arb
    diff_lhs = Nv_plus - Nv_minus
    diff_rhs = H_hab * ((a_plus + a_minus) - c_loop * (a_plus**2 + a_minus**2))
    diff_id_err = abs(diff_lhs - diff_rhs)

    mid_lhs = (Nv_plus + Nv_minus) - arb(2) * T_EW
    mid_rhs = H_hab * (a_plus - a_minus) * (arb(1) - c_loop * (a_plus + a_minus))
    mid_id_err = abs(mid_lhs - mid_rhs)

    # Verify ewCubic_plus_spurious_sign_change witnesses in flint.arb
    f_plus_0 = ew_cubic_arb(T_EW, H_hab, c_loop, 1, arb(0))
    f_plus_1 = ew_cubic_arb(T_EW, H_hab, c_loop, 1, arb(1))
    f_plus_500 = ew_cubic_arb(T_EW, H_hab, c_loop, 1, arb(500))
    spurious_sign_pattern = bool(f_plus_0 < 0 and f_plus_1 > 0 and f_plus_500 < 0)

    # Comparison boundary (empirical PDG 2024 / CODATA 2022 — NEVER enters model formulas)
    m_p_gev = arb(COMPARISON_BOUNDARY["codata2022_m_p_mev"]) / arb(1000)
    m_e_gev = arb(COMPARISON_BOUNDARY["codata2022_m_e_mev"]) / arb(1000)
    G_F_exp = arb(COMPARISON_BOUNDARY["pdg2024_G_F_gev_inv2"])
    G_F_unc = arb(COMPARISON_BOUNDARY["pdg2024_G_F_unc_gev_inv2"])
    sqrt2 = arb(2).sqrt()

    v_exp = arb(1) / (sqrt2 * G_F_exp).sqrt()
    v_unc = v_exp * G_F_unc / (arb(2) * G_F_exp)
    Nv_exp = v_exp / m_p_gev
    Nv_unc = v_unc / m_p_gev

    v_plus = Nv_plus * m_p_gev
    v_minus = Nv_minus * m_p_gev
    v_zero = Nv_tree_plus_zero * m_p_gev

    GF_plus = arb(1) / (sqrt2 * v_plus**2)
    GF_minus = arb(1) / (sqrt2 * v_minus**2)

    ye_exp = sqrt2 * m_e_gev / v_exp
    ye_plus = sqrt2 * m_e_gev / v_plus
    ye_minus = sqrt2 * m_e_gev / v_minus

    err_plus_ppb = (Nv_plus - Nv_exp) / Nv_exp * arb(10) ** 9
    err_zero_ppb = (Nv_tree_plus_zero - Nv_exp) / Nv_exp * arb(10) ** 9
    err_minus_ppb = (Nv_minus - Nv_exp) / Nv_exp * arb(10) ** 9

    sig_plus = (Nv_plus - Nv_exp) / Nv_unc
    sig_zero = (Nv_tree_plus_zero - Nv_exp) / Nv_unc
    sig_minus = (Nv_minus - Nv_exp) / Nv_unc

    GF_err_plus_ppb = (GF_plus - G_F_exp) / G_F_exp * arb(10) ** 9
    GF_err_minus_ppb = (GF_minus - G_F_exp) / G_F_exp * arb(10) ** 9
    ye_err_plus_ppb = (ye_plus - ye_exp) / ye_exp * arb(10) ** 9
    ye_err_minus_ppb = (ye_minus - ye_exp) / ye_exp * arb(10) ** 9

    improvement_factor = abs(err_plus_ppb) / abs(err_minus_ppb)
    loop_term_minus = a_minus * H_hab * (arb(1) - c_loop * a_minus)
    loop_term_ppb = loop_term_minus / Nv_exp * arb(10) ** 9
    two_loop_term_ppb = (c_loop * a_minus**2 * H_hab) / Nv_exp * arb(10) ** 9

    # Verify cleared Fermi and Yukawa shift identities in flint.arb
    fermi_id_err = abs(GF_minus * Nv_minus**2 - GF_plus * Nv_plus**2)
    yukawa_id_err = abs(ye_minus * Nv_minus - ye_plus * Nv_plus)

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"ElectroweakVevCustodialClosure.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "custodial_minus_discriminant_3cT_gt_H",
                "computed": "1" if disc_positive else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakVevCustodialClosure.ewCubic_minus_unique_root_global",
            },
            {
                "name": "sigma_plus_root_bracket_certified",
                "computed": "1" if cert_plus else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakVevCustodialClosure.ewFixedPoint_iff_ewCubic",
            },
            {
                "name": "sigma_minus_root_bracket_certified",
                "computed": "1" if cert_minus else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakVevCustodialClosure.ewFixedPoint_iff_ewCubic",
            },
            {
                "name": "sigma_plus_spurious_root_certified",
                "computed": "1" if (cert_spurious and spurious_sign_pattern) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakVevCustodialClosure.ewCubic_plus_spurious_sign_change",
            },
            {
                "name": "sigma_plus_cubic_residual_85dps",
                "computed": arb_str(res_plus, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.ewFixedPoint_iff_ewCubic",
            },
            {
                "name": "sigma_minus_cubic_residual_85dps",
                "computed": arb_str(res_minus, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.ewFixedPoint_iff_ewCubic",
            },
            {
                "name": "sign_flip_difference_identity_85dps",
                "computed": arb_str(diff_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.ewCubic_sign_flip_difference_identity",
            },
            {
                "name": "midpoint_tree_centering_identity_85dps",
                "computed": arb_str(mid_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.ewCubic_midpoint_identity",
            },
            {
                "name": "fermi_shift_cleared_identity_85dps",
                "computed": arb_str(fermi_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.fermi_shift_identity",
            },
            {
                "name": "yukawa_shift_cleared_identity_85dps",
                "computed": arb_str(yukawa_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakVevCustodialClosure.yukawa_shift_identity",
            },
        ]
    )

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ElectroweakVevCustodialClosure",
        "substrate_quantities_85dps": {
            "q0_proton_pin": arb_str(q0),
            "h0_q_minus_qinv": arb_str(h0),
            "qInt2": arb_str(q2),
            "N_tree": arb_str(N_tree),
            "T_zero_1_div_pi": arb_str(T_zero),
            "T_EW": arb_str(T_EW),
            "H_habiro": arb_str(H_hab),
            "c_loop_h0_sq": arb_str(c_loop),
            "global_monotonicity_margin_3cT_minus_H": arb_str(disc_margin),
        },
        "fixed_point_solutions_85dps": {
            "sigma_plus_1": {
                "alpha_v": arb_str(a_plus),
                "N_v": arb_str(Nv_plus),
                "v_GeV": arb_str(v_plus),
                "G_F_GeV_inv2": arb_str(GF_plus),
                "y_e": arb_str(ye_plus),
                "v_err_ppb": arb_str(err_plus_ppb, 20),
                "v_err_sigma": arb_str(sig_plus, 20),
                "G_F_err_ppb": arb_str(GF_err_plus_ppb, 20),
                "y_e_err_ppb": arb_str(ye_err_plus_ppb, 20),
                "spurious_second_positive_root_alpha": arb_str(a_spurious, 40),
                "bracket_half_width": arb_str(bw_plus, 10),
            },
            "sigma_0_tree_plus_zero_mode": {
                "N_v": arb_str(Nv_tree_plus_zero),
                "v_GeV": arb_str(v_zero),
                "v_err_ppb": arb_str(err_zero_ppb, 20),
                "v_err_sigma": arb_str(sig_zero, 20),
            },
            "sigma_minus_1_custodial_SU2R": {
                "alpha_v": arb_str(a_minus),
                "N_v": arb_str(Nv_minus),
                "v_GeV": arb_str(v_minus),
                "G_F_GeV_inv2": arb_str(GF_minus),
                "y_e": arb_str(ye_minus),
                "v_err_ppb": arb_str(err_minus_ppb, 20),
                "v_err_sigma": arb_str(sig_minus, 20),
                "G_F_err_ppb": arb_str(GF_err_minus_ppb, 20),
                "y_e_err_ppb": arb_str(ye_err_minus_ppb, 20),
                "global_root_uniqueness": "strictly_monotone_all_R_zero_spurious_roots",
                "bracket_half_width": arb_str(bw_minus, 10),
            },
        },
        "gap10_summary": {
            "N_v_exp_comparison": arb_str(Nv_exp, 30),
            "v_exp_GeV_comparison": arb_str(v_exp, 30),
            "v_unc_ppb_comparison": arb_str(Nv_unc / Nv_exp * arb(10) ** 9, 15),
            "one_loop_term_ppb": arb_str(loop_term_ppb, 15),
            "two_loop_contraction_ppb": arb_str(two_loop_term_ppb, 15),
            "sign_flip_shift_N_v": arb_str(diff_lhs, 30),
            "midpoint_minus_T_EW": arb_str(mid_lhs / arb(2), 30),
            "error_collapse_factor_plus_to_minus": arb_str(improvement_factor, 15),
        },
        "comparison_boundary": COMPARISON_BOUNDARY,
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": "Owner Ruling #23: external experimental benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
            "role": "experimental_comparison_target_only",
            "references": {
                "m_p_mev": {
                    "value": COMPARISON_BOUNDARY["codata2022_m_p_mev"],
                    "uncertainty": "0.00000029",
                    "units": "MeV",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
                "m_e_mev": {
                    "value": COMPARISON_BOUNDARY["codata2022_m_e_mev"],
                    "uncertainty": "0.00000000016",
                    "units": "MeV",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
                "G_F_gev_inv2": {
                    "value": COMPARISON_BOUNDARY["pdg2024_G_F_gev_inv2"],
                    "uncertainty": COMPARISON_BOUNDARY["pdg2024_G_F_unc_gev_inv2"],
                    "units": "GeV^-2",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "v_ew_gev_derived_from_G_F": {
                    "value": arb_str(v_exp, 12),
                    "uncertainty": arb_str(v_unc, 6),
                    "units": "GeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001 (v = (sqrt(2) G_F)^(-1/2))",
                    "role": "experimental_comparison_target_only",
                },
                "m_W_gev": {
                    "value": COMPARISON_BOUNDARY["pdg2024_m_W_gev"],
                    "uncertainty": "0.0133",
                    "units": "GeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "m_Z_gev": {
                    "value": COMPARISON_BOUNDARY["pdg2024_m_Z_gev"],
                    "uncertainty": "0.0021",
                    "units": "GeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "m_H_gev": {
                    "value": COMPARISON_BOUNDARY["pdg2024_m_H_gev"],
                    "uncertainty": "0.11",
                    "units": "GeV",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
                "tau_n_bottle_s": {
                    "value": COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"],
                    "uncertainty": COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"],
                    "units": "s",
                    "dataset": "PDG 2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024), DOI:10.1103/PhysRevD.110.030001",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    }

    print(f"Gap #10 EW VEV Custodial Closure ({len(assertions)} assertions):")
    print(f"  sigma = +1 : v_err = {arb_str(err_plus_ppb, 10)} ppb ({arb_str(sig_plus, 6)} sigma)")
    print(f"  sigma =  0 : v_err = {arb_str(err_zero_ppb, 10)} ppb ({arb_str(sig_zero, 6)} sigma)")
    print(f"  sigma = -1 : v_err = {arb_str(err_minus_ppb, 10)} ppb ({arb_str(sig_minus, 6)} sigma)")
    print(f"  collapse   : {arb_str(improvement_factor, 6)}x improvement; 3cT - H = {arb_str(disc_margin, 10)} > 0")
    print(f"  spurious   : sigma=+1 second root alpha_2 = {arb_str(a_spurious, 12)}")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "electroweak-vev-custodial-closure",
            engine="python-flint",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb + SymPy witness for Gap #10: Custodial SU(2)_L x SU(2)_R "
            "resolution of the electroweak VEV (+8.92 sigma) loop sign obstructions, global cubic "
            "monotonicity/uniqueness dichotomy, and 78.5x accuracy collapse (+2294.15 ppb -> "
            "-29.22 ppb; +8.92 sigma -> -0.114 sigma) with zero fitted parameters."
        )
        q0_50_str = fmt(mp.mpf(arb_str(q0, 60)), 50)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a_item in assertions:
            wb.add_assertion(
                a_item["name"],
                computed=a_item["computed"],
                expected=a_item["expected"],
                tolerance=a_item["tolerance"],
                source=a_item["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote certified 85-dps witness: {Path(out_path).relative_to(_ROOT)}")


if __name__ == "__main__":
    main()
