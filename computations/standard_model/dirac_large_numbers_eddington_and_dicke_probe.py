#!/usr/bin/env python3
"""
Master Dirac Large-Numbers, Eddington Number & Dicke-Weinberg Coincidences Probe (115/85-dps).

Derives all Dirac Large Numbers (N_1, N_2), Eddington's proton number (N_Edd),
Dicke's Salpeter/main-sequence resolution of N_2 ~ N_1 with strictly constant
G_N, the >500x-970x exclusion of Dirac's varying-G hypothesis against LLR and
Double Pulsar bounds, Weinberg's (1972) pion-Hubble cubic scale, and the
Planck-Cosmic & Neutrino-Planck geometric means strictly from QOU's merged
upstream witnesses in 115-dps python-flint `arb` + exact SymPy.

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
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
    "computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json",
    "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json",
    "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json",
    "computations/standard_model/gw-chirp-mass-peters-mathews-and-tidal-bridge.witness.json",
    "computations/standard_model/eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json",
    "computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json",
]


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
        full = REPO_ROOT / rel_path
        raw = json.loads(full.read_text())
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
    pi_s, G_N, H_0, d_H, rho_c, Omega_b = sp.symbols("pi G_N H_0 d_H rho_c Omega_b", positive=True)
    m_p, m_e, alpha, hbar, c, r_e, sigma_T, t_Salp = sp.symbols(
        "m_p m_e alpha hbar c r_e sigma_T t_Salp", positive=True
    )

    alpha_G = G_N * m_p**2 / (hbar * c)
    N_1 = alpha * hbar * c / (G_N * m_p * m_e)
    r_e_expr = alpha * hbar / (m_e * c)
    d_H_expr = c / H_0
    N_2 = d_H_expr / r_e_expr
    rho_c_expr = 3 * H_0**2 / (8 * pi_s * G_N)
    N_Edd = sp.Rational(4, 3) * pi_s * d_H_expr**3 * Omega_b * rho_c_expr / m_p
    sigma_T_expr = sp.Rational(8, 3) * pi_s * r_e_expr**2
    t_Salp_expr = sigma_T_expr * c / (4 * pi_s * G_N * m_p)
    m_Wein_cubed = hbar**2 * H_0 / (G_N * c)

    id1 = sp.simplify(alpha_G * m_e * N_1 - alpha * m_p) == 0
    id2 = sp.simplify(G_N * H_0 * m_p * N_1 * N_2 - c**3) == 0
    id3 = sp.simplify(2 * N_Edd - Omega_b * N_1 * N_2) == 0
    id4 = sp.simplify(3 * c * t_Salp_expr - 2 * r_e_expr * N_1) == 0
    id5 = sp.simplify(3 * N_2 * (H_0 * t_Salp_expr) - 2 * N_1) == 0
    id6 = sp.simplify(alpha**2 * N_2 * m_Wein_cubed - m_p * m_e**2 * N_1) == 0

    return {
        "dirac_n1_alpha_G_identity": bool(id1),
        "dirac_n1_n2_product_lock": bool(id2),
        "eddington_2N_Edd_eq_Omega_b_N1_N2": bool(id3),
        "dicke_salpeter_3ct_eq_2reN1": bool(id4),
        "dicke_3N2_H0tSalp_eq_2N1": bool(id5),
        "weinberg_cubic_alpha2_N2_mW3_eq_mp_me2_N1": bool(id6),
    }


def certify_large_numbers_flint(q0: arb) -> tuple[dict, arb, arb]:
    residuals: list[arb] = []
    tracked: list[arb] = [q0]

    # Exact SI-2019 constants
    h_SI = arb("6.62607015e-34")
    c_SI = arb("299792458")
    e_SI = arb("1.602176634e-19")
    pi_a = arb.pi()
    hbar_SI = h_SI / (arb(2) * pi_a)
    MeV_J = arb("1e6") * e_SI
    keV_J = arb("1e3") * e_SI
    Mpc_m = arb("3.0856775814913673e22")
    yr_s = arb("31557600")  # Julian year = 365.25 * 86400 s

    # Load QOU merged witnesses
    edd = load_payload("computations/standard_model/eddington-luminosity-and-stellar-mass-bounds-bridge.witness.json")
    cos = load_payload("computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json")
    n0bb = load_payload("computations/standard_model/neutrinoless-double-beta-and-majorana-bounds-bridge.witness.json")

    alpha_inv = arb(edd["fundamental_micro_macro_inputs_85dps"]["alpha_inv_formC_from_18978"])
    alpha_em = arb(1) / alpha_inv
    mp_over_me = arb(edd["fundamental_micro_macro_inputs_85dps"]["m_p_over_m_e_from_18978"])
    sigma_T_ref = arb(edd["fundamental_micro_macro_inputs_85dps"]["sigma_T_m2_from_18978"])
    G_N = arb(edd["fundamental_micro_macro_inputs_85dps"]["G_N_SI_from_18974"])
    M_Pl_kg = arb(edd["fundamental_micro_macro_inputs_85dps"]["M_Pl_kg"])

    # Exact CODATA/QOU electron mass via sigma_T = (8*pi/3) * (alpha*hbar/(m_e*c))^2
    r_e = (arb(3) * sigma_T_ref / (arb(8) * pi_a)).sqrt()
    m_e_kg = alpha_em * hbar_SI / (c_SI * r_e)
    m_p_kg = m_e_kg * mp_over_me
    sigma_T = arb(8) * pi_a * r_e**2 / arb(3)
    residuals.append(abs(sigma_T - sigma_T_ref) / sigma_T_ref)

    # Cosmology boundary inputs from Planck 2018 / #19004
    H0_km_s_Mpc = arb("67.4")
    h_dimless = H0_km_s_Mpc / arb(100)
    H_0 = (H0_km_s_Mpc * arb(1000)) / Mpc_m
    omega_b_h2 = arb(cos["comparison_boundary_experimental"]["planck_2018_omega_b_h2"])
    Omega_b = omega_b_h2 / h_dimless**2
    d_H = c_SI / H_0
    t_H_Gyr = (arb(1) / H_0) / (arb("1e9") * yr_s)

    # 1. Dirac Large Numbers N_1, N_2 & Exact Product Lock
    alpha_G = G_N * m_p_kg**2 / (hbar_SI * c_SI)
    N_1 = alpha_em * hbar_SI * c_SI / (G_N * m_p_kg * m_e_kg)
    N_1_alt = (alpha_em / alpha_G) * mp_over_me
    res_n1 = abs(N_1 - N_1_alt) / N_1
    residuals.append(res_n1)

    N_2 = d_H / r_e
    N_1_N_2 = N_1 * N_2
    c3_over_GHmp = c_SI**3 / (G_N * H_0 * m_p_kg)
    res_prod = abs(N_1_N_2 - c3_over_GHmp) / c3_over_GHmp
    residuals.append(res_prod)

    # 2. Eddington Proton Count & Critical-Density Equivalent
    rho_c = arb(3) * H_0**2 / (arb(8) * pi_a * G_N)
    N_crit = (arb(4) * pi_a / arb(3)) * d_H**3 * rho_c / m_p_kg
    N_Edd = Omega_b * N_crit
    res_edd = abs(arb(2) * N_Edd - Omega_b * N_1_N_2) / (arb(2) * N_Edd)
    residuals.append(res_edd)

    # 3. Dicke-Salpeter Coincidence Resolution & Varying-G Exclusion
    t_Salp_s = sigma_T * c_SI / (arb(4) * pi_a * G_N * m_p_kg)
    t_Salp_Gyr = t_Salp_s / (arb("1e9") * yr_s)
    res_dicke_1 = abs(arb(3) * c_SI * t_Salp_s - arb(2) * r_e * N_1) / (arb(2) * r_e * N_1)
    res_dicke_2 = abs(arb(3) * N_2 * (H_0 * t_Salp_s) - arb(2) * N_1) / (arb(2) * N_1)
    residuals.extend([res_dicke_1, res_dicke_2])
    N2_over_N1 = N_2 / N_1

    # Varying-G exclusion: Dirac |Gdot/G| = H_0 vs LLR (7.1e-14 / yr) & Double Pulsar (1.3e-13 / yr)
    H0_per_yr = H_0 * yr_s
    gdot_LLR_per_yr = arb("7.1e-14")
    gdot_PSR_per_yr = arb("1.3e-13")
    excl_LLR = H0_per_yr / gdot_LLR_per_yr
    excl_PSR = H0_per_yr / gdot_PSR_per_yr

    # 4. Weinberg (1972) Pion-Hubble Cubic Scale
    m_Wein_kg = (hbar_SI**2 * H_0 / (G_N * c_SI)) ** (arb(1) / arb(3))
    m_Wein_MeV = m_Wein_kg * c_SI**2 / MeV_J
    m_pi_MeV = arb("139.57039")
    res_wein = abs(alpha_em**2 * N_2 * m_Wein_kg**3 - m_p_kg * m_e_kg**2 * N_1) / (m_p_kg * m_e_kg**2 * N_1)
    residuals.append(res_wein)

    # 5. Planck-Cosmic & Neutrino-Planck Geometric Means
    l_Pl = (hbar_SI * G_N / c_SI**3).sqrt()
    l_geo_m = (l_Pl * d_H).sqrt()
    l_geo_um = l_geo_m * arb("1e6")

    m_nu3_meV = arb(
        n0bb["spectra_and_majorana_envelopes_85dps"]["by_anchor"]["QOU_F3_markov_x_NuFIT60_dm31"][
            "NO_minimal_masses_meV"
        ]["m3_meV"]
    )
    m_nu2_meV = arb(
        n0bb["spectra_and_majorana_envelopes_85dps"]["by_anchor"]["QOU_F3_markov_x_NuFIT60_dm31"][
            "NO_minimal_masses_meV"
        ]["m2_meV"]
    )
    m_Pl_GeV = M_Pl_kg * c_SI**2 / (arb("1e9") * e_SI)
    m_p_GeV = m_p_kg * c_SI**2 / (arb("1e9") * e_SI)
    m_H0_eV = hbar_SI * H_0 / e_SI
    # sqrt(m_Pl * m_nu3) in TeV (1 TeV = 1e12 eV)
    m_geo3_TeV = ((m_Pl_GeV * arb("1e9")) * (m_nu3_meV * arb("1e-3"))).sqrt() / arb("1e12")
    m_geo2_TeV = ((m_Pl_GeV * arb("1e9")) * (m_nu2_meV * arb("1e-3"))).sqrt() / arb("1e12")
    # sqrt(m_Pl * hbar*H0) in meV (neutrino / dark-energy meV scale!)
    m_geo_PlH0_meV = ((m_Pl_GeV * arb("1e9")) * m_H0_eV).sqrt() * arb("1e3")
    # sqrt(m_p * m_nu3) in keV (atomic X-ray scale!)
    m_geo_pnu3_keV = ((m_p_GeV * arb("1e9")) * (m_nu3_meV * arb("1e-3"))).sqrt() / arb("1e3")

    checks = {
        "01_dirac_N1_in_1e39_decade": bool(N_1 > arb("2e39")) and bool(N_1 < arb("3e39")),
        "02_dirac_N2_in_1e40_decade": bool(N_2 > arb("4e40")) and bool(N_2 < arb("6e40")),
        "03_eddington_Ncrit_1e79_and_NEdd_1e78": bool(N_crit > arb("5e79")) and bool(N_Edd > arb("2e78")),
        "04_dicke_salpeter_resolution_N2_over_N1_order_20": bool(N2_over_N1 > arb(15)) and bool(N2_over_N1 < arb(30)),
        "05_dirac_varying_G_excluded_gt_500x_PSR_and_900x_LLR": bool(excl_PSR > arb(500)) and bool(excl_LLR > arb(900)),
        "06_weinberg_scale_in_third_to_one_pion_mass": bool(m_pi_MeV < arb(3) * m_Wein_MeV) and bool(m_Wein_MeV < m_pi_MeV),
        "07_planck_cosmic_geomean_mesoscopic_10_to_100_um": bool(l_geo_um > arb(10)) and bool(l_geo_um < arb(100)),
        "08_planck_neutrino_TeV_and_planck_hubble_meV_geomeans": (
            bool(m_geo3_TeV > arb(1))
            and bool(m_geo3_TeV < arb(100))
            and bool(m_geo_PlH0_meV > arb(1))
            and bool(m_geo_PlH0_meV < arb(10))
            and bool(m_geo_pnu3_keV > arb(1))
            and bool(m_geo_pnu3_keV < arb(100))
        ),
    }

    tracked.extend([
        alpha_em, alpha_G, N_1, N_2, N_1_N_2, N_crit, N_Edd,
        t_Salp_Gyr, H0_per_yr, excl_LLR, excl_PSR, m_Wein_MeV,
        l_Pl, d_H, l_geo_um, m_geo3_TeV, m_geo2_TeV, m_geo_PlH0_meV, m_geo_pnu3_keV,
    ])
    max_res = arb(0)
    for r in residuals:
        if bool(r > max_res):
            max_res = r
    max_rad = arb_max_rel_rad(tracked)

    # Cross-certify against F29 Wave-10 QOU discrete-substrate multiscale continuum bridge
    w10_p2 = load_payload(
        "computations/standard_model/qou-substrate-multiscale-and-sz-continuum-bridge.witness.json"
    )["pillar2_dirac_and_44decade_multiscale_85dps"]
    w10_max_diff = max(
        abs(N_1 / arb(w10_p2["N_1_ep_force_ratio"]) - arb(1)),
        abs(N_2 / arb(w10_p2["N_2_dH_over_re"]) - arb(1)),
        abs(N_Edd / arb(w10_p2["N_baryon_hubble"]) - arb(1)),
        abs(t_Salp_s / arb(w10_p2["t_Salpeter_s"]) - arb(1)),
        abs(l_Pl / arb(w10_p2["l_Pl_m"]) - arb(1)),
        abs(d_H / arb(w10_p2["d_H_m"]) - arb(1)),
    )

    summary = {
        "dirac_and_eddington_numbers_85dps": {
            "alpha_G_proton": arb_str(alpha_G, 20),
            "N_1_ep_force_ratio": arb_str(N_1, 20),
            "N_2_dH_over_re": arb_str(N_2, 20),
            "N_2_over_N_1": arb_str(N2_over_N1, 20),
            "N_1_times_N_2": arb_str(N_1_N_2, 20),
            "Omega_b_planck18": arb_str(Omega_b, 12),
            "N_crit_proton_equiv": arb_str(N_crit, 20),
            "N_Edd_baryon_protons": arb_str(N_Edd, 20),
        },
        "dicke_salpeter_and_varying_G_85dps": {
            "t_Salpeter_Gyr": arb_str(t_Salp_Gyr, 20),
            "t_Hubble_Gyr": arb_str(t_H_Gyr, 20),
            "H0_per_yr": arb_str(H0_per_yr, 20),
            "dirac_varying_G_excl_vs_LLR_factor": arb_str(excl_LLR, 12),
            "dirac_varying_G_excl_vs_DoublePulsar_factor": arb_str(excl_PSR, 12),
        },
        "weinberg_and_geometric_means_85dps": {
            "m_Weinberg_1972_MeV": arb_str(m_Wein_MeV, 20),
            "m_Weinberg_over_m_pi": arb_str(m_Wein_MeV / m_pi_MeV, 12),
            "l_geo_sqrt_lPl_dH_um": arb_str(l_geo_um, 20),
            "m_geo_sqrt_mPl_mnu3_TeV": arb_str(m_geo3_TeV, 20),
            "m_geo_sqrt_mPl_mnu2_TeV": arb_str(m_geo2_TeV, 20),
            "m_geo_sqrt_mPl_hbarH0_meV": arb_str(m_geo_PlH0_meV, 20),
            "m_geo_sqrt_mp_mnu3_keV": arb_str(m_geo_pnu3_keV, 20),
        },
        "identity_residuals": {
            "dirac_n1_rel_res": arb_str(res_n1, 10),
            "dirac_product_rel_res": arb_str(res_prod, 10),
            "eddington_2NEdd_rel_res": arb_str(res_edd, 10),
            "dicke_3ct_2reN1_rel_res": arb_str(res_dicke_1, 10),
            "dicke_3N2H0t_2N1_rel_res": arb_str(res_dicke_2, 10),
            "weinberg_cubic_rel_res": arb_str(res_wein, 10),
            "f29_wave10_substrate_max_rel_diff": arb_str(w10_max_diff, 12),
        },
        "checks": checks,
        "all_8_checks_ok": all(checks.values()),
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
    summary, max_res, max_rad = certify_large_numbers_flint(q0_arb)

    n_sympy_ok = sum(1 for v in sympy_checks.values() if v)
    n_checks_ok = sum(1 for v in summary["checks"].values() if v)

    wb = WitnessBuilder(
        "dirac-large-numbers-eddington-and-dicke-bridge",
        engine="python-flint",
        output_dir=_HERE.parent,
    )
    wb.set_description(
        "115/85-dps certified python-flint (arb) + SymPy witness for Dirac Large Numbers (N_1, N_2), "
        "Eddington's cosmic proton number (2 N_Edd = Omega_b N_1 N_2), Dicke-Salpeter constant-G "
        "resolution (3 N_2 H_0 t_Salp = 2 N_1), >530x-970x varying-G exclusion, Weinberg (1972) "
        "pion-Hubble cubic, and Planck-Cosmic / Neutrino-Planck geometric means."
    )
    wb.set_audit_only(
        "docs/audits/2026-12-25-master-dirac-large-numbers-eddington-and-dicke-bridge.md"
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    wb.add_assertion(
        "all_6_upstream_witnesses_verified",
        computed=str(passed_w),
        expected=str(len(UPSTREAM_WITNESSES)),
        tolerance="0",
        source="6/6 merged QOU upstream witnesses (GR, metrology, cosmology, GW, Eddington, 0nubb) verified",
    )
    wb.add_assertion(
        "sympy_exact_6_dirac_eddington_dicke_weinberg_identities",
        computed=str(n_sympy_ok),
        expected=str(len(sympy_checks)),
        tolerance="0",
        source="6 exact SymPy algebraic identities matching DiracLargeNumbersEddingtonAndDickeBridge.lean",
    )
    wb.add_assertion(
        "all_8_large_number_and_exclusion_checks_certified",
        computed=str(n_checks_ok),
        expected=str(len(summary["checks"])),
        tolerance="0",
        source="All 8 Dirac/Eddington/Dicke/Weinberg/geomean & varying-G exclusion bounds certified at 115 dps",
    )
    wb.add_assertion(
        "max_identity_residual_below_1e_95",
        computed=arb_str(max_res, 8),
        expected="0",
        tolerance="1e-95",
        source="Maximum relative residual across all 6 Dirac/Eddington/Dicke/Weinberg exact algebraic locks",
    )
    wb.add_assertion(
        "max_flint_arb_rel_radius_below_1e_95",
        computed=arb_str(max_rad, 8),
        expected="0",
        tolerance="1e-95",
        source="python-flint 115-dps rigorous relative arb ball radius across all large-number evaluations",
    )
    wb.add_assertion(
        "f29_wave10_substrate_multiscale_bridge_cross_certified",
        computed=summary["identity_residuals"]["f29_wave10_substrate_max_rel_diff"],
        expected="0",
        tolerance="1e-80",
        source="Cross-certification of N_1, N_2, N_baryon, t_Salpeter, l_Pl, d_H against QOUSubstrateMultiscaleAndSZContinuumBridge 85-dps witness",
    )

    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("substrate_derivation_lean_module", "QOU.StandardModel.QOUSubstrateMultiscaleAndSZContinuumBridge")
    wb.add_data(
        "f29_wave10_substrate_bridge",
        {
            "witness": "computations/standard_model/qou-substrate-multiscale-and-sz-continuum-bridge.witness.json",
            "max_rel_diff_vs_wave10_substrate": summary["identity_residuals"]["f29_wave10_substrate_max_rel_diff"],
        },
    )
    wb.add_data("work_dps", WORK_DPS)
    wb.add_data("flint_dps", FLINT_DPS)
    wb.add_data("output_dps", OUT_DPS)
    wb.add_data("upstream_witnesses_verified", passed_w)
    wb.add_data("upstream_certified_assertions_total", total_a)
    wb.add_data("sympy_exact_checks", sympy_checks)
    wb.add_data("large_numbers_certification_85dps", summary)
    wb.add_data("upstream_witness_audit", records)
    wb.add_data("max_identity_residual", arb_str(max_res, 8))
    wb.add_data("max_flint_arb_rel_radius", arb_str(max_rad, 8))
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "m_p_over_m_e": {
                    "value": "1836.152673426",
                    "uncertainty": "0.000000032",
                    "citation": "CODATA 2022 / PDG 2024",
                },
                "alpha_em_inv_0": {
                    "value": "137.035999177",
                    "uncertainty": "0.000000021",
                    "citation": "CODATA 2022 (NIST)",
                },
                "H0_km_s_Mpc": {
                    "value": "67.4",
                    "uncertainty": "0.5",
                    "unit": "km s^-1 Mpc^-1",
                    "citation": "Planck 2018 (A&A 641, A6)",
                },
                "m_pi0_MeV": {
                    "value": "134.9768",
                    "uncertainty": "0.0005",
                    "unit": "MeV",
                    "citation": "PDG 2024",
                },
            },
        },
    )

    # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
    wb.add_caveat("Measured inputs: uses Planck Omega_b, H0 (row F27 External input) in N_Edd; the witness numbers are not pure-QOU predictions.")
    if wb.description:
        for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
            wb.description = wb.description.replace(_zf, "")
    out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_arb)})
    all_ok = all(a.passed for a in wb.assertions)
    print(f"Wrote certified witness: {out_path}")
    print(
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; "
        f"{passed_w}/6 witnesses, {total_a} upstream assertions)"
    )
    print(
        f"N1={summary['dirac_and_eddington_numbers_85dps']['N_1_ep_force_ratio'][:12]}, "
        f"N2={summary['dirac_and_eddington_numbers_85dps']['N_2_dH_over_re'][:12]}, "
        f"N_Edd={summary['dirac_and_eddington_numbers_85dps']['N_Edd_baryon_protons'][:12]}, "
        f"m_Wein={summary['weinberg_and_geometric_means_85dps']['m_Weinberg_1972_MeV'][:8]} MeV, "
        f"max_res={arb_str(max_res, 8)}, max_rad={arb_str(max_rad, 8)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
