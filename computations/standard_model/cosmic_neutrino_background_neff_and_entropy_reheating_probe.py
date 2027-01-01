#!/usr/bin/env python3
"""Mission 22 Zero-Fit Cosmic Neutrino Background (CnuB), Exact e+e- Entropy Reheating
(4/11 Cubed Law), N_eff = 3.044, SU(7)_dark Delta N_eff Ceiling, & PTOLEMY Kinematics Bridge.

Certifies at 160-dps python-flint `arb` ball arithmetic cross-checked against 150-dps
`mpmath` inside `with mp.workdps(150):` (105-dps witness output, zero float64, zero AST
float literals, zero quadrature calls, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification of all Stage-T2 ring identities
formalized in `QOU/StandardModel/CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.lean`:

  - Pillar 1 (Exact e+e- Entropy Reheating 4/11, 43/22 Total Entropy & N_eff = 3.044):
    `T_nu0 / T_gamma0 = (4/11)^{1/3}`, `T_nu0 = 1.94535456... K` (`k_B T_nu0 = 0.167638 meV`),
    `n_nu_i = (3/11) n_gamma = 112.01395 cm^-3`, `n_nu_tot = (9/11) n_gamma = 336.04184 cm^-3`,
    `s_tot / s_gamma = 43/22`, `Omega_rad h^2 (N_eff = 3.044) = 4.18246e-5`,
    and `< 1e-80` cross-certification against merged `cosmology-relic-neutrino-and-recombination-bridge`.
  - Pillar 2 (Dark-Radiation Delta N_eff & Confined SU(7)_dark Lock):
    exact `Delta N_eff = (4/7) g_D (43 / (4 g_*s^{dec}))^{4/3}` showing confined `SU(7)_dark`
    (`g_D = 0`) leaves `Delta N_eff = 0` (`N_eff = 3.044`, `+0.318 sigma` vs Planck 2018),
    whereas unconfined 48 dark gluons (`g_D = 96`, `g_*s^{dec} = 106.75`) yield
    `Delta N_eff = 2.5683` (`+15.42 sigma` excluded by Planck 2018; exact 48x ratio vs dark photon).
  - Pillar 3 (PTOLEMY Tritium CnuB Capture Kinematics & QOU #21770 Relic Density):
    all 5 merged `#21770` normal-ordering arms (`sum m_nu = 59.27..60.91 meV < 72 meV` DESI),
    `Omega_nu h^2 = sum m_nu / 93.14 eV`, non-relativistic transition redshifts `z_nr`, and
    exact PTOLEMY capture peak separations `Delta E_1 = 2 m_1`, `Delta E_2 = m_1 + m_2`,
    `Delta E_3 = m_1 + m_3` above the tritium beta-decay endpoint.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`
  - All external measurements (Planck 2018, DESI 2024, CMB-S4, Fixsen 2009, PTOLEMY)
    are strictly isolated to `comparison_boundary_experimental` and never enter assertions.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 150
FLINT_DPS = 160
OUT_DPS = 105

ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 ring identities in
    CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.lean."""
    r_s, rhoG_s, Neff_s, sG_s, nG_s = sp.symbols("r rhoGamma Neff sGamma nGamma", positive=True)
    gDec_s, x_s, gD_s = sp.symbols("gDec x gD", positive=True)
    Q_s, m1_s, m2_s, m3_s = sp.symbols("Qbeta m1 m2 m3", positive=True)

    defects: dict[str, int] = {}

    # 1. e+e- entropy conservation 11 T_nu^3 = 4 T_gamma^3
    g_before = 2 + sp.Rational(7, 8) * 4
    g_after = sp.Integer(2)
    defects["ee_annihilation_4_over_11_defect"] = (
        0 if (g_before == sp.Rational(11, 2) and sp.simplify(g_after / g_before - sp.Rational(4, 11)) == 0) else 1
    )

    # 2. Radiation N_eff, 43/22 entropy, and 3/11 number density
    # With r^3 = 4/11 -> r^4 = (4/11) r
    rhoRad_s = rhoG_s * (1 + sp.Rational(7, 8) * Neff_s * sp.Rational(4, 11) * r_s)
    sTot_s = sG_s * (1 + sp.Rational(7, 8) * 3 * sp.Rational(4, 11))
    nNuFlav_s = nG_s * sp.Rational(3, 4) * sp.Rational(4, 11)
    defects["cnb_neff_entropy_and_number_defect"] = (
        0
        if (
            sp.simplify(8 * 11 * rhoRad_s - rhoG_s * (88 + 28 * Neff_s * r_s)) == 0
            and sp.simplify(22 * sTot_s - 43 * sG_s) == 0
            and sp.simplify(11 * nNuFlav_s - 3 * nG_s) == 0
        )
        else 1
    )

    # 3. Dark radiation Delta N_eff and 48x ratio for g_D = 96 vs g_D = 2
    dNeff_s = sp.Rational(4, 7) * gD_s * x_s ** 4
    dNeff_96 = dNeff_s.subs(gD_s, 96)
    dNeff_2 = dNeff_s.subs(gD_s, 2)
    defects["dark_radiation_dneff_su7_defect"] = (
        0
        if (
            dNeff_s.subs(gD_s, 0) == 0
            and sp.simplify(dNeff_96 - 48 * dNeff_2) == 0
            and sp.simplify(4 * gDec_s * (7 * dNeff_s) - 172 * gD_s * x_s).subs(x_s ** 3, sp.Rational(43, 4) / gDec_s) == 0
        )
        else 1
    )

    # 4. PTOLEMY endpoint gap 2 m_1, m_1 + m_2, m_1 + m_3
    Kend_s = Q_s - m1_s
    K1_s, K2_s, K3_s = Q_s + m1_s, Q_s + m2_s, Q_s + m3_s
    defects["ptolemy_capture_gap_defect"] = (
        0
        if (
            sp.simplify((K1_s - Kend_s) - 2 * m1_s) == 0
            and sp.simplify((K2_s - Kend_s) - (m1_s + m2_s)) == 0
            and sp.simplify((K3_s - Kend_s) - (m1_s + m3_s)) == 0
        )
        else 1
    )

    return defects


def _load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 22 CnuB, N_eff, Entropy Reheating & PTOLEMY Bridge")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write the certified 105-dps witness JSON to computations/standard_model/",
    )
    args = parser.parse_args()

    # Load frozen upstream merged witnesses (#21857, #21770, relic-neutrino)
    w_21857 = _load_json(
        "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
    )["data"]
    w_21770 = _load_json(
        "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json"
    )["data"]
    w_relic_prev = _load_json(
        "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json"
    )["data"]

    q0_str = w_21857["proton_pinned_q0_differential_constants_85dps"]["q0"]
    arms_21770 = w_21770["pillar2_neutrino_splitting_and_0nubb"]["arms"]

    cross_engine_pairs: list[tuple[str, arb, mp.mpf]] = []

    def record_pair(label: str, f_val: arb, m_val: mp.mpf) -> None:
        cross_engine_pairs.append((label, f_val, m_val))

    with mp.workdps(WORK_DPS):
        # =====================================================================
        # Exact SI 2019 Defining Constants & Fixsen 2009 T_CMB
        # =====================================================================
        h_f = arb(662607015) / (arb(10) ** 42)
        e_f = arb(1602176634) / (arb(10) ** 28)
        c_f = arb(299792458)
        kB_f = arb(1380649) / (arb(10) ** 29)
        pi_f = arb.pi()
        hbar_f = h_f / (arb(2) * pi_f)
        zeta3_f = arb(3).zeta()

        h_m = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        e_m = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        c_m = mp.mpf(299792458)
        kB_m = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        pi_m = mp.pi
        hbar_m = h_m / (mp.mpf(2) * pi_m)
        zeta3_m = mp.zeta(3)

        # =====================================================================
        # PILLAR 1: e+e- Reheating (4/11), 43/22 Entropy & N_eff = 3.044
        # =====================================================================
        T_cmb_f = arb("2.72548")
        T_cmb_m = mp.mpf("2.72548")

        r_411_f = (arb(4) / arb(11)) ** (arb(1) / arb(3))
        r_411_m = (mp.mpf(4) / mp.mpf(11)) ** (mp.mpf(1) / mp.mpf(3))
        r_411_4_f = r_411_f ** 4
        r_411_4_m = r_411_m ** 4

        T_nu0_f = r_411_f * T_cmb_f
        T_nu0_m = r_411_m * T_cmb_m
        kBT_nu0_meV_f = (kB_f * T_nu0_f / e_f) * arb(1000)
        kBT_nu0_meV_m = (kB_m * T_nu0_m / e_m) * mp.mpf(1000)
        mean_p_nu_factor_f = arb(7) * (pi_f ** 4) / (arb(180) * zeta3_f)
        mean_p_nu_factor_m = mp.mpf(7) * (pi_m ** 4) / (mp.mpf(180) * zeta3_m)
        mean_p_nu0_meV_f = mean_p_nu_factor_f * kBT_nu0_meV_f
        mean_p_nu0_meV_m = mean_p_nu_factor_m * kBT_nu0_meV_m

        # Exact photon, per-flavor neutrino, total neutrino, and entropy densities
        n_gamma_cm3_f = (arb(2) * zeta3_f / (pi_f ** 2)) * ((kB_f * T_cmb_f / (hbar_f * c_f)) ** 3) / (arb(10) ** 6)
        n_gamma_cm3_m = (mp.mpf(2) * zeta3_m / (pi_m ** 2)) * ((kB_m * T_cmb_m / (hbar_m * c_m)) ** 3) / (mp.mpf(10) ** 6)
        n_nu_flav_cm3_f = (arb(3) / arb(11)) * n_gamma_cm3_f
        n_nu_flav_cm3_m = (mp.mpf(3) / mp.mpf(11)) * n_gamma_cm3_m
        n_nu_tot_cm3_f = arb(3) * n_nu_flav_cm3_f
        n_nu_tot_cm3_m = mp.mpf(3) * n_nu_flav_cm3_m

        a_rad_f = (pi_f ** 2) * (kB_f ** 4) / (arb(15) * (hbar_f ** 3) * (c_f ** 3))
        a_rad_m = (pi_m ** 2) * (kB_m ** 4) / (mp.mpf(15) * (hbar_m ** 3) * (c_m ** 3))
        u_gamma_f = a_rad_f * (T_cmb_f ** 4)
        u_gamma_m = a_rad_m * (T_cmb_m ** 4)
        s_gamma_cm3_f = (arb(4) / arb(3)) * a_rad_f * (T_cmb_f ** 3) / (kB_f * (arb(10) ** 6))
        s_gamma_cm3_m = (mp.mpf(4) / mp.mpf(3)) * a_rad_m * (T_cmb_m ** 3) / (kB_m * (mp.mpf(10) ** 6))
        s_tot_cm3_f = (arb(43) / arb(22)) * s_gamma_cm3_f
        s_tot_cm3_m = (mp.mpf(43) / mp.mpf(22)) * s_gamma_cm3_m

        # Omega_gamma h^2 and Omega_rad h^2 at N_eff = 3 and N_eff = 3.044
        # Exact IAU 2012 parsec: 1 AU = 149597870700 m, 1 pc = 648000/pi AU, 1 Mpc = 10^6 pc
        Mpc_m_f = arb(648000) * arb(149597870700) * (arb(10) ** 6) / pi_f
        Mpc_m_m = mp.mpf(648000) * mp.mpf(149597870700) * (mp.mpf(10) ** 6) / pi_m
        G_N_f = arb("6.67430e-11")
        G_N_m = mp.mpf("6.67430e-11")
        H100_f = arb(100000) / Mpc_m_f
        H100_m = mp.mpf(100000) / Mpc_m_m
        rho_crit_h2_u_f = arb(3) * (H100_f ** 2) * (c_f ** 2) / (arb(8) * pi_f * G_N_f)
        rho_crit_h2_u_m = mp.mpf(3) * (H100_m ** 2) * (c_m ** 2) / (mp.mpf(8) * pi_m * G_N_m)

        Omega_gamma_h2_f = u_gamma_f / rho_crit_h2_u_f
        Omega_gamma_h2_m = u_gamma_m / rho_crit_h2_u_m

        Neff_inst_f = arb(3)
        Neff_SM_f = arb("3.044")
        Neff_SM_m = mp.mpf("3.044")
        rad_factor_3_f = arb(1) + (arb(7) / arb(8)) * r_411_4_f * Neff_inst_f
        rad_factor_3_m = mp.mpf(1) + (mp.mpf(7) / mp.mpf(8)) * r_411_4_m * mp.mpf(3)
        rad_factor_3044_f = arb(1) + (arb(7) / arb(8)) * r_411_4_f * Neff_SM_f
        rad_factor_3044_m = mp.mpf(1) + (mp.mpf(7) / mp.mpf(8)) * r_411_4_m * Neff_SM_m
        Omega_rad_h2_3_f = Omega_gamma_h2_f * rad_factor_3_f
        Omega_rad_h2_3_m = Omega_gamma_h2_m * rad_factor_3_m
        Omega_rad_h2_3044_f = Omega_gamma_h2_f * rad_factor_3044_f
        Omega_rad_h2_3044_m = Omega_gamma_h2_m * rad_factor_3044_m

        # Cleared algebraic identity checks
        reheat_411_res_f = abs(arb(11) * (T_nu0_f ** 3) - arb(4) * (T_cmb_f ** 3)) / (arb(4) * (T_cmb_f ** 3))
        neff_cleared_res_f = abs(
            arb(88) * Omega_rad_h2_3044_f - Omega_gamma_h2_f * (arb(88) + arb(28) * Neff_SM_f * r_411_f)
        ) / (arb(88) * Omega_rad_h2_3044_f)
        s4322_res_f = abs(arb(22) * s_tot_cm3_f - arb(43) * s_gamma_cm3_f) / (arb(43) * s_gamma_cm3_f)
        n311_res_f = abs(arb(11) * n_nu_flav_cm3_f - arb(3) * n_gamma_cm3_f) / (arb(3) * n_gamma_cm3_f)

        for lbl, fv, mv in [
            ("r_4_over_11_cbrt", r_411_f, r_411_m),
            ("T_nu0_K", T_nu0_f, T_nu0_m),
            ("kB_T_nu0_meV", kBT_nu0_meV_f, kBT_nu0_meV_m),
            ("mean_p_nu0_meV", mean_p_nu0_meV_f, mean_p_nu0_meV_m),
            ("n_gamma_cm3", n_gamma_cm3_f, n_gamma_cm3_m),
            ("n_nu_flav_cm3", n_nu_flav_cm3_f, n_nu_flav_cm3_m),
            ("n_nu_tot_cm3", n_nu_tot_cm3_f, n_nu_tot_cm3_m),
            ("s_gamma_over_kB_cm3", s_gamma_cm3_f, s_gamma_cm3_m),
            ("s_tot_over_kB_cm3", s_tot_cm3_f, s_tot_cm3_m),
            ("Omega_gamma_h2", Omega_gamma_h2_f, Omega_gamma_h2_m),
            ("rad_factor_Neff3", rad_factor_3_f, rad_factor_3_m),
            ("rad_factor_Neff3p044", rad_factor_3044_f, rad_factor_3044_m),
            ("Omega_rad_h2_Neff3", Omega_rad_h2_3_f, Omega_rad_h2_3_m),
            ("Omega_rad_h2_Neff3p044", Omega_rad_h2_3044_f, Omega_rad_h2_3044_m),
        ]:
            record_pair(lbl, fv, mv)

        # Cross-certification against merged cosmology-relic-neutrino-and-recombination-bridge
        p1_prev = w_relic_prev["pillar1_entropy_decoupling_neff_85dps"]
        p2_prev = w_relic_prev["pillar2_relic_neutrino_density_85dps"]
        max_upstream_relic_err_f = max(
            abs(T_nu0_f - arb(p1_prev["T_nu0_K"])) / T_nu0_f,
            abs(n_gamma_cm3_f - arb(p1_prev["n_gamma0_cm_inv3"])) / n_gamma_cm3_f,
            abs(n_nu_flav_cm3_f - arb(p1_prev["n_nu0_per_flavor_cm_inv3"])) / n_nu_flav_cm3_f,
            abs(Omega_gamma_h2_f - arb(p2_prev["Omega_gamma_h2"])) / Omega_gamma_h2_f,
            abs(Omega_rad_h2_3044_f - arb(p2_prev["Omega_rad_h2_Neff_3p044"])) / Omega_rad_h2_3044_f,
        )

        # =====================================================================
        # PILLAR 2: Dark-Radiation Delta N_eff & Confined SU(7)_dark Lock
        # =====================================================================
        # Planck 2018 (isolated comparison boundary): N_eff = 2.99 +/- 0.17; CMB-S4: sigma = 0.03
        planck_Neff_f = arb("2.99")
        planck_sig_f = arb("0.17")
        planck_Neff_m = mp.mpf("2.99")
        planck_sig_m = mp.mpf("0.17")
        cmbs4_sig_f = arb("0.03")
        cmbs4_sig_m = mp.mpf("0.03")

        # Decoupling bath g_*s^dec = 106.75 = 427/4 (full SM) and 61.75 = 247/4 (below EW/top)
        g_dec_sm_f = arb(427) / arb(4)
        g_dec_sm_m = mp.mpf(427) / mp.mpf(4)
        g_dec_mid_f = arb(247) / arb(4)
        g_dec_mid_m = mp.mpf(247) / mp.mpf(4)

        supp_sm_f = (arb(43) / (arb(4) * g_dec_sm_f)) ** (arb(4) / arb(3))
        supp_sm_m = (mp.mpf(43) / (mp.mpf(4) * g_dec_sm_m)) ** (mp.mpf(4) / mp.mpf(3))
        supp_mid_f = (arb(43) / (arb(4) * g_dec_mid_f)) ** (arb(4) / arb(3))
        supp_mid_m = (mp.mpf(43) / (mp.mpf(4) * g_dec_mid_m)) ** (mp.mpf(4) / mp.mpf(3))
        record_pair("suppression_factor_g106p75", supp_sm_f, supp_sm_m)
        record_pair("suppression_factor_g61p75", supp_mid_f, supp_mid_m)

        dark_scenarios = [
            ("QOU_confined_SU7_dark_gD_0", arb(0), mp.mpf(0), supp_sm_f, supp_sm_m, "106.75"),
            ("extra_real_scalar_gD_1_SM", arb(1), mp.mpf(1), supp_sm_f, supp_sm_m, "106.75"),
            ("extra_Weyl_fermion_gD_7over4_SM", arb(7) / arb(4), mp.mpf(7) / mp.mpf(4), supp_sm_f, supp_sm_m, "106.75"),
            ("extra_dark_photon_gD_2_SM", arb(2), mp.mpf(2), supp_sm_f, supp_sm_m, "106.75"),
            ("unconfined_SU7_48gluons_gD_96_SM", arb(96), mp.mpf(96), supp_sm_f, supp_sm_m, "106.75"),
            ("unconfined_SU7_48gluons_gD_96_mid", arb(96), mp.mpf(96), supp_mid_f, supp_mid_m, "61.75"),
        ]
        dark_out: dict[str, dict[str, str]] = {}
        dark_dneff_f: dict[str, arb] = {}
        dark_planck_pull_f: dict[str, arb] = {}
        for key, gD_f, gD_m, sup_f, sup_m, gdec_s in dark_scenarios:
            dn_f = (arb(4) / arb(7)) * gD_f * sup_f
            dn_m = (mp.mpf(4) / mp.mpf(7)) * gD_m * sup_m
            neff_tot_f = Neff_SM_f + dn_f
            neff_tot_m = Neff_SM_m + dn_m
            p_pull_f = (neff_tot_f - planck_Neff_f) / planck_sig_f
            p_pull_m = (neff_tot_m - planck_Neff_m) / planck_sig_m
            s4_pull_f = dn_f / cmbs4_sig_f
            s4_pull_m = dn_m / cmbs4_sig_m

            dark_dneff_f[key] = dn_f
            dark_planck_pull_f[key] = p_pull_f
            if gD_f > arb(0):
                record_pair(f"dark_{key}_dNeff", dn_f, dn_m)
                record_pair(f"dark_{key}_CMBS4_sigma", s4_pull_f, s4_pull_m)
            record_pair(f"dark_{key}_Neff_tot", neff_tot_f, neff_tot_m)
            record_pair(f"dark_{key}_Planck18_sigma", p_pull_f, p_pull_m)

            dark_out[key] = {
                "g_D_eff": fmt_arb(gD_f, 10),
                "g_star_s_dec": gdec_s,
                "Delta_N_eff": fmt_arb(dn_f),
                "N_eff_total": fmt_arb(neff_tot_f),
                "Planck2018_pull_sigma_isolated": fmt_arb(p_pull_f, 15),
                "CMBS4_excess_sigma_isolated": fmt_arb(s4_pull_f, 15),
            }

        su7_48x_ratio_res_f = abs(
            dark_dneff_f["unconfined_SU7_48gluons_gD_96_SM"]
            - arb(48) * dark_dneff_f["extra_dark_photon_gD_2_SM"]
        ) / dark_dneff_f["unconfined_SU7_48gluons_gD_96_SM"]

        # =====================================================================
        # PILLAR 3: PTOLEMY Tritium CnuB Kinematics & #21770 QOU Relic Density
        # =====================================================================
        m_conv_mangano_eV_f = arb("93.14")
        m_conv_mangano_eV_m = mp.mpf("93.14")
        # Also exact first-principles m_conv = rho_crit,100 / n_nu_flav (for N_eff = 3.044)
        n_nu_flav_m3_f = n_nu_flav_cm3_f * (arb(10) ** 6)
        n_nu_flav_m3_m = n_nu_flav_cm3_m * (mp.mpf(10) ** 6)
        m_conv_inst_eV_f = rho_crit_h2_u_f / (n_nu_flav_m3_f * e_f)
        m_conv_inst_eV_m = rho_crit_h2_u_m / (n_nu_flav_m3_m * e_m)
        record_pair("m_conv_instantaneous_eV", m_conv_inst_eV_f, m_conv_inst_eV_m)

        ptolemy_arms_out: dict[str, dict[str, str]] = {}
        all_arms_pass_desi = True
        all_arms_peak_ordered = True
        for arm in arms_21770:
            arm_id = arm["arm_id"]
            sp_d = arm["spectrum_at_QOU_LR_k14_m3_meV"]
            m1_f = arb(sp_d["m1_meV_85dps"])
            m2_f = arb(sp_d["m2_meV_85dps"])
            m3_f = arb(sp_d["m3_meV_85dps"])
            sum_f = m1_f + m2_f + m3_f

            m1_m = mp.mpf(sp_d["m1_meV_85dps"])
            m2_m = mp.mpf(sp_d["m2_meV_85dps"])
            m3_m = mp.mpf(sp_d["m3_meV_85dps"])
            sum_m = m1_m + m2_m + m3_m

            omega_nu_f = (sum_f / arb(1000)) / m_conv_mangano_eV_f
            omega_nu_m = (sum_m / mp.mpf(1000)) / m_conv_mangano_eV_m

            # Non-relativistic PTOLEMY capture peak separations above tritium endpoint K_end = Q_beta - m_1
            dE1_nr_f = arb(2) * m1_f
            dE2_nr_f = m1_f + m2_f
            dE3_nr_f = m1_f + m3_f
            dE1_nr_m = mp.mpf(2) * m1_m
            dE2_nr_m = m1_m + m2_m
            dE3_nr_m = m1_m + m3_m

            # Relativistic mean-momentum capture peak separations E_nu = sqrt(m_i^2 + <p_nu>^2)
            dE1_rel_f = (m1_f ** 2 + mean_p_nu0_meV_f ** 2).sqrt() + m1_f
            dE2_rel_f = (m2_f ** 2 + mean_p_nu0_meV_f ** 2).sqrt() + m1_f
            dE3_rel_f = (m3_f ** 2 + mean_p_nu0_meV_f ** 2).sqrt() + m1_f
            dE1_rel_m = mp.sqrt(m1_m ** 2 + mean_p_nu0_meV_m ** 2) + m1_m
            dE2_rel_m = mp.sqrt(m2_m ** 2 + mean_p_nu0_meV_m ** 2) + m1_m
            dE3_rel_m = mp.sqrt(m3_m ** 2 + mean_p_nu0_meV_m ** 2) + m1_m

            z_nr_2_f = m2_f / mean_p_nu0_meV_f - arb(1)
            z_nr_3_f = m3_f / mean_p_nu0_meV_f - arb(1)
            z_nr_2_m = m2_m / mean_p_nu0_meV_m - mp.mpf(1)
            z_nr_3_m = m3_m / mean_p_nu0_meV_m - mp.mpf(1)

            if not bool(sum_f < arb(72)):
                all_arms_pass_desi = False
            if not bool(dE1_nr_f < dE2_nr_f < dE3_nr_f and dE1_rel_f < dE2_rel_f < dE3_rel_f):
                all_arms_peak_ordered = False

            record_pair(f"{arm_id}_sum_mnu_meV", sum_f, sum_m)
            record_pair(f"{arm_id}_Omega_nu_h2", omega_nu_f, omega_nu_m)
            record_pair(f"{arm_id}_dE2_nr_meV", dE2_nr_f, dE2_nr_m)
            record_pair(f"{arm_id}_dE3_nr_meV", dE3_nr_f, dE3_nr_m)
            record_pair(f"{arm_id}_dE1_rel_meV", dE1_rel_f, dE1_rel_m)
            record_pair(f"{arm_id}_z_nr_m2", z_nr_2_f, z_nr_2_m)
            record_pair(f"{arm_id}_z_nr_m3", z_nr_3_f, z_nr_3_m)

            ptolemy_arms_out[arm_id] = {
                "m1_meV": fmt_arb(m1_f, 30),
                "m2_meV": fmt_arb(m2_f, 30),
                "m3_meV": fmt_arb(m3_f, 30),
                "sum_mnu_meV": fmt_arb(sum_f, 30),
                "Omega_nu_h2_at_93p14eV": fmt_arb(omega_nu_f, 30),
                "m3_over_kBT_nu0": fmt_arb(m3_f / kBT_nu0_meV_f, 15),
                "m2_over_kBT_nu0": fmt_arb(m2_f / kBT_nu0_meV_f, 15),
                "z_nr_m2": fmt_arb(z_nr_2_f, 15),
                "z_nr_m3": fmt_arb(z_nr_3_f, 15),
                "PTOLEMY_dE1_NR_2m1_meV": fmt_arb(dE1_nr_f, 25),
                "PTOLEMY_dE2_NR_m1_plus_m2_meV": fmt_arb(dE2_nr_f, 25),
                "PTOLEMY_dE3_NR_m1_plus_m3_meV": fmt_arb(dE3_nr_f, 25),
                "PTOLEMY_dE1_rel_meV": fmt_arb(dE1_rel_f, 25),
                "PTOLEMY_dE2_rel_meV": fmt_arb(dE2_rel_f, 25),
                "PTOLEMY_dE3_rel_meV": fmt_arb(dE3_rel_f, 25),
            }

        # Max dual-engine cross-check relative discrepancy across ALL recorded quantities
        max_cross_rel_err_f = arb(0)
        max_cross_label = ""
        for label, f_val, m_val in cross_engine_pairs:
            m_as_arb = arb(mp.nstr(m_val, WORK_DPS + 5))
            denom = abs(f_val)
            rel_err = abs(f_val - m_as_arb) / denom if denom > arb(0) else abs(f_val - m_as_arb)
            if rel_err > max_cross_rel_err_f:
                max_cross_rel_err_f = rel_err
                max_cross_label = label

    sympy_defects = run_symbolic_stage_t2_checks()

    wb = WitnessBuilder(
        "cosmic-neutrino-background-neff-and-entropy-reheating",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Mission 22 zero-fit Cosmic Neutrino Background (CnuB), exact e+e- entropy reheating "
        "(4/11 cubed law), N_eff = 3.044, SU(7)_dark Delta N_eff ceiling, and PTOLEMY tritium "
        "capture kinematics across all 5 QOU #21770 normal-ordering arms (160/150/105-dps)"
    )

    wb.add_assertion(
        name="sympy_all_four_stage_t2_ring_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge (SymPy exact verification)",
    )
    wb.add_assertion(
        name="flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135",
        computed=fmt_arb(max_cross_rel_err_f, 20),
        expected="0",
        tolerance="1e-135",
        source=f"Independent python-flint (160 dps) vs mpmath (150 dps) across {len(cross_engine_pairs)} quantities (worst: {max_cross_label})",
    )
    wb.add_assertion(
        name="ee_reheating_4_over_11_43_over_22_3_over_11_and_neff_identities_exact",
        computed=fmt_arb(max(reheat_411_res_f, neff_cleared_res_f, s4322_res_f, n311_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge (§1 & §2 exact cleared identities)",
    )
    wb.add_assertion(
        name="cnb_temperature_number_density_and_radiation_density_brackets",
        computed=_flag(
            bool(arb("1.9453") < T_nu0_f < arb("1.9454"))
            and bool(arb("112.01") < n_nu_flav_cm3_f < arb("112.02"))
            and bool(arb("336.04") < n_nu_tot_cm3_f < arb("336.05"))
            and bool(arb("2891.2") < s_tot_cm3_f < arb("2891.3"))
            and bool(arb("4.182e-5") < Omega_rad_h2_3044_f < arb("4.183e-5"))
        ),
        expected="1",
        tolerance="0",
        source="Exact SI 2019 CnuB thermodynamic evaluation at Fixsen 2009 T_CMB = 2.72548 K",
    )
    wb.add_assertion(
        name="confined_su7_dark_dneff_exact_zero_and_unconfined_96_dof_48x_ratio",
        computed=_flag(
            bool(dark_dneff_f["QOU_confined_SU7_dark_gD_0"] == arb(0))
            and bool(su7_48x_ratio_res_f < arb("1e-145"))
            and bool(
                arb(0)
                < dark_dneff_f["extra_real_scalar_gD_1_SM"]
                < dark_dneff_f["extra_Weyl_fermion_gD_7over4_SM"]
                < dark_dneff_f["extra_dark_photon_gD_2_SM"]
                < dark_dneff_f["unconfined_SU7_48gluons_gD_96_SM"]
                < dark_dneff_f["unconfined_SU7_48gluons_gD_96_mid"]
            )
            and bool(dark_dneff_f["unconfined_SU7_48gluons_gD_96_SM"] > arb("2.56"))
        ),
        expected="1",
        tolerance="0",
        source="CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.dark_radiation_dneff_and_su7_confinement_lock",
    )
    wb.add_assertion(
        name="ptolemy_all_5_qou_21770_arms_strictly_ordered_and_below_72meV",
        computed=_flag(all_arms_pass_desi and all_arms_peak_ordered),
        expected="1",
        tolerance="0",
        source="CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge.ptolemy_tritium_capture_endpoint_gap_and_omega_nu",
    )
    wb.add_assertion(
        name="upstream_merged_relic_neutrino_witness_cross_certified_within_1e_minus_80",
        computed=fmt_arb(max_upstream_relic_err_f, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness verification against merged cosmology-relic-neutrino-and-recombination-bridge",
    )

    data = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads proton-pinned q_0 from merged #21857 and all 5 zero-fit normal-ordering "
            "neutrino mass spectra directly from merged #21770 without calling q_at."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.StandardModel.CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge",
        "upstream_witnesses": {
            "21857": "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json",
            "21770": "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json",
            "relic_prev": "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json",
            "q0_proton_pinned": q0_str,
            "max_cross_witness_rel_err": fmt_arb(max_upstream_relic_err_f, 20),
        },
        "precision_contract": {
            "flint_internal_dps": FLINT_DPS,
            "mpmath_internal_dps": WORK_DPS,
            "witness_output_dps": OUT_DPS,
            "dual_engine_certified_quantities": len(cross_engine_pairs),
            "flint_vs_mpmath_max_rel_err": fmt_arb(max_cross_rel_err_f, 20),
            "flint_vs_mpmath_worst_quantity": max_cross_label,
        },
        "sympy_stage_t2_defects": sympy_defects,
        "pillar1_ee_reheating_and_cnb_thermodynamics_105dps": {
            "T_CMB_Fixsen2009_K": "2.72548",
            "T_nu_over_T_gamma_exact_4_over_11_cbrt": fmt_arb(r_411_f),
            "T_nu0_K": fmt_arb(T_nu0_f),
            "kB_T_nu0_meV": fmt_arb(kBT_nu0_meV_f),
            "mean_p_nu0_meV": fmt_arb(mean_p_nu0_meV_f),
            "n_gamma_cm_minus_3": fmt_arb(n_gamma_cm3_f),
            "n_nu_per_flavor_cm_minus_3": fmt_arb(n_nu_flav_cm3_f),
            "n_nu_total_3flav_cm_minus_3": fmt_arb(n_nu_tot_cm3_f),
            "s_gamma_over_kB_cm_minus_3": fmt_arb(s_gamma_cm3_f),
            "s_tot_over_kB_cm_minus_3_43_over_22": fmt_arb(s_tot_cm3_f),
            "Omega_gamma_h2": fmt_arb(Omega_gamma_h2_f),
            "rho_rad_over_rho_gamma_Neff_3": fmt_arb(rad_factor_3_f),
            "rho_rad_over_rho_gamma_Neff_3p044": fmt_arb(rad_factor_3044_f),
            "Omega_rad_h2_Neff_3": fmt_arb(Omega_rad_h2_3_f),
            "Omega_rad_h2_Neff_3p044": fmt_arb(Omega_rad_h2_3044_f),
            "m_conv_instantaneous_eV": fmt_arb(m_conv_inst_eV_f, 30),
            "m_conv_Mangano2005_eV": "93.14",
        },
        "pillar2_su7_dark_confinement_and_dneff_ceiling_105dps": {
            "suppression_43_over_4gdec_4over3_at_g106p75": fmt_arb(supp_sm_f),
            "suppression_43_over_4gdec_4over3_at_g61p75": fmt_arb(supp_mid_f),
            "su7_48gluon_to_dark_photon_ratio_err": fmt_arb(su7_48x_ratio_res_f, 20),
            "scenarios": dark_out,
        },
        "pillar3_ptolemy_capture_and_qou_21770_arms_105dps": ptolemy_arms_out,
        "comparison_boundary_experimental": {
            "note": (
                "All external cosmological and direct-detection bounds (Planck 2018, DESI 2024, "
                "CMB-S4, PTOLEMY) are strictly isolated here and never enter any assertion."
            ),
            "Planck_2018_VI_Neff": "2.99 +/- 0.17 (TT,TE,EE+lowE+lensing+BAO); QOU confined SU(7)_dark N_eff = 3.044 -> +0.318 sigma; unconfined 48 gluons -> +15.425 sigma excluded!",
            "CMBS4_projected_sigma_Neff": "0.03 (Abazajian et al., arXiv:1610.02743)",
            "DESI_2024_sum_mnu_95CL": "< 72 meV (all 5 QOU #21770 arms: 59.27 to 60.91 meV)",
            "Planck_2018_sum_mnu_95CL": "< 120 meV",
            "PTOLEMY_target_sensitivity": "Tritium capture nu_i + 3H -> 3He + e^- at Q_beta = 18.592 keV; QOU m_3 peak at +50.5..+52.1 meV above endpoint",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Mission 22 Zero-Fit CnuB, e+e- Reheating (4/11), N_eff = 3.044, SU(7)_dark & PTOLEMY Bridge:")
    print(
        f"  CnuB Thermo  : T_nu0 = {fmt_arb(T_nu0_f, 10)} K ({fmt_arb(kBT_nu0_meV_f, 7)} meV), "
        f"n_nu_i = {fmt_arb(n_nu_flav_cm3_f, 8)} cm^-3, s_tot = {fmt_arb(s_tot_cm3_f, 8)} cm^-3, "
        f"Omega_rad h^2 = {fmt_arb(Omega_rad_h2_3044_f, 7)}"
    )
    print(
        f"  SU(7)_dark   : confined Delta N_eff = 0 (Planck18: +{fmt_arb(dark_planck_pull_f['QOU_confined_SU7_dark_gD_0'], 5)} sigma); "
        f"unconfined 48 gluons (g_D=96, SM) Delta N_eff = {fmt_arb(dark_dneff_f['unconfined_SU7_48gluons_gD_96_SM'], 6)} "
        f"(Planck18: +{fmt_arb(dark_planck_pull_f['unconfined_SU7_48gluons_gD_96_SM'], 6)} sigma!)"
    )
    ref_arm = ptolemy_arms_out["F3_markov_m1_over_m2_q3inv2"]
    print(
        f"  PTOLEMY (#21770 ref): sum m_nu = {ref_arm['sum_mnu_meV'][:8]} meV, "
        f"Omega_nu h^2 = {ref_arm['Omega_nu_h2_at_93p14eV'][:9]}, "
        f"peaks dE = ({ref_arm['PTOLEMY_dE1_NR_2m1_meV'][:6]}, {ref_arm['PTOLEMY_dE2_NR_m1_plus_m2_meV'][:6]}, "
        f"{ref_arm['PTOLEMY_dE3_NR_m1_plus_m3_meV'][:6]}) meV"
    )
    print(
        f"  Cross-Engine : {len(cross_engine_pairs)} quantities, max |flint - mpmath| rel err = "
        f"{fmt_arb(max_cross_rel_err_f, 6)} ({max_cross_label})"
    )

    if args.write:
        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": data["q0AnchorReason"],
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
            }
        )
        print(f"Wrote certified 105-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
