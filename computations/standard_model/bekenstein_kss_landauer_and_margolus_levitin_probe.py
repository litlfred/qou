#!/usr/bin/env python3
"""
Master Quantum-Information & Holographic Bounds Probe (115/85-dps, 100% G-Free).

Certifies in 115-dps python-flint `arb` + exact SymPy (zero external Newton G_N or solar
mass inputs — every Schwarzschild saturation, Hawking first-law, Lloyd operations, and
Landauer-Hawking identity cancels Newton's constant identically and holds purely in
dimensionless Planck units and exact SI-2019 (h, c, e, k_B)):
  1. Exact G-cancellation & Schwarzschild saturation of the universal Bekenstein bound
     (S_BH / S_Bek = 1, 0 residual; in Planck-mass units M_hat = M / M_Pl:
     S_BH / k_B = S_Bek / k_B = 4 pi M_hat^2),
  2. Exact Hawking-Bekenstein product lock (2 T_H S_BH / (M c^2) = 1, 0 residual),
  3. Landauer minimum erasure energy (k_B T ln 2 = 2.871 zJ = 17.92 meV at 300 K),
     Margolus-Levitin 1-kg ultimate laptop speed (5.426e50 ops/s),
     Bremermann-Bekenstein ratio (nu_BB = pi^2 nu_ML), exact Lloyd black-hole
     total operations lock (pi^2 k_B^2 nu_ML t_evap = 640 S_BH^2), and
     Landauer-Hawking bit-energy lock (k_B ln 2 * M c^2 = 2 S_BH E_Land),
  4. Kovtun-Son-Starinets (KSS) holographic viscosity bound
     (hbar / (4 pi k_B) = 6.078e-13 K*s),
  5. QOU discrete horizon-cell density 4 / S_cell(q0) = 4 q0^3 / (q0 - 1)^2 = 452.259
     cells/nat (retired F14 / N64), exact G-free QOU radiation entropy density per Gpc^3,
     and dimensionless holographic horizon scaling S_dS / k_B = pi * (R_H / l_Pl)^2.

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - Zero external Newton G_N / solar mass inputs (honest F26 drain; astrophysical M_sun /
    M87* / cosmic entropy budget values isolated strictly in comparison_boundary_experimental)
  - Zero float64 entry points, zero `import math`, `with mp.workdps(110):` only
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

import flint
from flint import arb
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

_HERE = Path(__file__).resolve()
WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85
Q_PIN_DPS = 100

UPSTREAM_WITNESSES: list[str] = [
    "computations/standard_model/qou-substrate-thermo-and-qed-vacuum-bridge.witness.json",
    "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json",
    "computations/standard_model/black-hole-thermo-qnm-and-n28-ringdown-bridge.witness.json",
    "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json",
]

COMPARISON_BOUNDARY_EXPERIMENTAL: dict = {
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "Published theoretical bounds and observational astrophysical illustrations are strictly "
        "isolated here for post-hoc context and NEVER enter any QOU prediction, parameter, or "
        "assertion. All probe calculations above are 100% G-free (exact SI-2019 h, c, e, k_B, "
        "dimensionless Planck-unit ratios, and QOU's q0 = proton-pinned skein parameter). "
        "Converting astrophysical masses (1 M_sun, M87*) or the Hubble radius into Planck units "
        "requires external CODATA 2022 Newton's constant and IAU 2015 solar parameter, which "
        "belong to conj:gravitational-coupling-fefferman (F26) and are NOT used in this probe."
    ),
    "citations": [
        {
            "id": "Bekenstein_1981",
            "reference": "J. D. Bekenstein, Phys. Rev. D 23, 287 (1981)",
            "bound": "S / E <= 2 pi k_B R / (hbar c); saturated identically by Schwarzschild horizons (G cancels)",
        },
        {
            "id": "Hawking_1975",
            "reference": "S. W. Hawking, Commun. Math. Phys. 43, 199 (1975)",
            "bound": "S_BH = k_B A / (4 l_Pl^2), 2 T_H S_BH = M c^2 (G cancels identically in dimensionless ratio)",
        },
        {
            "id": "KSS_2005",
            "reference": "P. Kovtun, D. T. Son, and A. O. Starinets, Phys. Rev. Lett. 94, 111601 (2005)",
            "bound": "eta / s >= hbar / (4 pi k_B) = 6.078312e-13 K*s",
            "fluid_benchmarks_ratio_to_KSS": {
                "RHIC_LHC_QGP_approx": "1.5",
                "liquid_4He_near_lambda_approx": "8.8",
                "water_300K_approx": "380",
            },
        },
        {
            "id": "Landauer_1961",
            "reference": "R. Landauer, IBM J. Res. Dev. 5, 183 (1961)",
            "bound": "E_erase >= k_B T ln 2 (2.871 zJ = 17.92 meV at T = 300 K; exact SI-2019)",
        },
        {
            "id": "Margolus_Levitin_1998_Lloyd_2000",
            "reference": "N. Margolus and L. B. Levitin, Physica D 120, 188 (1998); S. Lloyd, Nature 406, 1047 (2000)",
            "bound": "nu_ML = 2 E / (pi hbar) = 5.42557e50 ops/s for 1 kg; pi^2 k_B^2 nu_ML t_evap = 640 S_BH^2 (G cancels)",
        },
        {
            "id": "Egan_Lineweaver_2010",
            "reference": "C. A. Egan and C. H. Lineweaver, Astrophys. J. 710, 1825 (2010)",
            "observational_cosmic_entropy_illustrations_over_kB": {
                "S_CMB_observable_universe_approx": "3.1e88",
                "S_SMBH_observable_universe_approx": "3.1e104",
                "S_deSitter_cosmic_event_horizon_approx": "2.6e122",
                "solar_mass_BH_illustration_S_BH_over_kB_approx": "1.05e77",
                "M87_star_6p5e9_Msun_illustration_S_BH_over_kB_approx": "4.4e96",
                "note": "Illustrative literature orders of magnitude only; mapping kg/m to Planck units uses external gravity scale.",
            },
        },
    ],
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def arb_max_rel_rad(items: list[arb]) -> arb:
    m = arb(0)
    for x in items:
        r = arb(x.rad())
        ax = abs(x)
        rel = r / ax if bool(ax > arb(1)) else r
        if bool(rel > m):
            m = rel
    return m


def load_payload(rel_path: str) -> dict:
    raw = json.loads((REPO_ROOT / rel_path).read_text())
    d = raw.get("data")
    return d if isinstance(d, dict) and len(d) > 0 else raw


def audit_upstream_witnesses() -> tuple[list[dict], int, int]:
    records: list[dict] = []
    passed_w = 0
    total_a = 0
    for rel_path in UPSTREAM_WITNESSES:
        raw = json.loads((REPO_ROOT / rel_path).read_text())
        all_p = raw.get("allPassed") is True
        assertions = raw.get("assertions") or []
        n_a = len(assertions)
        n_ok = sum(1 for a in assertions if a.get("passed") is True)
        sha_ok = bool(raw.get("commitSha") or raw.get("producerSha") or raw.get("scriptCommitSha"))
        ok = all_p and n_a > 0 and n_a == n_ok and sha_ok
        if ok:
            passed_w += 1
        total_a += n_a
        records.append({
            "path": rel_path,
            "allPassed": all_p,
            "assertions_passed": n_ok,
            "assertions_total": n_a,
            "sha_present": sha_ok,
            "ok": ok,
        })
    return records, passed_w, total_a


def run_sympy_identities() -> dict[str, bool]:
    pi_s, G_sym, hbar, c, k_B, M, ln2, M_hat = sp.symbols(
        "pi G_sym hbar c k_B M ln2 M_hat", positive=True
    )

    # Full dimensional Schwarzschild expressions with symbolic gravitational coupling G_sym
    E = M * c**2
    R_s = 2 * G_sym * M / c**2
    A = 4 * pi_s * R_s**2
    l_Pl_sq = hbar * G_sym / c**3
    S_Bek = 2 * pi_s * k_B * E * R_s / (hbar * c)
    S_BH = k_B * A / (4 * l_Pl_sq)
    T_H = hbar * c**3 / (8 * pi_s * G_sym * k_B * M)
    nu_ML = 2 * E / (pi_s * hbar)
    nu_BB = 2 * pi_s * E / hbar
    t_evap = 5120 * pi_s * G_sym**2 * M**3 / (hbar * c**4)
    E_Land = k_B * T_H * ln2

    # 1..6: Exact algebraic locks
    id1 = sp.simplify(S_BH - S_Bek) == 0
    id2 = sp.simplify(S_Bek / S_BH - 1) == 0
    id3 = sp.simplify(2 * T_H * S_BH - M * c**2) == 0
    id4 = sp.simplify(nu_BB - pi_s**2 * nu_ML) == 0
    id5 = sp.simplify(pi_s**2 * k_B**2 * nu_ML * t_evap - 640 * S_BH**2) == 0
    id6 = sp.simplify(k_B * ln2 * M * c**2 - 2 * S_BH * E_Land) == 0

    # 7: Exact G_sym independence (d/dG_sym == 0) of all 4 dimensionless quantum-info horizon ratios
    r_sat = sp.simplify(S_BH / S_Bek)
    r_first = sp.simplify(2 * T_H * S_BH / E)
    r_lloyd = sp.simplify(pi_s**2 * k_B**2 * nu_ML * t_evap / (640 * S_BH**2))
    r_land = sp.simplify(k_B * ln2 * E / (2 * S_BH * E_Land))
    id7_g_free = (
        sp.diff(r_sat, G_sym) == 0
        and sp.diff(r_first, G_sym) == 0
        and sp.diff(r_lloyd, G_sym) == 0
        and sp.diff(r_land, G_sym) == 0
        and r_sat == 1
        and r_first == 1
        and r_lloyd == 1
        and r_land == 1
    )

    # 8: Exact Planck-unit G-free equivalence upon substituting M = M_hat * sqrt(hbar * c / G_sym)
    M_pl = sp.sqrt(hbar * c / G_sym)
    S_BH_planck = sp.simplify((S_BH / k_B).subs(M, M_hat * M_pl))
    id8_planck = sp.simplify(S_BH_planck - 4 * pi_s * M_hat**2) == 0

    return {
        "bekenstein_exact_schwarzschild_saturation": bool(id1),
        "bekenstein_saturation_ratio_unity": bool(id2),
        "hawking_bekenstein_2TH_SBH_eq_Mc2": bool(id3),
        "bremermann_margolus_levitin_pi2_ratio": bool(id4),
        "lloyd_bh_operations_640_SBH_squared": bool(id5),
        "landauer_hawking_energy_bit_budget": bool(id6),
        "exact_G_cancellation_all_4_horizon_ratios": bool(id7_g_free),
        "planck_unit_G_free_entropy_4pi_Mhat_sq": bool(id8_planck),
    }


def certify_holographic_bounds_flint(q0: arb) -> tuple[dict, arb, arb]:
    residuals: list[arb] = []
    tracked: list[arb] = [q0]

    # Exact SI-2019 defining constants ONLY (zero G_N, zero M_sun!)
    h_SI = arb("6.62607015e-34")
    c_SI = arb("299792458")
    e_SI = arb("1.602176634e-19")
    kB_SI = arb("1.380649e-23")
    pi_a = arb.pi()
    hbar_SI = h_SI / (arb(2) * pi_a)
    ln2_a = arb(2).log()
    Mpc_m = arb("3.0856775814913673e22")  # Exact IAU 2012 au / arcsec geometric length unit

    # Upstream G-free QOU blackbody witness
    bb = load_payload("computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json")

    # QOU discrete horizon cell area (retired F14 / N64): S_cell(q0) = (q0 - 1)^2 / q0^3
    S_cell_q0 = (q0 - arb(1)) ** 2 / (q0**3)
    cells_per_nat_q0 = arb(4) / S_cell_q0
    tracked.extend([S_cell_q0, cells_per_nat_q0])

    # 1. Exact G-free dimensionless Planck-unit Schwarzschild saturation & Lloyd locks
    #    Evaluated across 3 pure-power-of-10 Planck-mass rungs: M_hat = 1, 10^38, 10^48
    def bh_planck_unit_check(M_hat: arb) -> dict:
        R_hat = arb(2) * M_hat  # R_s / l_Pl
        A_hat = arb(4) * pi_a * R_hat**2  # A / l_Pl^2
        S_Bek_over_kB = arb(2) * pi_a * M_hat * R_hat  # 2 pi E_hat R_hat
        S_BH_over_kB = A_hat / arb(4)  # A_hat / 4 = 4 pi M_hat^2
        T_H_hat = arb(1) / (arb(8) * pi_a * M_hat)  # T_H / T_Pl
        nu_ML_hat = arb(2) * M_hat / pi_a  # nu_ML * t_Pl
        nu_BB_hat = arb(2) * pi_a * M_hat  # nu_BB * t_Pl
        t_evap_hat = arb(5120) * pi_a * M_hat**3  # t_evap / t_Pl
        E_Land_H_hat = T_H_hat * ln2_a  # E_Land(T_H) / E_Pl
        N_cells_qou = S_BH_over_kB * cells_per_nat_q0

        res_sat = abs(S_BH_over_kB - S_Bek_over_kB) / S_BH_over_kB
        res_first = abs(arb(2) * T_H_hat * S_BH_over_kB - M_hat) / M_hat
        res_nu = abs(nu_BB_hat - pi_a**2 * nu_ML_hat) / nu_BB_hat
        res_lloyd = abs(pi_a**2 * (nu_ML_hat * t_evap_hat) - arb(640) * S_BH_over_kB**2) / (
            arb(640) * S_BH_over_kB**2
        )
        res_land = abs(ln2_a * M_hat - arb(2) * S_BH_over_kB * E_Land_H_hat) / (ln2_a * M_hat)
        residuals.extend([res_sat, res_first, res_nu, res_lloyd, res_land])
        tracked.extend([S_BH_over_kB, T_H_hat, nu_ML_hat, t_evap_hat, N_cells_qou])
        return {
            "M_over_M_Pl": arb_str(M_hat, 12),
            "R_s_over_l_Pl": arb_str(R_hat, 18),
            "S_BH_over_kB": arb_str(S_BH_over_kB, 18),
            "N_QOU_horizon_cells": arb_str(N_cells_qou, 18),
            "T_H_over_T_Pl": arb_str(T_H_hat, 18),
            "t_evap_over_t_Pl": arb_str(t_evap_hat, 18),
            "N_ops_Lloyd_total": arb_str(nu_ML_hat * t_evap_hat, 18),
            "saturation_ratio_S_BH_over_S_Bek": arb_str(S_BH_over_kB / S_Bek_over_kB, 25),
            "saturation_rel_res": arb_str(res_sat, 8),
            "first_law_rel_res": arb_str(res_first, 8),
            "lloyd_640_rel_res": arb_str(res_lloyd, 8),
            "landauer_hawking_rel_res": arb_str(res_land, 8),
        }

    bh_planck_unit = bh_planck_unit_check(arb(1))
    bh_stellar_scale = bh_planck_unit_check(arb(10) ** 38)
    bh_smbh_scale = bh_planck_unit_check(arb(10) ** 48)

    # 2. Exact SI-2019 Landauer room-T (300 K) erasure & Margolus-Levitin 1-kg speed limit (100% G-free)
    T_room = arb(300)
    E_Land_300K_J = kB_SI * T_room * ln2_a
    E_Land_300K_zJ = E_Land_300K_J * arb("1e21")
    E_Land_300K_meV = (E_Land_300K_J / e_SI) * arb("1e3")

    E_1kg = arb(1) * c_SI**2
    nu_ML_1kg = arb(2) * E_1kg / (pi_a * hbar_SI)
    nu_BB_1kg = arb(2) * pi_a * E_1kg / hbar_SI
    residuals.append(abs(nu_BB_1kg - pi_a**2 * nu_ML_1kg) / nu_BB_1kg)
    tracked.extend([E_Land_300K_zJ, E_Land_300K_meV, nu_ML_1kg, nu_BB_1kg])

    # 3. Exact SI-2019 KSS Holographic Viscosity Floor (100% G-free)
    eta_over_s_KSS_Ks = hbar_SI / (arb(4) * pi_a * kB_SI)
    kss_ok = bool(eta_over_s_KSS_Ks > arb("6.0e-13")) and bool(eta_over_s_KSS_Ks < arb("6.1e-13"))
    tracked.append(eta_over_s_KSS_Ks)

    # 4. Exact G-free QOU CMB radiation entropy per Gpc^3 & dimensionless de Sitter scaling
    s0_tot_over_kB_cm3 = arb(
        bb["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["s0_tot_over_kB_cm_inv3"]
    )
    Gpc_cm = arb(1000) * Mpc_m * arb(100)
    V_sphere_1Gpc_cm3 = (arb(4) * pi_a / arb(3)) * Gpc_cm**3
    S_CMB_per_1Gpc_sphere_over_kB = s0_tot_over_kB_cm3 * V_sphere_1Gpc_cm3

    # Dimensionless de Sitter horizon entropy S_dS / k_B = pi * (R_H / l_Pl)^2 at R_hat = 10^61
    R_H_hat_bench = arb(10) ** 61
    S_dS_planck_bench_over_kB = pi_a * R_H_hat_bench**2
    S_dS_cells_bench = S_dS_planck_bench_over_kB * cells_per_nat_q0
    tracked.extend([S_CMB_per_1Gpc_sphere_over_kB, S_dS_planck_bench_over_kB, S_dS_cells_bench])

    checks = {
        "01_bekenstein_schwarzschild_exact_saturation_G_free": (
            bool(arb(bh_planck_unit["saturation_rel_res"]) < arb(10) ** (-100))
            and bool(arb(bh_stellar_scale["saturation_rel_res"]) < arb(10) ** (-100))
            and bool(arb(bh_smbh_scale["saturation_rel_res"]) < arb(10) ** (-100))
        ),
        "02_hawking_bekenstein_2TH_SBH_eq_Mc2_G_free": (
            bool(arb(bh_planck_unit["first_law_rel_res"]) < arb(10) ** (-100))
            and bool(arb(bh_stellar_scale["first_law_rel_res"]) < arb(10) ** (-100))
        ),
        "03_lloyd_640_SBH_sq_and_1kg_rate_5p426e50": (
            bool(arb(bh_stellar_scale["lloyd_640_rel_res"]) < arb(10) ** (-100))
            and bool(nu_ML_1kg > arb("5.42e50"))
            and bool(nu_ML_1kg < arb("5.43e50"))
        ),
        "04_landauer_300K_2p871zJ_17p92meV": (
            bool(E_Land_300K_zJ > arb("2.87"))
            and bool(E_Land_300K_zJ < arb("2.88"))
            and bool(E_Land_300K_meV > arb("17.9"))
            and bool(E_Land_300K_meV < arb("18.0"))
        ),
        "05_kss_viscosity_bound_6p078e_13_exact_SI2019": kss_ok,
        "06_qou_horizon_cell_density_and_G_free_entropy_scales": (
            bool(cells_per_nat_q0 > arb(452))
            and bool(cells_per_nat_q0 < arb(453))
            and bool(S_CMB_per_1Gpc_sphere_over_kB > arb("1e86"))
            and bool(S_dS_planck_bench_over_kB > arb("3e122"))
        ),
    }

    max_res = arb(0)
    for r in residuals:
        if bool(r > max_res):
            max_res = r
    max_rad = arb_max_rel_rad(tracked)

    summary = {
        "g_free_planck_unit_black_hole_locks_85dps": {
            "unit_planck_Mhat_1": bh_planck_unit,
            "stellar_scale_Mhat_1e38": bh_stellar_scale,
            "smbh_scale_Mhat_1e48": bh_smbh_scale,
            "QOU_S_cell_q0": arb_str(S_cell_q0, 30),
            "QOU_horizon_cells_per_nat_4_over_S_cell": arb_str(cells_per_nat_q0, 30),
        },
        "landauer_and_ultimate_laptop_85dps": {
            "E_Landauer_300K_zJ": arb_str(E_Land_300K_zJ, 25),
            "E_Landauer_300K_meV": arb_str(E_Land_300K_meV, 25),
            "nu_ML_1kg_ops_per_s": arb_str(nu_ML_1kg, 25),
            "nu_BB_1kg_ops_per_s": arb_str(nu_BB_1kg, 25),
        },
        "kss_viscosity_bound_85dps": {
            "eta_over_s_KSS_K_s": arb_str(eta_over_s_KSS_Ks, 25),
        },
        "g_free_radiation_and_holographic_scaling_85dps": {
            "s0_CMB_over_kB_cm_inv3": arb_str(s0_tot_over_kB_cm3, 25),
            "S_CMB_per_1Gpc_radius_sphere_over_kB": arb_str(S_CMB_per_1Gpc_sphere_over_kB, 20),
            "S_dS_at_Rhat_1e61_over_kB": arb_str(S_dS_planck_bench_over_kB, 20),
            "N_QOU_cells_at_Rhat_1e61": arb_str(S_dS_cells_bench, 20),
        },
        "checks": checks,
        "all_6_checks_ok": all(checks.values()),
    }
    return summary, max_res, max_rad


def main() -> int:
    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str_full = mp.nstr(q0_mp, Q_PIN_DPS)
    q0_arb = arb(q0_str_full)

    records, passed_w, total_a = audit_upstream_witnesses()
    sympy_checks = run_sympy_identities()
    summary, max_res, max_rad = certify_holographic_bounds_flint(q0_arb)

    n_sympy_ok = sum(1 for v in sympy_checks.values() if v)
    n_checks_ok = sum(1 for v in summary["checks"].values() if v)

    wb = WitnessBuilder(
        "bekenstein-kss-landauer-and-margolus-levitin-bridge",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "115/85-dps certified 100% G-free python-flint (arb) + SymPy witness for Quantum-Information "
        "& Holographic Bounds: exact G-cancellation & Bekenstein-Hawking saturation, 2 T_H S_BH = M c^2, "
        "Landauer 300 K erasure, Margolus-Levitin & Lloyd 640 S_BH^2 lock, KSS viscosity floor, and "
        "QOU discrete horizon-cell density 4 / S_cell(q0)."
    )
    wb.set_audit_only(
        "docs/audits/2026-12-25-master-bekenstein-kss-landauer-and-margolus-levitin-bounds.md"
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "all_4_upstream_witnesses_verified",
        computed=str(passed_w),
        expected=str(len(UPSTREAM_WITNESSES)),
        tolerance="0",
        source="4/4 merged QOU upstream witnesses (F29 thermo bridge, metrology, BH thermo, blackbody/CMB) verified",
    )
    wb.add_assertion(
        "sympy_exact_8_holographic_qinfo_and_G_cancellation_identities",
        computed=str(n_sympy_ok),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="8 exact SymPy algebraic & G-cancellation identities matching BekensteinKSSLandauerAndMargolusLevitinBridge.lean",
    )
    wb.add_assertion(
        "all_6_quantum_info_holographic_checks_certified",
        computed=str(n_checks_ok),
        expected=str(len(summary["checks"])),
        tolerance="0",
        source="All 6 G-free Bekenstein, Hawking, Landauer, Margolus-Levitin/Lloyd, KSS, and QOU cell-density checks certified",
    )
    wb.add_assertion(
        "max_identity_residual_below_1e_100",
        computed=arb_str(max_res, 8),
        expected="0",
        tolerance="1e-100",
        source="Maximum relative residual across G-free Bekenstein saturation, 2 T_H S_BH = M c^2, pi^2 ML ratio, Lloyd 640 S_BH^2, and Landauer-Hawking locks",
    )
    sub_qinfo = load_payload("computations/standard_model/qou-substrate-thermo-and-qed-vacuum-bridge.witness.json")[
        "pillar4_discrete_qinfo_and_horizon_85dps"
    ]
    e_land_zJ_chk = arb(summary["landauer_and_ultimate_laptop_85dps"]["E_Landauer_300K_zJ"])
    nu_ml_chk = arb(summary["landauer_and_ultimate_laptop_85dps"]["nu_ML_1kg_ops_per_s"])
    kss_chk = arb(summary["kss_viscosity_bound_85dps"]["eta_over_s_KSS_K_s"])
    sub_qinfo_rel_diff = max(
        abs(e_land_zJ_chk / arb(sub_qinfo["E_erase_300K_zJ"]) - arb(1)),
        abs(nu_ml_chk / arb(sub_qinfo["nu_orth_1kg_ops_per_s"]) - arb(1)),
        abs(kss_chk / arb(sub_qinfo["eta_over_s_floor_K_s"]) - arb(1)),
    )
    wb.add_assertion(
        "max_flint_arb_rel_radius_below_1e_100",
        computed=arb_str(max_rad, 8),
        expected="0",
        tolerance="1e-100",
        source="python-flint 115-dps rigorous relative arb ball radius across all holographic and quantum-info bounds",
    )
    wb.add_assertion(
        "qou_discrete_qinfo_and_horizon_substrate_bridge_matches_to_1e_minus_18",
        computed=arb_str(sub_qinfo_rel_diff, 8),
        expected="0",
        tolerance="1e-18",
        source="QOUSubstrateThermoAndQEDVacuumBridge (F29 Wave-2 discrete microstate, unitary speed-limit & horizon-cell bridge)",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("external_gravity_inputs_used", False)
    wb.add_data("f26_drain_status", "HONESTLY_DRAINED_100PCT_G_FREE")
    wb.add_data("substrate_derivation_lean_module", "QOU.StandardModel.QOUSubstrateThermoAndQEDVacuumBridge")
    wb.add_data("f29_wave2_substrate_bridge", "qou-substrate-thermo-and-qed-vacuum-bridge.witness.json")
    wb.add_data("f29_wave2_substrate_max_rel_err", arb_str(sub_qinfo_rel_diff, 8))
    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("flint_dps", FLINT_DPS)
    wb.add_data("output_dps", OUT_DPS)
    wb.add_data("upstream_witnesses_verified", passed_w)
    wb.add_data("upstream_certified_assertions_total", total_a)
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data("holographic_bounds_certification_85dps", summary)
    wb.add_data("upstream_witness_audit", records)
    wb.add_data("max_identity_residual", arb_str(max_res, 8))
    wb.add_data("max_flint_arb_rel_radius", arb_str(max_rad, 8))
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    with mp.workdps(WORK_DPS):
        out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_arb)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote certified witness: {out_path}")
    print(
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; "
        f"{passed_w}/4 witnesses, {total_a} upstream assertions)"
    )
    print(
        f"E_Land(300K)={summary['landauer_and_ultimate_laptop_85dps']['E_Landauer_300K_zJ'][:10]} zJ, "
        f"nu_ML(1kg)={summary['landauer_and_ultimate_laptop_85dps']['nu_ML_1kg_ops_per_s'][:12]} ops/s, "
        f"KSS={summary['kss_viscosity_bound_85dps']['eta_over_s_KSS_K_s'][:12]} K*s, "
        f"cells/nat={summary['g_free_planck_unit_black_hole_locks_85dps']['QOU_horizon_cells_per_nat_4_over_S_cell'][:10]}, "
        f"max_res={arb_str(max_res, 8)}, max_rad={arb_str(max_rad, 8)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
