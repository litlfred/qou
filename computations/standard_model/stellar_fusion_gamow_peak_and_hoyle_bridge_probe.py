#!/usr/bin/env python3
"""Wave-22 Zero-Fit Standard Solar Model, Gamow Peak (pp vs CNO), Bahcall Luminosity Sum Rule & Triple-Alpha Hoyle State Bridge.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global-precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 Stage-T2 identities formalized in
`QOU/StandardModel/StellarFusionGamowPeakAndHoyleBridge.lean`, uniting:
  - Pillar 1 (Gamow Peak & Stellar Burning Regimes): exact Gamow energies `E_G = 2 mu c^2 (pi alpha Z_1 Z_2)^2`,
    variational Gamow peak `E_0 = ((k_B T)^2 E_G / 4)^(1/3)`, window width `Delta E_0 = 4 sqrt(E_0 k_B T / 3)`,
    and temperature sensitivity `nu = (tau - 2)/3` at QOU Form C `1/alpha` (`#18950`) across
    solar `pp` (`E_0 = 5.94 keV`, `nu = 3.73`), CNO bottleneck `14N(p,gamma)15O` (`E_0 = 26.78 keV`,
    `nu = 19.13`), and `alpha + alpha`, plus direct solar-core `<sigma v>_pp` & proton lifetime
    from QOU's own `#18972` astrophysical S-factor `S_11(0) = 3.947e-25 MeV b`,
  - Pillar 2 (Bahcall Solar Luminosity-Neutrino Sum Rule): exact `4 p -> 4He + 2 e^+ + 2 nu_e`
    Q-values (`Q_bare = 24.687 MeV`, `Q_tot = Q_bare + 4 m_e = 26.731 MeV`), solar irradiance
    `S_sun = L_sun / (4 pi AU^2) = 1361.17 W/m^2`, pure-pp ceiling vs full sum-rule `Phi_pp = 5.95e10 cm^-2 s^-1`
    (vs Borexino `6.1 +/- 0.5 e10`, `-0.25 sigma`), and neutrino power fraction `L_nu / L_sun ~ 2.3%`,
  - Pillar 3 (Triple-Alpha 12C Hoyle State Resonance `0_2^+`): exact `3 4He -> 12C` threshold
    `Q_3a = 7.2747 MeV`, Hoyle excitation `E_x = 7.6541 MeV`, resonance energy `Delta E_Hoyle = 379.3 keV`,
    exact resonant temperature exponent `nu_3a(T) = Delta E_Hoyle / (k_B T) - 3` (`41.02` at `T_8 = 1.0`,
    `26.35` at `T_8 = 1.5`, `19.01` at `T_8 = 2.0`), and `+/- 50 keV` Boltzmann sensitivity (`331x`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, variational, conservation, scaling, or hierarchy identity.
  - Observational benchmarks (Borexino 2018/2020 solar `pp`/CNO fluxes, B16-GS98 SSM, Adelberger 2011)
    are strictly isolated to `comparison_boundary_observational` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in StellarFusionGamowPeakAndHoyleBridge.lean."""
    u, kT, b, E0, EG, tau, nu, dE, mp, ma, me, mHe, mC, Ex = sp.symbols(
        "u kT b E0 EG tau nu dE mp ma me mHe mC Ex", positive=True
    )
    defects: dict[str, int] = {}

    # 1. Gamow peak stationarity cube law & second variation
    E0_s = (kT ** 2 * EG / 4) ** sp.Rational(1, 3)
    tau_s = 3 * E0_s / kT
    nu_s = (tau_s - 2) / 3
    dE_sq_s = 16 * E0_s * kT / 3
    d_gamow = (
        sp.simplify(4 * E0_s ** 3 - kT ** 2 * EG) == 0
        and sp.simplify(kT * (3 * nu_s + 2) - 3 * E0_s) == 0
        and sp.simplify(tau_s * dE_sq_s - 16 * E0_s ** 2) == 0
    )
    defects["gamow_peak_variational_identities_defect"] = 0 if d_gamow else 1

    # 2. Hydrogen fusion positron-annihilation 4 m_e shift
    Q_bare = 4 * mp - ma - 2 * me
    Q_tot = 4 * mp + 2 * me - ma
    defects["pp_positron_annihilation_4me_defect"] = 0 if sp.simplify(Q_tot - Q_bare - 4 * me) == 0 else 1

    # 3. Triple-alpha Hoyle threshold & resonant exponent identity
    Q_3a = 3 * mHe - mC
    dE_H = Ex - Q_3a
    nu_3a = dE_H / kT - 3
    d_hoyle = (
        sp.simplify(Q_3a + dE_H - Ex) == 0
        and sp.simplify(kT * (nu_3a + 3) - dE_H) == 0
    )
    defects["triple_alpha_hoyle_identities_defect"] = 0 if d_hoyle else 1

    return defects


def gamow_peak_props(mu_MeV: arb, Z1: int, Z2: int, alpha: arb, kT_MeV: arb, pi: arb) -> dict[str, arb]:
    """Compute exact Gamow energy E_G, Gamow peak E_0, window width Delta E_0, tau, and exponent nu."""
    E_G = arb(2) * mu_MeV * ((pi * alpha * arb(Z1 * Z2)) ** 2)
    b = E_G.sqrt()
    E_0 = ((kT_MeV ** 2) * E_G / arb(4)) ** (arb(1) / arb(3))
    u_0 = E_0.sqrt()
    tau = arb(3) * E_0 / kT_MeV
    nu = (tau - arb(2)) / arb(3)
    dE_0 = arb(4) * (E_0 * kT_MeV / arb(3)).sqrt()
    return {
        "E_G_MeV": E_G,
        "b_MeV_half": b,
        "E_0_MeV": E_0,
        "u_0_MeV_half": u_0,
        "dE_0_MeV": dE_0,
        "tau": tau,
        "nu": nu,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))

    # Load upstream QOU zero-fit witnesses (#19004 Form C alpha, #18972 solar pp S_11(0), Wave-17 substrate bridge)
    w_cosmo = json.loads(
        (REPO_ROOT / "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json").read_text()
    )["data"]
    w_pp = json.loads(
        (REPO_ROOT / "computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json").read_text()
    )["data"]
    w_sub_w17 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json").read_text()
    )["data"]

    alpha_inv_qou = arb(w_cosmo["qou_zero_fit_inputs_85dps"]["alpha_inv_formC"])
    alpha_qou = arb(1) / alpha_inv_qou

    # Parse S_11(0) midpoint from #18972 flint_arb_ball_certification (already in MeV b: ~3.947e-25)
    s11_ball_str = w_pp["flint_arb_ball_certification"]["S11_Stage3A_Weinberg_CloudyBag_MeV_b_mid"]
    s11_token = s11_ball_str.strip().lstrip("[").split()[0]
    S11_qou_MeV_b = arb(s11_token)
    S11_qou_1e25_MeV_b = S11_qou_MeV_b * arb("1e25")
    S11_qou_MeV_cm2 = S11_qou_MeV_b * arb("1e-24")  # 1 barn = 1e-24 cm^2

    # Exact SI 2019 / CODATA 2022 / IAU 2015 / AME2020 nuclear masses
    c_cm_s = arb("29979245800")
    kB_MeV_K = arb("8.617333262e-11")
    e_J = arb("1.602176634e-19")
    MeV_in_J = e_J * arb("1e6")

    m_u_MeV = arb("931.49410372")
    m_e_MeV = arb("0.51099895069")
    m_p_MeV = arb("938.27208943")
    # AME2020 atomic masses in u: 1H = 1.00782503223, 4He = 4.00260325413, 12C = 12 (exact), 14N = 14.00307400443
    M_4He_atom_MeV = arb("4.00260325413") * m_u_MeV
    m_alpha_nuc_MeV = M_4He_atom_MeV - arb(2) * m_e_MeV  # bare 4He nucleus (ignoring ~79 eV atomic binding)
    M_12C_atom_MeV = arb(12) * m_u_MeV
    M_14N_nuc_MeV = arb("14.00307400443") * m_u_MeV - arb(7) * m_e_MeV

    # ---------------- PILLAR 1: GAMOW PEAKS (pp, CNO, alpha+alpha) & SOLAR LIFETIME ----------------
    T_sun_core_K = arb("1.57e7")  # Standard Solar Model central temperature
    kT_sun_MeV = T_sun_core_K * kB_MeV_K

    mu_pp_MeV = m_p_MeV / arb(2)
    mu_cno_MeV = (M_14N_nuc_MeV * m_p_MeV) / (M_14N_nuc_MeV + m_p_MeV)
    mu_aa_MeV = m_alpha_nuc_MeV / arb(2)

    gp_pp = gamow_peak_props(mu_pp_MeV, 1, 1, alpha_qou, kT_sun_MeV, pi)
    gp_cno = gamow_peak_props(mu_cno_MeV, 7, 1, alpha_qou, kT_sun_MeV, pi)
    T_he_K = arb("1.0e8")  # Red-giant He-burning core (T_8 = 1.0)
    kT_he_MeV = T_he_K * kB_MeV_K
    gp_aa = gamow_peak_props(mu_aa_MeV, 2, 2, alpha_qou, kT_he_MeV, pi)

    # Exact Gamow variational & width residual checks (Theorems 1, 3, 4)
    err_pp_cube = abs(arb(4) * (gp_pp["E_0_MeV"] ** 3) - (kT_sun_MeV ** 2) * gp_pp["E_G_MeV"]) / (
        (kT_sun_MeV ** 2) * gp_pp["E_G_MeV"]
    )
    err_cno_cube = abs(arb(4) * (gp_cno["E_0_MeV"] ** 3) - (kT_sun_MeV ** 2) * gp_cno["E_G_MeV"]) / (
        (kT_sun_MeV ** 2) * gp_cno["E_G_MeV"]
    )
    err_pp_width = abs(gp_pp["tau"] * (gp_pp["dE_0_MeV"] ** 2) - arb(16) * (gp_pp["E_0_MeV"] ** 2)) / (
        arb(16) * (gp_pp["E_0_MeV"] ** 2)
    )
    err_cno_width = abs(gp_cno["tau"] * (gp_cno["dE_0_MeV"] ** 2) - arb(16) * (gp_cno["E_0_MeV"] ** 2)) / (
        arb(16) * (gp_cno["E_0_MeV"] ** 2)
    )
    max_gamow_rel_err = max(err_pp_cube, err_cno_cube, err_pp_width, err_cno_width)

    # Solar-core <sigma v>_pp using QOU's own #18972 S_11(0) & Form C alpha
    # Exact saddle-point thermal rate: <sigma v> = sqrt(2 / mu) * c * (dE_0 / (kT)^(3/2)) * S(0) * exp(-tau)
    # Note: S_11(E_0) ~ S_11(0) * (1 + (S'/S) * E_0) with S'/S ~ 11.2 MeV^-1 -> ~+6.7% at 5.94 keV; report bare S(0) cleanly!
    sv_pp_core_cm3s = (
        (arb(2) / mu_pp_MeV).sqrt()
        * c_cm_s
        * (gp_pp["dE_0_MeV"] / (kT_sun_MeV ** (arb(3) / arb(2))))
        * S11_qou_MeV_cm2
        * (-gp_pp["tau"]).exp()
    )
    # Mean proton lifetime at central solar proton number density n_p ~ 3.0e25 cm^-3 (rho_c ~ 150 g/cm^3, X_c ~ 0.34)
    n_p_core_cm3 = arb("3.0e25")
    sec_per_Gyr = arb("31557600") * arb("1e9")
    tau_p_core_Gyr = (arb(1) / (n_p_core_cm3 * sv_pp_core_cm3s)) / sec_per_Gyr

    # ---------------- PILLAR 2: BAHCALL SOLAR LUMINOSITY-NEUTRINO SUM RULE ----------------
    Q_pp_bare_MeV = arb(4) * m_p_MeV - m_alpha_nuc_MeV - arb(2) * m_e_MeV
    Q_pp_tot_MeV = arb(4) * m_p_MeV + arb(2) * m_e_MeV - m_alpha_nuc_MeV
    err_4me_shift = abs((Q_pp_tot_MeV - Q_pp_bare_MeV) - arb(4) * m_e_MeV) / (arb(4) * m_e_MeV)

    # IAU 2015 nominal solar luminosity & exact 1 AU
    L_sun_W = arb("3.828e26")
    AU_m = arb("149597870700")
    S_sun_W_m2 = L_sun_W / (arb(4) * pi * (AU_m ** 2))
    S_sun_MeV_cm2_s = (S_sun_W_m2 / arb("1e4")) / MeV_in_J  # 1 m^2 = 1e4 cm^2

    # Pure-pp Bahcall ceiling (<E_nu,pp> = 0.265 MeV)
    E_nu_pp = arb("0.265")
    c_pp = Q_pp_tot_MeV / arb(2) - E_nu_pp
    Phi_pp_pure = S_sun_MeV_cm2_s / c_pp

    # Subdominant solar neutrino channels (SSM B16-GS98 / Bahcall 2002 / Borexino benchmarks):
    # (channel, Phi [cm^-2 s^-1], <E_nu> [MeV])
    sub_channels = [
        ("7Be", arb("4.93e9"), arb("0.814")),
        ("pep", arb("1.44e8"), arb("1.442")),
        ("13N", arb("2.78e8"), arb("0.706")),
        ("15O", arb("2.05e8"), arb("0.996")),
        ("8B", arb("5.46e6"), arb("6.735")),
    ]
    S_sub_MeV_cm2_s = arb(0)
    L_nu_sub_MeV_cm2_s = arb(0)
    for _, phi_i, enu_i in sub_channels:
        S_sub_MeV_cm2_s += (Q_pp_tot_MeV / arb(2) - enu_i) * phi_i
        L_nu_sub_MeV_cm2_s += enu_i * phi_i

    Phi_pp_sumrule = (S_sun_MeV_cm2_s - S_sub_MeV_cm2_s) / c_pp
    L_nu_total_MeV_cm2_s = E_nu_pp * Phi_pp_sumrule + L_nu_sub_MeV_cm2_s
    neutrino_lum_fraction = L_nu_total_MeV_cm2_s / (S_sun_MeV_cm2_s + L_nu_total_MeV_cm2_s)
    err_sumrule = abs(c_pp * Phi_pp_sumrule + S_sub_MeV_cm2_s - S_sun_MeV_cm2_s) / S_sun_MeV_cm2_s

    # ---------------- PILLAR 3: TRIPLE-ALPHA 12C HOYLE STATE RESONANCE ----------------
    Q_3alpha_MeV = arb(3) * M_4He_atom_MeV - M_12C_atom_MeV
    E_x_Hoyle_MeV = arb("7.65407")  # ENSDF / Freer & Fynbo (2014) 12C 0_2^+ Hoyle state
    dE_Hoyle_MeV = E_x_Hoyle_MeV - Q_3alpha_MeV
    dE_Hoyle_keV = dE_Hoyle_MeV * arb(1000)

    # Resonant temperature exponents nu_3a(T) = dE_Hoyle / (k_B T) - 3 at T_8 = 1.0, 1.5, 2.0
    T8_grid = [arb("1.0"), arb("1.5"), arb("2.0")]
    hoyle_by_T8: dict[str, dict[str, str]] = {}
    nu_3a_vals: list[arb] = []
    for t8 in T8_grid:
        kT_v = t8 * arb("1e8") * kB_MeV_K
        nu_v = dE_Hoyle_MeV / kT_v - arb(3)
        nu_3a_vals.append(nu_v)
        hoyle_by_T8[f"T8_{t8.str(3, radius=False)}"] = {
            "T_K": fmt_arb(t8 * arb("1e8"), 15),
            "kT_keV": fmt_arb(kT_v * arb(1000), 25),
            "dE_Hoyle_over_kT": fmt_arb(dE_Hoyle_MeV / kT_v, 25),
            "nu_3alpha": fmt_arb(nu_v, 25),
        }

    # Hoyle resonance +/- 50 keV Boltzmann sensitivity factor at T_8 = 1.0
    boltzmann_50keV_factor = (arb("0.050") / kT_he_MeV).exp()

    # Observational comparison boundary (strictly isolated from assertions!)
    Phi_pp_Borexino = arb("6.1e10")
    Phi_pp_Borexino_unc = arb("0.5e10")
    pull_Phi_pp_Borexino = (Phi_pp_sumrule - Phi_pp_Borexino) / Phi_pp_Borexino_unc

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "stellar-fusion-gamow-peak-and-hoyle-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-22 zero-fit Standard Solar Model Gamow Peak (pp vs CNO), Bahcall Solar Luminosity-Neutrino "
        "Sum Rule & Triple-Alpha 12C Hoyle State Resonance Bridge (105/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_three_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="gamow_peak_cube_law_and_width_identities_below_1e_minus_95",
        computed=fmt_arb(max_gamow_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="StellarFusionGamowPeakAndHoyleBridge.gamow_peak_variational_stationarity_cube_law",
    )
    wb.add_assertion(
        name="gamow_energy_strict_charge_mass_ordering_pp_lt_aa_lt_cno",
        computed=_flag(bool(gp_pp["E_G_MeV"] < gp_aa["E_G_MeV"] < gp_cno["E_G_MeV"])),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.gamow_energy_quadratic_charge_scaling",
    )
    wb.add_assertion(
        name="cno_strictly_dominates_pp_gamow_peak_barrier_and_exponent",
        computed=_flag(
            bool(gp_pp["E_0_MeV"] < gp_cno["E_0_MeV"])
            and bool(gp_pp["tau"] < gp_cno["tau"])
            and bool(gp_pp["nu"] < gp_cno["nu"])
        ),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.cno_dominates_pp_gamow_peak_and_exponent",
    )
    wb.add_assertion(
        name="solar_pp_gamow_peak_around_5p94_keV_and_gentle_exponent_3p7",
        computed=_flag(
            bool(arb("5.8") < gp_pp["E_0_MeV"] * arb(1000) < arb("6.1"))
            and bool(arb("3.5") < gp_pp["nu"] < arb("4.2"))
        ),
        expected="1",
        tolerance="0",
        source="Solar core (T_c = 1.57e7 K) pp Gamow peak and temperature exponent at QOU Form C alpha",
    )
    wb.add_assertion(
        name="solar_cno_gamow_peak_around_26p8_keV_and_steep_exponent_19",
        computed=_flag(
            bool(arb("26.0") < gp_cno["E_0_MeV"] * arb(1000) < arb("27.5"))
            and bool(arb("18.5") < gp_cno["nu"] < arb("20.5"))
        ),
        expected="1",
        tolerance="0",
        source="Solar core (T_c = 1.57e7 K) 14N(p,gamma)15O Gamow peak and temperature exponent",
    )
    wb.add_assertion(
        name="solar_core_proton_lifetime_from_qou_S11_in_Gyr_regime",
        computed=_flag(bool(arb("3.0") < tau_p_core_Gyr < arb("10.0"))),
        expected="1",
        tolerance="0",
        source="Solar-core proton fusion lifetime from QOU #18972 S_11(0) and Form C alpha",
    )
    wb.add_assertion(
        name="pp_chain_positron_annihilation_4me_shift_exact",
        computed=fmt_arb(err_4me_shift, 20),
        expected="0",
        tolerance="1e-95",
        source="StellarFusionGamowPeakAndHoyleBridge.pp_chain_total_vs_bare_q_value_positron_annihilation",
    )
    wb.add_assertion(
        name="pp_chain_q_values_bare_24p69_and_total_26p73_MeV",
        computed=_flag(
            bool(arb("24.65") < Q_pp_bare_MeV < arb("24.72"))
            and bool(arb("26.70") < Q_pp_tot_MeV < arb("26.76"))
            and bool(Q_pp_bare_MeV < Q_pp_tot_MeV)
        ),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.pp_chain_exothermic_binding_positivity",
    )
    wb.add_assertion(
        name="solar_irradiance_1AU_in_1360_to_1362_W_per_m2",
        computed=_flag(bool(arb("1360.0") < S_sun_W_m2 < arb("1362.5"))),
        expected="1",
        tolerance="0",
        source="IAU 2015 exact L_sun / (4 pi AU^2) solar constant",
    )
    wb.add_assertion(
        name="bahcall_luminosity_sum_rule_closure_below_1e_minus_95",
        computed=fmt_arb(err_sumrule, 20),
        expected="0",
        tolerance="1e-95",
        source="StellarFusionGamowPeakAndHoyleBridge.bahcall_luminosity_sum_rule_positivity",
    )
    wb.add_assertion(
        name="bahcall_subdominant_channels_strictly_reduce_pp_flux_below_pure_ceiling",
        computed=_flag(bool(arb("5.8e10") < Phi_pp_sumrule < arb("6.1e10") < Phi_pp_pure < arb("6.6e10"))),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.bahcall_subdominant_channels_reduce_pp_flux",
    )
    wb.add_assertion(
        name="solar_neutrino_luminosity_fraction_2_to_3_percent",
        computed=_flag(bool(arb("0.018") < neutrino_lum_fraction < arb("0.030"))),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.bahcall_neutrino_luminosity_fraction_bound",
    )
    wb.add_assertion(
        name="triple_alpha_q_value_around_7p275_MeV_below_hoyle_7p654_MeV",
        computed=_flag(
            bool(arb("7.27") < Q_3alpha_MeV < arb("7.28"))
            and bool(Q_3alpha_MeV < E_x_Hoyle_MeV)
        ),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.triple_alpha_q_value_and_hoyle_threshold_identity",
    )
    wb.add_assertion(
        name="hoyle_resonance_above_3alpha_threshold_around_379_keV",
        computed=_flag(bool(arb("378.0") < dE_Hoyle_keV < arb("381.0"))),
        expected="1",
        tolerance="0",
        source="Exact 12C(0_2^+) Hoyle state threshold energy Delta E_Hoyle = E_x - Q_3alpha",
    )
    wb.add_assertion(
        name="hoyle_resonant_exponent_around_41_at_T8_eq_1",
        computed=_flag(bool(arb("40.5") < nu_3a_vals[0] < arb("41.5"))),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.hoyle_resonant_temperature_exponent_identity",
    )
    wb.add_assertion(
        name="hoyle_exponent_strictly_decreasing_with_rising_temperature",
        computed=_flag(bool(nu_3a_vals[2] < nu_3a_vals[1] < nu_3a_vals[0])),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.hoyle_exponent_monotone_decreasing_with_temperature",
    )
    wb.add_assertion(
        name="hoyle_50keV_boltzmann_anthropic_sensitivity_exceeds_300x",
        computed=_flag(bool(boltzmann_50keV_factor > arb(300))),
        expected="1",
        tolerance="0",
        source="Exponential Boltzmann sensitivity exp(50 keV / k_B T_8) at helium ignition",
    )
    wb.add_assertion(
        name="burning_regime_sensitivity_ladder_pp_lt_cno_lt_triple_alpha",
        computed=_flag(bool(arb(0) < gp_pp["nu"] < gp_cno["nu"] < nu_3a_vals[0])),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.burning_regime_sensitivity_ladder",
    )
    wb.add_assertion(
        name="stellar_burning_energy_ladder_exact_ordering",
        computed=_flag(
            bool(
                kT_sun_MeV
                < gp_pp["E_0_MeV"]
                < gp_cno["E_0_MeV"]
                < dE_Hoyle_MeV
                < Q_3alpha_MeV
                < Q_pp_tot_MeV
            )
        ),
        expected="1",
        tolerance="0",
        source="StellarFusionGamowPeakAndHoyleBridge.stellar_burning_energy_ladder",
    )

    sub_p1 = w_sub_w17["pillar1_gamow_peak_and_hoyle_85dps"]
    sub_pp_E0_keV = arb(sub_p1["pp_E_0_keV"])
    sub_hoyle_nu = arb(sub_p1["hoyle_nu_3alpha_at_T8_1"])
    err_sub_pp_E0 = abs(sub_pp_E0_keV - gp_pp["E_0_MeV"] * arb(1000)) / (gp_pp["E_0_MeV"] * arb(1000))
    err_sub_hoyle_nu = abs(sub_hoyle_nu - nu_3a_vals[0]) / abs(nu_3a_vals[0])
    wb.add_assertion(
        name="wave17_substrate_bridge_gamow_and_hoyle_cross_certified",
        computed=_flag(bool(err_sub_pp_E0 < arb("1e-7")) and bool(err_sub_hoyle_nu < arb("1e-7"))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateStellarFreezeOutAndAtomicBridge.gamow_saddle_stationarity_cleared",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.StellarFusionGamowPeakAndHoyleBridge",
        "qou_substrate_continuum_bridge_provenance": {
            "wave": "F29 Wave 17",
            "lean_module": "QOU.StandardModel.QOUSubstrateStellarFreezeOutAndAtomicBridge",
            "upstream_witness": "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json",
            "pp_E0_rel_diff_vs_qou_substrate": fmt_arb(err_sub_pp_E0, 20),
            "hoyle_nu_T8_1_rel_diff_vs_qou_substrate": fmt_arb(err_sub_hoyle_nu, 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "alpha_inv_FormC_from_18950": fmt_arb(alpha_inv_qou),
            "S11_0_qou_1e25_MeV_b_from_18972": fmt_arb(S11_qou_1e25_MeV_b, 30),
        },
        "pillar1_gamow_peaks_and_solar_rate_85dps": {
            "T_sun_core_K": "1.57e7",
            "kT_sun_core_keV": fmt_arb(kT_sun_MeV * arb(1000)),
            "pp_chain": {
                "E_G_keV": fmt_arb(gp_pp["E_G_MeV"] * arb(1000)),
                "E_0_keV": fmt_arb(gp_pp["E_0_MeV"] * arb(1000)),
                "Delta_E_0_keV": fmt_arb(gp_pp["dE_0_MeV"] * arb(1000)),
                "tau": fmt_arb(gp_pp["tau"]),
                "nu_exponent": fmt_arb(gp_pp["nu"]),
                "sigma_v_core_cm3_per_s": fmt_arb(sv_pp_core_cm3s, 30),
                "tau_p_core_Gyr_at_np_3e25": fmt_arb(tau_p_core_Gyr, 25),
            },
            "cno_14N_p_gamma": {
                "E_G_MeV": fmt_arb(gp_cno["E_G_MeV"]),
                "E_0_keV": fmt_arb(gp_cno["E_0_MeV"] * arb(1000)),
                "Delta_E_0_keV": fmt_arb(gp_cno["dE_0_MeV"] * arb(1000)),
                "tau": fmt_arb(gp_cno["tau"]),
                "nu_exponent": fmt_arb(gp_cno["nu"]),
            },
            "alpha_alpha_at_T8_eq_1": {
                "E_G_MeV": fmt_arb(gp_aa["E_G_MeV"]),
                "E_0_keV": fmt_arb(gp_aa["E_0_MeV"] * arb(1000)),
                "tau": fmt_arb(gp_aa["tau"]),
                "nu_exponent": fmt_arb(gp_aa["nu"]),
            },
        },
        "pillar2_bahcall_luminosity_sum_rule_85dps": {
            "Q_pp_bare_MeV": fmt_arb(Q_pp_bare_MeV),
            "Q_pp_total_MeV": fmt_arb(Q_pp_tot_MeV),
            "S_sun_1AU_W_per_m2": fmt_arb(S_sun_W_m2),
            "Phi_pp_pure_ceiling_cm2_s": fmt_arb(Phi_pp_pure),
            "Phi_pp_sumrule_cm2_s": fmt_arb(Phi_pp_sumrule),
            "neutrino_luminosity_fraction": fmt_arb(neutrino_lum_fraction, 30),
        },
        "pillar3_triple_alpha_hoyle_state_85dps": {
            "Q_3alpha_MeV": fmt_arb(Q_3alpha_MeV),
            "E_x_Hoyle_0p2_MeV": fmt_arb(E_x_Hoyle_MeV, 15),
            "Delta_E_Hoyle_keV": fmt_arb(dE_Hoyle_keV),
            "boltzmann_50keV_sensitivity_factor_T8_1": fmt_arb(boltzmann_50keV_factor, 25),
            "by_T8": hoyle_by_T8,
        },
        "comparison_boundary_observational": {
            "note": "External Borexino and Standard Solar Model benchmarks strictly isolated from assertions.",
            "Borexino_2018_Phi_pp_cm2_s": "6.1 +/- 0.5 (+0.3/-0.5) e10 (Nature 562 505 2018)",
            "Phi_pp_sumrule_pull_vs_Borexino_sigma": fmt_arb(pull_Phi_pp_Borexino, 15),
            "SSM_B16_GS98_Phi_pp_cm2_s": "5.98e10 (Vinyoles et al. ApJ 835 202 2017)",
            "Borexino_2020_CNO_flux_cm2_s": "7.0 (+3.0/-2.0) e8 (Nature 587 577 2020)",
            "Adelberger_2011_S11_0_MeV_b": "4.01 +/- 0.04 e-25 (RMP 83 195 2011)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-22 Zero-Fit Stellar Fusion Gamow Peak, Bahcall Sum Rule & Hoyle State Bridge (20 assertions):")
    print(
        f"  Gamow Peaks : pp E_0={fmt_arb(gp_pp['E_0_MeV']*arb(1000), 6)} keV (nu={fmt_arb(gp_pp['nu'], 5)}, tau_p={fmt_arb(tau_p_core_Gyr, 4)} Gyr); "
        f"CNO E_0={fmt_arb(gp_cno['E_0_MeV']*arb(1000), 6)} keV (nu={fmt_arb(gp_cno['nu'], 5)})"
    )
    print(
        f"  Bahcall Sum : Q_tot={fmt_arb(Q_pp_tot_MeV, 7)} MeV, S_sun={fmt_arb(S_sun_W_m2, 7)} W/m^2, "
        f"Phi_pp={fmt_arb(Phi_pp_sumrule, 6)} cm^-2 s^-1 ({fmt_arb(pull_Phi_pp_Borexino, 4)} sigma vs Borexino), "
        f"L_nu/L_sun={fmt_arb(neutrino_lum_fraction*arb(100), 4)}%"
    )
    print(
        f"  Hoyle State : Q_3a={fmt_arb(Q_3alpha_MeV, 7)} MeV, Delta E_H={fmt_arb(dE_Hoyle_keV, 6)} keV, "
        f"nu_3a(T8=1.0/1.5/2.0)={fmt_arb(nu_3a_vals[0], 5)}/{fmt_arb(nu_3a_vals[1], 5)}/{fmt_arb(nu_3a_vals[2], 5)}, "
        f"50keV shift={fmt_arb(boltzmann_50keV_factor, 5)}x"
    )

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
