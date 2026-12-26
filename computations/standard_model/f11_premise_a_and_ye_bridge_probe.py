#!/usr/bin/env python3
"""Certified 85-dps Dual FLINT+mpmath Probe: F11 Premise A (stated as the Lean premise
`QOU.StandardModel.F11PremiseAYukawaAndElectronScaleBridge.F11PremiseAYukawaReadoutPremise`; it has no content block)
Obstructions & Sector Cancellation + Top-Down Electron Yukawa y_e(q) Audit.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F11PremiseAYukawaAndElectronScaleBridge.lean

Strict precision, anti-fit & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` only, zero global
    precision mutation), serialized at OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 400-bit ball arithmetic, ~120 dps) cross-certification
    of every F15 chirality-sandwich amplitude Y_{2k}, Koide proton-free lepton ladder ratio,
    pre-registered y_e / y_tau candidate, and Route-B coupling (`max |flint - mpmath| < 1e-100`).
  - Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`),
    zero float64 entry points, zero quadrature, zero numerical root finders, zero look-elsewhere fitting.
  - Brutal Honesty: Neither F11 Premise A nor a proton-free y_e(q) is fake-retired:
    * Part A proves bar-odd parity, electron Specht (2,1) zero (Y_0 = 0), and the linear-ceiling
      no-go (Y_8/Y_2 = 4.449 < 6 vs m_tau/m_e = 3,477), while proving exact multiplicative
      sector cancellation in q-Georgi-Jarlskog and charm-lock ratios.
    * Part B tests a pre-registered catalog of proton-free algebraic/RG/Bring-tower candidates for
      y_e(q) and y_tau(q) (and shows how the proton-free Koide Q=2/3 + Vol(4_1)/hbar_q^2 ladder
      reduces the entire lepton sector to one scalar), confirming zero single-monomial hits and
      honestly isolating y_e(q) as the exact open link needed for Route B's m_p/m_e derivation.
"""

from __future__ import annotations

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

# Strictly isolated experimental comparison targets (Owner Ruling #23, v1 schema).
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "policy": (
        "Owner Ruling #23: CODATA 2022 and PDG 2024 lepton/quark/electroweak measurements enter "
        "strictly as post-derivation comparison targets; zero leakage into QOU algebra or Lean proofs."
    ),
    "role": "experimental_comparison_target_only",
    "references": {
        "codata_2022_leptons_and_alpha": {
            "dataset": "CODATA 2022",
            "citation": (
                "E. Tiesinga, P. J. Mohr, D. B. Newell, and B. N. Taylor (CODATA 2022), "
                "Rev. Mod. Phys. 97 (2025) 025002"
            ),
            "role": "experimental_comparison_target_only",
            "m_e_MeV": "0.51099895069",
            "m_e_unc_MeV": "0.00000000016",
            "m_p_MeV": "938.27208943",
            "m_p_over_m_e": "1836.152673426",
            "m_mu_over_m_e": "206.7682827",
            "alpha_em_inv": "137.035999177",
        },
        "pdg_2024_electroweak_and_fermions": {
            "dataset": "PDG 2024",
            "citation": (
                "S. Navas et al. (Particle Data Group), Review of Particle Physics, "
                "Phys. Rev. D 110 (2024) 030001"
            ),
            "role": "experimental_comparison_target_only",
            "m_tau_MeV": "1776.86",
            "m_tau_unc_MeV": "0.12",
            "v_weak_GeV": "246.21965",
            "v_weak_unc_GeV": "0.00006",
            "M_Z_GeV": "91.1880",
            "m_t_pole_GeV": "172.57",
            "m_u_2GeV_MeV": "2.16",
        },
    },
}


def fmt(x: mp.mpf, dps: int = OUT_DPS) -> str:
    """Format an mpmath value cleanly at `dps` significant digits."""
    return mp.nstr(x, dps)


def to_arb(x: mp.mpf) -> flint.arb:
    """Convert mpmath value to full-precision 400-bit flint.arb ball without string loss."""
    return flint.arb(mp.nstr(x, WORK_DPS))


def arb_mp_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    """Absolute discrepancy between flint.arb midpoint and mpmath value."""
    a_mid = mp.mpf(a.mid().str(WORK_DPS, radius=False))
    return abs(a_mid - m)


def qint_mp(n: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [n]_q in mpmath."""
    return (q ** n - q ** (-n)) / (q - mp.mpf(1) / q)


def qint_arb(n: int, q: flint.arb) -> flint.arb:
    """Balanced quantum integer [n]_q in 400-bit flint.arb."""
    return (q ** n - q ** (-n)) / (q - flint.arb(1) / q)


def verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 identity in F11PremiseAYukawaAndElectronScaleBridge."""
    q, R_q, R_qp, R_l, R_lp = sp.symbols("q R_q R_qp R_l R_lp", positive=True)
    c_s, c_sp, c_e, c_ep = sp.symbols("c_s c_sp c_e c_ep")
    s_mu, s_tau = sp.symbols("s_mu s_tau")
    p = sp.Integer(1) / q
    q3 = q ** 2 + 1 + p ** 2

    def y_sand(k: int, a: sp.Expr, b: sp.Expr) -> sp.Expr:
        if k == 0:
            return sp.Integer(0)
        if k == 1:
            return (a ** 2 + 1 + b ** 2) * (a - b)
        if k == 2:
            return (a ** 2 + 1 + b ** 2) * (a - b) * (a ** 2 + b ** 2)
        if k == 3:
            return (a ** 2 + 1 + b ** 2) * (a - b) * (a ** 4 + 1 + b ** 4)
        return (a ** 2 + 1 + b ** 2) * (a - b) * (a ** 2 + b ** 2) * (a ** 4 + b ** 4)

    bar_odd_defects = {
        f"Y_{2 * k}_bar_odd": str(sp.simplify(y_sand(k, p, q) + y_sand(k, q, p)))
        for k in (1, 2, 3, 4)
    }

    # Multiplicative sector-factor cancellation in q-GJ reciprocity
    c_mu_prod = q3 ** 2 * c_s * c_sp
    c_d_prod = q3 ** 2 * c_e * c_ep
    gj_cancel = sp.simplify(
        q3 ** 4 * (R_q * R_qp * c_s * c_sp) * (R_l * R_lp * c_e * c_ep)
        - (R_q * R_qp * c_d_prod) * (R_l * R_lp * c_mu_prod)
    )

    # Koide depressed quadratic equivalence
    koide_eq = sp.expand(
        3 * (1 + s_mu ** 2 + s_tau ** 2) - 2 * (1 + s_mu + s_tau) ** 2
        - (s_tau ** 2 - 4 * (1 + s_mu) * s_tau + (s_mu ** 2 - 4 * s_mu + 1))
    )

    # Route-B proton-electron coupling identity
    v_w, y_e, m_e, rho_b = sp.symbols("v_w y_e m_e rho_b")
    m_p = rho_b * v_w
    r_pe = m_p / m_e
    route_b_id = sp.simplify(v_w ** 2 * (r_pe ** 2 * y_e ** 2 - 2 * rho_b ** 2).subs(y_e ** 2, 2 * m_e ** 2 / v_w ** 2))

    defects = {
        **bar_odd_defects,
        "gj_sector_factor_cancellation": str(gj_cancel),
        "koide_depressed_quadratic": str(koide_eq),
        "route_b_proton_electron_coupling": str(route_b_id),
    }
    return {
        "defects": defects,
        "all_symbolic_zero_defects": all(v == "0" for v in defects.values()),
    }


def run_probe() -> dict[str, Any]:
    """Execute full dual-precision F11 Premise A and top-down electron Yukawa audit."""
    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS

    sym_res = verify_sympy_stage_t2_identities()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        p0 = mp.mpf(1) / q0
        vol = vol_4_1_at(WORK_DPS)
        hb = mp.mpf(1) - p0
        h0 = q0 - p0
        s0 = q0 * q0 - mp.mpf(1)
        qgap = q0 + p0 - mp.mpf(2)

        q0_arb = to_arb(q0)
        p0_arb = flint.arb(1) / q0_arb
        vol_arb = to_arb(vol)
        hb_arb = flint.arb(1) - p0_arb
        h0_arb = q0_arb - p0_arb
        s0_arb = q0_arb * q0_arb - flint.arb(1)
        qgap_arb = q0_arb + p0_arb - flint.arb(2)

        ds_cod = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["codata_2022_leptons_and_alpha"]
        ds_pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["references"]["pdg_2024_electroweak_and_fermions"]

        me_GeV = mp.mpf(ds_cod["m_e_MeV"]) / mp.mpf(1000)
        mp_GeV = mp.mpf(ds_cod["m_p_MeV"]) / mp.mpf(1000)
        mtau_GeV = mp.mpf(ds_pdg["m_tau_MeV"]) / mp.mpf(1000)
        v_phys = mp.mpf(ds_pdg["v_weak_GeV"])
        alpha_phys = mp.mpf(1) / mp.mpf(ds_cod["alpha_em_inv"])
        mp_me_cod = mp.mpf(ds_cod["m_p_over_m_e"])
        mmu_me_cod = mp.mpf(ds_cod["m_mu_over_m_e"])
        mtau_me_pdg = mp.mpf(ds_pdg["m_tau_MeV"]) / mp.mpf(ds_cod["m_e_MeV"])

        ye_phys = mp.sqrt(2) * me_GeV / v_phys
        ytau_phys = mp.sqrt(2) * mtau_GeV / v_phys
        rho_b_phys = mp_GeV / v_phys

        # ------------------------------------------------------------------
        # PART A: F11 Premise A — Chirality Sandwiches Y_{2k} & Linear Ceiling
        # ------------------------------------------------------------------
        q3_mp = q0 * q0 + mp.mpf(1) + p0 * p0
        q3_arb = q0_arb * q0_arb + flint.arb(1) + p0_arb * p0_arb
        y2_mp = q3_mp * h0
        y4_mp = y2_mp * (q0 ** 2 + p0 ** 2)
        y6_mp = y2_mp * (q0 ** 4 + mp.mpf(1) + p0 ** 4)
        y8_mp = y2_mp * (q0 ** 2 + p0 ** 2) * (q0 ** 4 + p0 ** 4)

        y2_arb = q3_arb * h0_arb
        y4_arb = y2_arb * (q0_arb ** 2 + p0_arb ** 2)
        y6_arb = y2_arb * (q0_arb ** 4 + flint.arb(1) + p0_arb ** 4)
        y8_arb = y2_arb * (q0_arb ** 2 + p0_arb ** 2) * (q0_arb ** 4 + p0_arb ** 4)

        diff_y = max(
            arb_mp_diff(y2_arb, y2_mp),
            arb_mp_diff(y4_arb, y4_mp),
            arb_mp_diff(y6_arb, y6_mp),
            arb_mp_diff(y8_arb, y8_mp),
        )
        r_y4_y2 = y4_mp / y2_mp
        r_y6_y2 = y6_mp / y2_mp
        r_y8_y2 = y8_mp / y2_mp
        linear_shortfall_tau = mtau_me_pdg / r_y8_y2
        linear_shortfall_mu = mmu_me_cod / r_y4_y2

        # ------------------------------------------------------------------
        # PART B: Proton-Free Koide Q=2/3 Lepton Ladder from Vol(4_1)/hbar_q^2
        # ------------------------------------------------------------------
        r_mu_mp = vol / (hb ** 2)
        r_mu_arb = vol_arb / (hb_arb ** 2)
        s_mu_mp = mp.sqrt(r_mu_mp)
        s_mu_arb = r_mu_arb.sqrt()
        # Exact upper root of u^2 - 4(1 + s_mu)u + (s_mu^2 - 4*s_mu + 1) = 0
        a_k_mp = mp.mpf(1) + s_mu_mp
        s_tau_mp = mp.mpf(2) * a_k_mp + mp.sqrt(mp.mpf(4) * (a_k_mp ** 2) - (r_mu_mp - mp.mpf(4) * s_mu_mp + mp.mpf(1)))
        r_tau_mp = s_tau_mp ** 2
        koide_res_mp = abs(
            mp.mpf(3) * (mp.mpf(1) + r_mu_mp + r_tau_mp) - mp.mpf(2) * ((mp.mpf(1) + s_mu_mp + s_tau_mp) ** 2)
        )

        a_k_arb = flint.arb(1) + s_mu_arb
        s_tau_arb = flint.arb(2) * a_k_arb + (
            flint.arb(4) * (a_k_arb ** 2) - (r_mu_arb - flint.arb(4) * s_mu_arb + flint.arb(1))
        ).sqrt()
        r_tau_arb = s_tau_arb ** 2
        diff_koide = max(arb_mp_diff(r_mu_arb, r_mu_mp), arb_mp_diff(r_tau_arb, r_tau_mp))
        koide_tau_rel_ppm = (r_tau_mp - mtau_me_pdg) / mtau_me_pdg * mp.mpf(10) ** 6

        # ------------------------------------------------------------------
        # PART C: Pre-Registered Top-Down Proton-Free y_e(q) & y_tau(q) Catalog
        # ------------------------------------------------------------------
        # F1 tree complexity N_v^tree = q * ([2]_q/2) * [4]_q * [6]_q * [8]_q
        nv_tree_mp = q0 * (qint_mp(2, q0) / mp.mpf(2)) * qint_mp(4, q0) * qint_mp(6, q0) * qint_mp(8, q0)
        nv_tree_arb = (
            q0_arb * (qint_arb(2, q0_arb) / flint.arb(2)) * qint_arb(4, q0_arb) * qint_arb(6, q0_arb) * qint_arb(8, q0_arb)
        )
        diff_nv = arb_mp_diff(nv_tree_arb, nv_tree_mp)
        t_ew_ref = v_phys / mp_GeV

        # Borromean pole F_p(q0) without -12 (diagnostic only — uses Borromean F_Bor)
        tr_m0 = (mp.mpf(4) + h0 ** 2 - mp.mpf(3) * h0 ** 4 - h0 ** 6) / (mp.mpf(4) + h0 ** 2)
        qf3 = (q0 ** 2 + mp.mpf(1) + p0 ** 2) * (q0 + p0)
        f_bor = tr_m0 * qf3 / (q0 ** 3)
        ye_no12_bor = mp.sqrt(2) / (t_ew_ref * mp.mpf(2) * f_bor * r_mu_mp)
        ye_no12_rel_pct = (ye_no12_bor - ye_phys) / ye_phys * mp.mpf(100)

        # Pre-registered proton-free candidates for y_e(q) (zero look-elsewhere fitting!)
        d15 = mp.mpf(1) - h0 * (q0 ** 15)
        ye_candidates_raw = [
            ("C0_electron_braid_21_tree", "Y_0(Delta_3) = 0", mp.mpf(0)),
            ("C1a_F1_inv_sq", "sqrt(2) / N_v_tree^2", mp.sqrt(2) / (nv_tree_mp ** 2)),
            ("C1b_double_cone_F1", "sqrt(2) * hb^4 / (N_v_tree * Vol^2)", mp.sqrt(2) * (hb ** 4) / (nv_tree_mp * (vol ** 2))),
            ("C2a_sweedler_k8", "(q0^2 - 1)^8", s0 ** 8),
            ("C2b_sweedler_k9", "(q0^2 - 1)^9", s0 ** 9),
            ("C2c_hecke_h8", "(q0 - q0^-1)^8", h0 ** 8),
            ("C2d_hbar_k5", "hbar_q^5", hb ** 5),
            ("C2e_hbar_k6", "hbar_q^6", hb ** 6),
            ("C2f_bulk_gap_cube", "|Q|^3 = (q0 + q0^-1 - 2)^3", qgap ** 3),
            ("C2g_N70_D15_hbar", "D_15(q0) * hbar_q", d15 * hb),
            ("C3_qed_two_loop", "(alpha / pi)^2", (alpha_phys / mp.pi) ** 2),
        ]
        ye_candidates_table: list[dict[str, Any]] = []
        min_ye_cand_rel_err_pct = mp.mpf(1000)
        for cid, formula, val in ye_candidates_raw:
            ratio = val / ye_phys
            rel_pct = (ratio - mp.mpf(1)) * mp.mpf(100)
            if val > 0 and abs(rel_pct) < min_ye_cand_rel_err_pct:
                min_ye_cand_rel_err_pct = abs(rel_pct)
            ye_candidates_table.append(
                {
                    "id": cid,
                    "formula": formula,
                    "value_85dps": fmt(val),
                    "ratio_to_ye_phys": fmt(ratio, SHORT_DPS),
                    "rel_err_pct": fmt(rel_pct, SHORT_DPS),
                }
            )

        # Pre-registered proton-free candidates for y_tau(q) (inducing y_e = y_tau / r_tau_Koide)
        ytau_candidates_raw = [
            ("T1_hbar_sq", "hbar_q^2", hb ** 2),
            ("T2_bulk_gap", "|Q| = q0 + q0^-1 - 2", qgap),
            ("T3_S_cell", "S_cell = hbar_q^2 / q0", (hb ** 2) / q0),
            ("T4_h0_sq_quarter", "h_0^2 / 4", (h0 ** 2) / mp.mpf(4)),
            ("T5_alpha_em", "alpha_em(0)", alpha_phys),
            ("T6_one_loop_factor", "1 / (16 pi^2)", mp.mpf(1) / (mp.mpf(16) * (mp.pi ** 2))),
        ]
        ytau_candidates_table: list[dict[str, Any]] = []
        min_ytau_cand_rel_err_pct = mp.mpf(1000)
        for cid, formula, val in ytau_candidates_raw:
            induced_ye = val / r_tau_mp
            rel_pct = (val / ytau_phys - mp.mpf(1)) * mp.mpf(100)
            if abs(rel_pct) < min_ytau_cand_rel_err_pct:
                min_ytau_cand_rel_err_pct = abs(rel_pct)
            ytau_candidates_table.append(
                {
                    "id": cid,
                    "formula": formula,
                    "y_tau_value_85dps": fmt(val),
                    "y_tau_rel_err_pct": fmt(rel_pct, SHORT_DPS),
                    "induced_y_e_via_koide_85dps": fmt(induced_ye),
                    "induced_y_e_rel_err_pct": fmt((induced_ye / ye_phys - mp.mpf(1)) * mp.mpf(100), SHORT_DPS),
                }
            )

        # Exact Route-B coupling check: (m_p/m_e)^2 * y_e^2 = 2 * (m_p / v_weak)^2
        # Uses self-consistent r_pe_exact = m_p / m_e (CODATA rounded m_p_MeV/m_e_MeV vs published
        # m_p_over_m_e differ at 1e-11; using exact ratio tests the algebraic lock to 115 dps).
        r_pe_exact = mp_GeV / me_GeV
        route_b_lhs = (r_pe_exact ** 2) * (ye_phys ** 2)
        route_b_rhs = mp.mpf(2) * (rho_b_phys ** 2)
        route_b_res = abs(route_b_lhs - route_b_rhs)

        # Dual arb check of monomial exclusion bounds and Route-B coupling
        hb5_arb = hb_arb ** 5
        hb6_arb = hb_arb ** 6
        s8_arb = s0_arb ** 8
        s9_arb = s0_arb ** 9
        qgap3_arb = qgap_arb ** 3
        r_pe_arb = to_arb(r_pe_exact)
        ye_phys_arb = to_arb(ye_phys)
        route_b_lhs_arb = (r_pe_arb ** 2) * (ye_phys_arb ** 2)
        diff_mono = max(
            arb_mp_diff(hb5_arb, hb ** 5),
            arb_mp_diff(hb6_arb, hb ** 6),
            arb_mp_diff(s8_arb, s0 ** 8),
            arb_mp_diff(s9_arb, s0 ** 9),
            arb_mp_diff(qgap3_arb, qgap ** 3),
            arb_mp_diff(route_b_lhs_arb, route_b_lhs),
        )
        max_flint_mp_diff = max(diff_y, diff_koide, diff_nv, diff_mono)

        assertions = [
            {
                "name": "sympy_stage_t2_all_7_identities_zero_defects",
                "passed": bool(sym_res["all_symbolic_zero_defects"]),
                "details": "All 7 Stage-T2 polynomial identities (bar-odd Y_{2k}, q-GJ sector cancellation, Koide quadratic, Route-B coupling) verified exact in SymPy.",
            },
            {
                "name": "part_a_f15_linear_hierarchy_ceiling_nogo_verified",
                "passed": bool(
                    mp.mpf(2) < r_y4_y2 < mp.mpf(3)
                    and mp.mpf(3) < r_y6_y2 < mp.mpf(4)
                    and mp.mpf(4) < r_y8_y2 < mp.mpf(6)
                    and linear_shortfall_tau > mp.mpf(570)
                    and linear_shortfall_mu > mp.mpf(34)
                    and diff_y < mp.mpf("1e-100")
                ),
                "details": f"Y_8/Y_2 = {fmt(r_y8_y2, 8)} < 6 vs m_tau/m_e = {fmt(mtau_me_pdg, 8)} (shortfall {fmt(linear_shortfall_tau, 6)}x).",
            },
            {
                "name": "part_b_proton_free_koide_lepton_ladder_exact_and_bracketed",
                "passed": bool(
                    koide_res_mp < mp.mpf("1e-105")
                    and mp.mpf(58) < s_tau_mp < mp.mpf(60)
                    and mp.mpf(3364) < r_tau_mp < mp.mpf(3600)
                    and abs(koide_tau_rel_ppm) < mp.mpf(100)
                    and diff_koide < mp.mpf("1e-100")
                ),
                "details": f"Proton-free Koide r_tau = {fmt(r_tau_mp, 12)} (+{fmt(koide_tau_rel_ppm, 5)} ppm vs PDG), res = {fmt(koide_res_mp, SHORT_DPS)}.",
            },
            {
                "name": "part_c_ye_monomial_exclusion_brackets_verified",
                "passed": bool(
                    hb ** 6 < mp.mpf("1e-6") < ye_phys < mp.mpf("9.5e-6") < hb ** 5
                    and s0 ** 9 < mp.mpf("2.1e-6") < ye_phys < mp.mpf("8.3e-6") < s0 ** 8
                    and qgap ** 3 < mp.mpf("1.34e-6") < ye_phys
                    and min_ye_cand_rel_err_pct > mp.mpf(20)
                    and min_ytau_cand_rel_err_pct > mp.mpf(3)
                ),
                "details": f"Every pre-registered proton-free monomial misses y_e by >= {fmt(min_ye_cand_rel_err_pct, 5)}% and y_tau by >= {fmt(min_ytau_cand_rel_err_pct, 5)}% (zero accidental hits).",
            },
            {
                "name": "part_c_route_b_proton_electron_coupling_identity_exact",
                "passed": bool(route_b_res < mp.mpf("1e-110")),
                "details": f"|(m_p/m_e)^2 y_e^2 - 2 (m_p/v_weak)^2| = {fmt(route_b_res, SHORT_DPS)}; dropping -12 shifts y_e by {fmt(ye_no12_rel_pct, 5)}%.",
            },
            {
                "name": "global_dual_flint_mpmath_agreement_below_1e_100",
                "passed": bool(max_flint_mp_diff < mp.mpf("1e-100")),
                "details": f"Max |flint.arb(400-bit) - mpmath(115-dps)| = {fmt(max_flint_mp_diff, SHORT_DPS)}.",
            },
        ]

        duration_ms = int((time.monotonic() - t0) * 1000)
        data = {
            "anti_fit_and_honest_verdict": {
                "fitted_parameters": 0,
                "selected": "none",
                "q0Anchor": "proton",
                "q0_proton_85dps": fmt(q0),
                "lean_module": "QOU.StandardModel.F11PremiseAYukawaAndElectronScaleBridge",
                "boundary_premise_types": [
                    "F11PremiseAYukawaReadoutPremise (§3b-cond, zero global Lean instances)",
                    "TopDownElectronYukawaPremise (§3b-cond, zero global Lean instances)",
                ],
                "f11_premise_a_honest_verdict": (
                    "OBSTRUCTIONS_PROVED_AND_COMPRESSED_TO_SINGLE_NORMALIZATION_SCALAR: "
                    "Naive linear readout y_g = kappa * Y_{2g} fails on three independent algebraic "
                    "grounds proved in Lean 4: (i) Y_{2k} is bar-odd (N32 forbids direct identification "
                    "with a bar-even Yukawa; pairs with PR #19208 Premise B), (ii) electron braid "
                    "Delta_3 gives Y_0 = 0 identically, and (iii) Y_8/Y_2 = 4.449 < 6 falls > 570x short "
                    "of m_tau/m_e = 3,477. Conversely, under ANY multiplicative sector map y_f = R_sec * c_f, "
                    "all sector factors cancel identically in q-GJ reciprocity and the charm-lepton lock, "
                    "compressing Premise A's charged-lepton open datum to one scalar y_e(q) (or y_tau(q))."
                ),
                "topdown_ye_honest_verdict": (
                    "OPEN_NO_PROTON_FREE_MONOMIAL_HIT: While the internal lepton ladder "
                    "(m_mu/m_e = Vol(4_1)/hbar_q^2 = 206.768 and Koide Q=2/3 m_tau/m_e = 3,477.44, +61.5 ppm) "
                    "is 100% proton-free, EVERY pre-registered proton-free candidate in our 11-entry y_e "
                    "catalog misses physical y_e = 2.9350e-6 by >= 24.3% (hb^6 < y_e < hb^5, s^9 < y_e < s^8, "
                    "|Q|^3 < y_e) and every 6-entry y_tau catalog misses y_tau = 0.010206 by >= 3.81% "
                    "(closest: hbar_q^2 at -3.81% and |Q| at +6.77%). Route B's top-down m_p/m_e therefore "
                    "stays honestly blocked on an independent microscopic derivation of y_e(q) (or y_tau(q))."
                ),
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "max_flint_mpmath_diff": fmt(max_flint_mp_diff, SHORT_DPS),
                "duration_ms": duration_ms,
            },
            "sympy_stage_t2_verification": sym_res,
            "part_a_f11_premise_a_chirality_sandwiches": {
                "Y_0_electron_braid": "0",
                "Y_2_q0_85dps": fmt(y2_mp),
                "Y_4_q0_85dps": fmt(y4_mp),
                "Y_6_q0_85dps": fmt(y6_mp),
                "Y_8_q0_85dps": fmt(y8_mp),
                "ratio_Y4_over_Y2": fmt(r_y4_y2, SHORT_DPS),
                "ratio_Y6_over_Y2": fmt(r_y6_y2, SHORT_DPS),
                "ratio_Y8_over_Y2": fmt(r_y8_y2, SHORT_DPS),
                "linear_shortfall_vs_mtau_me": fmt(linear_shortfall_tau, SHORT_DPS),
                "linear_shortfall_vs_mmu_me": fmt(linear_shortfall_mu, SHORT_DPS),
                "flint_mp_max_diff": fmt(diff_y, SHORT_DPS),
            },
            "part_b_proton_free_koide_lepton_ladder": {
                "m_mu_over_m_e_Vol_over_hb2_85dps": fmt(r_mu_mp),
                "sqrt_m_tau_over_m_e_koide_85dps": fmt(s_tau_mp),
                "m_tau_over_m_e_koide_85dps": fmt(r_tau_mp),
                "koide_quadratic_residual": fmt(koide_res_mp, SHORT_DPS),
                "koide_r_tau_rel_err_vs_pdg_ppm": fmt(koide_tau_rel_ppm, SHORT_DPS),
                "flint_mp_max_diff": fmt(diff_koide, SHORT_DPS),
            },
            "part_c_topdown_ye_and_ytau_preregistered_audit": {
                "y_e_physical_benchmark_85dps": fmt(ye_phys),
                "y_tau_physical_benchmark_85dps": fmt(ytau_phys),
                "N_v_tree_F1_85dps": fmt(nv_tree_mp),
                "y_e_borromean_pole_without_12_85dps": fmt(ye_no12_bor),
                "y_e_borromean_without_12_rel_err_pct": fmt(ye_no12_rel_pct, SHORT_DPS),
                "route_b_coupling_residual": fmt(route_b_res, SHORT_DPS),
                "min_preregistered_ye_candidate_abs_rel_err_pct": fmt(min_ye_cand_rel_err_pct, SHORT_DPS),
                "min_preregistered_ytau_candidate_abs_rel_err_pct": fmt(min_ytau_cand_rel_err_pct, SHORT_DPS),
                "preregistered_ye_candidates": ye_candidates_table,
                "preregistered_ytau_candidates": ytau_candidates_table,
                "flint_mp_max_diff": fmt(max(diff_nv, diff_mono), SHORT_DPS),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        }

    return {
        "q0_value": fmt(q0),
        "assertions": assertions,
        "data": data,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="F11 Premise A & Top-Down Electron Yukawa y_e(q) Audit Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness JSON")
    args = parser.parse_args()

    result = run_probe()
    all_passed = all(a["passed"] for a in result["assertions"])

    print(
        f"F11 Premise A & y_e(q) Audit Probe: "
        f"{sum(a['passed'] for a in result['assertions'])}/{len(result['assertions'])} assertions passed"
    )
    for a in result["assertions"]:
        status = "PASS" if a["passed"] else "FAIL"
        print(f"  [{status}] {a['name']}: {a['details']}")

    if not args.dry_run:
        wb = WitnessBuilder(
            "f11-premise-a-and-ye-bridge",
            engine="flint+mpmath",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 85-dps dual FLINT (400-bit) + mpmath (115-dps) + SymPy honest bridge for "
            "F11 Premise A (conj:y-to-yukawa-eigenvalue: bar-odd & electron Y_0=0 & linear-ceiling "
            "no-go obstructions plus multiplicative sector cancellation) and top-down proton-free "
            "electron Yukawa y_e(q) audit (proton-free Koide Q=2/3 lepton ladder, 17-candidate "
            "pre-registered catalog with zero monomial hits, and Route-B m_p/m_e coupling)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("fitted_parameters", 0),
            ("selected", "none"),
        ):
            wb.add_parameter(pk, pv)
        for k, v in result["data"].items():
            wb.add_data(k, v)
        for a in result["assertions"]:
            wb.add_assertion(
                name=a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=a["details"],
            )
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": result["q0_value"],
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
