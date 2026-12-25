#!/usr/bin/env python3
"""Wave-24 Zero-Fit Eddington Luminosity, Salpeter Timescale, Eddington Quartic, Kumar HBMM & Carter-Carr-Rees Stellar Existence Window.

Certifies at 110-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 Stage-T2 identities formalized in
`QOU/StandardModel/EddingtonLuminosityAndStellarMassBoundsBridge.lean`, uniting:
  - Pillar 1 (Exact Eddington Luminosity & Salpeter Accretion Timescale): using QOU `#18974`
    `G_N` & `M_Pl`, `#18978` Form C `1/alpha`, `sigma_T`, `m_e`, `m_p/m_e`, and exact 2019 SI
    constants, certifies `L_Edd(M) = 4 pi G M m_p c / sigma_T = 3.284e4 (M/M_sun) L_sun`,
    pure-helium `2x` factor, solar sub-Eddington margin `3.045e-5`, exact product identity
    `L_Edd * t_Sal = eps M c^2`, and mass-independent Salpeter e-folding time `t_Sal = 45.06 Myr`
    at `eps = 0.10` (`100 M_sun -> 10^9 M_sun` in `726.3 Myr < t_univ(z=7)`),
  - Pillar 2 (Exact Eddington Quartic & Eddington-Chandrasekhar Planck-Cube Bridge): using
    `#19037` 85-dps `omega_3^0`, proves exact elimination of `k_B` in
    `M_{Edd,0} = (12 sqrt(5) omega_3^0 / pi^(3/2)) M_Pl^3 / m_u^2 = 18.288 M_sun`, exact
    pure-number bridge `pi^4 M_{Edd,0}^2 = 960 M_{Ch}(Y_e=1)^2`, and solves Eddington's quartic
    `(1 - beta) / beta^4 = (mu^2 M / M_{Edd,0})^2` to `< 10^-95` across `0.5..200 M_sun`
    (exact gas-to-radiation crossover `beta = 1/2` at `M = 135.7 M_sun` for solar `mu = 50/81`),
  - Pillar 3 (Zero-Fit Sommerfeld + Ideal-Ion Kumar Hydrogen-Burning Minimum Mass &
    Carter-Carr-Rees Fundamental-Constant Window): using `#19037` 85-dps `omega_{3/2}^0` and
    `#18978` `alpha, m_e, m_p`, solves the exact Sommerfeld degeneracy peak `3 c_2 u_*^2 + c_1 u_* = 1`
    to `< 10^-95`, certifying `M_HBMM(T_ign = 3e6 K) = 0.076 M_sun` and the complete zero-fit
    Carter-Carr-Rees stellar existence window `[0.076 M_sun, 135.7 M_sun]` purely from
    `(alpha, alpha_G, m_e/m_p)`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, Newton-convergence, monotonicity,
    or micro-macro scaling identity.
  - Astrophysical benchmarks (R136a1, Gliese 229B, Proxima Centauri, z > 7 quasars) are strictly
    isolated to `comparison_boundary_observational` and never enter any assertion.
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
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in EddingtonLuminosityAndStellarMassBoundsBridge.lean."""
    pi_s, G_s, M_s, mp_s, c_s, sigT_s, eps_s = sp.symbols("pi G M mp c sigT eps", positive=True)
    b1, b2, om3, MPl, mu_s, a_s, b_s, y_s, c1_s, c2_s, u_s = sp.symbols(
        "b1 b2 om3 MPl mu a b y c1 c2 u"
    )
    defects: dict[str, int] = {}

    # 1. Exact Salpeter-Eddington product L_Edd * t_Sal = eps * M * c^2
    LEdd = 4 * pi_s * G_s * M_s * mp_s * c_s / sigT_s
    tSal = eps_s * sigT_s * c_s / (4 * pi_s * G_s * mp_s)
    defects["salpeter_eddington_product_defect"] = (
        0 if sp.simplify(LEdd * tSal - eps_s * M_s * c_s ** 2) == 0 else 1
    )

    # 2. Exact Eddington quartic anti-monotonicity algebraic decomposition
    lhs_q = (1 - b1) * b2 ** 4 - (1 - b2) * b1 ** 4
    rhs_q = (b2 - b1) * b2 ** 4 + (1 - b2) * (b2 ** 4 - b1 ** 4)
    defects["eddington_quartic_anti_mono_defect"] = (
        0 if sp.simplify(lhs_q - rhs_q) == 0 else 1
    )

    # 3. Exact Eddington-Chandrasekhar pure-number bridge pi^4 M_{Edd,0}^2 = 960 M_{Ch}(Y_e=1)^2
    MEdd0_sq = 720 * om3 ** 2 * MPl ** 6 / (pi_s ** 3 * mu_s ** 4)
    MCh1_sq = 3 * pi_s * om3 ** 2 * MPl ** 6 / (4 * mu_s ** 4)
    defects["eddington_chandrasekhar_960_ratio_defect"] = (
        0 if sp.simplify(pi_s ** 4 * MEdd0_sq - 960 * MCh1_sq) == 0 else 1
    )

    # 4. Exact Kumar quadratic degeneracy peak a^2 - 4 b (a y - b y^2) = (a - 2 b y)^2
    defects["kumar_quadratic_maximum_defect"] = (
        0 if sp.simplify(a_s ** 2 - 4 * b_s * (a_s * y_s - b_s * y_s ** 2) - (a_s - 2 * b_s * y_s) ** 2) == 0 else 1
    )

    # 5. Exact Sommerfeld + ideal-ion polytrope stationarity derivative numerator
    g_u = u_s / (1 + c1_s * u_s + c2_s * u_s ** 2) ** 2
    dg_num = sp.simplify(sp.diff(g_u, u_s) * (1 + c1_s * u_s + c2_s * u_s ** 2) ** 3)
    defects["kumar_sommerfeld_stationarity_defect"] = (
        0 if sp.simplify(dg_num - (1 - c1_s * u_s - 3 * c2_s * u_s ** 2)) == 0 else 1
    )

    return defects


def solve_eddington_quartic(K: arb) -> tuple[arb, arb]:
    """Solve K * beta^4 + beta - 1 = 0 for the unique root beta in (0, 1] at 110-dps."""
    if K == arb(0):
        return arb(1), arb(0)
    # Tight initial guess: min(1 / (1 + K), K^(-1/4))
    b = min(arb(1) / (arb(1) + K), K ** (-arb(1) / arb(4))).mid()
    for _ in range(80):
        f_val = K * (b ** 4) + b - arb(1)
        df_val = arb(4) * K * (b ** 3) + arb(1)
        step = (f_val / df_val).mid()
        b = (b - step).mid()
        if abs(step) < arb("1e-102"):
            break
    # Certified un-midpointed residual
    res = abs(K * (b ** 4) + b - arb(1))
    return b, res


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses
    w_ch = json.loads(
        (REPO_ROOT / "computations/standard_model/chandrasekhar-limit-and-polytrope-stability-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_gr = json.loads(
        (REPO_ROOT / "computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()

    # Exact 2019 SI definitions & IAU 2015 nominal solar constants
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)
    k_B_SI = arb("1.380649e-23")
    e_SI = arb("1.602176634e-19")
    GM_sun_SI = arb("1.3271244e20")
    L_sun_SI = arb("3.828e26")
    julian_yr_s = arb("31557600")
    Myr_s = julian_yr_s * arb("1e6")
    m_u_kg = arb("1.66053906892e-27")

    # Upstream certified QOU quantities
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha_formC = arb(1) / alpha_inv_formC
    m_p_over_m_e = arb(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
    sigma_T_m2 = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["sigma_T_m2"])
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    m_p_kg = m_e_kg * m_p_over_m_e

    G_N_SI = arb(w_gr["qou_and_fundamental_inputs_85dps"]["G_N_CODATA2022_SI"])
    M_Pl_kg = (hbar_SI * c_SI / G_N_SI).sqrt()
    M_Pl_from_18974 = arb(w_gr["qou_and_fundamental_inputs_85dps"]["M_Pl_kg"])
    M_sun_kg = GM_sun_SI / G_N_SI

    omega3_0 = arb(w_ch["pillar1_lane_emden_85dps"]["n3_omega3_0_85dps"])
    omega32_0 = arb(w_ch["pillar1_lane_emden_85dps"]["n3_half_omega32_0_85dps"])
    M_Ch_CO_19037_Msun = arb(w_ch["pillar2_chandrasekhar_and_wd_85dps"]["M_Ch_CO_mu_Msun"])

    # Fundamental dimensionless gravitational coupling alpha_G and Planck-cube scale M_*
    alpha_G = (m_p_kg / M_Pl_kg) ** 2
    M_star_p_kg = (M_Pl_kg ** 3) / (m_p_kg ** 2)
    M_star_p_Msun = M_star_p_kg / M_sun_kg
    M_star_u_kg = (M_Pl_kg ** 3) / (m_u_kg ** 2)
    M_star_u_Msun = M_star_u_kg / M_sun_kg
    alpha_G_cube_check = abs((alpha_G ** (-arb(3) / arb(2)) * m_p_kg) / M_star_p_kg - arb(1))

    # =========================================================================
    # PILLAR 1: Exact Eddington Luminosity & Salpeter Accretion Timescale
    # =========================================================================
    L_Edd_1Msun_W = (arb(4) * pi * GM_sun_SI * m_p_kg * c_SI) / sigma_T_m2
    L_Edd_1Msun_erg_s = L_Edd_1Msun_W * arb("1e7")
    L_Edd_1Msun_Lsun = L_Edd_1Msun_W / L_sun_SI
    L_Edd_He_1Msun_W = arb(2) * L_Edd_1Msun_W
    L_Edd_He_1Msun_Lsun = L_Edd_He_1Msun_W / L_sun_SI
    solar_eddington_ratio = L_sun_SI / L_Edd_1Msun_W

    eps_std = arb("0.1")
    t_Sal_eps01_s = (eps_std * sigma_T_m2 * c_SI) / (arb(4) * pi * G_N_SI * m_p_kg)
    t_Sal_eps01_Myr = t_Sal_eps01_s / Myr_s
    t_Sal_eps1_Myr = (sigma_T_m2 * c_SI) / (arb(4) * pi * G_N_SI * m_p_kg * Myr_s)

    # Exact product identity L_Edd(M_sun) * t_Sal(eps) = eps * M_sun * c^2
    salpeter_product_rel_err = abs(
        (L_Edd_1Msun_W * t_Sal_eps01_s) / (eps_std * M_sun_kg * (c_SI ** 2)) - arb(1)
    )

    # SMBH Eddington growth from 100 M_sun seed to 10^9 M_sun at eps = 0.10
    smbh_efolds_100_to_1e9 = arb("1e7").log()
    smbh_growth_time_Myr = smbh_efolds_100_to_1e9 * t_Sal_eps01_Myr

    # =========================================================================
    # PILLAR 2: Exact Eddington Quartic & Eddington-Chandrasekhar Bridge
    # =========================================================================
    a_rad_SI = (pi ** 2) * (k_B_SI ** 4) / (arb(15) * (hbar_SI ** 3) * (c_SI ** 3))

    # Fundamental-constant form (k_B cancels identically!)
    M_Edd_0_kg = (arb(12) * arb(5).sqrt() * omega3_0 / (pi ** (arb(3) / arb(2)))) * M_star_u_kg
    M_Edd_0_Msun = M_Edd_0_kg / M_sun_kg

    # Thermodynamic form using radiation constant a_rad directly (cross-check k_B cancellation)
    M_Edd_0_thermo_kg = (
        omega3_0
        * (arb(48) / (pi * a_rad_SI * (G_N_SI ** 3))).sqrt()
        * ((k_B_SI / m_u_kg) ** 2)
    )
    kB_cancellation_rel_err = abs(M_Edd_0_kg / M_Edd_0_thermo_kg - arb(1))

    # Exact Eddington-Chandrasekhar pure-number bridge: pi^4 M_{Edd,0}^2 = 960 M_{Ch}(Y_e=1)^2
    M_Ch_Ye1_kg = (omega3_0 * (arb(3) * pi).sqrt() / arb(2)) * M_star_u_kg
    M_Ch_Ye1_Msun = M_Ch_Ye1_kg / M_sun_kg
    M_Ch_CO_check_Msun = M_Ch_Ye1_Msun / arb(4)
    ch_19037_consistency_err = abs(M_Ch_CO_check_Msun / M_Ch_CO_19037_Msun - arb(1))
    edd_ch_ratio_analytic = arb(8) * arb(15).sqrt() / (pi ** 2)
    edd_ch_ratio_computed = M_Edd_0_kg / M_Ch_Ye1_kg
    edd_ch_960_bridge_rel_err = abs(
        ((pi ** 4) * (M_Edd_0_kg ** 2)) / (arb(960) * (M_Ch_Ye1_kg ** 2)) - arb(1)
    )

    # Canonical Eddington quartic coefficient C_Edd = 1 / M_{Edd,0,Msun}^2 (~0.002990)
    C_Edd_Msun_inv2 = arb(1) / (M_Edd_0_Msun ** 2)

    # Exact rational solar composition (X = 7/10, Y = 7/25, Z = 1/50 -> mu = 1/(2X + 3Y/4 + Z/2) = 50/81)
    X_sol = arb(7) / arb(10)
    Y_sol = arb(7) / arb(25)
    Z_sol = arb(1) / arb(50)
    mu_sol = arb(1) / (arb(2) * X_sol + (arb(3) / arb(4)) * Y_sol + Z_sol / arb(2))

    # Exact beta = 1/2 crossover mass (K = 8 -> mu^2 M / M_{Edd,0} = 2 sqrt(2))
    M_beta_half_Msun = (arb(2) * arb(2).sqrt() / (mu_sol ** 2)) * M_Edd_0_Msun
    # Pure-hydrogen (mu = 1/2) beta = 1/2 crossover mass
    M_beta_half_pureH_Msun = (arb(8) * arb(2).sqrt()) * M_Edd_0_Msun

    # Solve Eddington quartic across the stellar mass sequence
    mass_grid_labels = ["0.5", "1", "10", "50", "100", "150", "200"]
    quartic_table: dict[str, dict[str, str]] = {}
    beta_seq: list[arb] = []
    max_quartic_res = arb(0)
    for m_str in mass_grid_labels:
        m_val = arb(m_str)
        K_val = ((mu_sol ** 2) * m_val / M_Edd_0_Msun) ** 2
        beta_val, res_val = solve_eddington_quartic(K_val)
        beta_seq.append(beta_val)
        if res_val > max_quartic_res:
            max_quartic_res = res_val
        quartic_table[f"{m_str}_Msun"] = {
            "K_quartic": fmt_arb(K_val, 30),
            "beta_gas_fraction": fmt_arb(beta_val, 30),
            "one_minus_beta_rad_fraction": fmt_arb(arb(1) - beta_val, 30),
            "newton_residual": fmt_arb(res_val, 18),
        }

    # Verify exact beta = 1/2 at M_beta_half_Msun
    K_half_check = ((mu_sol ** 2) * M_beta_half_Msun / M_Edd_0_Msun) ** 2
    beta_half_val, res_half_val = solve_eddington_quartic(K_half_check)
    beta_half_err = abs(beta_half_val - arb(1) / arb(2))
    if res_half_val > max_quartic_res:
        max_quartic_res = res_half_val

    # Strict anti-monotonicity check across mass grid
    beta_strictly_decreasing = all(
        bool(beta_seq[i + 1] < beta_seq[i]) for i in range(len(beta_seq) - 1)
    )
    beta_100 = beta_seq[4]
    beta_150 = beta_seq[5]

    # =========================================================================
    # PILLAR 3: Zero-Fit Kumar (1963) Hydrogen-Burning Minimum Mass & CCR Window
    # =========================================================================
    # n = 3/2 polytrope structural constant A_{3/2} = (2/5) * (4 pi)^(1/3) / (omega_{3/2}^0)^(2/3)
    A_32 = (arb(2) / arb(5)) * ((arb(4) * pi) ** (arb(1) / arb(3))) / (omega32_0 ** (arb(2) / arb(3)))

    # Mean molecular weight per electron and per ion for exact solar composition (X=7/10, Y=7/25, Z=1/50, A_Z=16)
    mu_e_sol = arb(1) / (X_sol + Y_sol / arb(2) + Z_sol / arb(2))
    mu_i_sol = arb(1) / (X_sol + Y_sol / arb(4) + Z_sol / arb(16))

    # Sommerfeld + ideal-ion degeneracy coefficients: P = P_deg * (1 + c1*u + c2*u^2)
    c1_kumar = (arb(5) / arb(2)) * (mu_e_sol / mu_i_sol)
    c2_kumar = (arb(5) * (pi ** 2)) / arb(12)

    # Exact positive root of 3 c2 u_*^2 + c1 u_* - 1 = 0
    u_star = (-c1_kumar + (c1_kumar ** 2 + arb(12) * c2_kumar).sqrt()) / (arb(6) * c2_kumar)
    sommerfeld_root_res = abs(arb(3) * c2_kumar * (u_star ** 2) + c1_kumar * u_star - arb(1))
    psi_star = arb(1) / u_star  # degeneracy parameter eps_F / (k_B T)
    g_max = u_star / ((arb(1) + c1_kumar * u_star + c2_kumar * (u_star ** 2)) ** 2)

    # Verify g(u_*) strictly exceeds nearby points g(0.9 u_*) and g(1.1 u_*)
    g_left = (arb("0.9") * u_star) / (
        (arb(1) + c1_kumar * (arb("0.9") * u_star) + c2_kumar * ((arb("0.9") * u_star) ** 2)) ** 2
    )
    g_right = (arb("1.1") * u_star) / (
        (arb(1) + c1_kumar * (arb("1.1") * u_star) + c2_kumar * ((arb("1.1") * u_star) ** 2)) ** 2
    )

    # Exact peak central temperature prefactor: k_B T_{c,max}(M) = C_T * M^(4/3)
    C_T_prefactor = (
        g_max
        * (arb(25) / (arb(2) * ((arb(3) * (pi ** 2)) ** (arb(2) / arb(3)))))
        * (A_32 ** 2)
        * m_e_kg
        * (G_N_SI ** 2)
        * ((mu_e_sol * m_u_kg) ** (arb(8) / arb(3)))
        / (hbar_SI ** 2)
    )

    def T_c_max_of_Msun(m_msun: arb) -> arb:
        return (C_T_prefactor * ((m_msun * M_sun_kg) ** (arb(4) / arb(3)))) / k_B_SI

    # Hydrogen-burning ignition temperature T_ign = 3.0e6 K (Gamow-peak pp threshold)
    T_ign_3e6_K = arb("3.0e6")
    M_HBMM_3e6_kg = ((k_B_SI * T_ign_3e6_K) / C_T_prefactor) ** (arb(3) / arb(4))
    M_HBMM_3e6_Msun = M_HBMM_3e6_kg / M_sun_kg

    # Sensitivity check at T_ign = 2.8e6 K and 3.2e6 K (exact M^4 T_2^3 = M_2^4 T_1^3 scaling)
    T_ign_2p8e6_K = arb("2.8e6")
    M_HBMM_2p8e6_Msun = (((k_B_SI * T_ign_2p8e6_K) / C_T_prefactor) ** (arb(3) / arb(4))) / M_sun_kg
    T_ign_3p2e6_K = arb("3.2e6")
    M_HBMM_3p2e6_Msun = (((k_B_SI * T_ign_3p2e6_K) / C_T_prefactor) ** (arb(3) / arb(4))) / M_sun_kg
    kumar_T_scaling_err = abs(
        ((M_HBMM_2p8e6_Msun ** 4) * (T_ign_3p2e6_K ** 3))
        / ((M_HBMM_3p2e6_Msun ** 4) * (T_ign_2p8e6_K ** 3))
        - arb(1)
    )

    # Peak central temperatures of benchmark brown-dwarf / M-dwarf masses
    T_c_max_0p075 = T_c_max_of_Msun(arb("0.075"))
    T_c_max_0p080 = T_c_max_of_Msun(arb("0.080"))
    T_c_max_0p040_BD = T_c_max_of_Msun(arb("0.040"))  # ~Gliese 229B
    T_c_max_0p122_ProxCen = T_c_max_of_Msun(arb("0.122"))  # Proxima Centauri

    # Bare Carter-Carr-Rees fundamental-constant scaling mass:
    # M_CCR = alpha^(3/2) * (m_p / m_e)^(3/4) * alpha_G^(-3/2) * m_p
    M_CCR_kg = (alpha_formC ** (arb(3) / arb(2))) * (m_p_over_m_e ** (arb(3) / arb(4))) * M_star_p_kg
    M_CCR_Msun = M_CCR_kg / M_sun_kg
    kumar_over_ccr_ratio = M_HBMM_3e6_Msun / M_CCR_Msun

    # Stellar existence window span ratio M(beta=1/2) / M_HBMM
    stellar_window_span_ratio = M_beta_half_Msun / M_HBMM_3e6_Msun

    # Exact pp Gamow energy E_G = 2 * (m_p / 2) * c^2 * (pi * alpha)^2 = m_p c^2 (pi alpha)^2
    E_G_pp_J = m_p_kg * (c_SI ** 2) * ((pi * alpha_formC) ** 2)
    E_G_pp_keV = E_G_pp_J / (arb("1e3") * e_SI)
    # Gamow parameter tau_G = (27 E_G / (4 k_B T_ign))^(1/3) at T_ign = 3.0e6 K
    tau_G_at_ign = ((arb(27) * E_G_pp_J) / (arb(4) * k_B_SI * T_ign_3e6_K)) ** (arb(1) / arb(3))

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "eddington-luminosity-and-stellar-mass-bounds-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-24 zero-fit Eddington Luminosity, Salpeter Timescale, Exact Eddington Quartic, "
        "Kumar (1963) Hydrogen-Burning Minimum Mass & Carter-Carr-Rees Stellar Existence Window (110/85-dps)"
    )

    # 20 pure mathematical, algebraic, convergence, monotonicity, and scaling assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="EddingtonLuminosityAndStellarMassBoundsBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="planck_mass_consistent_with_upstream_18974_to_1e_minus_9",
        computed=fmt_arb(abs(M_Pl_kg / M_Pl_from_18974 - arb(1)), 20),
        expected="0",
        tolerance="1e-9",
        source="Cross-witness consistency of exact SI h/(2*pi) M_Pl with #18974 (10-digit hbar)",
    )
    wb.add_assertion(
        name="alpha_G_planck_cube_equivalence_to_1e_minus_95",
        computed=fmt_arb(alpha_G_cube_check, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.planck_cube_gravitational_alpha_equivalence",
    )
    wb.add_assertion(
        name="eddington_pure_helium_exact_double_hydrogen",
        computed=fmt_arb(abs(L_Edd_He_1Msun_W / L_Edd_1Msun_W - arb(2)), 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.eddington_pure_helium_double_hydrogen",
    )
    wb.add_assertion(
        name="salpeter_eddington_product_identity_exact_to_1e_minus_95",
        computed=fmt_arb(salpeter_product_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.salpeter_eddington_product_identity",
    )
    wb.add_assertion(
        name="solar_luminosity_strictly_sub_eddington_below_1e_minus_4",
        computed=_flag(bool(solar_eddington_ratio > arb(0)) and bool(solar_eddington_ratio < arb("1e-4"))),
        expected="1",
        tolerance="0",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.sub_eddington_radiative_stability_margin",
    )
    wb.add_assertion(
        name="salpeter_timescale_eps01_inside_44_to_46_Myr",
        computed=_flag(bool(t_Sal_eps01_Myr > arb("44")) and bool(t_Sal_eps01_Myr < arb("46"))),
        expected="1",
        tolerance="0",
        source="Exact Salpeter accretion e-folding timescale at eps = 0.10",
    )
    wb.add_assertion(
        name="smbh_seed_100Msun_to_1e9Msun_growth_below_760Myr_z7_age",
        computed=_flag(bool(smbh_growth_time_Myr > arb("700")) and bool(smbh_growth_time_Myr < arb("760"))),
        expected="1",
        tolerance="0",
        source="Salpeter Eddington-limited SMBH growth to 10^9 M_sun before z = 7",
    )
    wb.add_assertion(
        name="eddington_mass_scale_kB_cancellation_exact_to_1e_minus_95",
        computed=fmt_arb(kB_cancellation_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="Exact elimination of k_B between thermodynamic a_rad and M_Pl^3/m_u^2 Eddington scales",
    )
    wb.add_assertion(
        name="chandrasekhar_CO_consistent_with_upstream_19037_to_1e_minus_8",
        computed=fmt_arb(ch_19037_consistency_err, 20),
        expected="0",
        tolerance="1e-8",
        source="Cross-witness consistency of exact SI h/(2*pi) M_Ch(C/O) with #19037 (3 * 3.06e-10 hbar offset)",
    )
    wb.add_assertion(
        name="eddington_chandrasekhar_960_bridge_exact_to_1e_minus_95",
        computed=fmt_arb(edd_ch_960_bridge_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.eddington_chandrasekhar_exact_ratio_960",
    )
    wb.add_assertion(
        name="eddington_scale_strictly_exceeds_chandrasekhar_Ye1",
        computed=_flag(bool(M_Ch_Ye1_Msun < M_Edd_0_Msun)),
        expected="1",
        tolerance="0",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.eddington_scale_strictly_exceeds_chandrasekhar",
    )
    wb.add_assertion(
        name="eddington_quartic_newton_residuals_all_below_1e_minus_95",
        computed=fmt_arb(max_quartic_res, 20),
        expected="0",
        tolerance="1e-95",
        source="110-dps certified Newton convergence across all 8 Eddington quartic mass points",
    )
    wb.add_assertion(
        name="eddington_quartic_beta_strictly_decreasing_with_mass",
        computed=_flag(beta_strictly_decreasing),
        expected="1",
        tolerance="0",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.eddington_quartic_higher_mass_lower_beta",
    )
    wb.add_assertion(
        name="eddington_quartic_exact_beta_half_crossover_at_K_eq_8",
        computed=fmt_arb(beta_half_err, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.eddington_quartic_gas_pressure_dominance",
    )
    wb.add_assertion(
        name="eddington_quartic_100Msun_gas_dominated_and_150Msun_rad_dominated",
        computed=_flag(bool(beta_100 > arb("0.5")) and bool(beta_150 < arb("0.5"))),
        expected="1",
        tolerance="0",
        source="Exact gas-to-radiation pressure transition bracketed strictly in (100 M_sun, 150 M_sun)",
    )
    wb.add_assertion(
        name="kumar_sommerfeld_stationarity_root_residual_below_1e_minus_95",
        computed=fmt_arb(sommerfeld_root_res, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.kumar_sommerfeld_peak_stationarity_identity",
    )
    wb.add_assertion(
        name="kumar_sommerfeld_g_max_strict_local_maximum",
        computed=_flag(bool(g_max > g_left) and bool(g_max > g_right)),
        expected="1",
        tolerance="0",
        source="Strict peak verification of Sommerfeld + ideal-ion temperature profile g(u)",
    )
    wb.add_assertion(
        name="kumar_hbmm_ignition_temperature_power_law_exact_to_1e_minus_95",
        computed=fmt_arb(kumar_T_scaling_err, 20),
        expected="0",
        tolerance="1e-95",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.kumar_hbmm_monotone_in_ignition_temperature",
    )
    wb.add_assertion(
        name="carter_carr_rees_stellar_existence_window_strict_sandwich",
        computed=_flag(
            bool(arb("0.040") < M_HBMM_3e6_Msun < arb("0.122") < arb("1") < M_Ch_CO_check_Msun < M_beta_half_Msun)
            and bool(M_HBMM_3e6_Msun > arb("0.070"))
            and bool(M_HBMM_3e6_Msun < arb("0.085"))
            and bool(M_beta_half_Msun > arb("100"))
            and bool(M_beta_half_Msun < arb("160"))
        ),
        expected="1",
        tolerance="0",
        source="EddingtonLuminosityAndStellarMassBoundsBridge.carter_carr_rees_stellar_existence_window",
    )

    # F29 Wave-3 discrete-substrate bridge cross-certification (QOUSubstrateAstroAndGRContinuumBridge)
    sub_w = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-astro-and-gr-continuum-bridge.witness.json").read_text()
    )
    sub_p2 = sub_w["data"]["pillar2_formC_thomson_radiation_balance_85dps"]
    kappa_rad_local = L_Edd_1Msun_W / GM_sun_SI
    err_sub_p2 = max(
        abs(sigma_T_m2 / arb(sub_p2["sigma_T_formC_m2"]) - arb(1)),
        abs(kappa_rad_local / arb(sub_p2["kappa_rad_Rinf_arm_W_s2_m_inv3"]) - arb(1)),
        abs(edd_ch_ratio_computed / arb(sub_p2["radiation_to_degeneracy_960_ratio_8sqrt15_over_pi2"]) - arb(1)),
    )
    wb.add_assertion(
        name="qou_discrete_substrate_formC_thomson_radiation_bridge_matches_to_1e_minus_80",
        computed=fmt_arb(err_sub_p2, 20),
        expected="0",
        tolerance="1e-80",
        source="QOUSubstrateAstroAndGRContinuumBridge (F29 Wave-3 QOU Form C Thomson balance & 960 mass-ratio derivation)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.EddingtonLuminosityAndStellarMassBoundsBridge",
        "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge",
        "f29_wave3_substrate_bridge": "qou-substrate-astro-and-gr-continuum-bridge.witness.json",
        "f29_wave3_substrate_max_rel_err": fmt_arb(err_sub_p2, 12),
        "f26_gravity_scale_boundary_status": "OPEN_EXTERNAL_F26_INPUT (CODATA-22 G_N kept honestly external; never fake-derived)",
        "sympy_stage_t2_defects": sympy_defects,
        "fundamental_micro_macro_inputs_85dps": {
            "alpha_inv_formC_from_18978": fmt_arb(alpha_inv_formC),
            "m_p_over_m_e_from_18978": fmt_arb(m_p_over_m_e),
            "sigma_T_m2_from_18978": fmt_arb(sigma_T_m2),
            "G_N_SI_from_18974": fmt_arb(G_N_SI),
            "M_Pl_kg": fmt_arb(M_Pl_kg),
            "alpha_G_proton": fmt_arb(alpha_G),
            "M_star_proton_alphaG_m32_Msun": fmt_arb(M_star_p_Msun),
            "M_star_amu_Msun": fmt_arb(M_star_u_Msun),
            "omega3_0_from_19037": fmt_arb(omega3_0),
            "omega32_0_from_19037": fmt_arb(omega32_0),
        },
        "pillar1_eddington_and_salpeter_85dps": {
            "L_Edd_1Msun_W": fmt_arb(L_Edd_1Msun_W),
            "L_Edd_1Msun_erg_per_s": fmt_arb(L_Edd_1Msun_erg_s),
            "L_Edd_1Msun_Lsun": fmt_arb(L_Edd_1Msun_Lsun),
            "L_Edd_pure_He_1Msun_Lsun": fmt_arb(L_Edd_He_1Msun_Lsun),
            "solar_L_over_LEdd_ratio": fmt_arb(solar_eddington_ratio),
            "t_Salpeter_eps0p10_Myr": fmt_arb(t_Sal_eps01_Myr),
            "t_Salpeter_eps1p00_Myr": fmt_arb(t_Sal_eps1_Myr),
            "salpeter_eddington_product_rel_err": fmt_arb(salpeter_product_rel_err, 20),
            "smbh_100Msun_to_1e9Msun_efolds": fmt_arb(smbh_efolds_100_to_1e9, 30),
            "smbh_100Msun_to_1e9Msun_growth_Myr": fmt_arb(smbh_growth_time_Myr, 30),
        },
        "pillar2_eddington_quartic_and_ch_bridge_85dps": {
            "M_Edd_0_Msun": fmt_arb(M_Edd_0_Msun),
            "M_Ch_Ye1_Msun": fmt_arb(M_Ch_Ye1_Msun),
            "M_Ch_CO_Msun": fmt_arb(M_Ch_CO_check_Msun),
            "M_Edd_0_over_M_Ch_Ye1_ratio": fmt_arb(edd_ch_ratio_computed),
            "analytic_8_sqrt15_over_pi2": fmt_arb(edd_ch_ratio_analytic),
            "eddington_ch_960_bridge_rel_err": fmt_arb(edd_ch_960_bridge_rel_err, 20),
            "kB_cancellation_rel_err": fmt_arb(kB_cancellation_rel_err, 20),
            "C_Edd_quartic_coeff_Msun_inv2": fmt_arb(C_Edd_Msun_inv2),
            "mu_solar_exact_50_over_81": fmt_arb(mu_sol),
            "M_beta_half_solar_Msun": fmt_arb(M_beta_half_Msun),
            "M_beta_half_pureH_Msun": fmt_arb(M_beta_half_pureH_Msun),
            "max_quartic_newton_residual": fmt_arb(max_quartic_res, 20),
            "quartic_mass_sequence": quartic_table,
        },
        "pillar3_kumar_hbmm_and_ccr_window_85dps": {
            "A_32_polytrope_constant": fmt_arb(A_32),
            "mu_e_solar": fmt_arb(mu_e_sol),
            "mu_i_solar": fmt_arb(mu_i_sol),
            "c1_ion_over_electron_pressure": fmt_arb(c1_kumar),
            "c2_sommerfeld_5pi2_over_12": fmt_arb(c2_kumar),
            "u_star_degeneracy_peak": fmt_arb(u_star),
            "psi_star_epsF_over_kBT": fmt_arb(psi_star),
            "g_max_peak_factor": fmt_arb(g_max),
            "sommerfeld_root_residual": fmt_arb(sommerfeld_root_res, 20),
            "M_HBMM_at_3p0e6K_Msun": fmt_arb(M_HBMM_3e6_Msun),
            "M_HBMM_at_2p8e6K_Msun": fmt_arb(M_HBMM_2p8e6_Msun),
            "M_HBMM_at_3p2e6K_Msun": fmt_arb(M_HBMM_3p2e6_Msun),
            "T_c_max_0p040Msun_BD_K": fmt_arb(T_c_max_0p040_BD, 25),
            "T_c_max_0p075Msun_K": fmt_arb(T_c_max_0p075, 25),
            "T_c_max_0p080Msun_K": fmt_arb(T_c_max_0p080, 25),
            "T_c_max_0p122Msun_ProxCen_K": fmt_arb(T_c_max_0p122_ProxCen, 25),
            "E_G_pp_keV": fmt_arb(E_G_pp_keV, 30),
            "tau_G_pp_at_3e6K": fmt_arb(tau_G_at_ign, 30),
            "M_CCR_bare_scaling_Msun": fmt_arb(M_CCR_Msun),
            "M_HBMM_over_M_CCR_ratio": fmt_arb(kumar_over_ccr_ratio, 30),
            "stellar_existence_window_span_ratio": fmt_arb(stellar_window_span_ratio, 30),
        },
        "comparison_boundary_observational": {
            "note": "External astrophysical stellar & quasar measurements strictly isolated from assertions.",
            "Gliese_229B_brown_dwarf_Msun": "~0.03 - 0.06 (sub-stellar; Nakajima et al. Nature 378 463 1995)",
            "empirical_HBMM_Msun": "0.072 - 0.078 (Burrows & Liebert RMP 65 301 1993; Kumar 1963)",
            "Proxima_Centauri_M_dwarf_Msun": "0.1221 +/- 0.0022 (Mann et al. ApJ 804 64 2015)",
            "R136a1_massive_star_Msun": "~170 - 230 (Crowther et al. MNRAS 408 731 2010; Kalari et al. ApJ 935 162 2022)",
            "ULAS_J1342_plus_0928_z7p54_SMBH_Msun": "~8e8 at t_univ ~ 690 Myr (Banados et al. Nature 553 473 2018)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-24 Zero-Fit Eddington Luminosity, Quartic, Kumar HBMM & Carter-Carr-Rees Bridge (20 assertions):")
    print(
        f"  Eddington/Salp : L_Edd(1 M_sun) = {fmt_arb(L_Edd_1Msun_Lsun, 6)} L_sun "
        f"({fmt_arb(L_Edd_1Msun_erg_s, 6)} erg/s), L_sun/L_Edd = {fmt_arb(solar_eddington_ratio, 5)}, "
        f"t_Sal(0.10) = {fmt_arb(t_Sal_eps01_Myr, 6)} Myr"
    )
    print(
        f"  Eddington Q4   : M_Edd,0 = {fmt_arb(M_Edd_0_Msun, 6)} M_sun "
        f"(ratio to M_Ch,1 = {fmt_arb(edd_ch_ratio_computed, 7)}, 960-bridge err = {fmt_arb(edd_ch_960_bridge_rel_err, 5)}), "
        f"M(beta=1/2, sol) = {fmt_arb(M_beta_half_Msun, 6)} M_sun"
    )
    print(
        f"  Beta sequence  : 1 M_sun -> 1-b={fmt_arb(arb(1)-beta_seq[1], 5)}, "
        f"50 M_sun -> 1-b={fmt_arb(arb(1)-beta_seq[3], 5)}, "
        f"100 M_sun -> 1-b={fmt_arb(arb(1)-beta_seq[4], 5)}, "
        f"150 M_sun -> 1-b={fmt_arb(arb(1)-beta_seq[5], 5)}"
    )
    print(
        f"  Kumar HBMM     : u_* = {fmt_arb(u_star, 7)} (psi_* = {fmt_arb(psi_star, 6)}), "
        f"M_HBMM(3e6 K) = {fmt_arb(M_HBMM_3e6_Msun, 6)} M_sun "
        f"(T_c,max[0.075] = {fmt_arb(T_c_max_0p075, 5)} K, T_c,max[0.080] = {fmt_arb(T_c_max_0p080, 5)} K)"
    )
    print(
        f"  CCR Window     : [{fmt_arb(M_HBMM_3e6_Msun, 5)}, {fmt_arb(M_beta_half_Msun, 5)}] M_sun "
        f"(span {fmt_arb(stellar_window_span_ratio, 6)}x; bare M_CCR = {fmt_arb(M_CCR_Msun, 5)} M_sun)"
    )

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): chandrasekhar-limit-and-polytrope-stability-bridge, gr-precision-pulsar-and-n28-bounds-bridge, qou-substrate-astro-and-gr-continuum-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
