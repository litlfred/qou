#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 135-dps python-flint (flint.arb) + 130-dps mpmath + exact SymPy certification of QOU.Foundations.GeneralTowerQuantumAtomsFallToCenterAndShellCapacityBridge (d-dimensional radial centrifugal barrier & Hardy constants across d=1..6, Gauss-law 1/r^(d-2) quantum fall-to-center collapse for d>=4 vs unique d=3 stability, SO(d) spherical-harmonic & periodic-table / nuclear harmonic-oscillator shell capacities, and QOU zero-fit Rydberg & Bohr scales).
"""Certified 135/130/85-dps Dual FLINT+mpmath + SymPy Probe:
General Tower Pillar T7 — d-Dimensional Quantum Mechanics, Gauss-Law Hydrogen Atoms (1/r^{d-2}),
Quantum Fall-to-Center Collapse (d >= 4), & SO(d) Periodic-Table / Nuclear-Shell Capacities.

Companion Stage-T2 Lean 4 file (pure [CommRing R], [LinearOrder R] [IsStrictOrderedRing R], and N,
zero unproved placeholders, zero custom axioms, zero global instances, zero measured literals):
  - folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerQuantumAtomsFallToCenterAndShellCapacityBridge.lean

Policy:
  - selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
  - Dual 135-dps flint.arb (460-bit balls) + 130-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature calls
  - Zero measurement-based pass/fail gates; CODATA 2022 atomic constants isolated strictly in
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
from qou_substrate.constants import M_E_MEV_STR, q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

arb = flint.arb

FLINT_DPS = 135
FLINT_BITS = 460
WORK_DPS = 130
OUT_DPS = 85

# Exact SI / CODATA defining constant hbar*c in MeV*fm (post-2019 SI exact constants: h, c, e)
HBAR_C_MEV_FM_STR = "197.3269804"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022 Rydberg energy, Bohr radius, and experimental periodic-table "
        "and nuclear magic-number benchmarks enter strictly as post-derivation diagnostic targets; "
        "zero measured literals enter any algebraic proof, derivation, or pass/fail gate."
    ),
    "sources": {
        "Ehrenfest_1917": "P. Ehrenfest, Proc. Amsterdam Acad. 20 (1917) 200; Ann. Phys. 61 (1920) 440",
        "Hardy_1920": "G. H. Hardy, Math. Z. 6 (1920) 314-317",
        "Tangherlini_1963": "F. R. Tangherlini, Nuovo Cimento 27 (1963) 636-651",
        "Landau_Lifshitz_QM": "L. D. Landau and E. M. Lifshitz, Quantum Mechanics (3rd ed., Pergamon, 1977), Sec. 35",
        "Barrow_Tipler_1986": "J. D. Barrow and F. J. Tipler, The Anthropic Cosmological Principle (Oxford, 1986)",
        "Tegmark_1997": "M. Tegmark, Class. Quant. Grav. 14 (1997) L69-L75 [gr-qc/9702052]",
        "CODATA_2022": "E. Tiesinga, P. J. Mohr, D. B. Newell, B. N. Taylor, Rev. Mod. Phys. 97 (2025) 025002",
    },
    "codata_2022_targets": {
        "Rydberg_inf_eV": "13.605693122990",
        "Rydberg_inf_eV_unc": "0.000000000015",
        "Bohr_radius_fm": "52917.7210544",
        "Bohr_radius_fm_unc": "0.0000082",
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
    """Exact SymPy verification of centrifugal barrier, Hardy constant, scaling collapse, and SO(d) shells."""
    d, ell, T0, V0, lam = sp.symbols("d ell T0 V0 lam")

    # §1: Centrifugal barrier, Hardy constant, and scaling algebra
    c4 = (2 * ell + d - 3) * (2 * ell + d - 1)
    c4_alt = (2 * ell + d - 2) ** 2 - 1
    p1_defects = (
        int(sp.expand(c4 - c4_alt) != 0)
        + int(sp.expand(c4.subs(ell, 0) + 1 - (d - 2) ** 2) != 0)
        + int(sp.expand(4 * T0 * (T0 * lam**2 - V0 * lam) + V0**2 - (2 * T0 * lam - V0) ** 2) != 0)
        + int(sp.expand((T0 * lam**2 - V0 * lam**2) - (T0 - V0) * lam**2) != 0)
    )
    swave_cleared4 = [int(c4.subs({ell: 0, d: dv})) for dv in range(1, 7)]
    if swave_cleared4 != [0, -1, 0, 3, 8, 15]:
        p1_defects += 1

    # §2: SO(d) spherical-harmonic degeneracies & cumulative harmonic shells
    p2_defects = 0
    sph_table: dict[str, list[str]] = {}
    for dv in (2, 3, 4, 5, 6):
        row: list[int] = []
        for lv in range(7):
            h_dim = int(sp.binomial(lv + dv - 1, dv - 1)) - (
                0 if lv < 2 else int(sp.binomial(lv + dv - 3, dv - 1))
            )
            row.append(h_dim)
            if dv == 2 and ((lv == 0 and h_dim != 1) or (lv >= 1 and h_dim != 2)):
                p2_defects += 1
            if dv == 3 and h_dim != 2 * lv + 1:
                p2_defects += 1
            if dv == 4 and h_dim != (lv + 1) ** 2:
                p2_defects += 1
            if dv == 5 and 6 * h_dim != (lv + 1) * (lv + 2) * (2 * lv + 3):
                p2_defects += 1
        sph_table[f"SO_{dv}"] = [str(x) for x in row]

    ho_shells: dict[str, list[str]] = {}
    for dv in (2, 3, 4, 5):
        cum_list: list[int] = []
        running = 0
        for N in range(6):
            running += int(sp.binomial(N + dv - 1, dv - 1))
            if running != int(sp.binomial(N + dv, dv)):
                p2_defects += 1
            cum_list.append(2 * running)
        ho_shells[f"d{dv}_spin_half_HO_magic"] = [str(x) for x in cum_list]

    h3d_shells = [2 * n * n for n in range(1, 6)]
    h2d_shells = [2 * (2 * n - 1) for n in range(1, 6)]
    if h3d_shells != [2, 8, 18, 32, 50] or h2d_shells != [2, 6, 10, 14, 18]:
        p2_defects += 1

    return {
        "total_defects": p1_defects + p2_defects,
        "pillar1_centrifugal_and_scaling_defects": p1_defects,
        "pillar2_so_d_and_shell_capacity_defects": p2_defects,
        "swave_centrifugal_4x_d1_to_d6": [str(x) for x in swave_cleared4],
        "so_d_spherical_harmonic_degeneracies_l0_to_6": sph_table,
        "hydrogen_3d_2n2_shells": [str(x) for x in h3d_shells],
        "hydrogen_2d_projected_shells": [str(x) for x in h2d_shells],
        "harmonic_oscillator_spin_half_closed_shells": ho_shells,
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="General Tower Pillar T7: d-Dimensional Quantum Atoms, Fall-to-Center, & Shell Capacities"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_res = run_sympy_stage_t2_certifications()
    if sym_res["total_defects"] != 0:
        raise RuntimeError(f"SymPy algebraic certification failed: {sym_res}")

    # Load QOU Form-C 1/alpha(0) directly from merged EW witness (zero fits!)
    w_ew = json.loads(
        (
            REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]["qou_zero_fit_inputs_85dps"]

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
            alpha_inv_m = mp.mpf(w_ew["alpha_inv_formC"])
            alpha_inv_a = arb(w_ew["alpha_inv_formC"])
            alpha_m = mp.mpf(1) / alpha_inv_m
            alpha_a = arb(1) / alpha_inv_a
            me_MeV_m = mp.mpf(M_E_MEV_STR)
            me_MeV_a = arb(M_E_MEV_STR)
            hbar_c_m = mp.mpf(HBAR_C_MEV_FM_STR)
            hbar_c_a = arb(HBAR_C_MEV_FM_STR)

            record("q0", q0_m, q0_a)
            record("alpha_inv_formC", alpha_inv_m, alpha_inv_a)
            record("alpha_formC", alpha_m, alpha_a)

            # -----------------------------------------------------------------
            # Pillar 1: General-Tower d = 1..6 Quantum Atom Regime Table
            # -----------------------------------------------------------------
            # Unit-sphere areas Omega_{d-1} = 2 pi^{d/2} / Gamma(d/2):
            # d=1: 2, d=2: 2*pi, d=3: 4*pi, d=4: 2*pi^2, d=5: 8*pi^2/3, d=6: pi^3
            omega_pairs: dict[int, tuple[mp.mpf, flint.arb]] = {
                1: (mp.mpf(2), arb(2)),
                2: (mp.mpf(2) * mp.pi, arb(2) * pi_a),
                3: (mp.mpf(4) * mp.pi, arb(4) * pi_a),
                4: (mp.mpf(2) * mp.pi**2, arb(2) * pi_a**2),
                5: (mp.mpf(8) * mp.pi**2 / mp.mpf(3), arb(8) * pi_a**2 / arb(3)),
                6: (mp.pi**3, pi_a**3),
            }
            regime_notes = {
                1: "Confining linear |x| Gauss-law potential: all states permanently bound, no ionization continuum",
                2: "Log-confining +kappa*ln(r) Gauss-law potential & attractive s-wave -1/4: no finite ionization threshold",
                3: "UNIQUE stable finite-size Gauss-law 1/r atom + finite Rydberg ionization + SO(4) 2n^2 periodic table",
                4: "Scale-invariant 1/r^2 critical threshold (C_Hardy = 1): ZERO bound states for Z < 1/alpha ~ 137.04, fall-to-center collapse for Z > 1/alpha",
                5: "1/r^3 Gauss-law: unconditional quantum fall-to-center collapse for ANY nonzero charge",
                6: "1/r^4 Gauss-law: unconditional quantum fall-to-center collapse for ANY nonzero charge",
            }
            tower_rows: list[dict[str, str]] = []
            for d_int in (1, 2, 3, 4, 5, 6):
                c_swave_m = mp.mpf((d_int - 2) ** 2 - 1) / mp.mpf(4)
                c_swave_a = arb((d_int - 2) ** 2 - 1) / arb(4)
                c_hardy_m = mp.mpf((d_int - 2) ** 2) / mp.mpf(4)
                c_hardy_a = arb((d_int - 2) ** 2) / arb(4)
                om_m, om_a = omega_pairs[d_int]
                record(f"d{d_int}_swave_centrifugal", c_swave_m, c_swave_a)
                record(f"d{d_int}_hardy_constant", c_hardy_m, c_hardy_a)
                record(f"d{d_int}_unit_sphere_area", om_m, om_a)
                tower_rows.append(
                    {
                        "spatial_dim_d": str(d_int),
                        "spacetime_dim": f"{d_int}+1",
                        "gauss_law_potential": (
                            "+kappa*|x|" if d_int == 1 else (
                                "+kappa*ln(r)" if d_int == 2 else f"-kappa/r^{d_int - 2}"
                            )
                        ),
                        "swave_centrifugal_l_eff_l_eff_plus_1_15dps": fmt_mp(c_swave_m, 15),
                        "sharp_Hardy_constant_15dps": fmt_mp(c_hardy_m, 15),
                        "unit_sphere_area_Omega_dminus1_85dps": fmt_mp(om_m),
                        "stable_finite_ionizable_atoms": "True" if d_int == 3 else "False",
                        "regime": regime_notes[d_int],
                    }
                )

            # -----------------------------------------------------------------
            # Pillar 2: QOU Zero-Fit d=3 Rydberg & Bohr Scale + d=4 Critical Z
            # -----------------------------------------------------------------
            ryd_eV_m = (mp.mpf(1) / mp.mpf(2)) * me_MeV_m * (alpha_m**2) * mp.mpf(10**6)
            ryd_eV_a = (arb(1) / arb(2)) * me_MeV_a * (alpha_a**2) * arb(10**6)
            a0_fm_m = hbar_c_m / (me_MeV_m * alpha_m)
            a0_fm_a = hbar_c_a / (me_MeV_a * alpha_a)

            # 2D projected 1/r Coulomb ground state (4x deeper due to -1/4 centrifugal term):
            ryd_2d_proj_eV_m = mp.mpf(4) * ryd_eV_m
            ryd_2d_proj_eV_a = arb(4) * ryd_eV_a

            # d = 4 critical 1/r^2 coupling threshold: C_Hardy(4) = 1 => Z_crit^(4) = 1 / alpha(0)
            z_crit_d4_m = alpha_inv_m
            z_crit_d4_a = alpha_inv_a
            alpha_over_hardy4_m = alpha_m / mp.mpf(1)
            alpha_over_hardy4_a = alpha_a / arb(1)

            for nm, vm, va in (
                ("Rydberg_3D_inf_eV", ryd_eV_m, ryd_eV_a),
                ("Bohr_radius_3D_fm", a0_fm_m, a0_fm_a),
                ("Rydberg_2D_projected_1overr_eV", ryd_2d_proj_eV_m, ryd_2d_proj_eV_a),
                ("d4_critical_Z_threshold", z_crit_d4_m, z_crit_d4_a),
                ("d4_alpha_over_Hardy_crit", alpha_over_hardy4_m, alpha_over_hardy4_a),
            ):
                record(nm, vm, va)

            # 3D vs 2D projected 1/r hydrogen energy ladders (n = 1..5)
            hydrogen_ladder: list[dict[str, str]] = []
            for n_int in (1, 2, 3, 4, 5):
                e3_m = -ryd_eV_m / mp.mpf(n_int * n_int)
                e3_a = -ryd_eV_a / arb(n_int * n_int)
                denom2_m = (mp.mpf(n_int) - mp.mpf(1) / mp.mpf(2)) ** 2
                denom2_a = (arb(n_int) - arb(1) / arb(2)) ** 2
                e2_m = -ryd_eV_m / denom2_m
                e2_a = -ryd_eV_a / denom2_a
                record(f"H_3D_E_n{n_int}_eV", e3_m, e3_a)
                record(f"H_2D_proj_E_n{n_int}_eV", e2_m, e2_a)
                hydrogen_ladder.append(
                    {
                        "n": str(n_int),
                        "E_3D_eV_15dps": fmt_mp(e3_m, 15),
                        "capacity_3D_2n2": str(2 * n_int * n_int),
                        "E_2D_proj_1overr_eV_15dps": fmt_mp(e2_m, 15),
                        "capacity_2D_proj": str(2 * (2 * n_int - 1)),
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

            # -----------------------------------------------------------------
            # Post-Derivation Diagnostic Comparison vs CODATA 2022 (NO gates!)
            # -----------------------------------------------------------------
            c_ryd = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata_2022_targets"]["Rydberg_inf_eV"])
            c_a0 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata_2022_targets"]["Bohr_radius_fm"])
            ryd_rel_ppb = ((ryd_eV_m - c_ryd) / c_ryd) * mp.mpf(10**9)
            a0_rel_ppb = ((a0_fm_m - c_a0) / c_a0) * mp.mpf(10**9)

            payload: dict[str, Any] = {
                "policy_and_governance": {
                    "selected": "none",
                    "fitted_parameters": 0,
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "q0_anchor": "proton",
                    "lean_companion": "QOU.Foundations.GeneralTowerQuantumAtomsFallToCenterAndShellCapacityBridge",
                    "pillar": "General Tower Pillar T7",
                },
                "sympy_stage_t2_certifications": sym_res,
                "pillar1_general_tower_d1_to_d6_quantum_atoms": {
                    "unique_stable_ionizable_dimension": "3",
                    "swave_zero_centrifugal_dimensions": ["1", "3"],
                    "tower_table_d1_to_d6": tower_rows,
                },
                "pillar2_qou_zero_fit_hydrogen_and_shell_capacities": {
                    "Rydberg_3D_inf_QOU_eV_85dps": fmt_mp(ryd_eV_m),
                    "Bohr_radius_3D_QOU_fm_85dps": fmt_mp(a0_fm_m),
                    "Rydberg_2D_projected_1overr_eV_85dps": fmt_mp(ryd_2d_proj_eV_m),
                    "d4_critical_Z_threshold_85dps": fmt_mp(z_crit_d4_m),
                    "d4_alpha_over_Hardy_crit_85dps": fmt_mp(alpha_over_hardy4_m),
                    "hydrogen_3D_vs_2D_projected_ladder": hydrogen_ladder,
                    "so_d_spherical_harmonics": sym_res["so_d_spherical_harmonic_degeneracies_l0_to_6"],
                    "harmonic_oscillator_closed_shells": sym_res["harmonic_oscillator_spin_half_closed_shells"],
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
                    "diagnostic_Rydberg_3D_rel_vs_CODATA2022_ppb_15dps": fmt_mp(ryd_rel_ppb, 15),
                    "diagnostic_Bohr_radius_3D_rel_vs_CODATA2022_ppb_15dps": fmt_mp(a0_rel_ppb, 15),
                },
            }

            print(
                f"[OK] SymPy defects: {sym_res['total_defects']} | Certified quantities: {len(certified_pairs)}"
            )
            print(
                f"[OK] Dual-engine max_rel_diff = {fmt_mp(max_rel_diff, 10)} ({max_rel_diff_name}), "
                f"max_arb_rad = {fmt_mp(max_arb_rad, 10)} ({max_arb_rad_name})"
            )
            print(
                f"[3D H] Rydberg = {fmt_mp(ryd_eV_m, 15)} eV ({fmt_mp(ryd_rel_ppb, 6)} ppb vs CODATA), "
                f"a_0 = {fmt_mp(a0_fm_m, 12)} fm ({fmt_mp(a0_rel_ppb, 6)} ppb vs CODATA)"
            )
            print(
                f"[4D]   Z_crit = {fmt_mp(z_crit_d4_m, 10)} (alpha/C_Hardy = {fmt_mp(alpha_over_hardy4_m, 8)} < 1 => 0 bound states!)"
            )
            print(
                f"[Shells] 3D H: {sym_res['hydrogen_3d_2n2_shells']} | "
                f"2D HO: {sym_res['harmonic_oscillator_spin_half_closed_shells']['d2_spin_half_HO_magic']} | "
                f"3D HO: {sym_res['harmonic_oscillator_spin_half_closed_shells']['d3_spin_half_HO_magic']} | "
                f"4D HO: {sym_res['harmonic_oscillator_spin_half_closed_shells']['d4_spin_half_HO_magic']}"
            )

            wb = WitnessBuilder(
                "general-tower-t7-quantum-atoms-shell-capacity",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            )
            wb.add_assertion(
                name="sympy_exact_general_tower_t7_zero_defects",
                computed=str(sym_res["total_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of centrifugal barrier, Hardy constant, scaling collapse, SO(d) harmonics, and shell capacities",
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
                            "selected = none); QOU Form-C alpha(0) and m_e enter the d=3 Rydberg/Bohr "
                            "and d=4 critical-coupling evaluations."
                        ),
                    }
                )
                print(f"[WITNESS] Wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
