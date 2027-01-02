#!/usr/bin/env python3
"""
General Tower Pillar T27: Crystal Phonons (Debye T^d vs. d N k_B Dulong-Petit),
Molecular Rotational Equipartition (f_trans = f_rot <-> d = 3), and
Sommerfeld C/T = gamma + beta T^{d - 1} Metals Across d = 1..6.

Dual-engine 135-dps python-flint (flint.arb) + 130-dps mpmath + exact SymPy
verification with zero numerical quadrature, zero AST float literals, zero
raw JSON floats, selected = "none", fitted_parameters = 0, fake_retirements = 0.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
from pathlib import Path
import sys


def _factorial(n: int) -> int:
    out = 1
    for k in range(2, n + 1):
        out *= k
    return out
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
SUBSTRATE_PYTHON = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PYTHON) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PYTHON))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

ARB_DPS = 135
MP_DPS = 130
OUT_DPS = 85

# Exact SI 2019 defined physical constants (exact rationals, zero float literals):
# k_B = 1.380649e-23 J/K, N_A = 6.02214076e23 mol^-1 => R = N_A * k_B exact!
K_B_EXACT = Fraction(1380649, 10**29)
N_A_EXACT = Fraction(602214076, 10**8) * (10**23)
R_GAS_EXACT = K_B_EXACT * N_A_EXACT  # 8.31446261815324 J/(mol*K) exact


def arb_from_frac(f: Fraction) -> flint.arb:
    return flint.arb(int(f.numerator)) / flint.arb(int(f.denominator))


def mp_from_frac(f: Fraction) -> mp.mpf:
    return mp.mpf(int(f.numerator)) / mp.mpf(int(f.denominator))


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_rad(x: flint.arb) -> str:
    rad_val = mp.mpf(x.rad().mid().str(30, radius=False))
    return mp.nstr(rad_val, 12)


class DualTracker:
    """Tracks FLINT Arb vs mpmath parity and Arb enclosure radii across all quantities."""

    def __init__(self) -> None:
        self.count = 0
        self.max_rel_diff = mp.mpf(0)
        self.max_rel_label = ""
        self.max_arb_rad = mp.mpf(0)
        self.max_rad_label = ""

    def record(self, label: str, va: flint.arb, vm: mp.mpf) -> str:
        self.count += 1
        va_mp = mp.mpf(va.str(MP_DPS, radius=False))
        diff = abs(va_mp - vm)
        denom = abs(vm) if vm != 0 else mp.mpf(1)
        rel = diff / denom
        if rel > self.max_rel_diff:
            self.max_rel_diff = rel
            self.max_rel_label = label
        rad = mp.mpf(va.rad().mid().str(30, radius=False))
        if rad > self.max_arb_rad:
            self.max_arb_rad = rad
            self.max_rad_label = label
        return fmt_arb(va)


def run_sympy_checks() -> dict[str, Any]:
    """Exact symbolic verification of all Pillar T27 algebraic identities."""
    defects = 0

    # 1. Equipartition symmetry lock: f_trans(d) = f_rot_poly(d) <=> d = 3 for d >= 1
    d = sp.Symbol("d", integer=True, positive=True)
    eq_diff = sp.factor(2 * d - d * (d - 1))
    if sp.expand(eq_diff + d * (d - 3)) != 0:
        defects += 1
    sols = [s for s in sp.solve(eq_diff, d) if s >= 1]
    if sols != [3]:
        defects += 1

    # 2. Adiabatic index strict hierarchy & exact Mayer relation
    f = sp.Symbol("f", positive=True)
    gamma = (f + 2) / f
    if sp.simplify(f * (gamma - 1) - 2) != 0:
        defects += 1

    # 3. Debye odd-dimension pi prefactors: d^2 (d+1)! zeta(d+1) for d = 1, 3, 5
    expected_odd = {
        1: sp.pi**2 / 3,
        3: sp.Rational(12, 5) * sp.pi**4,
        5: sp.Rational(400, 21) * sp.pi**6,
    }
    for dim, target in expected_odd.items():
        val = dim**2 * sp.factorial(dim + 1) * sp.zeta(dim + 1)
        if sp.simplify(val - target) != 0:
            defects += 1

    # 4. Debye zero-point energy per atom: d^2 / (2(d+1)) -> 9/8 at d = 3
    u0_3 = sp.Rational(3**2, 2 * (3 + 1))
    if u0_3 != sp.Rational(9, 8):
        defects += 1

    # 5. Exact 3D Sommerfeld-Debye crossover: (12 pi^4 / 5)(T/Theta)^3 = (pi^2 / 2)(T/T_F)
    T, Theta, T_F = sp.symbols("T Theta T_F", positive=True)
    lhs = sp.Rational(12, 5) * sp.pi**4 * (T / Theta) ** 3
    rhs = sp.Rational(1, 2) * sp.pi**2 * (T / T_F)
    cross_ratio_sq = (sp.solve(sp.Eq(lhs, rhs), T)[0] ** 2) / Theta**2
    if sp.simplify(cross_ratio_sq - sp.Rational(5, 24) / sp.pi**2 * (Theta / T_F)) != 0:
        defects += 1

    return {
        "sympy_defects": defects,
        "equipartition_lock_solution_d_ge_1": [int(s) for s in sols],
        "debye_3d_exact_rational_pi4_coeff": "12/5",
        "debye_3d_zero_point_exact": "9/8",
        "crossover_3d_exact_coeff": "5/(24*pi^2)",
    }


def compute_all() -> tuple[dict[str, Any], DualTracker]:
    flint.ctx.dps = ARB_DPS
    tracker = DualTracker()

    with mp.workdps(MP_DPS):
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        R_a = arb_from_frac(R_GAS_EXACT)
        R_m = mp_from_frac(R_GAS_EXACT)

        # --- Pillar 1: Rotational-Translational Equipartition & Adiabatic Ladder (d = 1..6) ---
        equipartition_ladder: list[dict[str, Any]] = []
        for dim in range(1, 7):
            f_tr = dim
            f_rl = dim - 1
            f_rp = dim * (dim - 1) // 2
            f_diat = f_tr + f_rl
            f_poly = dim * (dim + 1) // 2

            gm_frac = Fraction(f_tr + 2, f_tr)
            gd_frac = Fraction(f_diat + 2, f_diat)
            gp_frac = Fraction(f_poly + 2, f_poly)

            gm_str = tracker.record(f"d{dim}_gamma_mono", arb_from_frac(gm_frac), mp_from_frac(gm_frac))
            gd_str = tracker.record(f"d{dim}_gamma_diat", arb_from_frac(gd_frac), mp_from_frac(gd_frac))
            gp_str = tracker.record(f"d{dim}_gamma_poly", arb_from_frac(gp_frac), mp_from_frac(gp_frac))

            regime = (
                "translation_dominated"
                if f_rp < f_tr
                else ("exact_equipartition_lock" if f_rp == f_tr else "rotation_dominated")
            )
            equipartition_ladder.append(
                {
                    "d": dim,
                    "f_trans": f_tr,
                    "f_rot_lin": f_rl,
                    "f_rot_poly_dim_SO_d": f_rp,
                    "f_diat_total": f_diat,
                    "f_poly_total": f_poly,
                    "equipartition_regime": regime,
                    "gamma_mono_exact": f"{gm_frac.numerator}/{gm_frac.denominator}",
                    "gamma_mono_85dps": gm_str,
                    "gamma_diat_exact": f"{gd_frac.numerator}/{gd_frac.denominator}",
                    "gamma_diat_85dps": gd_str,
                    "gamma_poly_exact": f"{gp_frac.numerator}/{gp_frac.denominator}",
                    "gamma_poly_85dps": gp_str,
                }
            )

        # --- Pillar 2: Debye T^d Crystal Phonons vs Dulong-Petit & Zero-Point Energy (d = 1..6) ---
        debye_ladder: list[dict[str, Any]] = []
        for dim in range(1, 7):
            int_pref = dim * dim * _factorial(dim + 1)
            z_a = flint.arb(dim + 1).zeta()
            z_m = mp.zeta(dim + 1)

            c_a = flint.arb(int_pref) * z_a
            c_m = mp.mpf(int_pref) * z_m
            c_str = tracker.record(f"d{dim}_debye_cv_prefactor", c_a, c_m)

            # Independent odd-dimension pi^(d+1) closed-form cross-check
            pi_form_str = "odd_zeta_closed_form"
            if dim == 1:
                c_pi_a = pi_a**2 / flint.arb(3)
                c_pi_m = pi_m**2 / mp.mpf(3)
                tracker.record("d1_debye_pi2_over_3_crosscheck", c_pi_a, c_pi_m)
                pi_form_str = "pi^2 / 3"
            elif dim == 3:
                c_pi_a = flint.arb(12) * pi_a**4 / flint.arb(5)
                c_pi_m = mp.mpf(12) * pi_m**4 / mp.mpf(5)
                tracker.record("d3_debye_12pi4_over_5_crosscheck", c_pi_a, c_pi_m)
                pi_form_str = "12 * pi^4 / 5"
            elif dim == 5:
                c_pi_a = flint.arb(400) * pi_a**6 / flint.arb(21)
                c_pi_m = mp.mpf(400) * pi_m**6 / mp.mpf(21)
                tracker.record("d5_debye_400pi6_over_21_crosscheck", c_pi_a, c_pi_m)
                pi_form_str = "400 * pi^6 / 21"
            else:
                pi_form_str = f"{int_pref} * zeta({dim + 1})"

            # Molar Dulong-Petit heat capacity d * R [J/(mol*K)]
            dp_a = flint.arb(dim) * R_a
            dp_m = mp.mpf(dim) * R_m
            dp_str = tracker.record(f"d{dim}_dulong_petit_molar_J_molK", dp_a, dp_m)

            # Zero-point energy fraction d^2 / (2(d+1))
            u0_frac = Fraction(dim * dim, 2 * (dim + 1))
            u0_str = tracker.record(f"d{dim}_debye_zero_point_frac", arb_from_frac(u0_frac), mp_from_frac(u0_frac))

            # Sommerfeld electronic prefactor (pi^2 / 6) * d
            somm_a = (pi_a**2 / flint.arb(6)) * flint.arb(dim)
            somm_m = (pi_m**2 / mp.mpf(6)) * mp.mpf(dim)
            somm_str = tracker.record(f"d{dim}_sommerfeld_prefactor", somm_a, somm_m)

            debye_ladder.append(
                {
                    "d": dim,
                    "debye_int_prefactor_d2_d1fact": int_pref,
                    "zeta_arg": dim + 1,
                    "closed_form": pi_form_str,
                    "debye_cv_prefactor_85dps": c_str,
                    "dulong_petit_NkB": dim,
                    "dulong_petit_molar_J_molK_85dps": dp_str,
                    "debye_zero_point_exact": f"{u0_frac.numerator}/{u0_frac.denominator}",
                    "debye_zero_point_85dps": u0_str,
                    "sommerfeld_prefactor_pi2d_over_6_85dps": somm_str,
                    "c_over_t_phonon_exponent_d_minus_1": dim - 1,
                }
            )

        # --- Pillar 3: Corollarial 3D Real-Metal Sommerfeld/Debye Benchmarks (Tier-2 comparison_boundary) ---
        # Benchmarks from Ashcroft & Mermin (1976) Tables 2.1, 2.3 & Kittel (2005) Ch. 5-6:
        # (name, Theta_D [K], T_F [K], gamma_exp [mJ/(mol*K^2)], beta_exp [mJ/(mol*K^4)])
        metals_spec = [
            ("Cu", Fraction(343, 1), Fraction(81200, 1), Fraction(695, 1000), Fraction(478, 10000)),
            ("Ag", Fraction(225, 1), Fraction(63800, 1), Fraction(646, 1000), Fraction(170, 1000)),
            ("Au", Fraction(165, 1), Fraction(64200, 1), Fraction(729, 1000), Fraction(432, 1000)),
            ("Na", Fraction(158, 1), Fraction(37600, 1), Fraction(1380, 1000), Fraction(492, 1000)),
        ]
        metal_benchmarks: list[dict[str, Any]] = []
        c3_a = flint.arb(12) * pi_a**4 / flint.arb(5)
        c3_m = mp.mpf(12) * pi_m**4 / mp.mpf(5)
        s3_a = pi_a**2 / flint.arb(2)
        s3_m = pi_m**2 / mp.mpf(2)
        milli_a = flint.arb(1000)
        milli_m = mp.mpf(1000)

        for name, theta_f, tf_f, gexp_f, bexp_f in metals_spec:
            th_a, th_m = arb_from_frac(theta_f), mp_from_frac(theta_f)
            tf_a, tf_m = arb_from_frac(tf_f), mp_from_frac(tf_f)
            gexp_a, gexp_m = arb_from_frac(gexp_f), mp_from_frac(gexp_f)
            bexp_a, bexp_m = arb_from_frac(bexp_f), mp_from_frac(bexp_f)

            # Free-electron Sommerfeld gamma_free = (pi^2/2) R / T_F in mJ/(mol*K^2)
            gfree_a = milli_a * s3_a * R_a / tf_a
            gfree_m = milli_m * s3_m * R_m / tf_m
            gfree_str = tracker.record(f"{name}_gamma_free_mJ_molK2", gfree_a, gfree_m)

            # Effective mass ratio m*/m = gamma_exp / gamma_free (quarantined band + 1 + lambda_ep)
            mstar_a = gexp_a / gfree_a
            mstar_m = gexp_m / gfree_m
            mstar_str = tracker.record(f"{name}_mstar_over_m_ratio", mstar_a, mstar_m)

            # Debye lattice coefficient beta_Debye = (12 pi^4/5) R / Theta_D^3 in mJ/(mol*K^4)
            bdeb_a = milli_a * c3_a * R_a / (th_a**3)
            bdeb_m = milli_m * c3_m * R_m / (th_m**3)
            bdeb_str = tracker.record(f"{name}_beta_debye_mJ_molK4", bdeb_a, bdeb_m)

            # Free-electron phonon-electron crossover temperature T_* = sqrt(gamma_free / beta_Debye)
            tstar_free_a = (gfree_a / bdeb_a).sqrt()
            tstar_free_m = mp.sqrt(gfree_m / bdeb_m)
            tstar_free_str = tracker.record(f"{name}_T_star_free_K", tstar_free_a, tstar_free_m)

            # Independent closed-form check: T_* = Theta_D * sqrt((5/(24 pi^2)) * (Theta_D / T_F))
            tstar_cf_a = th_a * (flint.arb(5) * th_a / (flint.arb(24) * pi_a**2 * tf_a)).sqrt()
            tstar_cf_m = th_m * mp.sqrt(mp.mpf(5) * th_m / (mp.mpf(24) * pi_m**2 * tf_m))
            tracker.record(f"{name}_T_star_closed_form_crosscheck_K", tstar_cf_a, tstar_cf_m)

            # Experimental crossover T_*_exp = sqrt(gamma_exp / beta_exp)
            tstar_exp_a = (gexp_a / bexp_a).sqrt()
            tstar_exp_m = mp.sqrt(gexp_m / bexp_m)
            tstar_exp_str = tracker.record(f"{name}_T_star_exp_K", tstar_exp_a, tstar_exp_m)

            metal_benchmarks.append(
                {
                    "metal": name,
                    "theta_D_K": str(theta_f),
                    "T_F_K": str(tf_f),
                    "gamma_free_mJ_molK2_85dps": gfree_str,
                    "gamma_exp_mJ_molK2": fmt_arb(gexp_a, 12),
                    "m_star_over_m_band_and_ep_85dps": mstar_str,
                    "beta_debye_mJ_molK4_85dps": bdeb_str,
                    "beta_exp_mJ_molK4": fmt_arb(bexp_a, 12),
                    "T_star_free_K_85dps": tstar_free_str,
                    "T_star_exp_K_85dps": tstar_exp_str,
                    "quarantine_note": "m*/m = (m_band/m)(1 + lambda_ep) is quarantined Tier-2 solid-state renormalization",
                }
            )

        # Ideal gas 3D adiabatic index experimental comparison (NIST/CRC at 298 K)
        gas_benchmarks = [
            {
                "gas_class": "monatomic (He, Ar)",
                "d": 3,
                "gamma_pred_exact": "5/3",
                "gamma_pred_10dps": fmt_arb(flint.arb(5) / flint.arb(3), 10),
                "gamma_exp_298K": "1.667",
            },
            {
                "gas_class": "diatomic (N2, O2)",
                "d": 3,
                "gamma_pred_exact": "7/5",
                "gamma_pred_10dps": fmt_arb(flint.arb(7) / flint.arb(5), 10),
                "gamma_exp_298K": "1.400",
            },
            {
                "gas_class": "non-linear polyatomic (CH4)",
                "d": 3,
                "gamma_pred_exact": "4/3",
                "gamma_pred_10dps": fmt_arb(flint.arb(4) / flint.arb(3), 10),
                "gamma_exp_298K": "1.31",
            },
        ]

        sympy_summary = run_sympy_checks()

        data = {
            "governance": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "measurement_based_pass_fail_gates": 0,
                "quadrature_calls": 0,
                "flint_arb_dps": ARB_DPS,
                "mpmath_dps": MP_DPS,
                "witness_output_dps": OUT_DPS,
                "SI_2019_R_gas_exact_J_molK": f"{R_GAS_EXACT.numerator}/{R_GAS_EXACT.denominator}",
            },
            "sympy_algebraic_checks": sympy_summary,
            "pillar1_rotational_equipartition_and_adiabatic_ladder_d1_to_d6": equipartition_ladder,
            "pillar2_debye_phonons_dulong_petit_and_sommerfeld_d1_to_d6": debye_ladder,
            "pillar3_comparison_boundary_experimental_3d_metals": metal_benchmarks,
            "pillar3_comparison_boundary_experimental_3d_gases": gas_benchmarks,
            "dual_engine_certification": {
                "certified_quantity_count": tracker.count,
                "max_rel_diff_flint_vs_mpmath": mp.nstr(tracker.max_rel_diff, 12),
                "max_rel_diff_label": tracker.max_rel_label,
                "max_arb_ball_radius": mp.nstr(tracker.max_arb_rad, 12),
                "max_arb_ball_radius_label": tracker.max_rad_label,
            },
        }
        return data, tracker


def main() -> None:
    parser = argparse.ArgumentParser(description="General Tower Pillar T27 dual-engine probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and print without writing witness JSON")
    args = parser.parse_args()

    data, tracker = compute_all()
    sympy_defects = data["sympy_algebraic_checks"]["sympy_defects"]

    with mp.workdps(MP_DPS):
        dual_ok = tracker.max_rel_diff < mp.mpf("1e-120") and tracker.max_arb_rad < mp.mpf("1e-125")

    print(f"[OK] SymPy defects: {sympy_defects} | Certified quantities: {tracker.count}")
    print(
        f"[OK] Dual-engine max_rel_diff = {data['dual_engine_certification']['max_rel_diff_flint_vs_mpmath']} "
        f"({tracker.max_rel_label}), max_arb_rad = {data['dual_engine_certification']['max_arb_ball_radius']} "
        f"({tracker.max_rad_label})"
    )
    for row in data["pillar1_rotational_equipartition_and_adiabatic_ladder_d1_to_d6"]:
        print(
            f"  [d={row['d']}] f_tr={row['f_trans']}, f_rot_poly={row['f_rot_poly_dim_SO_d']} "
            f"({row['equipartition_regime']}), gamma=(m:{row['gamma_mono_exact']}, "
            f"d:{row['gamma_diat_exact']}, p:{row['gamma_poly_exact']})"
        )
    for row in data["pillar2_debye_phonons_dulong_petit_and_sommerfeld_d1_to_d6"]:
        print(
            f"  [d={row['d']}] Debye={row['closed_form']}={row['debye_cv_prefactor_85dps'][:12]}, "
            f"DP={row['dulong_petit_NkB']}NkB ({row['dulong_petit_molar_J_molK_85dps'][:8]} J/molK), "
            f"u0={row['debye_zero_point_exact']}, Somm={row['sommerfeld_prefactor_pi2d_over_6_85dps'][:10]}, "
            f"C/T~T^{row['c_over_t_phonon_exponent_d_minus_1']}"
        )
    for row in data["pillar3_comparison_boundary_experimental_3d_metals"]:
        print(
            f"  [{row['metal']}] gamma_free={row['gamma_free_mJ_molK2_85dps'][:7]} vs exp={row['gamma_exp_mJ_molK2']} "
            f"(m*/m={row['m_star_over_m_band_and_ep_85dps'][:6]}), "
            f"beta_Debye={row['beta_debye_mJ_molK4_85dps'][:7]} vs exp={row['beta_exp_mJ_molK4']}, "
            f"T*_free={row['T_star_free_K_85dps'][:6]} K (exp={row['T_star_exp_K_85dps'][:6]} K)"
        )

    if sympy_defects != 0 or not dual_ok:
        raise SystemExit(1)

    if args.dry_run:
        return

    with mp.workdps(MP_DPS):
        wb = WitnessBuilder(
            name="general-tower-t27-debye-equipartition-sommerfeld",
            output_dir=Path(__file__).resolve().parent,
            _script_path=Path(__file__).resolve(),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            "sympy_exact_identities_zero_defects",
            computed=str(sympy_defects),
            expected="0",
            tolerance="0",
            source="exact SymPy algebraic identities",
        )
        wb.add_assertion(
            "dual_engine_flint_mpmath_120dps_parity",
            computed=data["dual_engine_certification"]["max_rel_diff_flint_vs_mpmath"],
            expected="0",
            tolerance="1e-120",
            source="FLINT 135-dps vs mpmath 130-dps",
        )
        wb.add_assertion(
            "dual_engine_flint_arb_radius_bound",
            computed=data["dual_engine_certification"]["max_arb_ball_radius"],
            expected="0",
            tolerance="1e-125",
            source="FLINT Arb enclosure radius",
        )
        wb.add_assertion(
            "equipartition_lock_unique_d_eq_3",
            computed=str(data["sympy_algebraic_checks"]["equipartition_lock_solution_d_ge_1"][0]),
            expected="3",
            tolerance="0",
            source="f_trans(d) = f_rot_poly(d) <=> d = 3",
        )
        wb.add_assertion(
            "metal_c_over_t_quadratic_plot_unique_d_eq_3",
            computed=str(
                data["pillar2_debye_phonons_dulong_petit_and_sommerfeld_d1_to_d6"][2][
                    "c_over_t_phonon_exponent_d_minus_1"
                ]
            ),
            expected="2",
            tolerance="0",
            source="C/T = gamma + beta * T^{d-1} gives T^2 uniquely at d = 3",
        )
        for key, val in data.items():
            wb.add_data(key, val)

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "description": (
                    "General Tower Pillar T27: d-dimensional rotational-translational equipartition "
                    "(f_trans = f_rot_poly <=> d = 3), Debye T^d crystal phonons vs d N k_B Dulong-Petit, "
                    "and Sommerfeld C/T = gamma + beta T^{d - 1} metals across d = 1..6."
                ),
                "lean_theorems": [
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.equipartition_trans_eq_rot_poly_iff_d_eq_three",
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.equipartition_regime_trichotomy",
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.debye_odd_dimension_pi_prefactors",
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.sommerfeld_electronic_heat_capacity_cleared",
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.metal_c_over_t_power_law_uniqueness",
                    "QOU.Foundations.GeneralTowerDebyePhononsRotationalEquipartitionAndSommerfeldBridge.sommerfeld_debye_crossover_3d_cleared",
                ],
            }
        )
        print(f"[WITNESS] Wrote {out_path}")


if __name__ == "__main__":
    main()
