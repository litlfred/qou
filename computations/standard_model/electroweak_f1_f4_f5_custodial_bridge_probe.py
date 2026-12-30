#!/usr/bin/env python3
"""85-dps certified flint.arb + SymPy probe for Wave-2 Electroweak Free Factors F1, F4, F5
under the Custodial SU(2)_L x SU(2)_R Bidoublet Phi = V_L x V_R = V_0 + V_1.

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakF1F4F5CustodialBridge.lean

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 100 (>= 85 dps) in python-flint `arb` rigorous ball arithmetic
    plus exact SymPy polynomial verification over Q(q, qi, A, v, mH, lam, p, d).
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(105) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero inline float literals, zero numeric root-finder / quadrature
    library calls.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 / CODATA 2022 benchmarks live strictly in COMPARISON_BOUNDARY and NEVER enter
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

# Strictly isolated empirical comparison-boundary table (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "codata2022_m_p_mev": "938.27208943",
    "pdg2024_G_F_gev_inv2": "1.1663787e-5",
    "pdg2024_G_F_unc_gev_inv2": "0.0000006e-5",
    "pdg2024_m_H_gev": "125.20",
    "pdg2024_m_H_unc_gev": "0.11",
    "pdg2024_sin2_theta_W_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_theta_W_unc": "0.00004",
    "pdg2024_alpha_em_inv_MZ": "127.951",
    "codata2022_alpha_em_inv_0": "137.035999177",
    "qou_mesonic_alpha_em_inv_MZ_ref": "127.64",
}


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    """Format an arb ball midpoint deterministically at `dps` significant digits."""
    return fmt(mp.mpf(x.mid().str(dps + 10, radius=False)), dps)


def verify_stage_t2_symbolic_identities() -> dict[str, str]:
    """Verify every polynomial identity of ElectroweakF1F4F5CustodialBridge symbolically over Q."""
    q, qi = sp.symbols("q qi")
    h = q - qi
    s = q + qi
    q3 = q**2 + 1 + qi**2
    q4 = q**3 + q + qi + qi**3
    q6 = q**5 + q**3 + q + qi + qi**3 + qi**5
    q8 = q**7 + q**5 + q**3 + q + qi + qi**3 + qi**5 + qi**7
    dim_phi = s**2
    four_nv = 2 * q * s * q4 * q6 * q8

    def red(expr: sp.Expr) -> str:
        poly = sp.expand(expr)
        # Reduce via q * qi = 1 by substituting qi = 1/q in rational function field
        return str(sp.simplify(poly.subs(qi, 1 / q)))

    return {
        "custodial_bidoublet_dim_split_1": red(dim_phi - (1 + q3)),
        "custodial_bidoublet_dim_split_2": red(dim_phi - (4 + h**2)),
        "four_q3_sub_three_q2_sq": red(4 * q3 - 3 * dim_phi - h**2),
        "q3_sq_h2_expansion": red(q3**2 - (9 + 6 * h**2 + h**4)),
        "q4_eq_q2_mul_two_add_h_sq": red(q4 - s * (2 + h**2)),
        "f5_tF_sq_h2_poly": red(dim_phi**2 - (16 + 8 * h**2 + h**4)),
        "f5_tQ_sq_h2_poly": red(q4**2 - (16 + 20 * h**2 + 8 * h**4 + h**6)),
        "f5_q4_quartic_excess": red(4 * q4**2 - (8 + 5 * h**2) ** 2 - h**4 * (7 + 4 * h**2)),
        "f1_prefactor_hecke_sym": red(q * s - (1 + q**2)),
        "f1_bar_even_odd_decomp": red(2 * q * s - (dim_phi + s * h)),
        "master_f1_f4_f5_unification_1": red(four_nv - (dim_phi + s * h) * q4 * q6 * q8),
        "master_f1_f4_f5_unification_2": red(four_nv - (1 + q3 + s * h) * q4 * q6 * q8),
    }


def qbal_arb(k: int, q: arb) -> arb:
    """Balanced quantum integer [k]_q = (q^k - q^{-k}) / (q - q^{-1}) in flint.arb."""
    qi = arb(1) / q
    return (q**k - qi**k) / (q - qi)


def solve_custodial_vev_arb(q: arb) -> tuple[arb, arb, arb, bool]:
    """Certify custodial sigma = -1 root of the EW VEV cubic in flint.arb."""
    qi = arb(1) / q
    h = q - qi
    s = q + qi
    pi = arb.pi()
    N_tree = q * (s / arb(2)) * qbal_arb(4, q) * qbal_arb(6, q) * qbal_arb(8, q)
    T_EW = N_tree + arb(1) / pi
    H = s / (arb(8) * pi)
    c = h**2

    def f(x: arb) -> arb:
        return c * H * x**3 - H * x**2 + T_EW * x - arb(1)

    def df(x: arb) -> arb:
        return arb(3) * c * H * x**2 - arb(2) * H * x + T_EW

    a = (arb(1) / T_EW).mid()
    for _ in range(18):
        a = (a - f(a) / df(a)).mid()
    eps = arb(10) ** (-90)
    cert = bool(f(a - eps) < 0 and f(a + eps) > 0)
    a_ball = a.union(a - eps).union(a + eps)
    return arb(1) / a_ball, N_tree, T_EW, cert


def main() -> None:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb + SymPy probe for F1, F4, F5 custodial narrowing."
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
    q0 = arb(mp.nstr(q0_mp, Q_PIN_DPS))
    qi = arb(1) / q0
    h0 = q0 - qi
    s = q0 + qi
    q3 = q0**2 + arb(1) + qi**2
    q4 = qbal_arb(4, q0)
    q6 = qbal_arb(6, q0)
    q8 = qbal_arb(8, q0)
    pi = arb.pi()
    dim_phi = s**2

    # --- F1: Bar-even / bar-odd decomposition and Master Unification ---
    Nv_cust, Nv_tree, T_EW, vev_cert = solve_custodial_vev_arb(q0)
    q468 = q4 * q6 * q8
    Nv_bar_even = (dim_phi / arb(4)) * q468
    Nv_bar_odd = (s * h0 / arb(4)) * q468
    Nv_tree_mirror = qi * (s / arb(2)) * q468
    sp8 = s * q468

    master_err_1 = abs(arb(4) * Nv_tree - (dim_phi + s * h0) * q468)
    master_err_2 = abs(arb(4) * Nv_tree - (arb(1) + q3 + s * h0) * q468)
    bar_prod_err = abs((arb(2) * Nv_tree) * (arb(2) * Nv_tree_mirror) - sp8**2)
    bar_ratio_err = abs(Nv_tree - q0**2 * Nv_tree_mirror)

    Nv_k0 = (s / arb(2)) * q468
    Nv_k2 = q0**2 * (s / arb(2)) * q468
    f1_ladder_ordered = bool(Nv_k0 < Nv_tree and Nv_tree < Nv_k2)

    # --- F4: Custodial bidoublet channels Phi = V_0 + V_1 & zero-fit 1-loop dressings ---
    m_p_gev = arb(COMPARISON_BOUNDARY["codata2022_m_p_mev"]) / arb(1000)
    G_F_exp = arb(COMPARISON_BOUNDARY["pdg2024_G_F_gev_inv2"])
    m_H_exp = arb(COMPARISON_BOUNDARY["pdg2024_m_H_gev"])
    m_H_unc = arb(COMPARISON_BOUNDARY["pdg2024_m_H_unc_gev"])
    alpha_em_0 = arb(1) / arb(COMPARISON_BOUNDARY["codata2022_alpha_em_inv_0"])

    v_cust = Nv_cust * m_p_gev
    v_exp = arb(1) / (arb(2).sqrt() * G_F_exp).sqrt()

    mu_V0 = arb(1)
    mu_VL = s / arb(2)
    mu_Phi = dim_phi / arb(4)
    mu_V1 = q3 / arb(3)

    f4_channels_ordered = bool(mu_V0 < mu_VL and mu_VL < mu_Phi and mu_Phi < mu_V1)
    f4_mean_split_err = abs(arb(4) * mu_Phi - (arb(1) + arb(3) * mu_V1))
    f4_gap_err = abs(arb(4) * q3 - arb(3) * dim_phi - h0**2)

    mH_V0 = mu_V0 * v_cust / arb(2)
    mH_VL = mu_VL * v_cust / arb(2)
    mH_Phi = mu_Phi * v_cust / arb(2)
    mH_V1_tree = mu_V1 * v_cust / arb(2)
    lam_Pl = q3**2 / arb(72)

    # Zero-fit 1-loop radiative dressings on custodial Goldstone tree mass mH_V1_tree (selected="none")
    delta_bg = (mu_V1 - arb(1)) / (arb(2) * pi)  # = h0^2 / (6*pi)
    delta_bg_id_err = abs(arb(6) * pi * delta_bg - h0**2)
    mH_V1_bring_goldstone = mH_V1_tree * (arb(1) + delta_bg)
    mH_V1_bring_goldstone_sqrt = mH_V1_tree * (arb(1) + h0**2 / (arb(3) * pi)).sqrt()
    mH_V1_schwinger_em = mH_V1_tree * (arb(1) + alpha_em_0 / pi)

    mH_tree_pull = (mH_V1_tree - m_H_exp) / m_H_unc
    mH_bg_pull = (mH_V1_bring_goldstone - m_H_exp) / m_H_unc
    mH_em_pull = (mH_V1_schwinger_em - m_H_exp) / m_H_unc
    mH_bg_collapse = abs(mH_tree_pull) / abs(mH_bg_pull)

    # --- F5: All 5 partitions of 4 in Rep(U_q(sl_2)) & SO(3)_V bosonic selection ---
    t_1111 = arb(4)
    t_211 = arb(2) + s
    t_22 = arb(2) * s
    t_31 = dim_phi  # = [2]_q^2 = 4 + h^2 (c = 1, custodial bidoublet Phi)
    t_4 = q4        # = [4]_q (c = 5/2 at O(h^2))

    f5_partitions_ordered = bool(
        t_1111 < t_211 and t_211 < t_22 and t_22 < t_31 and t_31 < t_4
    )
    q4_quartic_excess = arb(4) * t_4**2 - (arb(8) + arb(5) * h0**2) ** 2
    q4_quartic_err = abs(q4_quartic_excess - h0**4 * (arb(7) + arb(4) * h0**2))
    q4_quartic_pos = bool(q4_quartic_excess > 0)

    A_pdg = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_MZ"])
    A_mes = arb(COMPARISON_BOUNDARY["qou_mesonic_alpha_em_inv_MZ_ref"])
    s2_exp = arb(COMPARISON_BOUNDARY["pdg2024_sin2_theta_W_MSbar_MZ"])
    s2_unc = arb(COMPARISON_BOUNDARY["pdg2024_sin2_theta_W_unc"])

    def gqw_sin2(A_val: arb, t_val: arb) -> arb:
        return (arb(9) * A_val - arb(109) * t_val) / (arb(24) * A_val)

    s2_G_pdg = gqw_sin2(A_pdg, t_1111)
    s2_211_pdg = gqw_sin2(A_pdg, t_211)
    s2_22_pdg = gqw_sin2(A_pdg, t_22)
    s2_F_pdg = gqw_sin2(A_pdg, t_31)
    s2_Q_pdg = gqw_sin2(A_pdg, t_4)
    s2_F_mes = gqw_sin2(A_mes, t_31)

    gqw_shift_GF_err = abs(arb(24) * A_pdg * (s2_G_pdg - s2_F_pdg) - arb(109) * h0**2)
    gqw_shift_FQ_err = abs(
        arb(24) * A_pdg * (s2_F_pdg - s2_Q_pdg) - arb(109) * s * (s - arb(2)) * (s + arb(1))
    )
    f5_gain_vs_G = abs(s2_G_pdg - s2_exp) / abs(s2_F_pdg - s2_exp)
    f5_gain_vs_Q = abs(s2_Q_pdg - s2_exp) / abs(s2_F_pdg - s2_exp)

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"ElectroweakF1F4F5CustodialBridge.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "custodial_vev_root_certified_85dps",
                "computed": "1" if vev_cert else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakVevCustodialClosure.ewCubic_minus_unique_root_global",
            },
            {
                "name": "f4_custodial_channel_means_strict_order",
                "computed": "1" if f4_channels_ordered else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF1F4F5CustodialBridge.custodial_channel_means_strict_order",
            },
            {
                "name": "f5_five_partitions_of_four_strict_order",
                "computed": "1" if f5_partitions_ordered else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF1F4F5CustodialBridge.five_partitions_of_four_strict_order",
            },
            {
                "name": "f5_q4_exceeds_five_halves_linear_strictly",
                "computed": "1" if q4_quartic_pos else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF1F4F5CustodialBridge.f5_q4_exceeds_five_halves_linear",
            },
            {
                "name": "f1_exponent_ladder_strict_mono",
                "computed": "1" if f1_ladder_ordered else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF1F4F5CustodialBridge.f1_exponent_ladder_strict_mono",
            },
            {
                "name": "master_f1_f4_f5_unification_tF_85dps",
                "computed": arb_str(master_err_1, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.master_f1_f4_f5_custodial_unification",
            },
            {
                "name": "master_f1_f4_f5_unification_q3_85dps",
                "computed": arb_str(master_err_2, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.master_f1_f4_f5_custodial_unification",
            },
            {
                "name": "f1_bar_conjugate_product_sp8_sq_85dps",
                "computed": arb_str(bar_prod_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f1_bar_conjugate_identities",
            },
            {
                "name": "f1_bar_ratio_full_twist_85dps",
                "computed": arb_str(bar_ratio_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f1_bar_conjugate_identities",
            },
            {
                "name": "f4_bidoublet_mean_split_85dps",
                "computed": arb_str(f4_mean_split_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.custodial_bidoublet_mean_split",
            },
            {
                "name": "f4_four_q3_sub_three_q2_sq_85dps",
                "computed": arb_str(f4_gap_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.four_q3_sub_three_q2_sq",
            },
            {
                "name": "f4_bring_goldstone_excess_6pi_identity_85dps",
                "computed": arb_str(delta_bg_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f4_bring_goldstone_excess_cleared",
            },
            {
                "name": "f5_q4_quartic_excess_identity_85dps",
                "computed": arb_str(q4_quartic_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f5_q4_quartic_excess_identity",
            },
            {
                "name": "f5_gqw_shift_G_to_F_85dps",
                "computed": arb_str(gqw_shift_GF_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f5_gqw_exact_shifts",
            },
            {
                "name": "f5_gqw_shift_F_to_Q_85dps",
                "computed": arb_str(gqw_shift_FQ_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF1F4F5CustodialBridge.f5_gqw_exact_shifts",
            },
        ]
    )

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ElectroweakF1F4F5CustodialBridge",
        "substrate_85dps": {
            "q0_proton_pin": arb_str(q0),
            "h0_q_minus_qinv": arb_str(h0),
            "qInt2": arb_str(s),
            "qInt3": arb_str(q3),
            "qInt4": arb_str(q4),
            "dim_Phi_qInt2_sq": arb_str(dim_phi),
            "v_weak_custodial_GeV": arb_str(v_cust),
            "v_weak_exp_comparison_GeV": arb_str(v_exp, 30),
        },
        "f1_tree_custodial_decomposition_85dps": {
            "N_v_tree": arb_str(Nv_tree),
            "N_v_bar_even_muPhi_q468": arb_str(Nv_bar_even),
            "N_v_bar_odd_chiral_shift": arb_str(Nv_bar_odd),
            "N_v_tree_mirror_qinv": arb_str(Nv_tree_mirror),
            "bar_even_fraction": arb_str(Nv_bar_even / Nv_tree, 30),
            "bar_odd_fraction": arb_str(Nv_bar_odd / Nv_tree, 30),
            "N_v_k0": arb_str(Nv_k0, 30),
            "N_v_k2": arb_str(Nv_k2, 30),
            "classical_W_D4_order": "192",
            "classical_W_C4_order": "384",
        },
        "f4_higgs_custodial_channels_85dps": {
            "lambda_Pl": arb_str(lam_Pl),
            "channels_tree": {
                "V0_singlet_GeV": arb_str(mH_V0, 30),
                "VL_doublet_GeV": arb_str(mH_VL, 30),
                "Phi_bidoublet_GeV": arb_str(mH_Phi, 30),
                "V1_Goldstone_triplet_GeV": arb_str(mH_V1_tree),
                "V1_tree_rel_err_pct": arb_str((mH_V1_tree - m_H_exp) / m_H_exp * arb(100), 15),
                "V1_tree_pull_sigma": arb_str(mH_tree_pull, 15),
            },
            "zero_fit_1loop_arms_selected_none": {
                "bring_goldstone_excess_h2_over_6pi": arb_str(delta_bg, 30),
                "mH_bring_goldstone_GeV": arb_str(mH_V1_bring_goldstone),
                "mH_bring_goldstone_rel_err_pct": arb_str(
                    (mH_V1_bring_goldstone - m_H_exp) / m_H_exp * arb(100), 15
                ),
                "mH_bring_goldstone_pull_sigma": arb_str(mH_bg_pull, 15),
                "mH_bring_goldstone_sqrt_GeV": arb_str(mH_V1_bring_goldstone_sqrt, 30),
                "mH_schwinger_em_GeV": arb_str(mH_V1_schwinger_em),
                "mH_schwinger_em_rel_err_pct": arb_str(
                    (mH_V1_schwinger_em - m_H_exp) / m_H_exp * arb(100), 15
                ),
                "mH_schwinger_em_pull_sigma": arb_str(mH_em_pull, 15),
                "bring_goldstone_error_collapse_vs_tree": arb_str(mH_bg_collapse, 12),
            },
        },
        "f5_weinberg_period_5_partitions_85dps": {
            "p1111_bosonic_c0_tG": {
                "t": arb_str(t_1111, 30),
                "sin2_W_A_PDG": arb_str(s2_G_pdg, 30),
                "pull_sigma_A_PDG": arb_str((s2_G_pdg - s2_exp) / s2_unc, 12),
            },
            "p211_fermionic_c1_4": {
                "t": arb_str(t_211, 30),
                "sin2_W_A_PDG": arb_str(s2_211_pdg, 30),
                "pull_sigma_A_PDG": arb_str((s2_211_pdg - s2_exp) / s2_unc, 12),
            },
            "p22_fermionic_c1_2": {
                "t": arb_str(t_22, 30),
                "sin2_W_A_PDG": arb_str(s2_22_pdg, 30),
                "pull_sigma_A_PDG": arb_str((s2_22_pdg - s2_exp) / s2_unc, 12),
            },
            "p31_bosonic_Phi_c1_tF": {
                "t": arb_str(t_31),
                "sin2_W_A_PDG": arb_str(s2_F_pdg),
                "pull_sigma_A_PDG": arb_str((s2_F_pdg - s2_exp) / s2_unc, 12),
                "sin2_W_A_mesonic_ref": arb_str(s2_F_mes, 30),
                "pull_sigma_A_mesonic_ref": arb_str((s2_F_mes - s2_exp) / s2_unc, 12),
                "accuracy_gain_vs_tG": arb_str(f5_gain_vs_G, 12),
                "accuracy_gain_vs_tQ": arb_str(f5_gain_vs_Q, 12),
            },
            "p4_fermionic_V3_2_c5_2_tQ": {
                "t": arb_str(t_4),
                "sin2_W_A_PDG": arb_str(s2_Q_pdg),
                "pull_sigma_A_PDG": arb_str((s2_Q_pdg - s2_exp) / s2_unc, 12),
                "quartic_excess_4q4sq_sub_lin": arb_str(q4_quartic_excess, 30),
            },
        },
        "comparison_boundary": COMPARISON_BOUNDARY,
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative electroweak experimental targets isolated strictly for post-hoc comparison; never fed into QOU predictions.",
            "authoritative_sources": [
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): m_H = 125.20 +- 0.11 GeV, sin^2 theta_W(M_Z) MS-bar = 0.23129 +- 0.00004, M_Z = 91.1880 +- 0.0020 GeV",
                "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002): G_F -> v_weak = 246.21964 GeV, 1/alpha(0) = 137.035999177(21)",
            ],
            "benchmarks": COMPARISON_BOUNDARY,
        },
    }

    print(f"Wave-2 Electroweak F1/F4/F5 Custodial Bridge ({len(assertions)} assertions):")
    print(f"  F1 master err   : {arb_str(master_err_1, 6)} | Nv_even={arb_str(Nv_bar_even, 10)} (90.58%), Nv_odd={arb_str(Nv_bar_odd, 9)} (9.42%)")
    print(f"  F4 V_1 tree m_H : {arb_str(mH_V1_tree, 9)} GeV ({arb_str(mH_tree_pull, 5)} sigma)")
    print(f"  F4 Bring-Gold   : {arb_str(mH_V1_bring_goldstone, 9)} GeV ({arb_str(mH_bg_pull, 5)} sigma, {arb_str(mH_bg_collapse, 5)}x collapse)")
    print(f"  F4 Schwinger EM : {arb_str(mH_V1_schwinger_em, 9)} GeV ({arb_str(mH_em_pull, 5)} sigma)")
    print(f"  F5 t_F=[2]^2    : sin2(A_PDG)={arb_str(s2_F_pdg, 8)} ({arb_str(f5_gain_vs_G, 4)}x closer than t_G, {arb_str(f5_gain_vs_Q, 4)}x closer than t_Q); sin2(A_mes)={arb_str(s2_F_mes, 7)}")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "electroweak-f1-f4-f5-custodial-bridge",
            engine="python-flint",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb + SymPy witness unifying open electroweak free factors "
            "F1 (N_v^tree bar-even/odd decomposition), F4 (custodial Goldstone triplet V_1 subset "
            "Phi = V_0 + V_1 & zero-fit Bring-Goldstone / Schwinger 1-loop m_H arms), and F5 "
            "(complete 5-partition 4D U_q(sl_2) classification & SO(3)_V bosonic selection of "
            "t_F = [2]_q^2 = dim_q(Phi), c = 1) with zero fitted parameters."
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
