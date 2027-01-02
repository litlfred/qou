#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 135-dps python-flint (flint.arb) + 130-dps mpmath + exact SymPy certification of QOU.Foundations.GeneralTowerMolecularSimplexHybridizationAndEulerCageBridge (universal d-simplex sp^d hybridization cos theta_d = -1/d across d=1..6, Coulson s-character 1/(d+1), d-dimensional Euler-Poincare polytope census & unconditional 3D fullerene 12-pentagon lock, and Bent-rule lone-pair compression CH4->NH3->H2O cross-checked against #21835).
"""Certified 135/130/85-dps Dual FLINT+mpmath + SymPy Probe:
General Tower Pillar T17 — Molecular Simplex Hybridization (cos theta_d = -1/d),
d-Dimensional Euler Polytope / Fullerene 12-Pentagon Lock, & d=3 Bond-Angle Exhaustion.

Companion Stage-T2 Lean 4 file (pure [CommRing R], [LinearOrder R] [IsStrictOrderedRing R], N, Z,
zero unproved placeholders, zero custom axioms, zero global instances, zero measured literals):
  - folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerMolecularSimplexHybridizationAndEulerCageBridge.lean

Policy:
  - selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
  - Dual 135-dps flint.arb (460-bit balls) + 130-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature calls
  - Zero measurement-based pass/fail gates; experimental molecular bond angles isolated strictly in
    `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

arb = flint.arb

FLINT_DPS = 135
FLINT_BITS = 460
WORK_DPS = 130
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published experimental molecular bond angles (CH4, NH3, H2O, BF3, CO2) "
        "and C60 fullerene geometry enter strictly as post-derivation comparison targets; zero "
        "measured literals enter any algebraic proof, derivation, or pass/fail gate."
    ),
    "sources": {
        "Pauling_1931": "L. Pauling, J. Am. Chem. Soc. 53 (1931) 1367-1400",
        "Coulson_1952": "C. A. Coulson, Valence (Oxford University Press, 1952)",
        "Gillespie_Nyholm_1957": "R. J. Gillespie and R. S. Nyholm, Q. Rev. Chem. Soc. 11 (1957) 339-380",
        "Bent_1961": "H. A. Bent, Chem. Rev. 61 (1961) 275-311",
        "Schlafli_1852": "L. Schlafli, Theorie der vielfachen Kontinuitat (1852; printed 1901)",
        "Coxeter_1973": "H. S. M. Coxeter, Regular Polytopes (3rd ed., Dover, 1973)",
        "Kroto_1985": "H. W. Kroto, J. R. Heath, S. C. O'Brien, R. F. Curl, R. E. Smalley, Nature 318 (1985) 162-163",
        "NIST_CCCBDB_2022": "NIST Computational Chemistry Comparison and Benchmark Database (experimental geometries)",
    },
    "experimental_bond_angles_deg": {
        "CO2_sp_linear": "180.0",
        "BF3_sp2_trigonal": "120.0",
        "CH4_sp3_tetrahedral": "109.4712",
        "NH3_1LP_pyramidal": "106.67",
        "H2O_2LP_bent": "104.478",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_certifications() -> dict[str, Any]:
    """Exact SymPy verification of simplex hybridization, Bent-rule Coulson compression, and Euler cages."""
    d, c, nLP, sb, sLP, cosb = sp.symbols("d c nLP sb sLP cosb")
    f3, f4, f5, f6, f7, V, E, F = sp.symbols("f3 f4 f5 f6 f7 V E F")

    # §1: Simplex Gram sum, Bent-rule s-character shift, and Coulson tetrahedral deviation
    p1_defects = (
        int(sp.expand((d + 1) + (d + 1) * d * c - (d + 1) * (1 + d * c)) != 0)
        + int(
            sp.expand(
                (4 - nLP) * (1 - 4 * sb)
                - nLP * (4 * sLP - 1)
                + 4 * ((4 - nLP) * sb + nLP * sLP - 1)
            )
            != 0
        )
        + int(
            sp.expand(
                (1 - sb) * (3 * cosb + 1)
                - (1 - 4 * sb)
                - 3 * ((1 - sb) * cosb + sb)
            )
            != 0
        )
    )

    # §2: Fullerene 12-pentagon elimination & general trivalent Euler deficit
    p2_defects = int(
        sp.expand(
            6 * (V - E + F - 2)
            - 2 * (3 * V - 2 * E)
            - 6 * (F - (f3 + f4 + f5 + f6 + f7))
            - (3 * f3 + 4 * f4 + 5 * f5 + 6 * f6 + 7 * f7 - 2 * E)
            - (3 * f3 + 2 * f4 + f5 - f7 - 12)
        )
        != 0
    )

    # Verify d-simplex boundary Euler characteristic chi(S^{d-1}) = 1 - (-1)^d for d = 2..8
    simplex_chi: dict[str, str] = {}
    for dv in range(2, 9):
        chi_val = sum(((-1) ** k) * int(sp.binomial(dv + 1, k + 1)) for k in range(dv))
        expected_chi = 1 - ((-1) ** dv)
        if chi_val != expected_chi:
            p2_defects += 1
        simplex_chi[f"d_{dv}"] = str(chi_val)

    return {
        "total_defects": p1_defects + p2_defects,
        "pillar1_simplex_coulson_defects": p1_defects,
        "pillar2_euler_fullerene_defects": p2_defects,
        "d_simplex_boundary_euler_characteristics": simplex_chi,
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="General Tower Pillar T17: Molecular Simplex Hybridization, Euler Polytopes, & Bond Angles"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_res = run_sympy_stage_t2_certifications()
    if sym_res["total_defects"] != 0:
        raise RuntimeError(f"SymPy algebraic certification failed: {sym_res}")

    # Cross-check QOU #21835 core-valence Koszul Row-2 hydride angles (zero fits!)
    r2_21835 = json.loads(
        (
            REPO_ROOT / "computations/chemistry/core-valence-koszul-hybridization-and-bond-angles-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]["twelve_molecule_hydride_atlas_rows_2_to_5"][0]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            certified_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

            def record(name: str, val_m: mp.mpf, val_a: flint.arb) -> None:
                certified_pairs.append((name, val_m, val_a))

            q0_m = q_at(WORK_DPS + 6)
            q0_a = q0_ball(FLINT_BITS)
            pi_a = arb.pi()
            rad2deg_m = mp.mpf(180) / mp.pi
            rad2deg_a = arb(180) / pi_a
            record("q0", q0_m, q0_a)

            # -----------------------------------------------------------------
            # Pillar 1: Universal d-Simplex sp^d Hybridization Ladder (d = 1..6)
            # -----------------------------------------------------------------
            examples_d = {
                1: "sp linear (2 bonds: CO2, C2H2)",
                2: "sp^2 trigonal planar (3 bonds: BF3, graphene)",
                3: "sp^3 tetrahedral (4 bonds: CH4, diamond, QOU A_3*)",
                4: "sp^4 5-cell simplex (5 bonds, 4D)",
                5: "sp^5 6-vertex simplex (6 bonds, 5D)",
                6: "sp^6 7-vertex simplex (7 bonds, 6D)",
            }
            regular_polytope_counts = {
                1: "1 (line segment)",
                2: "infinity (all regular n-gons; NO closed 3D cages)",
                3: "5 (Platonic solids: tetrahedron, cube, octahedron, dodecahedron, icosahedron)",
                4: "6 (5-cell, 8-cell, 16-cell, 24-cell, 120-cell, 600-cell)",
                5: "3 (simplex, hypercube, cross-polytope ONLY — Schlafli)",
                6: "3 (simplex, hypercube, cross-polytope ONLY — Schlafli)",
            }
            simplex_rows: list[dict[str, str]] = []
            for d_int in (1, 2, 3, 4, 5, 6):
                cos_m = -mp.mpf(1) / mp.mpf(d_int)
                cos_a = -arb(1) / arb(d_int)
                theta_rad_m = mp.acos(cos_m)
                theta_rad_a = cos_a.acos()
                theta_deg_m = theta_rad_m * rad2deg_m
                theta_deg_a = theta_rad_a * rad2deg_a
                s_char_m = mp.mpf(1) / mp.mpf(d_int + 1)
                s_char_a = arb(1) / arb(d_int + 1)
                p_char_m = mp.mpf(d_int) / mp.mpf(d_int + 1)
                p_char_a = arb(d_int) / arb(d_int + 1)
                for nm, vm, va in (
                    (f"d{d_int}_cos_theta", cos_m, cos_a),
                    (f"d{d_int}_theta_deg", theta_deg_m, theta_deg_a),
                    (f"d{d_int}_s_character", s_char_m, s_char_a),
                    (f"d{d_int}_p_character", p_char_m, p_char_a),
                ):
                    record(nm, vm, va)
                simplex_rows.append(
                    {
                        "spatial_dim_d": str(d_int),
                        "hybridization": f"sp^{d_int}",
                        "coordination_d_plus_1": str(d_int + 1),
                        "cos_theta_d_85dps": fmt_mp(cos_m),
                        "theta_d_deg_85dps": fmt_mp(theta_deg_m),
                        "s_character_85dps": fmt_mp(s_char_m),
                        "p_character_85dps": fmt_mp(p_char_m),
                        "regular_convex_polytopes_Schlafli": regular_polytope_counts[d_int],
                        "chemical_realization": examples_d[d_int],
                    }
                )

            # -----------------------------------------------------------------
            # Pillar 2: Fullerene Cage Census (f_5 = 12) & Pentagon Fraction
            # -----------------------------------------------------------------
            fullerene_rows: list[dict[str, str]] = []
            for name, f6_int in (
                ("C20_dodecahedron", 0),
                ("C60_buckminsterfullerene", 20),
                ("C70_fullerene", 25),
                ("C80_fullerene", 30),
                ("C240_icosahedral", 110),
            ):
                v_int = 2 * f6_int + 20
                e_int = 3 * f6_int + 30
                f_int = f6_int + 12
                pent_frac_m = mp.mpf(12) / mp.mpf(f_int)
                pent_frac_a = arb(12) / arb(f_int)
                record(f"{name}_pentagon_fraction", pent_frac_m, pent_frac_a)
                fullerene_rows.append(
                    {
                        "cage": name,
                        "V": str(v_int),
                        "E": str(e_int),
                        "F": str(f_int),
                        "f5_pentagons_locked": "12",
                        "f6_hexagons": str(f6_int),
                        "pentagon_face_fraction_15dps": fmt_mp(pent_frac_m, 15),
                    }
                )

            # -----------------------------------------------------------------
            # Pillar 3: Corollarial d = 3 Lone-Pair Compression (CH4 -> NH3 -> H2O)
            # Invert exact Coulson s-character s_b = -cos(theta) / (1 - cos(theta)),
            # hybridization index lambda_b^2 = -1 / cos(theta), and s_LP from QOU #21835 angles!
            # -----------------------------------------------------------------
            coulson_hydride_rows: list[dict[str, str]] = []
            for mol_key, grp_key, n_lp_int in (
                ("CH4", "group14", 0),
                ("NH3", "group15", 1),
                ("H2O", "group16", 2),
            ):
                ang_str = r2_21835[grp_key]["pred_deg_85dps"]
                th_deg_m, th_deg_a = mp.mpf(ang_str), arb(ang_str)
                th_rad_m = th_deg_m / rad2deg_m
                th_rad_a = th_deg_a / rad2deg_a
                cb_m, cb_a = mp.cos(th_rad_m), th_rad_a.cos()
                sb_m = -cb_m / (mp.mpf(1) - cb_m)
                sb_a = -cb_a / (arb(1) - cb_a)
                lam2_m = -mp.mpf(1) / cb_m
                lam2_a = -arb(1) / cb_a
                if n_lp_int > 0:
                    slp_m = (mp.mpf(1) - mp.mpf(4 - n_lp_int) * sb_m) / mp.mpf(n_lp_int)
                    slp_a = (arb(1) - arb(4 - n_lp_int) * sb_a) / arb(n_lp_int)
                else:
                    slp_m, slp_a = sb_m, sb_a
                for nm, vm, va in (
                    (f"{mol_key}_cos_theta", cb_m, cb_a),
                    (f"{mol_key}_s_bond", sb_m, sb_a),
                    (f"{mol_key}_lambda_sq", lam2_m, lam2_a),
                    (f"{mol_key}_s_LP", slp_m, slp_a),
                ):
                    record(nm, vm, va)
                coulson_hydride_rows.append(
                    {
                        "molecule": mol_key,
                        "n_lone_pairs": str(n_lp_int),
                        "theta_QOU_21835_deg_85dps": fmt_mp(th_deg_m),
                        "cos_theta_15dps": fmt_mp(cb_m, 15),
                        "bonding_s_character_15dps": fmt_mp(sb_m, 15),
                        "bonding_hybridization_sp_index_15dps": fmt_mp(lam2_m, 15),
                        "lone_pair_s_character_15dps": fmt_mp(slp_m, 15),
                    }
                )

            # -----------------------------------------------------------------
            # Dual-Engine Verification Loop covering ALL derived quantities
            # -----------------------------------------------------------------
            max_rel_diff = mp.mpf(0)
            max_rel_diff_name = ""
            max_arb_rad = mp.mpf(0)
            max_arb_rad_name = ""
            for nm, vm, va in certified_pairs:
                rd = rel_diff_mp_arb(vm, va)
                rad_m = mp.mpf(va.rad().mid().str(30, radius=False))
                if rd > max_rel_diff:
                    max_rel_diff = rd
                    max_rel_diff_name = nm
                if rad_m > max_arb_rad:
                    max_arb_rad = rad_m
                    max_arb_rad_name = nm

            if max_rel_diff > mp.mpf("1e-100"):
                raise RuntimeError(
                    f"Dual-engine mismatch on {max_rel_diff_name}: rel_diff={max_rel_diff}"
                )
            if max_arb_rad > mp.mpf("1e-105"):
                raise RuntimeError(
                    f"FLINT ball radius too wide on {max_arb_rad_name}: rad={max_arb_rad}"
                )

            # Post-derivation diagnostic comparison vs experimental NIST angles (NO gates!)
            exp_angles = COMPARISON_BOUNDARY_EXPERIMENTAL["experimental_bond_angles_deg"]
            hydride_diagnostics: list[dict[str, str]] = []
            for row, exp_key in zip(
                coulson_hydride_rows,
                ("CH4_sp3_tetrahedral", "NH3_1LP_pyramidal", "H2O_2LP_bent"),
                strict=True,
            ):
                pred_m = mp.mpf(row["theta_QOU_21835_deg_85dps"])
                exp_m = mp.mpf(exp_angles[exp_key])
                err_deg = pred_m - exp_m
                rel_pct = (err_deg / exp_m) * mp.mpf(100)
                hydride_diagnostics.append(
                    {
                        "molecule": row["molecule"],
                        "QOU_pred_deg_15dps": fmt_mp(pred_m, 15),
                        "exp_deg": exp_angles[exp_key],
                        "err_deg_15dps": fmt_mp(err_deg, 15),
                        "rel_err_pct_15dps": fmt_mp(rel_pct, 15),
                    }
                )

            payload: dict[str, Any] = {
                "policy_and_governance": {
                    "selected": "none",
                    "fitted_parameters": 0,
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "q0_anchor": "proton",
                    "lean_companion": "QOU.Foundations.GeneralTowerMolecularSimplexHybridizationAndEulerCageBridge",
                    "pillar": "General Tower Pillar T17",
                },
                "sympy_stage_t2_certifications": sym_res,
                "pillar1_universal_d_simplex_hybridization_d1_to_d6": {
                    "universal_law": "d * cos(theta_d) = -1, s_char = 1/(d+1), p_char = d/(d+1)",
                    "simplex_ladder_d1_to_d6": simplex_rows,
                },
                "pillar2_euler_polytopes_and_fullerene_12_pentagon_lock": {
                    "fullerene_theorem": "f_5 = 12 unconditionally; V = 2*f_6 + 20, E = 3*f_6 + 30, F = f_6 + 12",
                    "general_trivalent_deficit": "3*f_3 + 2*f_4 + f_5 - f_7 = 12",
                    "fullerene_census": fullerene_rows,
                    "d_simplex_euler_characteristics": sym_res["d_simplex_boundary_euler_characteristics"],
                },
                "pillar3_d3_coulson_bent_lone_pair_compression": {
                    "hydride_coulson_decomposition": coulson_hydride_rows,
                },
                "dual_engine_certification": {
                    "engines": ["python-flint (flint.arb)", "mpmath"],
                    "flint_dps": FLINT_DPS,
                    "flint_bits": FLINT_BITS,
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "certified_quantity_count": len(certified_pairs),
                    "max_rel_diff_15dps": fmt_mp(max_rel_diff, 15),
                    "max_rel_diff_quantity": max_rel_diff_name,
                    "max_arb_rad_15dps": fmt_mp(max_arb_rad, 15),
                    "max_arb_rad_quantity": max_arb_rad_name,
                    "zero_raw_json_floats": True,
                },
                "comparison_boundary_experimental": {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_row2_hydride_cross_check": hydride_diagnostics,
                },
            }

            print(
                f"[OK] SymPy defects: {sym_res['total_defects']} | Certified quantities: {len(certified_pairs)}"
            )
            print(
                f"[OK] Dual-engine max_rel_diff = {fmt_mp(max_rel_diff, 10)} ({max_rel_diff_name}), "
                f"max_arb_rad = {fmt_mp(max_arb_rad, 10)} ({max_arb_rad_name})"
            )
            for row in simplex_rows:
                print(
                    f"  [d={row['spatial_dim_d']}] {row['hybridization']:4s}: "
                    f"theta = {row['theta_d_deg_85dps'][:11]} deg, s_char = {row['s_character_85dps'][:8]}"
                )
            for row in coulson_hydride_rows:
                print(
                    f"  [{row['molecule']:3s}] n_LP={row['n_lone_pairs']}: "
                    f"theta={row['theta_QOU_21835_deg_85dps'][:9]} deg, "
                    f"s_b={row['bonding_s_character_15dps'][:7]}, "
                    f"sp^{row['bonding_hybridization_sp_index_15dps'][:6]}, "
                    f"s_LP={row['lone_pair_s_character_15dps'][:7]}"
                )

            wb = WitnessBuilder(
                "general-tower-t17-molecular-simplex-euler-cage",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            )
            wb.add_assertion(
                name="sympy_exact_general_tower_t17_zero_defects",
                computed=str(sym_res["total_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of simplex hybridization, Bent-rule Coulson shift, and Euler fullerene 12-pentagon lock",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(certified_pairs)} derived quantities (135-dps Arb vs 130-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=fmt_mp(max_arb_rad, 20),
                expected="0",
                tolerance="1e-105",
                source=f"Max certified FLINT Arb ball radius across all {len(certified_pairs)} derived quantities",
            )
            for k, v in payload.items():
                wb.add_data(k, v)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": (
                            "Proton-anchored fundamental scale q_0 (zero fitted parameters, "
                            "selected = none); universal d-simplex angles and #21835 Row-2 "
                            "hydride Coulson decompositions certified identically."
                        ),
                    }
                )
                print(f"[WITNESS] Wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
