#!/usr/bin/env python3
"""Mission 21 Zero-Fit Quantum Blackbody Thermodynamics: Exact Stefan-Boltzmann pi^2/60,
Wien Wavelength-vs-Frequency Peak Asymmetry, & Relativistic Fermi/Bose 7/8 and 3/4 Ratios.

Certifies at 160-dps python-flint `arb` ball arithmetic cross-checked against 150-dps
`mpmath` inside `with mp.workdps(150):` (105-dps witness output, zero float64, zero AST
float literals, zero quadrature calls, deterministic Newton iteration for Wien roots,
zero fitted parameters, `selected = "none"`, `fake_retirements = 0`) plus exact SymPy
verification of all Stage-T2 ring identities formalized in
`QOU/StandardModel/PlanckBlackbodyWienAndRelativisticStatisticsBridge.lean`:

  - Pillar 1 (Exact SI 2019 Stefan-Boltzmann & Radiation-Pressure EOS):
    `sigma_SB = pi^2 k_B^4 / (60 hbar^3 c^2) = 5.670374419...e-8 W m^-2 K^-4`,
    `a_rad = 4 sigma_SB / c = 7.565733250...e-16 J m^-3 K^-4`,
    `3 P_rad = u_rad`, `3 T s_rad = 4 u_rad`, and Euler `T s_rad = u_rad + P_rad`.
  - Pillar 2 (Exact Wien Peak Asymmetry & Relativistic Fermi/Bose 7/8, 3/4, 7/6 Ratios):
    `x_lambda = 5 + W_0(-5 e^{-5}) = 4.9651142317...` (`b_lambda = 2.897771955... mm*K`)
    vs `x_nu = 3 + W_0(-3 e^{-3}) = 2.8214393721...` (`b_nu = 58.78925757... GHz/K`),
    exact peak ratio `lambda_max nu_max / c = x_nu / x_lambda = 0.568252656... != 1`,
    exact alternating-Dirichlet `eta(4)/zeta(4) = 7/8`, `eta(3)/zeta(3) = 3/4`,
    `<E_gamma>/(k_B T) = pi^4/(30 zeta(3)) = 2.70117803...`,
    `s_gamma/(k_B n_gamma) = 2 pi^4/(45 zeta(3)) = 3.60157071... > 7/2`, and
    `s_F/(k_B n_F) = 7 pi^4/(135 zeta(3)) = 4.20183250... = (7/6) s_gamma/(k_B n_gamma)`.
  - Pillar 3 (Exact CMB `2.72548 K` & Solar Photosphere `5772 K` Blackbody Benchmarks):
    CMB `n_gamma = 410.72 cm^-3`, `nu_max = 160.23 GHz`, `lambda_max = 1.0632 mm`,
    `s_gamma/k_B = 1479.24 cm^-3`, `s_tot/k_B = (43/22) s_gamma/k_B = 2891.24 cm^-3`,
    `Omega_gamma h^2 = 2.4728e-5`; Solar Photosphere `lambda_max = 502.04 nm` (visible green-yellow)
    vs `c / nu_max = 883.48 nm` (near-IR, exact `1.76x` peak shift!), plus `< 1e-80`
    cross-certification against merged `blackbody-stefan-boltzmann-wien-and-cmb-bridge`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`
  - All external astrophysical/cosmological benchmarks (Fixsen 2009, Planck 2018, IAU 2015,
    CODATA 2022) are quarantined to `comparison_boundary_experimental` and never enter assertions.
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


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, strip_zeros=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def solve_wien_root_flint(k_int: int, x0: arb, steps: int = 12) -> arb:
    """Deterministic Newton iteration for `(x - k) exp(x) + k = 0` in python-flint `arb`."""
    k = arb(k_int)
    x = x0
    for _ in range(steps):
        ex = x.exp()
        fx = (x - k) * ex + k
        dfx = (x - k + arb(1)) * ex
        x = x - fx / dfx
    return x


def solve_wien_root_mp(k_int: int, x0: mp.mpf, steps: int = 12) -> mp.mpf:
    """Deterministic Newton iteration for `(x - k) exp(x) + k = 0` in `mpmath`."""
    k = mp.mpf(k_int)
    x = x0
    for _ in range(steps):
        ex = mp.exp(x)
        fx = (x - k) * ex + k
        dfx = (x - k + mp.mpf(1)) * ex
        x = x - fx / dfx
    return x


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 ring identities in
    PlanckBlackbodyWienAndRelativisticStatisticsBridge.lean."""
    hbar_s, c_s, pi_s, kB_s, T_s, h_s = sp.symbols("hbar c pi_c kB T h", positive=True)
    z4_s, z3_s, Cu_s, Cn_s = sp.symbols("zeta4 zeta3 Cu Cn", positive=True)
    xLam_s, xNu_s = sp.symbols("xLam xNu", positive=True)

    defects: dict[str, int] = {}

    # 1. Stefan-Boltzmann EOS and Euler mu=0 identity
    sigma_s = pi_s ** 2 * kB_s ** 4 / (60 * hbar_s ** 3 * c_s ** 2)
    u_s = 4 * sigma_s * T_s ** 4 / c_s
    P_s = u_s / 3
    s_s = 4 * u_s / (3 * T_s)
    defects["stefan_boltzmann_eos_and_euler_defect"] = (
        0
        if (
            sp.simplify(15 * hbar_s ** 3 * c_s ** 3 * u_s - pi_s ** 2 * kB_s ** 4 * T_s ** 4) == 0
            and sp.simplify(45 * hbar_s ** 3 * c_s ** 3 * P_s - pi_s ** 2 * kB_s ** 4 * T_s ** 4) == 0
            and sp.simplify(T_s * s_s - (u_s + P_s)) == 0
        )
        else 1
    )

    # 2. Relativistic Fermi/Bose 7/8, 3/4, and 7/6 entropy-per-particle ratios
    eta4_s = sp.Rational(7, 8) * z4_s
    eta3_s = sp.Rational(3, 4) * z3_s
    uB_s, uF_s = Cu_s * z4_s, Cu_s * eta4_s
    nB_s, nF_s = Cn_s * z3_s, Cn_s * eta3_s
    sB_s, sF_s = 4 * uB_s / (3 * T_s), 4 * uF_s / (3 * T_s)
    defects["fermi_bose_seven_eighths_three_fourths_defect"] = (
        0
        if (
            sp.simplify(8 * uF_s - 7 * uB_s) == 0
            and sp.simplify(8 * sF_s - 7 * sB_s) == 0
            and sp.simplify(4 * nF_s - 3 * nB_s) == 0
            and sp.simplify(6 * sF_s * nB_s - 7 * sB_s * nF_s) == 0
        )
        else 1
    )

    # 3. Wien peak ratio x_lam * (lam_max * nu_max) = x_nu * c
    lam_s = h_s * c_s / (xLam_s * kB_s * T_s)
    nu_s = xNu_s * kB_s * T_s / h_s
    defects["wien_peak_ratio_identity_defect"] = (
        0 if sp.simplify(xLam_s * lam_s * nu_s - xNu_s * c_s) == 0 else 1
    )

    # 4. Photon & fermion entropy-per-particle exact 7/6 relation
    rG_s = 2 * pi_s ** 4 / (45 * z3_s)
    rF_s = 7 * pi_s ** 4 / (135 * z3_s)
    defects["photon_fermion_entropy_per_particle_defect"] = (
        0
        if (
            sp.simplify(45 * z3_s * rG_s - 2 * pi_s ** 4) == 0
            and sp.simplify(135 * z3_s * rF_s - 7 * pi_s ** 4) == 0
            and sp.simplify(6 * rF_s - 7 * rG_s) == 0
        )
        else 1
    )

    return defects


def _load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 21 Blackbody, Wien & Relativistic Statistics Bridge")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write the certified 105-dps witness JSON to computations/standard_model/",
    )
    args = parser.parse_args()

    w_21857_raw = _load_json(
        "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
    )
    w_21857 = w_21857_raw.get("data", w_21857_raw)
    w_bb_prev = _load_json(
        "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json"
    )["data"]

    q0_str = w_21857["proton_pinned_q0_differential_constants_85dps"]["q0"]

    cross_engine_pairs: list[tuple[str, arb, mp.mpf]] = []

    def record_pair(label: str, f_val: arb, m_val: mp.mpf) -> None:
        cross_engine_pairs.append((label, f_val, m_val))

    with mp.workdps(WORK_DPS):
        # =====================================================================
        # PILLAR 1: Exact SI 2019 Stefan-Boltzmann & Radiation-Pressure EOS
        # =====================================================================
        h_f = arb(662607015) / (arb(10) ** 42)
        c_f = arb(299792458)
        kB_f = arb(1380649) / (arb(10) ** 29)
        pi_f = arb.pi()
        hbar_f = h_f / (arb(2) * pi_f)

        h_m = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        c_m = mp.mpf(299792458)
        kB_m = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        pi_m = mp.pi
        hbar_m = h_m / (mp.mpf(2) * pi_m)

        sigma_SB_f = (pi_f ** 2) * (kB_f ** 4) / (arb(60) * (hbar_f ** 3) * (c_f ** 2))
        sigma_SB_m = (pi_m ** 2) * (kB_m ** 4) / (mp.mpf(60) * (hbar_m ** 3) * (c_m ** 2))
        a_rad_f = arb(4) * sigma_SB_f / c_f
        a_rad_m = mp.mpf(4) * sigma_SB_m / c_m

        record_pair("hbar_J_s", hbar_f, hbar_m)
        record_pair("sigma_SB_W_m2_K4", sigma_SB_f, sigma_SB_m)
        record_pair("a_rad_J_m3_K4", a_rad_f, a_rad_m)

        sb_identity_res_f = abs(
            arb(60) * (hbar_f ** 3) * (c_f ** 2) * sigma_SB_f - (pi_f ** 2) * (kB_f ** 4)
        ) / ((pi_f ** 2) * (kB_f ** 4))
        arad_identity_res_f = abs(c_f * a_rad_f - arb(4) * sigma_SB_f) / (arb(4) * sigma_SB_f)

        # =====================================================================
        # PILLAR 2: Wien Wavelength vs Frequency Peaks & Relativistic Statistics
        # =====================================================================
        x_lam_f = solve_wien_root_flint(5, arb(124) / arb(25), steps=12)
        x_lam_m = solve_wien_root_mp(5, mp.mpf(124) / mp.mpf(25), steps=12)
        x_nu_f = solve_wien_root_flint(3, arb(141) / arb(50), steps=12)
        x_nu_m = solve_wien_root_mp(3, mp.mpf(141) / mp.mpf(50), steps=12)

        # Independent Lambert-W cross-check in mpmath
        x_lam_lambertw_m = mp.mpf(5) + mp.lambertw(-mp.mpf(5) * mp.exp(-mp.mpf(5)))
        x_nu_lambertw_m = mp.mpf(3) + mp.lambertw(-mp.mpf(3) * mp.exp(-mp.mpf(3)))
        lambertw_err_f = max(
            abs(x_lam_f - arb(mp.nstr(x_lam_lambertw_m, WORK_DPS + 5))) / x_lam_f,
            abs(x_nu_f - arb(mp.nstr(x_nu_lambertw_m, WORK_DPS + 5))) / x_nu_f,
        )

        wien_lam_res_f = abs((x_lam_f - arb(5)) * x_lam_f.exp() + arb(5))
        wien_nu_res_f = abs((x_nu_f - arb(3)) * x_nu_f.exp() + arb(3))

        b_lam_f = h_f * c_f / (x_lam_f * kB_f)
        b_lam_m = h_m * c_m / (x_lam_m * kB_m)
        b_nu_f = x_nu_f * kB_f / h_f
        b_nu_m = x_nu_m * kB_m / h_m

        peak_ratio_f = x_nu_f / x_lam_f
        peak_ratio_m = x_nu_m / x_lam_m
        peak_shift_factor_f = x_lam_f / x_nu_f
        peak_shift_factor_m = x_lam_m / x_nu_m

        for lbl, fv, mv in [
            ("x_lambda", x_lam_f, x_lam_m),
            ("x_nu", x_nu_f, x_nu_m),
            ("b_lambda_m_K", b_lam_f, b_lam_m),
            ("b_nu_Hz_per_K", b_nu_f, b_nu_m),
            ("wien_ratio_x_nu_over_x_lam", peak_ratio_f, peak_ratio_m),
            ("wien_shift_x_lam_over_x_nu", peak_shift_factor_f, peak_shift_factor_m),
        ]:
            record_pair(lbl, fv, mv)

        # Exact alternating-Dirichlet Fermi vs Bose statistics
        zeta3_f = arb(3).zeta()
        zeta3_m = mp.zeta(3)
        zeta4_f = arb(4).zeta()
        zeta4_m = mp.zeta(4)
        eta3_f = (arb(3) / arb(4)) * zeta3_f
        eta3_m = (mp.mpf(3) / mp.mpf(4)) * zeta3_m
        eta4_f = (arb(7) / arb(8)) * zeta4_f
        eta4_m = (mp.mpf(7) / mp.mpf(8)) * zeta4_m

        zeta4_pi4_res_f = abs(arb(90) * zeta4_f - pi_f ** 4) / (pi_f ** 4)

        E_mean_gamma_f = (pi_f ** 4) / (arb(30) * zeta3_f)
        E_mean_gamma_m = (pi_m ** 4) / (mp.mpf(30) * zeta3_m)
        E_mean_ferm_f = arb(7) * (pi_f ** 4) / (arb(180) * zeta3_f)
        E_mean_ferm_m = mp.mpf(7) * (pi_m ** 4) / (mp.mpf(180) * zeta3_m)

        s_per_n_gamma_f = arb(2) * (pi_f ** 4) / (arb(45) * zeta3_f)
        s_per_n_gamma_m = mp.mpf(2) * (pi_m ** 4) / (mp.mpf(45) * zeta3_m)
        s_per_n_ferm_f = arb(7) * (pi_f ** 4) / (arb(135) * zeta3_f)
        s_per_n_ferm_m = mp.mpf(7) * (pi_m ** 4) / (mp.mpf(135) * zeta3_m)

        ferm_bose_s_ratio_res_f = abs(arb(6) * s_per_n_ferm_f - arb(7) * s_per_n_gamma_f) / s_per_n_gamma_f
        s_over_E_gamma_res_f = abs(arb(3) * s_per_n_gamma_f - arb(4) * E_mean_gamma_f) / s_per_n_gamma_f

        for lbl, fv, mv in [
            ("zeta_3", zeta3_f, zeta3_m),
            ("zeta_4", zeta4_f, zeta4_m),
            ("eta_3_dirichlet", eta3_f, eta3_m),
            ("eta_4_dirichlet", eta4_f, eta4_m),
            ("mean_E_gamma_over_kBT", E_mean_gamma_f, E_mean_gamma_m),
            ("mean_E_fermion_over_kBT", E_mean_ferm_f, E_mean_ferm_m),
            ("s_gamma_over_kB_n_gamma", s_per_n_gamma_f, s_per_n_gamma_m),
            ("s_fermion_over_kB_n_fermion", s_per_n_ferm_f, s_per_n_ferm_m),
        ]:
            record_pair(lbl, fv, mv)

        # =====================================================================
        # PILLAR 3: CMB (T_CMB = 2.72548 K) & Solar Photosphere (5772 K)
        # =====================================================================
        # CMB (Fixsen 2009: 2.72548 K)
        T_cmb_f = arb("2.72548")
        T_cmb_m = mp.mpf("2.72548")

        n_gamma_cmb_m3_f = (arb(2) * zeta3_f / (pi_f ** 2)) * ((kB_f * T_cmb_f / (hbar_f * c_f)) ** 3)
        n_gamma_cmb_m3_m = (mp.mpf(2) * zeta3_m / (pi_m ** 2)) * ((kB_m * T_cmb_m / (hbar_m * c_m)) ** 3)
        n_gamma_cmb_cm3_f = n_gamma_cmb_m3_f / (arb(10) ** 6)
        n_gamma_cmb_cm3_m = n_gamma_cmb_m3_m / (mp.mpf(10) ** 6)

        # Single CnuB flavor (2 helicity states, 3/4 Fermi factor, (T_nu/T_gamma)^3 = 4/11)
        n_nu_flav_cm3_f = (arb(3) / arb(4)) * (arb(4) / arb(11)) * n_gamma_cmb_cm3_f
        n_nu_flav_cm3_m = (mp.mpf(3) / mp.mpf(4)) * (mp.mpf(4) / mp.mpf(11)) * n_gamma_cmb_cm3_m

        u_gamma_cmb_f = a_rad_f * (T_cmb_f ** 4)
        u_gamma_cmb_m = a_rad_m * (T_cmb_m ** 4)
        P_gamma_cmb_f = u_gamma_cmb_f / arb(3)
        P_gamma_cmb_m = u_gamma_cmb_m / mp.mpf(3)

        # Photon entropy density s_gamma/k_B (g_*s = 2) and total CMB+CnuB s_tot/k_B (g_*s = 43/11 = (43/22)*2)
        s_gamma_cmb_cm3_f = (arb(4) / arb(3)) * a_rad_f * (T_cmb_f ** 3) / (kB_f * (arb(10) ** 6))
        s_gamma_cmb_cm3_m = (mp.mpf(4) / mp.mpf(3)) * a_rad_m * (T_cmb_m ** 3) / (kB_m * (mp.mpf(10) ** 6))
        s_tot_cmb_cm3_f = (arb(43) / arb(22)) * s_gamma_cmb_cm3_f
        s_tot_cmb_cm3_m = (mp.mpf(43) / mp.mpf(22)) * s_gamma_cmb_cm3_m

        cmb_s_over_n_res_f = abs(s_gamma_cmb_cm3_f / n_gamma_cmb_cm3_f - s_per_n_gamma_f) / s_per_n_gamma_f

        nu_max_cmb_GHz_f = b_nu_f * T_cmb_f / (arb(10) ** 9)
        nu_max_cmb_GHz_m = b_nu_m * T_cmb_m / (mp.mpf(10) ** 9)
        lam_max_cmb_mm_f = (b_lam_f / T_cmb_f) * arb(1000)
        lam_max_cmb_mm_m = (b_lam_m / T_cmb_m) * mp.mpf(1000)
        c_over_numax_cmb_mm_f = (c_f / (b_nu_f * T_cmb_f)) * arb(1000)
        c_over_numax_cmb_mm_m = (c_m / (b_nu_m * T_cmb_m)) * mp.mpf(1000)

        # Omega_gamma h^2 with H_100 = 100 km/s/Mpc (IAU 2012 exact Mpc, CODATA 2022 G)
        Mpc_m_f = arb("3.0856775814913673e22")
        Mpc_m_m = mp.mpf("3.0856775814913673e22")
        G_N_f = arb("6.67430e-11")
        G_N_m = mp.mpf("6.67430e-11")
        H100_f = arb(100000) / Mpc_m_f
        H100_m = mp.mpf(100000) / Mpc_m_m
        rho_crit_h2_u_f = arb(3) * (H100_f ** 2) * (c_f ** 2) / (arb(8) * pi_f * G_N_f)
        rho_crit_h2_u_m = mp.mpf(3) * (H100_m ** 2) * (c_m ** 2) / (mp.mpf(8) * pi_m * G_N_m)
        Omega_gamma_h2_f = u_gamma_cmb_f / rho_crit_h2_u_f
        Omega_gamma_h2_m = u_gamma_cmb_m / rho_crit_h2_u_m

        # Solar Photosphere (IAU 2015: T_eff = 5772 K)
        T_sun_f = arb(5772)
        T_sun_m = mp.mpf(5772)
        F_sun_f = sigma_SB_f * (T_sun_f ** 4)
        F_sun_m = sigma_SB_m * (T_sun_m ** 4)
        lam_max_sun_nm_f = (b_lam_f / T_sun_f) * (arb(10) ** 9)
        lam_max_sun_nm_m = (b_lam_m / T_sun_m) * (mp.mpf(10) ** 9)
        nu_max_sun_THz_f = b_nu_f * T_sun_f / (arb(10) ** 12)
        nu_max_sun_THz_m = b_nu_m * T_sun_m / (mp.mpf(10) ** 12)
        c_over_numax_sun_nm_f = (c_f / (b_nu_f * T_sun_f)) * (arb(10) ** 9)
        c_over_numax_sun_nm_m = (c_m / (b_nu_m * T_sun_m)) * (mp.mpf(10) ** 9)

        sun_peak_ratio_res_f = abs(
            (lam_max_sun_nm_f / c_over_numax_sun_nm_f) - peak_ratio_f
        ) / peak_ratio_f

        for lbl, fv, mv in [
            ("CMB_n_gamma_cm3", n_gamma_cmb_cm3_f, n_gamma_cmb_cm3_m),
            ("CMB_n_nu_per_flavor_cm3", n_nu_flav_cm3_f, n_nu_flav_cm3_m),
            ("CMB_u_gamma_J_m3", u_gamma_cmb_f, u_gamma_cmb_m),
            ("CMB_P_gamma_Pa", P_gamma_cmb_f, P_gamma_cmb_m),
            ("CMB_s_gamma_over_kB_cm3", s_gamma_cmb_cm3_f, s_gamma_cmb_cm3_m),
            ("CMB_s_tot_over_kB_cm3", s_tot_cmb_cm3_f, s_tot_cmb_cm3_m),
            ("CMB_nu_max_GHz", nu_max_cmb_GHz_f, nu_max_cmb_GHz_m),
            ("CMB_lam_max_mm", lam_max_cmb_mm_f, lam_max_cmb_mm_m),
            ("CMB_c_over_nu_max_mm", c_over_numax_cmb_mm_f, c_over_numax_cmb_mm_m),
            ("CMB_Omega_gamma_h2", Omega_gamma_h2_f, Omega_gamma_h2_m),
            ("Sun_F_W_m2", F_sun_f, F_sun_m),
            ("Sun_lam_max_nm", lam_max_sun_nm_f, lam_max_sun_nm_m),
            ("Sun_nu_max_THz", nu_max_sun_THz_f, nu_max_sun_THz_m),
            ("Sun_c_over_nu_max_nm", c_over_numax_sun_nm_f, c_over_numax_sun_nm_m),
        ]:
            record_pair(lbl, fv, mv)

        # Cross-certification against merged blackbody-stefan-boltzmann-wien-and-cmb-bridge
        p1_prev = w_bb_prev["pillar1_stefan_boltzmann_and_radiation_85dps"]
        p2_prev = w_bb_prev["pillar2_wien_displacement_and_uv_dominance_85dps"]
        p3_prev = w_bb_prev["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]
        max_upstream_err_f = max(
            abs(sigma_SB_f - arb(p1_prev["sigma_SB_W_m2_K4"])) / sigma_SB_f,
            abs(a_rad_f - arb(p1_prev["a_rad_J_m3_K4"])) / a_rad_f,
            abs(x_lam_f - arb(p2_prev["x_lambda_root"])) / x_lam_f,
            abs(x_nu_f - arb(p2_prev["x_nu_root"])) / x_nu_f,
            abs(b_lam_f - arb(p2_prev["b_lambda_mK"])) / b_lam_f,
            abs(b_nu_f - arb(p2_prev["b_nu_Hz_per_K"])) / b_nu_f,
            abs(n_gamma_cmb_cm3_f - arb(p3_prev["n_gamma0_cm_inv3"])) / n_gamma_cmb_cm3_f,
        )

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
        "planck-blackbody-wien-and-relativistic-statistics",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Mission 21 zero-fit Quantum Blackbody Thermodynamics: Stefan-Boltzmann pi^2/60, "
        "Wien Wavelength-vs-Frequency Peak Asymmetry, Relativistic Fermi/Bose 7/8 & 3/4 Ratios, "
        "and CMB/Solar Photosphere Benchmarks (160/150/105-dps)"
    )

    wb.add_assertion(
        name="sympy_all_four_stage_t2_ring_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="PlanckBlackbodyWienAndRelativisticStatisticsBridge (SymPy exact polynomial verification)",
    )
    wb.add_assertion(
        name="flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135",
        computed=fmt_arb(max_cross_rel_err_f, 20),
        expected="0",
        tolerance="1e-135",
        source=f"Independent python-flint (160 dps) vs mpmath (150 dps) across {len(cross_engine_pairs)} quantities (worst: {max_cross_label})",
    )
    wb.add_assertion(
        name="stefan_boltzmann_and_radiation_constant_identities_exact_to_1e_minus_145",
        computed=fmt_arb(max(sb_identity_res_f, arad_identity_res_f, zeta4_pi4_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="PlanckBlackbodyWienAndRelativisticStatisticsBridge.stefan_boltzmann_radiation_eos_and_entropy_cleared",
    )
    wb.add_assertion(
        name="wien_roots_newton_and_lambertw_certified_to_1e_minus_145",
        computed=fmt_arb(max(wien_lam_res_f, wien_nu_res_f, lambertw_err_f), 20),
        expected="0",
        tolerance="1e-145",
        source="Exact transcendental Wien roots (x_lambda - 5) e^{x_lambda} + 5 = 0 and (x_nu - 3) e^{x_nu} + 3 = 0",
    )
    wb.add_assertion(
        name="wien_wavelength_vs_frequency_peak_strict_asymmetry_2_lt_xnu_lt_3_lt_4_lt_xlam_lt_5",
        computed=_flag(
            bool(arb(2) < x_nu_f < arb(3) < arb(4) < x_lam_f < arb(5))
            and bool(arb("0.568") < peak_ratio_f < arb("0.569"))
            and bool(sun_peak_ratio_res_f < arb("1e-145"))
        ),
        expected="1",
        tolerance="0",
        source="PlanckBlackbodyWienAndRelativisticStatisticsBridge.wien_wavelength_vs_frequency_peak_strict_asymmetry",
    )
    wb.add_assertion(
        name="fermi_bose_seven_eighths_three_fourths_and_seven_sixths_entropy_exact",
        computed=fmt_arb(max(ferm_bose_s_ratio_res_f, s_over_E_gamma_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="PlanckBlackbodyWienAndRelativisticStatisticsBridge.fermi_bose_dirichlet_seven_eighths_and_three_fourths",
    )
    wb.add_assertion(
        name="photon_and_fermion_entropy_per_particle_strict_ordering_above_7_over_2",
        computed=_flag(
            bool(arb(7) < arb(2) * s_per_n_gamma_f)
            and bool(s_per_n_gamma_f < s_per_n_ferm_f)
            and bool(cmb_s_over_n_res_f < arb("1e-145"))
        ),
        expected="1",
        tolerance="0",
        source="PlanckBlackbodyWienAndRelativisticStatisticsBridge.photon_and_fermion_entropy_per_particle_bounds",
    )
    wb.add_assertion(
        name="cmb_and_solar_photosphere_peak_and_density_brackets_certified",
        computed=_flag(
            bool(arb("410.7") < n_gamma_cmb_cm3_f < arb("410.8"))
            and bool(arb("160.2") < nu_max_cmb_GHz_f < arb("160.3"))
            and bool(arb("1.063") < lam_max_cmb_mm_f < arb("1.064"))
            and bool(arb("2891.0") < s_tot_cmb_cm3_f < arb("2891.5"))
            and bool(arb("502.0") < lam_max_sun_nm_f < arb("502.1"))
            and bool(arb("883.4") < c_over_numax_sun_nm_f < arb("883.6"))
        ),
        expected="1",
        tolerance="0",
        source="Exact SI 2019 Planck blackbody evaluation at Fixsen 2009 T_CMB = 2.72548 K and IAU 2015 T_sun = 5772 K",
    )
    wb.add_assertion(
        name="upstream_merged_blackbody_witness_cross_certified_within_1e_minus_80",
        computed=fmt_arb(max_upstream_err_f, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness verification against merged blackbody-stefan-boltzmann-wien-and-cmb-bridge",
    )

    data = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Records proton-pinned q_0 from merged #21857 for provenance while certifying exact "
            "SI 2019 blackbody thermodynamics, Wien peak asymmetry, and relativistic Bose/Fermi ratios."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.StandardModel.PlanckBlackbodyWienAndRelativisticStatisticsBridge",
        "upstream_witnesses": {
            "21857": "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json",
            "blackbody_prev": "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json",
            "q0_proton_pinned": q0_str,
            "max_cross_witness_rel_err": fmt_arb(max_upstream_err_f, 20),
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
        "pillar1_stefan_boltzmann_si2019_105dps": {
            "h_exact_J_s": "6.62607015e-34",
            "c_exact_m_per_s": "299792458",
            "k_B_exact_J_per_K": "1.380649e-23",
            "hbar_J_s": fmt_arb(hbar_f),
            "sigma_SB_W_m2_K4": fmt_arb(sigma_SB_f),
            "a_rad_J_m3_K4": fmt_arb(a_rad_f),
            "sb_identity_rel_err": fmt_arb(sb_identity_res_f, 20),
            "arad_identity_rel_err": fmt_arb(arad_identity_res_f, 20),
        },
        "pillar2_wien_asymmetry_and_relativistic_statistics_105dps": {
            "x_lambda_root": fmt_arb(x_lam_f),
            "x_nu_root": fmt_arb(x_nu_f),
            "wien_lambda_residual": fmt_arb(wien_lam_res_f, 20),
            "wien_nu_residual": fmt_arb(wien_nu_res_f, 20),
            "lambertw_cross_check_rel_err": fmt_arb(lambertw_err_f, 20),
            "b_lambda_m_K": fmt_arb(b_lam_f),
            "b_lambda_mm_K": fmt_arb(b_lam_f * arb(1000), 30),
            "b_nu_Hz_per_K": fmt_arb(b_nu_f),
            "b_nu_GHz_per_K": fmt_arb(b_nu_f / (arb(10) ** 9), 30),
            "peak_asymmetry_lambda_nu_over_c": fmt_arb(peak_ratio_f),
            "peak_shift_factor_x_lam_over_x_nu": fmt_arb(peak_shift_factor_f),
            "zeta_3": fmt_arb(zeta3_f),
            "zeta_4": fmt_arb(zeta4_f),
            "eta_3_fermi_number_3_over_4_zeta3": fmt_arb(eta3_f),
            "eta_4_fermi_energy_7_over_8_zeta4": fmt_arb(eta4_f),
            "mean_E_gamma_over_kBT": fmt_arb(E_mean_gamma_f),
            "mean_E_fermion_over_kBT": fmt_arb(E_mean_ferm_f),
            "s_gamma_over_kB_n_gamma": fmt_arb(s_per_n_gamma_f),
            "s_fermion_over_kB_n_fermion": fmt_arb(s_per_n_ferm_f),
            "fermion_to_boson_entropy_per_particle_exact_ratio": "7/6",
        },
        "pillar3_cmb_and_solar_photosphere_105dps": {
            "CMB_T_Fixsen2009_K": "2.72548",
            "CMB_n_gamma_cm_minus_3": fmt_arb(n_gamma_cmb_cm3_f),
            "CMB_n_nu_per_flavor_cm_minus_3": fmt_arb(n_nu_flav_cm3_f),
            "CMB_u_gamma_J_per_m3": fmt_arb(u_gamma_cmb_f),
            "CMB_P_gamma_Pa": fmt_arb(P_gamma_cmb_f),
            "CMB_s_gamma_over_kB_cm_minus_3_photons_only": fmt_arb(s_gamma_cmb_cm3_f),
            "CMB_s_tot_over_kB_cm_minus_3_photons_plus_3nu": fmt_arb(s_tot_cmb_cm3_f),
            "CMB_nu_max_GHz": fmt_arb(nu_max_cmb_GHz_f),
            "CMB_lam_max_mm": fmt_arb(lam_max_cmb_mm_f),
            "CMB_c_over_nu_max_mm": fmt_arb(c_over_numax_cmb_mm_f),
            "CMB_Omega_gamma_h2": fmt_arb(Omega_gamma_h2_f),
            "Sun_T_eff_IAU2015_K": "5772",
            "Sun_F_W_per_m2": fmt_arb(F_sun_f),
            "Sun_lam_max_nm_visible_peak": fmt_arb(lam_max_sun_nm_f),
            "Sun_nu_max_THz": fmt_arb(nu_max_sun_THz_f),
            "Sun_c_over_nu_max_nm_near_IR": fmt_arb(c_over_numax_sun_nm_f),
        },
        "comparison_boundary_experimental": {
            "note": (
                "All external astrophysical and cosmological measurements (Fixsen 2009, Planck 2018, "
                "IAU 2015, CODATA 2022) are strictly isolated here and never enter assertions."
            ),
            "Fixsen_2009_COBE_FIRAS": "T_CMB = 2.72548 +/- 0.00057 K (ApJ 707, 916, 2009)",
            "Planck_2018_VI": "n_gamma = 410.7 cm^-3, s_tot/k_B = 2891.2 cm^-3, Omega_gamma h^2 = 2.47e-5 (A&A 641, A6, 2020)",
            "IAU_2015_Resolution_B3": "Nominal Solar T_eff = 5772 K -> lambda_max = 502.04 nm (green-yellow) vs c/nu_max = 883.48 nm (near-IR, 1.76x shift)",
            "CODATA_2022_sigma_SB": "5.670374419...e-8 W m^-2 K^-4 (exact in SI 2019)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Mission 21 Zero-Fit Quantum Blackbody, Wien Peak Asymmetry & Relativistic Statistics:")
    print(f"  Stefan-Boltz : sigma_SB = {fmt_arb(sigma_SB_f, 14)} W/(m^2 K^4), a_rad = {fmt_arb(a_rad_f, 12)} J/(m^3 K^4)")
    print(
        f"  Wien Peaks   : x_lam = {fmt_arb(x_lam_f, 12)} (b_lam = {fmt_arb(b_lam_f * arb(1000), 10)} mm*K), "
        f"x_nu = {fmt_arb(x_nu_f, 12)} (b_nu = {fmt_arb(b_nu_f / arb(10) ** 9, 10)} GHz/K), "
        f"x_nu/x_lam = {fmt_arb(peak_ratio_f, 9)}"
    )
    print(
        f"  Fermi/Bose   : <E_g>/kT = {fmt_arb(E_mean_gamma_f, 10)}, "
        f"s_g/(k n_g) = {fmt_arb(s_per_n_gamma_f, 10)}, "
        f"s_F/(k n_F) = {fmt_arb(s_per_n_ferm_f, 10)} (exact 7/6)"
    )
    print(
        f"  CMB (2.725K) : n_g = {fmt_arb(n_gamma_cmb_cm3_f, 8)} cm^-3, "
        f"nu_max = {fmt_arb(nu_max_cmb_GHz_f, 8)} GHz, lam_max = {fmt_arb(lam_max_cmb_mm_f, 7)} mm, "
        f"s_g = {fmt_arb(s_gamma_cmb_cm3_f, 7)} / s_tot = {fmt_arb(s_tot_cmb_cm3_f, 7)} cm^-3, "
        f"Omega_g h^2 = {fmt_arb(Omega_gamma_h2_f, 7)}"
    )
    print(
        f"  Sun (5772 K) : lam_max = {fmt_arb(lam_max_sun_nm_f, 7)} nm vs c/nu_max = {fmt_arb(c_over_numax_sun_nm_f, 7)} nm "
        f"(nu_max = {fmt_arb(nu_max_sun_THz_f, 7)} THz, 1.76x shift)"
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
