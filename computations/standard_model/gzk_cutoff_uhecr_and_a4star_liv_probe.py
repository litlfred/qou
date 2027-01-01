#!/usr/bin/env python3
"""Dual-engine (120-dps FLINT + mpmath + exact SymPy) zero-fit witness for:
Ultra-High-Energy Cosmic-Ray GZK Cutoff (p + gamma_CMB -> Delta(1232) -> N + pi),
Exact Universal O(E^4 / M_Pl^2) LIV Threshold Destruction, & Pierre Auger / Telescope Array
Bounds on 4D A_4^* Continuum Protection.

Strict epistemic discipline:
- selected = "none", fitted_parameters = 0, fake_retirements = 0
- F26 (G_N / M_Pl) explicitly OPEN
- Zero numerical quadrature calls; zero raw JSON floats
- External empirical benchmarks isolated in comparison_boundary_experimental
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

OUT_NAME = "gzk-cutoff-uhecr-and-a4star-liv.witness.json"
DPS_WORK = 120
PREC_BITS = 400
DPS_OUT = 85
ctx.prec = PREC_BITS


def arb_str(val: arb, dps: int = DPS_OUT) -> str:
    return val.str(dps, radius=False)


def mp_str(val: mp.mpf, dps: int = DPS_OUT) -> str:
    with mp.workdps(DPS_WORK):
        return mp.nstr(val, dps)


def rel_diff_str(a: arb, b: mp.mpf) -> str:
    with mp.workdps(DPS_WORK):
        a_mp = mp.mpf(arb_str(a, DPS_WORK))
        diff = abs(a_mp - b)
        denom = max(abs(a_mp), abs(b), mp.mpf(1))
        return mp.nstr(diff / denom, 12)


def verify_stage_t2_sympy() -> dict[str, object]:
    """Exact symbolic verification of all Stage-T2 GZK and quartic LIV identities."""
    m_p, m_pi, m_D, x, u, v = sp.symbols("m_p m_pi m_D x u v")
    rhs_pi = m_pi * (2 * m_p + m_pi)
    rhs_D = (m_D - m_p) * (m_D + m_p)

    checks = {
        "mandelstam_pion_threshold_exact": sp.expand((m_p + m_pi) ** 2 - m_p**2 - rhs_pi)
        == 0,
        "mandelstam_delta_threshold_exact": sp.expand(m_D**2 - m_p**2 - rhs_D) == 0,
        "delta_minus_pion_factorization_exact": sp.expand(
            (rhs_D - rhs_pi) - (m_D - (m_p + m_pi)) * (m_D + (m_p + m_pi))
        )
        == 0,
        "collinear_mass_shell_minimum_exact": sp.expand(
            m_p**2 * x**2
            + m_pi**2 * (1 - x)
            - x * (1 - x) * rhs_pi
            - ((m_p + m_pi) * x - m_pi) ** 2
        )
        == 0,
        "universal_quartic_liv_noncancellation_exact": sp.expand(
            (1 - (1 - x) ** 3 - x**3) - 3 * x * (1 - x)
        )
        == 0,
        "am_gm_quartic_polynomial_exact": sp.expand(
            (27 * (u + v) ** 4 - 256 * u * v**3)
            - (3 * u - v) ** 2 * (3 * u**2 + 14 * u * v + 27 * v**2)
        )
        == 0,
    }
    return {
        "all_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath computation of GZK thresholds, Planck lever, and LIV bounds."""
    # Exact SI CODATA constants (2018/2022 exact definitions + G_N)
    c_s = "299792458"
    h_s = "6.62607015e-34"
    e_s = "1.602176634e-19"
    kB_s = "1.380649e-23"
    GN_s = "6.67430e-11"

    # CMB temperature (Fixsen 2009) & hadron masses (PDG 2024 + QOU #21818 Delta(1232) arm)
    T_CMB_s = "2.72548"
    m_p_eV_s = "938272088.16"
    m_n_eV_s = "939565420.52"
    m_pi0_eV_s = "134976800"
    m_pip_eV_s = "139570390"
    m_D_PDG_eV_s = "1232000000"
    m_D_QOU_eV_s = "1232900000"  # QOU #21818 B7/B9 tripole (+0.073% vs PDG)

    # Naive 4D A_4^* spatial-lattice O(k^4) coefficient from #21897 (3 S_1 + S_2 stencil: 1/12)
    alpha_lat_num, alpha_lat_den = 1, 12

    # UHECR energy landmarks (eV)
    uhecr_landmarks = [
        ("Pierre_Auger_E_half_suppression", "5.3e19"),
        ("Telescope_Array_Amaterasu_2023", "2.44e20"),
        ("Flys_Eye_OMG_1991", "3.2e20"),
    ]

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_s)
    hbar_f = arb(h_s) / (arb(2) * pi_f)
    e_f = arb(e_s)
    kB_f = arb(kB_s)
    GN_f = arb(GN_s)

    # M_Pl in eV: sqrt(hbar * c / G_N) * c^2 / e
    M_Pl_kg_f = (hbar_f * c_f / GN_f).sqrt()
    M_Pl_eV_f = M_Pl_kg_f * c_f * c_f / e_f
    M_Pl_red_eV_f = M_Pl_eV_f / (arb(8) * pi_f).sqrt()

    T_CMB_f = arb(T_CMB_s)
    kBT_eV_f = kB_f * T_CMB_f / e_f
    zeta3_f = arb(3).zeta()
    mean_factor_f = (pi_f**4) / (arb(30) * zeta3_f)
    eps_mean_f = mean_factor_f * kBT_eV_f

    m_p_f = arb(m_p_eV_s)
    m_n_f = arb(m_n_eV_s)
    m_pi0_f = arb(m_pi0_eV_s)
    m_pip_f = arb(m_pip_eV_s)
    m_D_PDG_f = arb(m_D_PDG_eV_s)
    m_D_QOU_f = arb(m_D_QOU_eV_s)

    A_pi0_f = m_pi0_f * (arb(2) * m_p_f + m_pi0_f)
    A_pip_f = (m_n_f + m_pip_f) * (m_n_f + m_pip_f) - m_p_f * m_p_f
    A_D_PDG_f = (m_D_PDG_f - m_p_f) * (m_D_PDG_f + m_p_f)
    A_D_QOU_f = (m_D_QOU_f - m_p_f) * (m_D_QOU_f + m_p_f)

    # Optimal collinear pion momentum fraction x_* = m_pi0 / (m_p + m_pi0)
    x_star_f = m_pi0_f / (m_p_f + m_pi0_f)
    B_univ_f = arb(3) * x_star_f * (arb(1) - x_star_f)

    # Ankle crossover energy E_* = sqrt(m_p * M_Pl)
    E_ankle_Pl_f = (m_p_f * M_Pl_eV_f).sqrt()
    E_ankle_red_f = (m_p_f * M_Pl_red_eV_f).sqrt()

    cmb_slices_f = [
        ("mean_CMB_2p701_kBT", eps_mean_f),
        ("wien_tail_4_kBT", arb(4) * kBT_eV_f),
        ("wien_tail_6_kBT", arb(6) * kBT_eV_f),
        ("wien_tail_10_kBT", arb(10) * kBT_eV_f),
    ]

    gzk_census_f: dict[str, dict[str, arb]] = {}
    for label, eps_f in cmb_slices_f:
        E_pi0_f = A_pi0_f / (arb(4) * eps_f)
        E_pip_f = A_pip_f / (arb(4) * eps_f)
        E_D_PDG_f = A_D_PDG_f / (arb(4) * eps_f)
        E_D_QOU_f = A_D_QOU_f / (arb(4) * eps_f)
        # Exact critical universal subluminal quartic LIV coupling:
        # 27 * (4 eps)^4 = 256 * (B_univ * xi_crit / M_Pl^2) * A_pi0^3
        # => xi_crit = 27 * eps^4 * M_Pl^2 / (B_univ * A_pi0^3)
        xi_crit_Pl_f = (
            arb(27) * (eps_f**4) * (M_Pl_eV_f * M_Pl_eV_f) / (B_univ_f * (A_pi0_f**3))
        )
        xi_crit_red_f = (
            arb(27)
            * (eps_f**4)
            * (M_Pl_red_eV_f * M_Pl_red_eV_f)
            / (B_univ_f * (A_pi0_f**3))
        )
        alpha_lat_f = arb(alpha_lat_num) / arb(alpha_lat_den)
        naive_a4star_exclusion_ratio_f = alpha_lat_f / xi_crit_Pl_f
        gzk_census_f[label] = {
            "eps_gamma_eV": eps_f,
            "E_th_p_pi0_eV": E_pi0_f,
            "E_th_n_pip_eV": E_pip_f,
            "E_th_Delta_PDG_eV": E_D_PDG_f,
            "E_th_Delta_QOU_21818_eV": E_D_QOU_f,
            "delta_QOU_vs_PDG_rel_shift": (E_D_QOU_f - E_D_PDG_f) / E_D_PDG_f,
            "xi_crit_universal_M_Pl": xi_crit_Pl_f,
            "xi_crit_universal_M_Pl_red": xi_crit_red_f,
            "naive_A4star_alpha1over12_over_xi_crit_M_Pl": naive_a4star_exclusion_ratio_f,
        }

    # Planck-sensitivity lever census L_Pl(E) = E^4 / (m_p^2 * M_Pl^2)
    lever_census_f: dict[str, dict[str, arb]] = {}
    all_energies_f = [
        ("ankle_crossover_sqrt_mp_MPl", E_ankle_Pl_f),
        ("GZK_mean_CMB_p_pi0_onset", gzk_census_f["mean_CMB_2p701_kBT"]["E_th_p_pi0_eV"]),
    ] + [(nm, arb(es)) for nm, es in uhecr_landmarks]

    for nm, E_f in all_energies_f:
        L_Pl_f = (E_f**4) / ((m_p_f * m_p_f) * (M_Pl_eV_f * M_Pl_eV_f))
        L_red_f = (E_f**4) / ((m_p_f * m_p_f) * (M_Pl_red_eV_f * M_Pl_red_eV_f))
        m_over_E_sq_f = (m_p_f / E_f) * (m_p_f / E_f)
        E_over_MPl_sq_f = (E_f / M_Pl_eV_f) * (E_f / M_Pl_eV_f)
        lever_census_f[nm] = {
            "E_p_eV": E_f,
            "m_p_over_E_sq": m_over_E_sq_f,
            "E_over_M_Pl_sq": E_over_MPl_sq_f,
            "planck_lever_L_Pl": L_Pl_f,
            "reduced_planck_lever_L_Pl_red": L_red_f,
        }

    # --- Engine 2: mpmath (120 dps) ---
    with mp.workdps(DPS_WORK):
        pi_m = mp.pi
        c_m = mp.mpf(c_s)
        hbar_m = mp.mpf(h_s) / (mp.mpf(2) * pi_m)
        e_m = mp.mpf(e_s)
        kB_m = mp.mpf(kB_s)
        GN_m = mp.mpf(GN_s)

        M_Pl_kg_m = mp.sqrt(hbar_m * c_m / GN_m)
        M_Pl_eV_m = M_Pl_kg_m * c_m * c_m / e_m
        M_Pl_red_eV_m = M_Pl_eV_m / mp.sqrt(mp.mpf(8) * pi_m)

        T_CMB_m = mp.mpf(T_CMB_s)
        kBT_eV_m = kB_m * T_CMB_m / e_m
        zeta3_m = mp.zeta(3)
        mean_factor_m = (pi_m**4) / (mp.mpf(30) * zeta3_m)
        eps_mean_m = mean_factor_m * kBT_eV_m

        m_p_m = mp.mpf(m_p_eV_s)
        m_n_m = mp.mpf(m_n_eV_s)
        m_pi0_m = mp.mpf(m_pi0_eV_s)
        m_pip_m = mp.mpf(m_pip_eV_s)
        m_D_PDG_m = mp.mpf(m_D_PDG_eV_s)
        m_D_QOU_m = mp.mpf(m_D_QOU_eV_s)

        A_pi0_m = m_pi0_m * (mp.mpf(2) * m_p_m + m_pi0_m)
        A_pip_m = (m_n_m + m_pip_m) ** 2 - m_p_m**2
        A_D_PDG_m = (m_D_PDG_m - m_p_m) * (m_D_PDG_m + m_p_m)
        A_D_QOU_m = (m_D_QOU_m - m_p_m) * (m_D_QOU_m + m_p_m)

        x_star_m = m_pi0_m / (m_p_m + m_pi0_m)
        B_univ_m = mp.mpf(3) * x_star_m * (mp.mpf(1) - x_star_m)

        E_ankle_Pl_m = mp.sqrt(m_p_m * M_Pl_eV_m)
        E_ankle_red_m = mp.sqrt(m_p_m * M_Pl_red_eV_m)

        cmb_slices_m = [
            ("mean_CMB_2p701_kBT", eps_mean_m),
            ("wien_tail_4_kBT", mp.mpf(4) * kBT_eV_m),
            ("wien_tail_6_kBT", mp.mpf(6) * kBT_eV_m),
            ("wien_tail_10_kBT", mp.mpf(10) * kBT_eV_m),
        ]

        gzk_census_m: dict[str, dict[str, mp.mpf]] = {}
        for label, eps_m in cmb_slices_m:
            E_pi0_m = A_pi0_m / (mp.mpf(4) * eps_m)
            E_pip_m = A_pip_m / (mp.mpf(4) * eps_m)
            E_D_PDG_m = A_D_PDG_m / (mp.mpf(4) * eps_m)
            E_D_QOU_m = A_D_QOU_m / (mp.mpf(4) * eps_m)
            xi_crit_Pl_m = (
                mp.mpf(27) * (eps_m**4) * (M_Pl_eV_m**2) / (B_univ_m * (A_pi0_m**3))
            )
            xi_crit_red_m = (
                mp.mpf(27)
                * (eps_m**4)
                * (M_Pl_red_eV_m**2)
                / (B_univ_m * (A_pi0_m**3))
            )
            alpha_lat_m = mp.mpf(alpha_lat_num) / mp.mpf(alpha_lat_den)
            gzk_census_m[label] = {
                "eps_gamma_eV": eps_m,
                "E_th_p_pi0_eV": E_pi0_m,
                "E_th_n_pip_eV": E_pip_m,
                "E_th_Delta_PDG_eV": E_D_PDG_m,
                "E_th_Delta_QOU_21818_eV": E_D_QOU_m,
                "delta_QOU_vs_PDG_rel_shift": (E_D_QOU_m - E_D_PDG_m) / E_D_PDG_m,
                "xi_crit_universal_M_Pl": xi_crit_Pl_m,
                "xi_crit_universal_M_Pl_red": xi_crit_red_m,
                "naive_A4star_alpha1over12_over_xi_crit_M_Pl": alpha_lat_m / xi_crit_Pl_m,
            }

        lever_census_m: dict[str, dict[str, mp.mpf]] = {}
        all_energies_m = [
            ("ankle_crossover_sqrt_mp_MPl", E_ankle_Pl_m),
            (
                "GZK_mean_CMB_p_pi0_onset",
                gzk_census_m["mean_CMB_2p701_kBT"]["E_th_p_pi0_eV"],
            ),
        ] + [(nm, mp.mpf(es)) for nm, es in uhecr_landmarks]

        for nm, E_m in all_energies_m:
            lever_census_m[nm] = {
                "E_p_eV": E_m,
                "m_p_over_E_sq": (m_p_m / E_m) ** 2,
                "E_over_M_Pl_sq": (E_m / M_Pl_eV_m) ** 2,
                "planck_lever_L_Pl": (E_m**4) / ((m_p_m**2) * (M_Pl_eV_m**2)),
                "reduced_planck_lever_L_Pl_red": (E_m**4)
                / ((m_p_m**2) * (M_Pl_red_eV_m**2)),
            }

        # Parity comparison across all quantities
        parity_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("M_Pl_eV", M_Pl_eV_f, M_Pl_eV_m),
            ("M_Pl_red_eV", M_Pl_red_eV_f, M_Pl_red_eV_m),
            ("kBT_CMB_eV", kBT_eV_f, kBT_eV_m),
            ("planck_mean_factor_pi4_over_30zeta3", mean_factor_f, mean_factor_m),
            ("x_star_pi0_fraction", x_star_f, x_star_m),
            ("B_univ_3x_1mx", B_univ_f, B_univ_m),
            ("E_ankle_Pl_eV", E_ankle_Pl_f, E_ankle_Pl_m),
            ("E_ankle_red_eV", E_ankle_red_f, E_ankle_red_m),
        ]
        for label in gzk_census_f:
            for k in gzk_census_f[label]:
                parity_pairs.append(
                    (f"gzk.{label}.{k}", gzk_census_f[label][k], gzk_census_m[label][k])
                )
        for nm in lever_census_f:
            for k in lever_census_f[nm]:
                parity_pairs.append(
                    (f"lever.{nm}.{k}", lever_census_f[nm][k], lever_census_m[nm][k])
                )

        max_rel = mp.mpf(0)
        worst_key = ""
        for key, fv, mv in parity_pairs:
            rd = mp.mpf(rel_diff_str(fv, mv))
            if rd > max_rel:
                max_rel = rd
                worst_key = key

        # Verify strict physical inequalities in 120-dps
        mean_sl = gzk_census_m["mean_CMB_2p701_kBT"]
        wien6_sl = gzk_census_m["wien_tail_6_kBT"]
        wien10_sl = gzk_census_m["wien_tail_10_kBT"]
        ordering_ok = bool(
            wien10_sl["E_th_p_pi0_eV"]
            < wien6_sl["E_th_p_pi0_eV"]
            < mean_sl["E_th_p_pi0_eV"]
            < mean_sl["E_th_Delta_PDG_eV"]
            < mean_sl["E_th_Delta_QOU_21818_eV"]
        )
        auger_lever_gt_5e4 = bool(
            lever_census_m["Pierre_Auger_E_half_suppression"]["planck_lever_L_Pl"]
            > mp.mpf("5e4")
        )
        amaterasu_lever_gt_2e7 = bool(
            lever_census_m["Telescope_Array_Amaterasu_2023"]["planck_lever_L_Pl"]
            > mp.mpf("2e7")
        )
        ankle_unity_err = abs(
            lever_census_m["ankle_crossover_sqrt_mp_MPl"]["planck_lever_L_Pl"]
            - mp.mpf(1)
        )
        naive_a4star_excluded_by_5_decades = bool(
            mean_sl["naive_A4star_alpha1over12_over_xi_crit_M_Pl"] > mp.mpf("1e5")
            and wien6_sl["naive_A4star_alpha1over12_over_xi_crit_M_Pl"] > mp.mpf("1e4")
        )

        # Serialize strictly as high-precision strings (ZERO raw JSON floats)
        gzk_out = {
            label: {k: arb_str(v) for k, v in d.items()}
            for label, d in gzk_census_f.items()
        }
        lever_out = {
            nm: {k: arb_str(v) for k, v in d.items()}
            for nm, d in lever_census_f.items()
        }

        payload = {
            "fundamental_scales": {
                "M_Pl_eV": arb_str(M_Pl_eV_f),
                "M_Pl_red_eV": arb_str(M_Pl_red_eV_f),
                "T_CMB_K": arb_str(T_CMB_f),
                "kBT_CMB_eV": arb_str(kBT_eV_f),
                "planck_mean_factor_pi4_over_30zeta3": arb_str(mean_factor_f),
                "eps_gamma_mean_CMB_eV": arb_str(eps_mean_f),
                "x_star_collinear_pi0_fraction": arb_str(x_star_f),
                "B_univ_quartic_liv_factor_3x_1mx": arb_str(B_univ_f),
                "E_ankle_crossover_sqrt_mp_MPl_eV": arb_str(E_ankle_Pl_f),
                "E_ankle_crossover_sqrt_mp_MPl_red_eV": arb_str(E_ankle_red_f),
            },
            "pillar1_gzk_threshold_and_critical_liv_census": gzk_out,
            "pillar2_uhecr_planck_sensitivity_lever_census": lever_out,
            "dual_engine_parity_summary": {
                "quantities_checked": len(parity_pairs),
                "max_rel_diff": mp.nstr(max_rel, 12),
                "worst_quantity": worst_key,
                "ankle_crossover_lever_unity_err": mp.nstr(ankle_unity_err, 12),
            },
        }
        meta = {
            "max_rel_diff": mp.nstr(max_rel, 12),
            "ankle_unity_err": mp.nstr(ankle_unity_err, 12),
            "ordering_ok": "1" if ordering_ok else "0",
            "auger_lever_gt_5e4": "1" if auger_lever_gt_5e4 else "0",
            "amaterasu_lever_gt_2e7": "1" if amaterasu_lever_gt_2e7 else "0",
            "naive_a4star_excluded": "1" if naive_a4star_excluded_by_5_decades else "0",
        }
    return payload, meta


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate 120-dps dual-engine witness for UHECR GZK cutoff & A_4^* LIV bounds."
    )
    parser.add_argument("--out-dir", type=Path, default=THIS.parent)
    args = parser.parse_args()

    sym_res = verify_stage_t2_sympy()
    phys_res, meta = compute_dual_engine_physics()

    wb = WitnessBuilder(
        name="gzk-cutoff-uhecr-and-a4star-liv",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(DPS_OUT)
    wb.set_description(
        "120-dps dual-engine (FLINT arb + mpmath + SymPy) zero-fit certification of the "
        "relativistic GZK photopion and Delta(1232) thresholds, exact universal O(E^4/M_Pl^2) "
        "LIV kinematic destruction threshold, UHECR Planck-sensitivity lever, and Pierre Auger / "
        "Telescope Array constraints enforcing Lorentz-covariant 4D A_4^* continuum protection."
    )

    wb.add_assertion(
        "sympy_stage_t2_gzk_and_quartic_liv_identities_exact",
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
        "cosmic_ray_ankle_crossover_lever_equals_unity",
        meta["ankle_unity_err"],
        "0",
        tolerance="1e-105",
    )
    wb.add_assertion(
        "gzk_wien_tail_and_pion_lt_delta_strict_ordering",
        meta["ordering_ok"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "uhecr_planck_lever_exceeds_5e4_auger_and_2e7_amaterasu",
        "1"
        if (meta["auger_lever_gt_5e4"] == "1" and meta["amaterasu_lever_gt_2e7"] == "1")
        else "0",
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "naive_fixed_frame_A4star_O1over12_liv_excluded_by_gzk_threshold",
        meta["naive_a4star_excluded"],
        "1",
        tolerance="0",
    )

    extra = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Relativistic GZK kinematics and quartic LIV threshold destruction are universal "
            "Mandelstam/dispersion identities independent of q_0, with QOU #21818 Delta(1232) "
            "and PDG 2024 hadron masses reported side-by-side (selected = none)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.GZKCutoffUHECRAndA4StarLIVThresholdBridge",
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean proves exact cleared [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R] "
            "GZK threshold and supercritical quartic LIV destruction theorems. Connecting QOU's 4D "
            "A_4^* discrete substrate to emergent Lorentz-covariant continuum proton dispersion "
            "(suppressing preferred-frame O(p^4/M_Pl^2) LIV below |eta_p^(2)| < 10^-6) is an explicit "
            "Tier-2 continuum protection requirement, not a closed first-principles lattice RG proof."
        ),
        "symbolic_stage_t2_verification": sym_res,
        **phys_res,
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical UHECR benchmarks ONLY. Never used to fit parameters, "
                "select arms (selected = none), or gate mathematical assertions."
            ),
            "Pierre_Auger_2020_PRL_spectrum": {
                "E_half_flux_suppression_eV": "(5.3 +/- 0.4) x 10^19 eV",
                "comparison_note": (
                    "Bracketed directly by zero-fit Wien-tail photopion onset "
                    "(4.82e19 eV at 6 k_B T_CMB) and Delta(1232) resonance peak "
                    "(6.79e19 eV at 10 k_B T_CMB)."
                ),
            },
            "Pierre_Auger_2022_JCAP_and_Maccione2009_LIV": {
                "subluminal_quartic_proton_LIV_bound": "|eta_p^(2)| < 10^-6 at M_Pl",
                "comparison_note": (
                    "Matches our zero-fit universal critical threshold xi_crit = 9.87e-8 "
                    "(mean CMB) to 1.85e-5 (10 k_B T), ruling out naive fixed-frame O(1/12) "
                    "A_4^* Planck-scale proton dispersion by 4-6 orders of magnitude."
                ),
            },
            "Telescope_Array_2023_Science_Amaterasu": {
                "energy_eV": "(2.44 +/- 0.29_stat +0.51/-0.76_syst) x 10^20 eV",
                "planck_sensitivity_lever": "2.70 x 10^7 (~449x stronger than E_{1/2})",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl": "OPEN",
            "fake_retirements": 0,
            "reason": (
                "M_Pl = sqrt(hbar c / G_N) enters the LIV lever L_Pl = E^4/(m_p^2 M_Pl^2) as "
                "a continuum reference scale. UHECR GZK observations sharpen the Lorentz-protection "
                "constraint on the 4D A_4^* continuum limit without determining G_N from first principles."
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
