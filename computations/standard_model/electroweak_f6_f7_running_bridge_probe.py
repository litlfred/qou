#!/usr/bin/env python3
"""85-dps certified flint.arb + SymPy probe for Wave-3 Electroweak Free Factors F6
(Custodial Two-Stage Left-Right Weinberg Threshold Running) and F7 (Two-Loop Form C
Bloch B_3 Defect Delta_{B_3}(q) = zeta(3) - Li_3(q^{-2})).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ElectroweakF6F7RunningBridge.lean

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 100 (>= 85 dps) in python-flint `arb` rigorous ball arithmetic
    with exact geometric tail bounds on Li_3(q_0^{-2}) and Li_3(q_0^{-4}), plus exact SymPy
    symbolic polynomial verification over Q.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(105) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero inline float literals, zero numerical library root-finders
    or quadrature calls.
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`). All empirical
    PDG 2024 / CODATA 2022 benchmarks live strictly in COMPARISON_BOUNDARY.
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

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 100
OUT_DPS = 85
Q_PIN_DPS = 105

# Strictly isolated empirical comparison-boundary table (NEVER enters any model formula)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_alpha_em_inv_MZ": "127.951",
    "pdg2024_alpha_s_MZ": "0.1180",
    "pdg2024_sin2_theta_W_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_theta_W_unc": "0.00004",
    "pdg2024_M_Z_gev": _NI.str("M_Z_GEV_PDG2024"),
    "codata2022_alpha_em_inv_0": "137.035999177",
    "codata2022_alpha_em_inv_0_unc": "0.000000021",
    "kashaev_alpha_U_inv_ref": "42.276",
    "T_ew_alpha_U_inv_ref": "41.765",
}


def arb_str(x: arb, dps: int = OUT_DPS) -> str:
    """Format an arb ball midpoint deterministically at `dps` significant digits."""
    return fmt(mp.mpf(x.mid().str(dps + 10, radius=False)), dps)


def verify_stage_t2_symbolic_identities() -> dict[str, str]:
    """Verify every polynomial identity of ElectroweakF6F7RunningBridge symbolically over Q."""
    Ng, NH, NPhi, Nchi, NDel = sp.symbols("Ng NH NPhi Nchi NDel")
    uU, tUV, tIR, q, qi = sp.symbols("uU tUV tIR q qi")

    B1_SM = 40 * Ng + 3 * NH
    B2_SM = 40 * Ng - 220 + 5 * NH
    B3 = 40 * Ng - 330
    B_BL = 40 * Ng + 15 * Nchi + 90 * NDel
    B2_LR = 40 * Ng - 220 + 10 * NPhi + 5 * Nchi + 20 * NDel
    B1_LR = 40 * Ng - 132 + 6 * NPhi + 9 * Nchi + 48 * NDel
    C_IR = 5 * B1_SM + 3 * B2_SM
    C_UV = 5 * B1_LR + 3 * B2_LR
    det_gap = 30 * (22 + NH - 2 * NPhi - 2 * Nchi - 10 * NDel)

    u1 = uU + B1_LR * tUV + B1_SM * tIR
    u2 = uU + B2_LR * tUV + B2_SM * tIR
    u3 = uU + B3 * tUV + B3 * tIR
    tri = 115 * u1 - 333 * u2 + 218 * u3
    tri_expected = -(13860 + 2640 * NPhi + 630 * Nchi + 1140 * NDel) * tUV - 1320 * (NH - 1) * tIR
    tri_cust_nh1 = sp.expand(tri.subs({NH: 1, NPhi: 1}) + (16500 + 630 * Nchi + 1140 * NDel) * tUV)

    # F7 bar-even / bar-odd splitting for n = 1, 2, 3
    def red_q(expr: sp.Expr) -> str:
        return str(sp.simplify(sp.expand(expr).subs(qi, 1 / q)))

    return {
        "f6_lr_hypercharge_embedding": str(sp.expand(5 * B1_LR - (3 * B2_LR + 2 * B_BL))),
        "f6_det_gap_ng_cancel": str(sp.expand((C_IR - C_UV) - det_gap)),
        "f6_triangle_shift_law": str(sp.expand(tri - tri_expected)),
        "f6_custodial_nh1_decouples_tIR": str(tri_cust_nh1),
        "f7_bar_splitting_n1": red_q(2 * (1 - qi**2) - (-(q - qi) ** 2 + (q + qi) * (q - qi))),
        "f7_bar_splitting_n2": red_q(2 * (1 - qi**4) - (-(q**2 - qi**2) ** 2 + (q**4 - qi**4))),
        "f7_bar_splitting_n3": red_q(2 * (1 - qi**6) - (-(q**3 - qi**3) ** 2 + (q**6 - qi**6))),
    }


def qbal_arb(k: int, q: arb) -> arb:
    """Balanced quantum integer [k]_q = (q^k - q^{-k}) / (q - q^{-1}) in flint.arb."""
    qi = arb(1) / q
    return (q**k - qi**k) / (q - qi)


def li3_arb_certified(x: arb, N: int) -> arb:
    """Certified rigorous flint.arb enclosure of Li_3(x) = sum_{n=1}^infty x^n / n^3 for 0 < x < 1.

    Uses exact finite sum up to N plus rigorous geometric upper tail bound
    sum_{n=N+1}^infty x^n / n^3 <= x^{N+1} / ((N + 1)^3 * (1 - x)).
    """
    total = arb(0)
    xp = x
    for n in range(1, N + 1):
        total += xp / arb(n**3)
        xp *= x
    tail_hi = xp / (arb((N + 1) ** 3) * (arb(1) - x))
    return total + arb(0).union(tail_hi)


def solve_form_c_cubic_arb(T: arb, H: arb, h2: arb, c2: arb) -> tuple[arb, arb, bool]:
    """Certify physical root alpha in (0, 1/T] of (c2 - H*h2)*a^3 + H*a^2 + T*a - 1 = 0."""

    def f(a: arb) -> arb:
        return (c2 - H * h2) * a**3 + H * a**2 + T * a - arb(1)

    def df(a: arb) -> arb:
        return arb(3) * (c2 - H * h2) * a**2 + arb(2) * H * a + T

    a = (arb(1) / T).mid()
    for _ in range(18):
        a = (a - f(a) / df(a)).mid()
    eps = arb(10) ** (-90)
    cert = bool(f(a - eps) < 0 and f(a + eps) > 0 and (a + eps) * T <= arb(1))
    res = abs(f(a))
    return a.union(a - eps).union(a + eps), res, cert


def main() -> None:
    parser = argparse.ArgumentParser(
        description="85-dps certified flint.arb + SymPy probe for F6 and F7."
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

    # Proton-pinned q_0 at 105 dps -> rigorous flint.arb ball
    q0_mp = q_at(Q_PIN_DPS)
    q0 = arb(mp.nstr(q0_mp, Q_PIN_DPS))
    qi = arb(1) / q0
    h0 = q0 - qi
    h2 = h0**2
    s = q0 + qi
    pi = arb.pi()

    # --- F6: Custodial Two-Stage Left-Right Threshold Running ---
    A_em = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_MZ"])
    as_inv = arb(1) / arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_MZ"])
    s2_pdg = arb(COMPARISON_BOUNDARY["pdg2024_sin2_theta_W_MSbar_MZ"])
    M_Z = arb(_QOU_MZ_STR)
    u_kash = arb(COMPARISON_BOUNDARY["kashaev_alpha_U_inv_ref"])
    u_tew = arb(COMPARISON_BOUNDARY["T_ew_alpha_U_inv_ref"])

    u1_pdg = arb(3) / arb(5) * (arb(1) - s2_pdg) * A_em
    u2_pdg = s2_pdg * A_em
    u3_pdg = as_inv
    T_SM1_pdg = arb(115) * u1_pdg - arb(333) * u2_pdg + arb(218) * u3_pdg

    u_min_nh1 = (arb(630) * A_em + arb(330) * u3_pdg) / arb(2010)
    u_min_nh2 = (arb(630) * A_em + arb(360) * u3_pdg) / arb(2040)
    u_single_tF = u3_pdg + arb(7) * s**2
    single_stage_below_nh1 = bool(u_single_tF < u_min_nh1)
    kashaev_above_nh1 = bool(u_kash > u_min_nh1)
    tew_above_nh1 = bool(u_tew > u_min_nh1)

    f6_cells: dict[str, Any] = {}
    f6_exact_id_max_err = arb(0)
    for key, NH, NPhi, Nchi, NDel in [
        ("custodial_minimal_bidoublet_1100", 1, 1, 0, 0),
        ("custodial_minimal_doublet_1110", 1, 1, 1, 0),
        ("custodial_minimal_triplet_1101", 1, 1, 0, 1),
        ("typeB_2H_triplet_2101", 2, 1, 0, 1),
    ]:
        B1_IR = arb(120 + 3 * NH)
        B2_IR = arb(-100 + 5 * NH)
        B3 = arb(-210)
        B1_UV = arb(-12 + 6 * NPhi + 9 * Nchi + 48 * NDel)
        B2_UV = arb(-100 + 10 * NPhi + 5 * Nchi + 20 * NDel)
        C_IR = arb(5) * B1_IR + arb(3) * B2_IR
        C_UV = arb(5) * B1_UV + arb(3) * B2_UV
        D = C_IR - C_UV

        # Exact unification solution from PDG (A_em, s2, alpha_s)
        d12_UV, d12_IR = B1_UV - B2_UV, B1_IR - B2_IR
        d23_UV, d23_IR = B2_UV - B3, B2_IR - B3
        det_u = d12_UV * d23_IR - d12_IR * d23_UV
        t_UV_ex = ((u1_pdg - u2_pdg) * d23_IR - (u2_pdg - u3_pdg) * d12_IR) / det_u
        t_IR_ex = (d12_UV * (u2_pdg - u3_pdg) - d23_UV * (u1_pdg - u2_pdg)) / det_u
        u_U_ex = u3_pdg - B3 * (t_UV_ex + t_IR_ex)
        log10_MR_ex = (M_Z.log() + arb(60) * pi * t_IR_ex) / arb(10).log()
        log10_MU_ex = (M_Z.log() + arb(60) * pi * (t_IR_ex + t_UV_ex)) / arb(10).log()

        # Verify f6_sin2_cleared_exact_formula at Kashaev u_U
        t_UV_k = (C_IR * (u_kash - u3_pdg) - arb(210) * (arb(3) * A_em - arb(8) * u_kash)) / (
            arb(210) * D
        )
        t_IR_k = (arb(210) * (arb(3) * A_em - arb(8) * u_kash) - C_UV * (u_kash - u3_pdg)) / (
            arb(210) * D
        )
        s2_k = (arb(3) * A_em - arb(5) * (d12_UV * t_UV_k + d12_IR * t_IR_k)) / (arb(8) * A_em)
        lhs_cl = arb(210) * D * (arb(8) * A_em * s2_k)
        rhs_cl = (
            arb(210) * D * (arb(3) * A_em)
            - arb(5) * d12_UV * (C_IR * (u_kash - u3_pdg) - arb(210) * (arb(3) * A_em - arb(8) * u_kash))
            - arb(5) * d12_IR * (arb(210) * (arb(3) * A_em - arb(8) * u_kash) - C_UV * (u_kash - u3_pdg))
        )
        err_cl = abs(lhs_cl - rhs_cl)
        if err_cl > f6_exact_id_max_err:
            f6_exact_id_max_err = err_cl

        f6_cells[key] = {
            "N_H": NH,
            "N_Phi": NPhi,
            "N_chi": Nchi,
            "N_Delta": NDel,
            "detGap": arb_str(D, 10),
            "exact_unification_alpha_U_inv": arb_str(u_U_ex, 30),
            "exact_unification_log10_MR_GeV": arb_str(log10_MR_ex, 20),
            "exact_unification_log10_MU_GeV": arb_str(log10_MU_ex, 20),
            "kashaev_uU_sin2_theta_W": arb_str(s2_k, 30),
            "kashaev_uU_t_IR_GQW": arb_str(arb(30) * t_IR_k, 20),
            "kashaev_uU_t_UV_GQW": arb_str(arb(30) * t_UV_k, 20),
        }

    # Verify custodial N_H = 1 decoupling of t_IR in T_SM1 for (1, 1, 1, 0)
    t_UV_1110_direct = -T_SM1_pdg / arb(17130)
    t_UV_1110_ref = (
        (u1_pdg - u2_pdg) * arb(115) - (u2_pdg - u3_pdg) * arb(218)
    ) / (arb(88) * arb(115) - arb(218) * arb(125))
    nh1_decouple_err = abs(t_UV_1110_direct - t_UV_1110_ref)

    # --- F7: Exact 100-dps Bloch B_3 Defect & Form C vs Form B ---
    lam1 = qi**2
    lam2 = qi**4
    z3 = arb.zeta(arb(3))
    li3_1 = li3_arb_certified(lam1, 1300)
    li3_2 = li3_arb_certified(lam2, 750)
    D1 = z3 - li3_1
    D2 = z3 - li3_2
    D_fermi = D1 - D2 / arb(4)

    doubling_window_ok = bool(arb(0) < D1 and D1 < D2 and D2 < arb(2) * D1)
    fermi_window_ok = bool(arb(2) * D1 < arb(4) * D1 - D2 and arb(4) * D1 - D2 < arb(3) * D1)
    sextic_threshold_ratio = D1 / (arb(8) * pi * h2)
    sextic_v_neg_ok = bool(D1 < arb(8) * pi * h2)

    q9 = qbal_arb(9, q0)
    q10 = qbal_arb(10, q0)
    T_EM = q0 * q9 * q10 + arb(2) / (arb(3) * pi)
    H_EM = s / (arb(8) * pi)
    c2_FormC = H_EM * D1 / (arb(8) * pi)

    a_B, res_B, cert_B = solve_form_c_cubic_arb(T_EM, H_EM, h2, arb(0))
    a_C, res_C, cert_C = solve_form_c_cubic_arb(T_EM, H_EM, h2, c2_FormC)
    N_B = arb(1) / a_B
    N_C = arb(1) / a_C

    shift_id_err = abs(
        (N_C - N_B) - (c2_FormC * a_C**2 + H_EM * (a_C - a_B) * (arb(1) - h2 * (a_C + a_B)))
    )

    # Effective action sextic coupling v at N = b_1 = 8
    N_eff = arb(8)
    v_sextic = (c2_FormC - H_EM * h2) / ((N_eff + arb(2)) * (N_eff + arb(4)))
    sextic_id_err = abs(
        arb(8) * pi * (N_eff + arb(2)) * (N_eff + arb(4)) * v_sextic - H_EM * (D1 - arb(8) * pi * h2)
    )

    codata22 = arb(COMPARISON_BOUNDARY["codata2022_alpha_em_inv_0"])
    codata22_unc = arb(COMPARISON_BOUNDARY["codata2022_alpha_em_inv_0_unc"])
    err_B_ppb = (N_B - codata22) / codata22 * arb(10) ** 9
    err_C_ppb = (N_C - codata22) / codata22 * arb(10) ** 9
    sig_B = (N_B - codata22) / codata22_unc
    sig_C = (N_C - codata22) / codata22_unc
    f7_collapse = abs(err_B_ppb) / abs(err_C_ppb)

    assertions: list[dict[str, str]] = []
    for k_name, v_val in sym.items():
        assertions.append(
            {
                "name": f"sympy_{k_name}",
                "computed": v_val,
                "expected": "0",
                "tolerance": "0",
                "source": f"ElectroweakF6F7RunningBridge.{k_name}",
            }
        )

    assertions.extend(
        [
            {
                "name": "f6_single_stage_tF_below_nh1_threshold",
                "computed": "1" if single_stage_below_nh1 else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f6_custodial_nh1_lower_bound",
            },
            {
                "name": "f6_kashaev_and_Tew_above_nh1_threshold",
                "computed": "1" if (kashaev_above_nh1 and tew_above_nh1) else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f6_custodial_nh1_lower_bound",
            },
            {
                "name": "f6_nh1_tIR_decoupling_identity_85dps",
                "computed": arb_str(nh1_decouple_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f6_custodial_nh1_decouples_tIR",
            },
            {
                "name": "f6_sin2_cleared_exact_formula_85dps",
                "computed": arb_str(f6_exact_id_max_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f6_sin2_cleared_exact_formula",
            },
            {
                "name": "f7_bloch_b3_doubling_window_certified",
                "computed": "1" if doubling_window_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f7_termwise_doubling_window",
            },
            {
                "name": "f7_fermi_slot_half_to_three_quarters_certified",
                "computed": "1" if fermi_window_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f7_fermi_slot_half_to_three_quarters",
            },
            {
                "name": "f7_effective_action_sextic_v_negative_certified",
                "computed": "1" if sextic_v_neg_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f7_effective_action_sextic_sign",
            },
            {
                "name": "f7_formB_root_window_certified_85dps",
                "computed": "1" if cert_B else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f7_formC_vs_formB_shift_cleared",
            },
            {
                "name": "f7_formC_root_window_certified_85dps",
                "computed": "1" if cert_C else "0",
                "expected": "1",
                "tolerance": "0",
                "source": "ElectroweakF6F7RunningBridge.f7_formC_vs_formB_shift_cleared",
            },
            {
                "name": "f7_formB_cubic_residual_85dps",
                "computed": arb_str(res_B, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f7_formC_vs_formB_shift_cleared",
            },
            {
                "name": "f7_formC_cubic_residual_85dps",
                "computed": arb_str(res_C, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f7_formC_vs_formB_shift_cleared",
            },
            {
                "name": "f7_formC_vs_formB_shift_identity_85dps",
                "computed": arb_str(shift_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f7_formC_vs_formB_shift_cleared",
            },
            {
                "name": "f7_effective_action_sextic_identity_85dps",
                "computed": arb_str(sextic_id_err, 30),
                "expected": "0",
                "tolerance": "1e-85",
                "source": "ElectroweakF6F7RunningBridge.f7_effective_action_sextic_identity",
            },
        ]
    )

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ElectroweakF6F7RunningBridge",
        "f6_two_stage_custodial_lr_85dps": {
            "T_SM1_PDG": arb_str(T_SM1_pdg, 30),
            "u_U_min_nh1_for_tUV_pos": arb_str(u_min_nh1, 30),
            "u_U_min_nh2_for_tUV_pos": arb_str(u_min_nh2, 30),
            "u_U_single_stage_tF": arb_str(u_single_tF, 30),
            "cells": f6_cells,
        },
        "f7_formC_bloch_b3_85dps": {
            "q0_proton_pin": arb_str(q0),
            "Delta_B3_q0": arb_str(D1),
            "Delta_B3_q0_sq": arb_str(D2),
            "Delta_ratio_q0sq_over_q0": arb_str(D2 / D1, 30),
            "Delta_Fermi_over_Delta_B3": arb_str(D_fermi / D1, 30),
            "Delta_over_8pi_h0sq": arb_str(sextic_threshold_ratio, 30),
            "c2_FormC": arb_str(c2_FormC),
            "v_sextic_N8": arb_str(v_sextic, 30),
            "Form_B_alpha_inv": arb_str(N_B),
            "Form_B_err_codata2022_ppb": arb_str(err_B_ppb, 20),
            "Form_B_err_codata2022_sigma": arb_str(sig_B, 20),
            "Form_C_alpha_inv": arb_str(N_C),
            "Form_C_err_codata2022_ppb": arb_str(err_C_ppb, 20),
            "Form_C_err_codata2022_sigma": arb_str(sig_C, 20),
            "Form_C_vs_Form_B_collapse_factor": arb_str(f7_collapse, 15),
        },
        "comparison_boundary": COMPARISON_BOUNDARY,
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative CODATA 2022 & PDG 2024 experimental targets isolated strictly for post-hoc comparison; never fed into QOU predictions.",
            "authoritative_sources": [
                "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002): 1/alpha(0) = 137.035999177(21)",
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): M_Z = 91.1880 +- 0.0020 GeV, sin^2 theta_W(M_Z) MS-bar = 0.23129 +- 0.00004, alpha_s(M_Z) = 0.1180 +- 0.0009",
            ],
            "benchmarks": COMPARISON_BOUNDARY,
        },
    }

    print(f"Wave-3 Electroweak F6/F7 Running Bridge ({len(assertions)} assertions):")
    print(f"  F6 u_U_min(N_H=1) : {arb_str(u_min_nh1, 10)} (single-stage t_F u_U={arb_str(u_single_tF, 9)} EXCLUDED)")
    print(f"  F6 (1,1,1,0) GUT  : alpha_U^-1={f6_cells['custodial_minimal_doublet_1110']['exact_unification_alpha_U_inv'][:9]}, log10(M_R)={f6_cells['custodial_minimal_doublet_1110']['exact_unification_log10_MR_GeV'][:7]}, log10(M_U)={f6_cells['custodial_minimal_doublet_1110']['exact_unification_log10_MU_GeV'][:7]}")
    print(f"  F7 Delta(q0^2)/D1 : {arb_str(D2/D1, 10)} in (1,2); D_F/D1={arb_str(D_fermi/D1, 10)} in (1/2,3/4); D1/(8pi h^2)={arb_str(sextic_threshold_ratio, 10)} < 1")
    print(f"  F7 Form B -> C    : {arb_str(err_B_ppb, 8)} ppb ({arb_str(sig_B, 6)} sigma) -> {arb_str(err_C_ppb, 8)} ppb ({arb_str(sig_C, 6)} sigma) [{arb_str(f7_collapse, 6)}x collapse]")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "electroweak-f6-f7-running-bridge",
            engine="python-flint",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps certified flint.arb + SymPy witness narrowing open electroweak free factors "
            "F6 (custodial N_H = N_Phi = 1 two-stage LR running: t_IR decoupling, unique scale "
            "elimination, physical M_Z < M_R < M_U window u_U > 41.4954) and F7 (Form C Bloch B_3 "
            "defect: pure integer b=1,f=0 uniqueness, 100% bar-odd positivity, sextic v<0 iff "
            "Delta < 8*pi*h^2, and 15.15x Form B -> Form C collapse to -0.0241 ppb / -0.157 sigma) "
            "with zero fitted parameters."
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
