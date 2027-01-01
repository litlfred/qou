#!/usr/bin/env python3
"""Dual-engine (120-dps FLINT + mpmath + exact SymPy) zero-fit witness for:
First-Principles Geometric Census of the Single O(2.611) (0.417 dex) F26 Planck-Clock
Dilation Remainder (lambda_clock), Exact Two-Clock Equivalence (sqrt(2*pi) <-> 4*pi),
and the Exact G_N (22 ppm) / alpha_s(M_Z) Asymptotic-Freedom Precision-Amplification Wall.

Strict epistemic discipline:
- selected = "none", fitted_parameters = 0, fake_retirements = 0
- F26 (G_N / M_Pl) explicitly OPEN (proves why O(1%-4%) coincidences do NOT retire F26!)
- Zero numerical quadrature calls; zero raw JSON floats
- External empirical benchmarks (CODATA 2022 G_N, PDG 2024 alpha_s) isolated in comparison_boundary_experimental
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp
from flint import arb, ctx

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

OUT_NAME = "f26-planck-clock-dilation-geometric-census.witness.json"
DPS_WORK = 120
PREC_BITS = 400
DPS_OUT = 85
ctx.prec = PREC_BITS


def arb_str(val: arb, dps: int = DPS_OUT) -> str:
    return val.str(dps, radius=False)


def rel_diff_str(a: arb, b: mp.mpf) -> str:
    with mp.workdps(DPS_WORK):
        a_mp = mp.mpf(arb_str(a, DPS_WORK))
        diff = abs(a_mp - b)
        denom = max(abs(a_mp), abs(b), mp.mpf(1))
        return mp.nstr(diff / denom, 12)


def verify_stage_t2_sympy() -> dict[str, object]:
    """Exact symbolic verification of all Stage-T2 geometric, two-clock, and sensitivity identities."""
    q, pi_s, lam_bar, cand_bar, G2, lam1, lam2 = sp.symbols(
        "q pi_s lam_bar cand_bar G2 lam1 lam2", positive=True
    )
    V_vor = 1 / sp.sqrt(5)
    V_del = sp.sqrt(5)
    s8pi = sp.sqrt(8 * pi_s)
    s2pi = s8pi / 2

    G1 = G2 * lam2**2 / lam1**2
    gn_amp = sp.simplify(
        (G1 - G2) * lam1**2 - G2 * (lam2 - lam1) * (lam2 + lam1)
    )

    checks = {
        "a4star_voronoi_delaunay_unit_duality": sp.simplify(V_vor * V_del - 1) == 0,
        "a4star_4pi_over_sqrt20_equals_2pi_over_sqrt5": sp.simplify(
            4 * pi_s / sp.sqrt(20) - 2 * pi_s / sp.sqrt(5)
        )
        == 0,
        "q3_bracket_equals_3_plus_sq_diff": sp.simplify(
            (q**2 + 1 + 1 / q**2) - (3 + (q - 1 / q) ** 2)
        )
        == 0,
        "two_clock_sqrt8pi_times_sqrt2pi_equals_4pi": sp.simplify(
            s8pi * s2pi - 4 * pi_s
        )
        == 0,
        "two_clock_relative_residual_invariance": sp.expand(
            (s8pi * lam_bar - s8pi * cand_bar) * lam_bar
            - (lam_bar - cand_bar) * (s8pi * lam_bar)
        )
        == 0,
        "gn_quadratic_precision_amplification_exact": gn_amp == 0,
    }
    return {
        "all_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath census of lambda_clock and the two-wall F26 barrier."""
    q0_s = "1.109978582751380807591669095610768879874499121873578736072814240181798963574483021137"
    c_s = "299792458"
    h_s = "6.62607015e-34"
    e_s = "1.602176634e-19"
    GN_s = "6.67430e-11"
    GN_unc_s = "0.00015e-11"  # CODATA 2022 uncertainty (22.47 ppm)
    m_p_GeV_s = "0.93827208942732424736394"
    M_GUT_GeV_s = "8249269726871747.266738190078897515770732999680369371276108841975089700159228705681600"

    # Cross-chain #21778 Super-K-allowed R_UV_bar span [68.51, 500.46]
    R_UV_bar_min_s = "68.51"
    R_UV_bar_max_s = "500.46"

    # PDG 2024 alpha_s(M_Z) & uncertainty for Wall 2 sensitivity barrier
    alpha_s_MZ_s = "0.1180"
    d_alpha_s_PDG_s = "0.0009"

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    q0_f = arb(q0_s)
    q0_inv_f = arb(1) / q0_f
    S_cell_f = (q0_f - arb(1)) * (q0_f - arb(1)) / (q0_f**3)
    q3_br_f = q0_f * q0_f + arb(1) + q0_inv_f * q0_inv_f

    c_f = arb(c_s)
    hbar_f = arb(h_s) / (arb(2) * pi_f)
    e_f = arb(e_s)
    GN_f = arb(GN_s)
    GN_rel_unc_f = arb(GN_unc_s) / GN_f  # 22.47 ppm
    lam_req_rel_unc_f = GN_rel_unc_f / arb(2)  # 11.24 ppm

    M_Pl_GeV_f = (hbar_f * c_f / GN_f).sqrt() * c_f * c_f / (e_f * arb("1e9"))
    s8pi_f = (arb(8) * pi_f).sqrt()
    M_Pl_bar_GeV_f = M_Pl_GeV_f / s8pi_f
    M_GUT_f = arb(M_GUT_GeV_s)
    m_p_f = arb(m_p_GeV_s)

    R_QCD_f = M_GUT_f / m_p_f
    R_UV_bar_f = M_Pl_bar_GeV_f / M_GUT_f
    R_UV_full_f = M_Pl_GeV_f / M_GUT_f
    lam_bar_target_f = R_UV_bar_f * S_cell_f
    lam_full_target_f = R_UV_full_f * S_cell_f  # = s8pi * lam_bar_target

    lam_bar_chain_min_f = arb(R_UV_bar_min_s) * S_cell_f
    lam_bar_chain_max_f = arb(R_UV_bar_max_s) * S_cell_f

    # 10 canonical non-fitted geometric / RG-threshold candidates for lambda_bar (selected = "none")
    cands_f: list[tuple[str, str, arb]] = [
        ("sqrt_2pi_equals_4pi_unreduced", "sqrt(2*pi) = sqrt(8*pi)/2 [unreduced: 4*pi]", (arb(2) * pi_f).sqrt()),
        ("euler_e_1loop_scheme", "e = exp(1) (1-loop MSbar threshold)", arb(1).exp()),
        ("voronoi_4pi_over_sqrt20", "4*pi / sqrt(20) = 2*pi / sqrt(5) (A_4^* Voronoi dual)", arb(2) * pi_f / arb(5).sqrt()),
        ("delaunay_sqrt5", "sqrt(5) (A_4^* Delaunay dual volume)", arb(5).sqrt()),
        ("D4Q31_healing_sqrt6", "sqrt(6) = sqrt(2g - 2) (Bring g=4 / D4Q31 xi_GP/a_0)", arb(6).sqrt()),
        ("bring_euler_6", "2g - 2 = 6 (Bring genus-4 Euler magnitude)", arb(6)),
        ("q3_bracket", "[3]_{q_0} = q_0^2 + 1 + q_0^-2", q3_br_f),
        ("sqrt_4pi", "sqrt(4*pi) (4D spherical solid-angle root)", (arb(4) * pi_f).sqrt()),
        ("sqrt_2pi_times_sqrt_q0", "sqrt(2*pi*q_0) (half-step q_0-dressed sqrt(2*pi))", (arb(2) * pi_f * q0_f).sqrt()),
        ("unity_1_bare_inv_Scell", "1 (bare 1/S_cell with zero dilation)", arb(1)),
    ]

    census_f: dict[str, dict[str, arb]] = {}
    for cid, _desc, cbar in cands_f:
        cfull = s8pi_f * cbar
        rel_MPl = (cbar - lam_bar_target_f) / lam_bar_target_f
        # Since G_N ~ 1 / M_Pl^2, predicted G_N / obs G_N = (lam_target / cbar)^2
        rel_GN = (lam_bar_target_f / cbar) ** 2 - arb(1)
        mult_codata = abs(rel_GN) / GN_rel_unc_f
        census_f[cid] = {
            "cand_bar": cbar,
            "cand_full": cfull,
            "rel_err_MPl": rel_MPl,
            "rel_err_GN": rel_GN,
            "abs_GN_err_over_CODATA_22ppm": mult_codata,
        }

    # Wall 2: Asymptotic-freedom exponential alpha_s(M_Z) sensitivity barrier
    as_f = arb(alpha_s_MZ_s)
    das_f = arb(d_alpha_s_PDG_s)
    b0_nf5_f = arb(23) / arb(3)
    b0_nf6_f = arb(7)
    db23_SM_f = arb(23) / arb(6)  # b_2 - b_3 = -19/6 - (-7) = 23/6

    S_RG_nf5_f = arb(2) * pi_f / (b0_nf5_f * as_f * as_f)
    S_RG_nf6_f = arb(2) * pi_f / (b0_nf6_f * as_f * as_f)
    S_RG_GUT_f = arb(2) * pi_f / (db23_SM_f * as_f * as_f)

    dR_nf5_PDG_f = S_RG_nf5_f * das_f
    dGN_nf5_PDG_f = arb(2) * dR_nf5_PDG_f
    dGN_nf5_over_CODATA_f = dGN_nf5_PDG_f / GN_rel_unc_f

    dR_nf6_PDG_f = S_RG_nf6_f * das_f
    dGN_nf6_PDG_f = arb(2) * dR_nf6_PDG_f
    dGN_nf6_over_CODATA_f = dGN_nf6_PDG_f / GN_rel_unc_f

    dMGUT_PDG_f = S_RG_GUT_f * das_f
    req_das_for_22ppm_f = lam_req_rel_unc_f / S_RG_nf5_f
    req_rel_as_ppm_f = (req_das_for_22ppm_f / as_f) * arb("1e6")

    # --- Engine 2: mpmath (120 dps) ---
    with mp.workdps(DPS_WORK):
        pi_m = mp.pi
        q0_m = mp.mpf(q0_s)
        q0_inv_m = mp.mpf(1) / q0_m
        S_cell_m = (q0_m - mp.mpf(1)) ** 2 / (q0_m**3)
        q3_br_m = q0_m**2 + mp.mpf(1) + q0_inv_m**2

        c_m = mp.mpf(c_s)
        hbar_m = mp.mpf(h_s) / (mp.mpf(2) * pi_m)
        e_m = mp.mpf(e_s)
        GN_m = mp.mpf(GN_s)
        GN_rel_unc_m = mp.mpf(GN_unc_s) / GN_m
        lam_req_rel_unc_m = GN_rel_unc_m / mp.mpf(2)

        M_Pl_GeV_m = mp.sqrt(hbar_m * c_m / GN_m) * c_m**2 / (e_m * mp.mpf("1e9"))
        s8pi_m = mp.sqrt(mp.mpf(8) * pi_m)
        M_Pl_bar_GeV_m = M_Pl_GeV_m / s8pi_m
        M_GUT_m = mp.mpf(M_GUT_GeV_s)
        m_p_m = mp.mpf(m_p_GeV_s)

        R_QCD_m = M_GUT_m / m_p_m
        R_UV_bar_m = M_Pl_bar_GeV_m / M_GUT_m
        R_UV_full_m = M_Pl_GeV_m / M_GUT_m
        lam_bar_target_m = R_UV_bar_m * S_cell_m
        lam_full_target_m = R_UV_full_m * S_cell_m

        lam_bar_chain_min_m = mp.mpf(R_UV_bar_min_s) * S_cell_m
        lam_bar_chain_max_m = mp.mpf(R_UV_bar_max_s) * S_cell_m

        cands_m: list[tuple[str, str, mp.mpf]] = [
            ("sqrt_2pi_equals_4pi_unreduced", "sqrt(2*pi) = sqrt(8*pi)/2 [unreduced: 4*pi]", mp.sqrt(mp.mpf(2) * pi_m)),
            ("euler_e_1loop_scheme", "e = exp(1) (1-loop MSbar threshold)", mp.e),
            ("voronoi_4pi_over_sqrt20", "4*pi / sqrt(20) = 2*pi / sqrt(5) (A_4^* Voronoi dual)", mp.mpf(2) * pi_m / mp.sqrt(5)),
            ("delaunay_sqrt5", "sqrt(5) (A_4^* Delaunay dual volume)", mp.sqrt(5)),
            ("D4Q31_healing_sqrt6", "sqrt(6) = sqrt(2g - 2) (Bring g=4 / D4Q31 xi_GP/a_0)", mp.sqrt(6)),
            ("bring_euler_6", "2g - 2 = 6 (Bring genus-4 Euler magnitude)", mp.mpf(6)),
            ("q3_bracket", "[3]_{q_0} = q_0^2 + 1 + q_0^-2", q3_br_m),
            ("sqrt_4pi", "sqrt(4*pi) (4D spherical solid-angle root)", mp.sqrt(mp.mpf(4) * pi_m)),
            ("sqrt_2pi_times_sqrt_q0", "sqrt(2*pi*q_0) (half-step q_0-dressed sqrt(2*pi))", mp.sqrt(mp.mpf(2) * pi_m * q0_m)),
            ("unity_1_bare_inv_Scell", "1 (bare 1/S_cell with zero dilation)", mp.mpf(1)),
        ]

        census_m: dict[str, dict[str, mp.mpf]] = {}
        for cid, _desc, cbar in cands_m:
            cfull = s8pi_m * cbar
            rel_MPl = (cbar - lam_bar_target_m) / lam_bar_target_m
            rel_GN = (lam_bar_target_m / cbar) ** 2 - mp.mpf(1)
            mult_codata = abs(rel_GN) / GN_rel_unc_m
            census_m[cid] = {
                "cand_bar": cbar,
                "cand_full": cfull,
                "rel_err_MPl": rel_MPl,
                "rel_err_GN": rel_GN,
                "abs_GN_err_over_CODATA_22ppm": mult_codata,
            }

        as_m = mp.mpf(alpha_s_MZ_s)
        das_m = mp.mpf(d_alpha_s_PDG_s)
        b0_nf5_m = mp.mpf(23) / mp.mpf(3)
        b0_nf6_m = mp.mpf(7)
        db23_SM_m = mp.mpf(23) / mp.mpf(6)

        S_RG_nf5_m = mp.mpf(2) * pi_m / (b0_nf5_m * as_m**2)
        S_RG_nf6_m = mp.mpf(2) * pi_m / (b0_nf6_m * as_m**2)
        S_RG_GUT_m = mp.mpf(2) * pi_m / (db23_SM_m * as_m**2)

        dR_nf5_PDG_m = S_RG_nf5_m * das_m
        dGN_nf5_PDG_m = mp.mpf(2) * dR_nf5_PDG_m
        dGN_nf5_over_CODATA_m = dGN_nf5_PDG_m / GN_rel_unc_m

        dR_nf6_PDG_m = S_RG_nf6_m * das_m
        dGN_nf6_PDG_m = mp.mpf(2) * dR_nf6_PDG_m
        dGN_nf6_over_CODATA_m = dGN_nf6_PDG_m / GN_rel_unc_m

        dMGUT_PDG_m = S_RG_GUT_m * das_m
        req_das_for_22ppm_m = lam_req_rel_unc_m / S_RG_nf5_m
        req_rel_as_ppm_m = (req_das_for_22ppm_m / as_m) * mp.mpf("1e6")

        # Parity across all quantities
        parity_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("S_cell", S_cell_f, S_cell_m),
            ("s8pi", s8pi_f, s8pi_m),
            ("M_Pl_GeV", M_Pl_GeV_f, M_Pl_GeV_m),
            ("M_Pl_bar_GeV", M_Pl_bar_GeV_f, M_Pl_bar_GeV_m),
            ("R_QCD", R_QCD_f, R_QCD_m),
            ("lam_bar_target", lam_bar_target_f, lam_bar_target_m),
            ("lam_full_target", lam_full_target_f, lam_full_target_m),
            ("lam_bar_chain_min", lam_bar_chain_min_f, lam_bar_chain_min_m),
            ("lam_bar_chain_max", lam_bar_chain_max_f, lam_bar_chain_max_m),
            ("GN_rel_unc", GN_rel_unc_f, GN_rel_unc_m),
            ("lam_req_rel_unc", lam_req_rel_unc_f, lam_req_rel_unc_m),
            ("S_RG_nf5", S_RG_nf5_f, S_RG_nf5_m),
            ("S_RG_nf6", S_RG_nf6_f, S_RG_nf6_m),
            ("S_RG_GUT", S_RG_GUT_f, S_RG_GUT_m),
            ("dR_nf5_PDG", dR_nf5_PDG_f, dR_nf5_PDG_m),
            ("dGN_nf5_PDG", dGN_nf5_PDG_f, dGN_nf5_PDG_m),
            ("dGN_nf5_over_CODATA", dGN_nf5_over_CODATA_f, dGN_nf5_over_CODATA_m),
            ("dR_nf6_PDG", dR_nf6_PDG_f, dR_nf6_PDG_m),
            ("dGN_nf6_PDG", dGN_nf6_PDG_f, dGN_nf6_PDG_m),
            ("dGN_nf6_over_CODATA", dGN_nf6_over_CODATA_f, dGN_nf6_over_CODATA_m),
            ("dMGUT_PDG", dMGUT_PDG_f, dMGUT_PDG_m),
            ("req_das_for_22ppm", req_das_for_22ppm_f, req_das_for_22ppm_m),
            ("req_rel_as_ppm", req_rel_as_ppm_f, req_rel_as_ppm_m),
        ]
        for cid in census_f:
            for k in census_f[cid]:
                parity_pairs.append((f"census.{cid}.{k}", census_f[cid][k], census_m[cid][k]))

        max_rel = mp.mpf(0)
        worst_key = ""
        for key, fv, mv in parity_pairs:
            rd = mp.mpf(rel_diff_str(fv, mv))
            if rd > max_rel:
                max_rel = rd
                worst_key = key

        # Strict honesty checks:
        # 1. Exact two-clock equivalence: sqrt(2*pi) vs lam_bar matches 4*pi vs lam_full identically
        rel_sqrt2pi_bar = census_m["sqrt_2pi_equals_4pi_unreduced"]["rel_err_MPl"]
        rel_4pi_full = (mp.mpf(4) * pi_m - lam_full_target_m) / lam_full_target_m
        two_clock_equiv_err = abs(rel_sqrt2pi_bar - rel_4pi_full)
        # 2. NO candidate retires F26 (every single candidate exceeds CODATA 22.47 ppm by > 900x; min = 999.55x!)
        min_codata_mult = min(
            dd["abs_GN_err_over_CODATA_22ppm"] for dd in census_m.values()
        )
        no_fake_retirement_ok = bool(min_codata_mult > mp.mpf(900))
        # 3. Wall 2 barrier: PDG alpha_s error drives > 4000x CODATA 22 ppm in G_N
        rg_wall_gt_4000x = bool(
            dGN_nf5_over_CODATA_m > mp.mpf(4000) and dGN_nf6_over_CODATA_m > mp.mpf(5000)
        )
        # 4. Cross-chain #21778 spread brackets all O(1) geometric candidates [0.606, 4.426]
        cross_chain_brackets_o1 = bool(
            lam_bar_chain_min_m < mp.mpf(1) and lam_bar_chain_max_m > mp.mpf(4)
        )

        desc_map = {cid: desc for cid, desc, _ in cands_f}
        census_out = {
            cid: {
                "formula": desc_map[cid],
                **{k: arb_str(v) for k, v in dd.items()},
            }
            for cid, dd in census_f.items()
        }

        payload = {
            "target_lambda_clock_scales": {
                "q0_proton": arb_str(q0_f),
                "S_cell_q0": arb_str(S_cell_f),
                "sqrt_8pi_two_clock_ratio": arb_str(s8pi_f),
                "M_Pl_GeV": arb_str(M_Pl_GeV_f),
                "M_Pl_bar_GeV": arb_str(M_Pl_bar_GeV_f),
                "R_QCD_Bidoublet100": arb_str(R_QCD_f),
                "lambda_bar_target_reduced": arb_str(lam_bar_target_f),
                "lambda_full_target_unreduced": arb_str(lam_full_target_f),
                "cross_chain_21778_lambda_bar_min": arb_str(lam_bar_chain_min_f),
                "cross_chain_21778_lambda_bar_max": arb_str(lam_bar_chain_max_f),
            },
            "pillar1_nonfitted_geometric_lambda_clock_census": census_out,
            "pillar2_two_wall_f26_precision_and_rg_barrier": {
                "CODATA_2022_G_N_rel_unc": arb_str(GN_rel_unc_f),
                "required_lambda_R_QCD_rel_unc_for_22ppm_GN": arb_str(lam_req_rel_unc_f),
                "alpha_s_MZ_PDG": arb_str(as_f),
                "d_alpha_s_MZ_PDG": arb_str(das_f),
                "S_RG_nf5_2pi_over_b0_as2": arb_str(S_RG_nf5_f),
                "S_RG_nf6_2pi_over_b0_as2": arb_str(S_RG_nf6_f),
                "S_RG_GUT_2pi_over_db23_as2": arb_str(S_RG_GUT_f),
                "PDG_alpha_s_induced_dR_QCD_nf5": arb_str(dR_nf5_PDG_f),
                "PDG_alpha_s_induced_dG_N_nf5": arb_str(dGN_nf5_PDG_f),
                "PDG_alpha_s_induced_dG_N_nf5_over_CODATA_22ppm": arb_str(
                    dGN_nf5_over_CODATA_f
                ),
                "PDG_alpha_s_induced_dR_QCD_nf6": arb_str(dR_nf6_PDG_f),
                "PDG_alpha_s_induced_dG_N_nf6": arb_str(dGN_nf6_PDG_f),
                "PDG_alpha_s_induced_dG_N_nf6_over_CODATA_22ppm": arb_str(
                    dGN_nf6_over_CODATA_f
                ),
                "PDG_alpha_s_induced_dM_GUT_SM": arb_str(dMGUT_PDG_f),
                "required_abs_d_alpha_s_for_22ppm_GN": arb_str(req_das_for_22ppm_f),
                "required_rel_alpha_s_ppm_for_22ppm_GN": arb_str(req_rel_as_ppm_f),
            },
            "dual_engine_parity_summary": {
                "quantities_checked": len(parity_pairs),
                "max_rel_diff": mp.nstr(max_rel, 12),
                "worst_quantity": worst_key,
                "two_clock_sqrt2pi_vs_4pi_equiv_err": mp.nstr(two_clock_equiv_err, 12),
                "min_candidate_GN_err_over_CODATA_22ppm": mp.nstr(min_codata_mult, 12),
            },
        }
        meta = {
            "max_rel_diff": mp.nstr(max_rel, 12),
            "two_clock_err": mp.nstr(two_clock_equiv_err, 12),
            "no_fake_retire": "1" if no_fake_retirement_ok else "0",
            "rg_wall_ok": "1" if rg_wall_gt_4000x else "0",
            "cross_chain_ok": "1" if cross_chain_brackets_o1 else "0",
        }
    return payload, meta


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate 120-dps dual-engine witness for F26 lambda_clock geometric census & RG sensitivity wall."
    )
    parser.add_argument("--out-dir", type=Path, default=THIS.parent)
    args = parser.parse_args()

    sym_res = verify_stage_t2_sympy()
    phys_res, meta = compute_dual_engine_physics()

    wb = WitnessBuilder(
        name="f26-planck-clock-dilation-geometric-census",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(DPS_OUT)
    wb.set_description(
        "120-dps dual-engine (FLINT arb + mpmath + SymPy) zero-fit geometric census of the "
        "single O(2.611) (0.417 dex) F26 Planck-clock dilation remainder lambda_clock, proving "
        "exact two-clock equivalence (sqrt(2*pi) <-> 4*pi at -4.00%), demonstrating why every "
        "O(1%-4%) candidate remains >900x (min 999.55x) coarser than CODATA's 22.5 ppm G_N precision, and "
        "quantifying the dominant asymptotic-freedom alpha_s(M_Z) RG sensitivity barrier."
    )

    wb.add_assertion(
        "sympy_stage_t2_a4star_two_clock_and_amplification_exact",
        "1" if sym_res["all_identities_exact"] else "0",
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_120dps_parity",
        meta["max_rel_diff"],
        "0",
        tolerance="1e-105",
    )
    wb.add_assertion(
        "two_clock_sqrt2pi_equals_4pi_residual_invariance",
        meta["two_clock_err"],
        "0",
        tolerance="1e-105",
    )
    wb.add_assertion(
        "no_nonfitted_geometric_candidate_closes_GN_within_900x_CODATA",
        meta["no_fake_retire"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "pdg_alpha_s_rg_wall_exceeds_4000x_CODATA_22ppm_in_GN",
        meta["rg_wall_ok"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "cross_chain_21778_spread_brackets_all_O1_lambda_candidates",
        meta["cross_chain_ok"],
        "1",
        tolerance="0",
    )

    extra = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Proton-pinned q_0 = 1.10997858275... sets F14's S_cell = (q_0-1)^2/q_0^3 and "
            "[3]_{q_0}; all 10 geometric candidates are audited non-circularly with selected = none."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.F26PlanckClockDilationGeometricCensusBridge",
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean proves exact [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R] "
            "Voronoi-Delaunay duality, two-clock residual invariance, G_N quadratic amplification, "
            "and the asymptotic-freedom RG sensitivity wall. Non-perturbative derivation of "
            "lambda_clock and sub-2-ppm alpha_s(M_Z) / multi-loop GUT threshold control remain "
            "open Tier-2 requirements for retiring F26."
        ),
        "symbolic_stage_t2_verification": sym_res,
        **phys_res,
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical targets (CODATA 2022 G_N, PDG 2024 alpha_s(M_Z)) ONLY. "
                "Never used to fit parameters, select arms (selected = none), or gate mathematical assertions."
            ),
            "CODATA_2022_G_N": "6.67430(15) x 10^-11 m^3 kg^-1 s^-2 (22.47 ppm -> 11.24 ppm on M_Pl)",
            "PDG_2024_alpha_s_MZ": "0.1180 +/- 0.0009 (0.763% -> 5.3%-5.8% in Lambda_QCD -> 10.6%-11.6% in G_N)",
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl": "OPEN",
            "fake_retirements": 0,
            "dominant_mathematical_barrier": (
                "Even if a future first-principles derivation fixed lambda_clock identically, "
                "asymptotic-freedom exponential amplification S_RG = 2*pi/(b_0*alpha_s^2) ~ 58.9-64.5 "
                "turns PDG's +/-0.0009 alpha_s(M_Z) uncertainty into ~10.6%-11.6% uncertainty on G_N "
                "(~4,700x-5,200x coarser than CODATA's 22 ppm), and Super-K-allowed #21778 unification "
                "chains span lambda_bar in [0.606, 4.426]. Retiring F26 to CODATA precision demands "
                "both a non-perturbative derivation of lambda_clock AND 1.6-ppm control of alpha_s(M_Z) "
                "plus all multi-loop GUT thresholds."
            ),
        },
    }

    out_path = Path(wb.save(extra=extra))
    doc = json.loads(out_path.read_text())
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={meta['max_rel_diff']}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
