#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge (exact SI 2019 Stefan-Boltzmann constant sigma_SB = pi^2 k_B^4 / (60 hbar^3 c^2), radiation constant a_rad = 4 sigma_SB / c, exact 110-dps Wien displacement roots x_nu = 3 + W_0(-3 exp(-3)) and x_lambda = 5 + W_0(-5 exp(-5)) via Newton in flint.arb, Rayleigh-Jeans vs Planck ultraviolet dominance, COBE/FIRAS CMB photon density n_gamma0 = 410.72 cm^-3, universal 4/3 entropy-per-photon ratio s_gamma/(k_B n_gamma) = 2 pi^4 / (45 zeta(3)), cosmological 43/22 total entropy factor 43 pi^4 / (495 zeta(3)) = 7.03943, #19004 relic-neutrino cross-check, and adiabatic redshift invariance).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge
(Wave-25: Exact Blackbody Radiation — Stefan-Boltzmann, Radiation Constant,
110-dps Wien Displacement Roots, Rayleigh-Jeans Ultraviolet Dominance,
COBE/FIRAS CMB Photon Density, Universal 4/3 Entropy-Per-Photon, and #19004 Coupling).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
  - Experimental/observational benchmarks (CODATA-22 rounded strings, COBE/FIRAS T_0 uncertainty
    and monopole peak, Planck 2018 z_*, IAU solar T_eff) are strictly isolated under
    `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _newton_wien_arb(k_int: int, x0_num: int, x0_den: int, steps: int = 12) -> tuple[flint.arb, flint.arb]:
    """Solve (x - k) * exp(x) + k = 0 via Newton in flint.arb (115 dps).

    Returns (certified_ball, residual_ball) where certified_ball is verified by
    strict sign change f(lo) < 0 < f(hi) around the converged midpoint.
    """
    k = flint.arb(k_int)
    x = flint.arb(x0_num) / flint.arb(x0_den)
    for _ in range(steps):
        ex = x.exp()
        fx = (x - k) * ex + k
        dfx = (x - (k - flint.arb(1))) * ex
        # Take midpoint step to avoid interval inflation across Newton iterations
        x = (x - fx / dfx).mid()
    # Certify an explicit interval enclosure [x - eps, x + eps] via strict IVT sign change
    eps = flint.arb(10) ** (-110)
    lo = x - eps
    hi = x + eps
    flo = (lo - k) * lo.exp() + k
    fhi = (hi - k) * hi.exp() + k
    if not (flo < flint.arb(0) and fhi > flint.arb(0)):
        raise ValueError(f"Wien k={k_int} IVT enclosure failed: flo={flo}, fhi={fhi}")
    # Certified ball containing the unique root x_* in [lo, hi]
    certified = x + flint.arb(0, eps)
    residual = (x - k) * x.exp() + k
    return certified, residual


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching Lean theorems."""
    hbar, c, pi_s, kB, T, z, zeta3, zeta4 = sp.symbols("hbar c pi kB T z zeta3 zeta4")
    x, ex, pref = sp.symbols("x ex pref")
    x_nu, e_nu, x_lam, e_lam, h_s = sp.symbols("x_nu e_nu x_lam e_lam h_s")
    n_g, a_rad = sp.symbols("n_g a_rad")

    # 1. Stefan-Boltzmann & radiation thermodynamics
    sigma_SB = pi_s**2 * kB**4 / (60 * hbar**3 * c**2)
    a_r = pi_s**2 * kB**4 / (15 * hbar**3 * c**3)
    u_r = a_r * T**4
    P_r = u_r / 3
    s_r = 4 * u_r / (3 * T)
    I3 = 6 * (pi_s**4 / 90)
    d1 = sp.simplify(c * a_r - 4 * sigma_SB)
    d2 = sp.simplify(u_r + P_r - T * s_r)
    d3 = sp.simplify(15 * I3 - pi_s**4)

    # 2. Rayleigh-Jeans vs Planck gap identity:
    #    x * (2 * (B_RJ - B_Planck) * (ex - 1)) - pref * (2*(ex - 1) - 2*x) = 0
    B_Pl = pref / (ex - 1)
    B_RJ = pref / x
    d4 = sp.simplify(x * (2 * (B_RJ - B_Pl) * (ex - 1)) - pref * (2 * (ex - 1) - 2 * x))

    # 3. Wien conversion identity x_nu * lam_nu = x_lam * lam_max
    lam_nu = h_s * c / (x_nu * kB * T)
    lam_max = h_s * c / (x_lam * kB * T)
    d5 = sp.simplify(x_nu * lam_nu - x_lam * lam_max)

    # 4. Universal 4/3 entropy-per-photon identity (independent of pi and zeta(3))
    n_phot = 2 * zeta3 * (kB * T) ** 3 / (pi_s**2 * (hbar * c) ** 3)
    u_phot = pi_s**2 * (kB * T) ** 4 / (15 * (hbar * c) ** 3)
    E_mean = u_phot / n_phot
    s_phot = 4 * u_phot / (3 * T)
    eps_g = E_mean / (kB * T)
    sig_g = s_phot / (kB * n_phot)
    d6 = sp.simplify(30 * zeta3 * eps_g - pi_s**4)
    d7 = sp.simplify(45 * zeta3 * sig_g - 2 * pi_s**4)
    d8 = sp.simplify(3 * sig_g - 4 * eps_g)

    # 5. Cosmological 43/22 total entropy factor & 9/11 total relic neutrinos
    n_nu_flav = sp.Rational(3, 11) * n_g
    n_nu_tot = 3 * n_nu_flav
    sig_tot = sp.Rational(43, 22) * sig_g
    d9 = sp.simplify(11 * n_nu_tot - 9 * n_g)
    d10 = sp.simplify(495 * zeta3 * sig_tot - 43 * pi_s**4)

    # 6. Adiabatic redshift comoving invariance s' * n - s * n' = 0
    T_p = (1 + z) * T
    u_0 = a_rad * T**4
    u_p = a_rad * T_p**4
    s_0 = 4 * u_0 / (3 * T)
    s_p = 4 * u_p / (3 * T_p)
    n_p = (1 + z) ** 3 * n_g
    d11 = sp.simplify(s_p * n_g - s_0 * n_p)

    defects = {
        "stefan_boltzmann_c_arad_eq_4sigma": int(d1 != 0),
        "radiation_euler_u_plus_P_eq_Ts": int(d2 != 0),
        "planck_integral_15_I3_eq_pi4": int(d3 != 0),
        "rayleigh_jeans_planck_gap_identity": int(d4 != 0),
        "wien_jacobian_conversion_identity": int(d5 != 0),
        "mean_photon_energy_30zeta3_eps_eq_pi4": int(d6 != 0),
        "entropy_per_photon_45zeta3_sig_eq_2pi4": int(d7 != 0),
        "universal_four_thirds_3sig_eq_4eps": int(d8 != 0),
        "relic_neutrino_total_11n_eq_9ng": int(d9 != 0),
        "cosmological_entropy_495zeta3_sigtot_eq_43pi4": int(d10 != 0),
        "adiabatic_redshift_comoving_invariance": int(d11 != 0),
    }
    return defects


def _load_upstream_anchors() -> dict[str, str]:
    """Load certified 85-dps strings from upstream committed witnesses on main."""
    hq_path = _ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json"
    met_path = _ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json"
    cos_path = _ROOT / "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json"

    hq = json.loads(hq_path.read_text(encoding="utf-8"))
    met = json.loads(met_path.read_text(encoding="utf-8"))
    cos = json.loads(cos_path.read_text(encoding="utf-8"))

    return {
        "q0_proton_85dps_upstream": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "sigma_SB_18978_85dps": met["data"]["exact_si2019_quantum_standards_85dps"]["sigma_SB_W_m2_K4"],
        "n_gamma0_19004_85dps": cos["data"]["pillar1_entropy_decoupling_neff_85dps"]["n_gamma0_cm_inv3"],
        "n_nu0_flav_19004_85dps": cos["data"]["pillar1_entropy_decoupling_neff_85dps"]["n_nu0_per_flavor_cm_inv3"],
        "n_nu0_tot_19004_85dps": cos["data"]["pillar1_entropy_decoupling_neff_85dps"]["n_nu0_total_3flav_cm_inv3"],
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_upstream_mp = mp.mpf(upstream["q0_proton_85dps_upstream"])
        q0_diff = abs(q0_mp - q0_upstream_mp)

        # Exact SI 2019 constants (pure integer ratios, zero float64)
        c_mp = mp.mpf(299792458)
        h_mp = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        kB_mp = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        e_mp = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        pi_mp = mp.pi
        hbar_mp = h_mp / (mp.mpf(2) * pi_mp)
        zeta3_mp = mp.zeta(3)
        zeta4_mp = pi_mp**4 / mp.mpf(90)
        I3_mp = mp.mpf(6) * zeta4_mp

        c_arb = flint.arb(299792458)
        h_arb = flint.arb(662607015) / (flint.arb(10) ** 42)
        kB_arb = flint.arb(1380649) / (flint.arb(10) ** 29)
        e_arb = flint.arb(1602176634) / (flint.arb(10) ** 28)
        pi_arb = flint.arb.pi()
        hbar_arb = h_arb / (flint.arb(2) * pi_arb)
        zeta3_arb = flint.arb(3).zeta()
        zeta4_arb = (pi_arb**4) / flint.arb(90)
        I3_arb = flint.arb(6) * zeta4_arb

        # Anchored temperatures (exact rationals)
        T0_mp = mp.mpf(272548) / mp.mpf(100000)       # COBE/FIRAS CMB T_0 = 2.72548 K
        T0_arb = flint.arb(272548) / flint.arb(100000)
        T300_mp = mp.mpf(300)
        T300_arb = flint.arb(300)
        Tsun_mp = mp.mpf(5772)                         # IAU 2015 nominal solar T_eff
        Tsun_arb = flint.arb(5772)
        z_star_mp = mp.mpf(108992) / mp.mpf(100)       # Planck 2018 last scattering z_* = 1089.92
        z_star_arb = flint.arb(108992) / flint.arb(100)

        # --- Pillar 1: Stefan-Boltzmann & Radiation Constant ---
        sigma_SB_hbar_mp = (pi_mp**2 * kB_mp**4) / (mp.mpf(60) * hbar_mp**3 * c_mp**2)
        sigma_SB_h_mp = (mp.mpf(2) * pi_mp**5 * kB_mp**4) / (mp.mpf(15) * h_mp**3 * c_mp**2)
        sigma_SB_arb = (pi_arb**2 * kB_arb**4) / (flint.arb(60) * hbar_arb**3 * c_arb**2)
        sigma_SB_h_arb = (flint.arb(2) * pi_arb**5 * kB_arb**4) / (flint.arb(15) * h_arb**3 * c_arb**2)

        a_rad_mp = (mp.mpf(4) * sigma_SB_hbar_mp) / c_mp
        a_rad_direct_mp = (pi_mp**2 * kB_mp**4) / (mp.mpf(15) * hbar_mp**3 * c_mp**3)
        a_rad_arb = (flint.arb(4) * sigma_SB_arb) / c_arb

        # CMB (T_0 = 2.72548 K) thermodynamics
        u_gamma0_J_m3_mp = a_rad_mp * (T0_mp**4)
        u_gamma0_J_m3_arb = a_rad_arb * (T0_arb**4)
        u_gamma0_eV_cm3_mp = u_gamma0_J_m3_mp / (e_mp * mp.mpf(10) ** 6)
        u_gamma0_eV_cm3_arb = u_gamma0_J_m3_arb / (e_arb * flint.arb(10) ** 6)
        P_gamma0_Pa_mp = u_gamma0_J_m3_mp / mp.mpf(3)
        P_gamma0_Pa_arb = u_gamma0_J_m3_arb / flint.arb(3)
        s_gamma0_J_m3K_mp = (mp.mpf(4) * u_gamma0_J_m3_mp) / (mp.mpf(3) * T0_mp)
        s_gamma0_J_m3K_arb = (flint.arb(4) * u_gamma0_J_m3_arb) / (flint.arb(3) * T0_arb)
        s_gamma0_over_kB_cm3_mp = s_gamma0_J_m3K_mp / (kB_mp * mp.mpf(10) ** 6)
        s_gamma0_over_kB_cm3_arb = s_gamma0_J_m3K_arb / (kB_arb * flint.arb(10) ** 6)

        # Room temperature (300 K) and Solar (5772 K) Stefan-Boltzmann fluxes
        F_300K_W_m2_mp = sigma_SB_hbar_mp * (T300_mp**4)
        F_300K_W_m2_arb = sigma_SB_arb * (T300_arb**4)
        F_sun_W_m2_mp = sigma_SB_hbar_mp * (Tsun_mp**4)
        F_sun_W_m2_arb = sigma_SB_arb * (Tsun_arb**4)

        # Cross-check against #18978 sigma_SB
        sigma_18978_mp = mp.mpf(upstream["sigma_SB_18978_85dps"])
        sigma_18978_rel_diff = abs(sigma_SB_hbar_mp - sigma_18978_mp) / sigma_SB_hbar_mp

        # --- Pillar 2: Exact 110-dps Wien Displacement Roots ---
        x_nu_arb, res_nu_arb = _newton_wien_arb(3, 282, 100)
        x_lam_arb, res_lam_arb = _newton_wien_arb(5, 496, 100)

        # Independent mpmath Lambert W_0 evaluation
        x_nu_mp = mp.mpf(3) + mp.lambertw(mp.mpf(-3) * mp.exp(mp.mpf(-3)))
        x_lam_mp = mp.mpf(5) + mp.lambertw(mp.mpf(-5) * mp.exp(mp.mpf(-5)))
        res_nu_mp = (x_nu_mp - mp.mpf(3)) * mp.exp(x_nu_mp) + mp.mpf(3)
        res_lam_mp = (x_lam_mp - mp.mpf(5)) * mp.exp(x_lam_mp) + mp.mpf(5)

        wien_ratio_mp = x_lam_mp / x_nu_mp
        wien_ratio_arb = x_lam_arb / x_nu_arb

        b_lam_mK_mp = (h_mp * c_mp) / (kB_mp * x_lam_mp)
        b_lam_mK_arb = (h_arb * c_arb) / (kB_arb * x_lam_arb)
        b_nu_Hz_K_mp = (x_nu_mp * kB_mp) / h_mp
        b_nu_Hz_K_arb = (x_nu_arb * kB_arb) / h_arb

        # CMB spectral peaks at T_0 = 2.72548 K
        nu_max_CMB_GHz_mp = (b_nu_Hz_K_mp * T0_mp) / (mp.mpf(10) ** 9)
        nu_max_CMB_GHz_arb = (b_nu_Hz_K_arb * T0_arb) / (flint.arb(10) ** 9)
        wn_max_CMB_cm_inv_mp = (b_nu_Hz_K_mp * T0_mp) / (c_mp * mp.mpf(100))
        wn_max_CMB_cm_inv_arb = (b_nu_Hz_K_arb * T0_arb) / (c_arb * flint.arb(100))
        lam_at_nu_max_CMB_mm_mp = (c_mp / (b_nu_Hz_K_mp * T0_mp)) * mp.mpf(1000)
        lam_at_nu_max_CMB_mm_arb = (c_arb / (b_nu_Hz_K_arb * T0_arb)) * flint.arb(1000)
        lam_max_CMB_mm_mp = (b_lam_mK_mp / T0_mp) * mp.mpf(1000)
        lam_max_CMB_mm_arb = (b_lam_mK_arb / T0_arb) * flint.arb(1000)
        nu_at_lam_max_CMB_GHz_mp = (c_mp / (b_lam_mK_mp / T0_mp)) / (mp.mpf(10) ** 9)
        nu_at_lam_max_CMB_GHz_arb = (c_arb / (b_lam_mK_arb / T0_arb)) / (flint.arb(10) ** 9)

        # Solar peak wavelength at T_sun = 5772 K
        lam_max_sun_nm_mp = (b_lam_mK_mp / Tsun_mp) * (mp.mpf(10) ** 9)
        lam_max_sun_nm_arb = (b_lam_mK_arb / Tsun_arb) * (flint.arb(10) ** 9)

        # Rayleigh-Jeans vs Planck UV dominance table at 5 dimensionless frequencies
        uv_sample_x = [
            ("0.1", mp.mpf(1) / mp.mpf(10), flint.arb(1) / flint.arb(10)),
            ("1.0", mp.mpf(1), flint.arb(1)),
            ("x_nu", x_nu_mp, x_nu_arb),
            ("x_lambda", x_lam_mp, x_lam_arb),
            ("10.0", mp.mpf(10), flint.arb(10)),
        ]
        uv_table: dict[str, dict[str, str]] = {}
        uv_all_strictly_dominated = True
        for label, xv_mp, xv_arb in uv_sample_x:
            ex_mp = mp.exp(xv_mp)
            ex_arb = xv_arb.exp()
            ratio_mp = xv_mp / (ex_mp - mp.mpf(1))
            ratio_arb = xv_arb / (ex_arb - flint.arb(1))
            # Check exact Lean gap inequality: 2*(1/x - 1/(ex-1))*(ex-1) >= x
            lhs_gap = mp.mpf(2) * (mp.mpf(1) / xv_mp - mp.mpf(1) / (ex_mp - mp.mpf(1))) * (ex_mp - mp.mpf(1))
            if not (ratio_mp < mp.mpf(1) and lhs_gap >= xv_mp):
                uv_all_strictly_dominated = False
            uv_table[label] = {
                "x": fmt(xv_mp, OUT_DPS),
                "B_Planck_over_B_RJ": fmt(ratio_mp, OUT_DPS),
                "B_Planck_over_B_RJ_flint_rel_diff": mp.nstr(abs(ratio_mp - _arb_mid_mpf(ratio_arb)) / ratio_mp, 8),
            }

        # --- Pillar 3: CMB Photon Density, Mean Energy, Entropy-Per-Photon, #19004 Coupling ---
        n_gamma0_m3_mp = (mp.mpf(2) * zeta3_mp / (pi_mp**2)) * ((kB_mp * T0_mp / (hbar_mp * c_mp)) ** 3)
        n_gamma0_m3_arb = (flint.arb(2) * zeta3_arb / (pi_arb**2)) * ((kB_arb * T0_arb / (hbar_arb * c_arb)) ** 3)
        n_gamma0_cm3_mp = n_gamma0_m3_mp / (mp.mpf(10) ** 6)
        n_gamma0_cm3_arb = n_gamma0_m3_arb / (flint.arb(10) ** 6)

        n_nu0_flav_cm3_mp = (mp.mpf(3) / mp.mpf(11)) * n_gamma0_cm3_mp
        n_nu0_flav_cm3_arb = (flint.arb(3) / flint.arb(11)) * n_gamma0_cm3_arb
        n_nu0_tot_cm3_mp = (mp.mpf(9) / mp.mpf(11)) * n_gamma0_cm3_mp
        n_nu0_tot_cm3_arb = (flint.arb(9) / flint.arb(11)) * n_gamma0_cm3_arb

        # Cross-check against #19004 cosmology witness
        ng_19004_mp = mp.mpf(upstream["n_gamma0_19004_85dps"])
        nnu_19004_mp = mp.mpf(upstream["n_nu0_flav_19004_85dps"])
        ng_19004_rel_diff = abs(n_gamma0_cm3_mp - ng_19004_mp) / n_gamma0_cm3_mp
        nnu_19004_rel_diff = abs(n_nu0_flav_cm3_mp - nnu_19004_mp) / n_nu0_flav_cm3_mp

        eps_gamma_mp = (pi_mp**4) / (mp.mpf(30) * zeta3_mp)
        eps_gamma_arb = (pi_arb**4) / (flint.arb(30) * zeta3_arb)
        E_mean_CMB_meV_mp = (u_gamma0_J_m3_mp / n_gamma0_m3_mp) / (e_mp * (mp.mpf(10) ** (-3)))
        E_mean_CMB_meV_arb = (u_gamma0_J_m3_arb / n_gamma0_m3_arb) / (e_arb * (flint.arb(10) ** (-3)))
        E_mean_from_eps_meV_mp = (eps_gamma_mp * kB_mp * T0_mp) / (e_mp * (mp.mpf(10) ** (-3)))

        sig_gamma_mp = (mp.mpf(2) * pi_mp**4) / (mp.mpf(45) * zeta3_mp)
        sig_gamma_arb = (flint.arb(2) * pi_arb**4) / (flint.arb(45) * zeta3_arb)
        sig_gamma_thermo_mp = s_gamma0_J_m3K_mp / (kB_mp * n_gamma0_m3_mp)

        # Universal 4/3 identity residual (independent of pi and zeta(3))
        four_thirds_res = abs(mp.mpf(3) * sig_gamma_mp - mp.mpf(4) * eps_gamma_mp)

        # Cosmological total entropy-per-photon factor (43/22) * sig_gamma = 43 pi^4 / (495 zeta(3))
        sig_tot_cosmo_mp = (mp.mpf(43) * pi_mp**4) / (mp.mpf(495) * zeta3_mp)
        sig_tot_cosmo_arb = (flint.arb(43) * pi_arb**4) / (flint.arb(495) * zeta3_arb)
        s0_tot_over_kB_cm3_mp = sig_tot_cosmo_mp * n_gamma0_cm3_mp
        s0_tot_over_kB_cm3_arb = sig_tot_cosmo_arb * n_gamma0_cm3_arb

        # Adiabatic redshift check at Planck 2018 z_* = 1089.92
        one_plus_z = mp.mpf(1) + z_star_mp
        one_plus_z_arb = flint.arb(1) + z_star_arb
        T_zstar_K_mp = one_plus_z * T0_mp
        T_zstar_K_arb = one_plus_z_arb * T0_arb
        nu_max_zstar_THz_mp = (b_nu_Hz_K_mp * T_zstar_K_mp) / (mp.mpf(10) ** 12)
        nu_max_zstar_THz_arb = (b_nu_Hz_K_arb * T_zstar_K_arb) / (flint.arb(10) ** 12)
        lam_max_zstar_um_mp = (b_lam_mK_mp / T_zstar_K_mp) * (mp.mpf(10) ** 6)
        lam_max_zstar_um_arb = (b_lam_mK_arb / T_zstar_K_arb) * (flint.arb(10) ** 6)
        n_gamma_zstar_m3_mp = (mp.mpf(2) * zeta3_mp / (pi_mp**2)) * ((kB_mp * T_zstar_K_mp / (hbar_mp * c_mp)) ** 3)
        u_gamma_zstar_J_m3_mp = a_rad_mp * (T_zstar_K_mp**4)
        s_gamma_zstar_J_m3K_mp = (mp.mpf(4) * u_gamma_zstar_J_m3_mp) / (mp.mpf(3) * T_zstar_K_mp)
        comov_inv_rel_res = abs(
            (s_gamma_zstar_J_m3K_mp / (kB_mp * n_gamma_zstar_m3_mp)) - sig_gamma_thermo_mp
        ) / sig_gamma_thermo_mp

        # --- Collect FLINT vs mpmath cross-certification across all primary observables ---
        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("sigma_SB_W_m2_K4", sigma_SB_hbar_mp, sigma_SB_arb),
            ("a_rad_J_m3_K4", a_rad_mp, a_rad_arb),
            ("u_gamma0_J_m3", u_gamma0_J_m3_mp, u_gamma0_J_m3_arb),
            ("P_gamma0_Pa", P_gamma0_Pa_mp, P_gamma0_Pa_arb),
            ("s_gamma0_J_m3K", s_gamma0_J_m3K_mp, s_gamma0_J_m3K_arb),
            ("x_nu_wien", x_nu_mp, x_nu_arb),
            ("x_lambda_wien", x_lam_mp, x_lam_arb),
            ("wien_x_lambda_over_x_nu", wien_ratio_mp, wien_ratio_arb),
            ("b_lambda_mK", b_lam_mK_mp, b_lam_mK_arb),
            ("b_nu_Hz_K", b_nu_Hz_K_mp, b_nu_Hz_K_arb),
            ("nu_max_CMB_GHz", nu_max_CMB_GHz_mp, nu_max_CMB_GHz_arb),
            ("lam_max_CMB_mm", lam_max_CMB_mm_mp, lam_max_CMB_mm_arb),
            ("lam_at_nu_max_CMB_mm", lam_at_nu_max_CMB_mm_mp, lam_at_nu_max_CMB_mm_arb),
            ("n_gamma0_cm3", n_gamma0_cm3_mp, n_gamma0_cm3_arb),
            ("n_nu0_flav_cm3", n_nu0_flav_cm3_mp, n_nu0_flav_cm3_arb),
            ("eps_gamma_mean_E_over_kBT", eps_gamma_mp, eps_gamma_arb),
            ("E_mean_CMB_meV", E_mean_CMB_meV_mp, E_mean_CMB_meV_arb),
            ("sig_gamma_s_over_kBn", sig_gamma_mp, sig_gamma_arb),
            ("sig_tot_cosmo_s0_over_kBn", sig_tot_cosmo_mp, sig_tot_cosmo_arb),
            ("s0_tot_over_kB_cm3", s0_tot_over_kB_cm3_mp, s0_tot_over_kB_cm3_arb),
            ("F_300K_W_m2", F_300K_W_m2_mp, F_300K_W_m2_arb),
            ("F_sun_W_m2", F_sun_W_m2_mp, F_sun_W_m2_arb),
            ("lam_max_sun_nm", lam_max_sun_nm_mp, lam_max_sun_nm_arb),
            ("nu_max_zstar_THz", nu_max_zstar_THz_mp, nu_max_zstar_THz_arb),
            ("lam_max_zstar_um", lam_max_zstar_um_mp, lam_max_zstar_um_arb),
        ]
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _name, mp_val, arb_val in cross_pairs:
            rd = abs(mp_val - _arb_mid_mpf(arb_val)) / abs(mp_val)
            fr = _arb_rad_mpf(arb_val) / abs(mp_val)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        # Exact algebraic checks
        sigma_form_rel_diff = abs(sigma_SB_hbar_mp - sigma_SB_h_mp) / sigma_SB_hbar_mp
        arad_form_rel_diff = abs(a_rad_mp - a_rad_direct_mp) / a_rad_mp
        euler_rel_res = abs((u_gamma0_J_m3_mp + P_gamma0_Pa_mp) - T0_mp * s_gamma0_J_m3K_mp) / u_gamma0_J_m3_mp
        emean_rel_res = abs(E_mean_CMB_meV_mp - E_mean_from_eps_meV_mp) / E_mean_CMB_meV_mp
        sig_thermo_rel_res = abs(sig_gamma_thermo_mp - sig_gamma_mp) / sig_gamma_mp
        wien_conv_rel_res = abs(
            (lam_at_nu_max_CMB_mm_mp / lam_max_CMB_mm_mp) - wien_ratio_mp
        ) / wien_ratio_mp
        wien_max_res = max(
            abs(res_nu_mp),
            abs(res_lam_mp),
            abs(_arb_mid_mpf(res_nu_arb)),
            abs(_arb_mid_mpf(res_lam_arb)),
        )
        max_algebraic_res = max(
            sigma_form_rel_diff,
            arad_form_rel_diff,
            euler_rel_res,
            emean_rel_res,
            sig_thermo_rel_res,
            four_thirds_res,
            wien_conv_rel_res,
            comov_inv_rel_res,
        )
        max_upstream_rel_diff = max(
            q0_diff / q0_mp,
            sigma_18978_rel_diff,
            ng_19004_rel_diff,
            nnu_19004_rel_diff,
        )

        # Assertions (6 strict mathematical/consistency certifications; ZERO experimental targets)
        assertions = [
            {
                "name": "sympy_stage_t2_all_11_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge (exact SymPy ring check)",
            },
            {
                "name": "wien_roots_110dps_newton_residual_and_strict_ordering",
                "computed": mp.nstr(wien_max_res, 8),
                "expected": "0",
                "passed": bool(
                    wien_max_res < mp.mpf("1e-105")
                    and mp.mpf(0) < x_nu_mp < mp.mpf(3) < x_lam_mp < mp.mpf(5)
                    and lam_max_CMB_mm_mp < lam_at_nu_max_CMB_mm_mp
                ),
                "tolerance": "1e-105",
                "source": "Certified flint.arb IVT/Newton roots (x - 3)e^x + 3 = 0 and (x - 5)e^x + 5 = 0 vs mpmath Lambert W_0",
            },
            {
                "name": "exact_thermodynamic_universal_four_thirds_and_comoving_invariance",
                "computed": mp.nstr(max_algebraic_res, 8),
                "expected": "0",
                "passed": bool(max_algebraic_res < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "c*a_rad = 4*sigma_SB, u+P=Ts, 3*sigma_gamma = 4*eps_gamma, lam_nu/lam_max = x_lam/x_nu, comoving s/n invariance",
            },
            {
                "name": "rayleigh_jeans_strictly_dominates_planck_with_quadratic_gap",
                "computed": "1" if uv_all_strictly_dominated else "0",
                "expected": "1",
                "passed": uv_all_strictly_dominated,
                "tolerance": "0",
                "source": "rayleigh_jeans_dominates_planck_ultraviolet_catastrophe across x in {0.1, 1, x_nu, x_lam, 10}",
            },
            {
                "name": "upstream_witness_cross_certification_q0_18978_19004",
                "computed": mp.nstr(max_upstream_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_upstream_rel_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark q_0, #18978 sigma_SB, and #19004 n_gamma0 & n_nu0",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_25_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-102") and max_flint_rad < mp.mpf("1e-105")),
                "tolerance": "1e-102",
                "source": f"Independent flint.arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across 25 observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        sub_w = json.loads(
            (_ROOT / "computations/standard_model/qou-substrate-thermo-and-qed-vacuum-bridge.witness.json")
            .read_text(encoding="utf-8")
        )["data"]["pillar1_discrete_mode_counting_blackbody_85dps"]
        sub_bb_rel_diff = max(
            abs(sigma_SB_hbar_mp / mp.mpf(sub_w["sigma_rad_W_m2_K4"]) - mp.mpf(1)),
            abs(a_rad_mp / mp.mpf(sub_w["a_rad_J_m3_K4"]) - mp.mpf(1)),
            abs(x_nu_mp / mp.mpf(sub_w["x_nu_root"]) - mp.mpf(1)),
            abs(x_lam_mp / mp.mpf(sub_w["x_lambda_root"]) - mp.mpf(1)),
        )
        assertions.append(
            {
                "name": "qou_discrete_mode_counting_substrate_bridge_matches_to_1e_minus_80",
                "computed": mp.nstr(sub_bb_rel_diff, 8),
                "expected": "0",
                "passed": bool(sub_bb_rel_diff < mp.mpf("1e-80")),
                "tolerance": "1e-80",
                "source": "QOUSubstrateThermoAndQEDVacuumBridge (F29 Wave-2 discrete 3D mode-counting & Euler-Maclaurin bridge)",
            }
        )

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge",
            "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateThermoAndQEDVacuumBridge",
            "f29_wave2_substrate_bridge": {
                "witness": "qou-substrate-thermo-and-qed-vacuum-bridge.witness.json",
                "status": "derived_from_qou_discrete_substrate",
                "max_rel_err_vs_substrate_bridge": mp.nstr(sub_bb_rel_diff, 8),
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "proton_q0_anchor_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "q0_upstream_rel_diff": mp.nstr(q0_diff / q0_mp, 8),
            },
            "pillar1_stefan_boltzmann_and_radiation_85dps": {
                "zeta_4_exact": fmt(zeta4_mp, OUT_DPS),
                "bose_integral_I3_6zeta4": fmt(I3_mp, OUT_DPS),
                "sigma_SB_W_m2_K4": fmt(sigma_SB_hbar_mp, OUT_DPS),
                "sigma_SB_18978_rel_diff": mp.nstr(sigma_18978_rel_diff, 8),
                "a_rad_J_m3_K4": fmt(a_rad_mp, OUT_DPS),
                "F_300K_W_m2": fmt(F_300K_W_m2_mp, OUT_DPS),
                "F_sun_5772K_W_m2": fmt(F_sun_W_m2_mp, OUT_DPS),
            },
            "pillar2_wien_displacement_and_uv_dominance_85dps": {
                "x_nu_root": fmt(x_nu_mp, OUT_DPS),
                "x_nu_flint_residual": mp.nstr(abs(_arb_mid_mpf(res_nu_arb)), 8),
                "x_lambda_root": fmt(x_lam_mp, OUT_DPS),
                "x_lambda_flint_residual": mp.nstr(abs(_arb_mid_mpf(res_lam_arb)), 8),
                "x_lambda_over_x_nu": fmt(wien_ratio_mp, OUT_DPS),
                "b_lambda_mK": fmt(b_lam_mK_mp, OUT_DPS),
                "b_nu_Hz_per_K": fmt(b_nu_Hz_K_mp, OUT_DPS),
                "lam_max_sun_5772K_nm": fmt(lam_max_sun_nm_mp, OUT_DPS),
                "rayleigh_jeans_vs_planck_samples": uv_table,
            },
            "pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps": {
                "T0_CMB_anchor_K": "2.72548",
                "zeta_3": fmt(zeta3_mp, OUT_DPS),
                "n_gamma0_cm_inv3": fmt(n_gamma0_cm3_mp, OUT_DPS),
                "n_gamma0_19004_rel_diff": mp.nstr(ng_19004_rel_diff, 8),
                "n_nu0_per_flavor_cm_inv3": fmt(n_nu0_flav_cm3_mp, OUT_DPS),
                "n_nu0_total_3flav_cm_inv3": fmt(n_nu0_tot_cm3_mp, OUT_DPS),
                "n_nu0_19004_rel_diff": mp.nstr(nnu_19004_rel_diff, 8),
                "u_gamma0_J_per_m3": fmt(u_gamma0_J_m3_mp, OUT_DPS),
                "u_gamma0_eV_per_cm3": fmt(u_gamma0_eV_cm3_mp, OUT_DPS),
                "P_gamma0_Pa": fmt(P_gamma0_Pa_mp, OUT_DPS),
                "s_gamma0_J_per_m3K": fmt(s_gamma0_J_m3K_mp, OUT_DPS),
                "s_gamma0_over_kB_cm_inv3": fmt(s_gamma0_over_kB_cm3_mp, OUT_DPS),
                "eps_gamma_mean_E_over_kBT": fmt(eps_gamma_mp, OUT_DPS),
                "E_mean_CMB_meV": fmt(E_mean_CMB_meV_mp, OUT_DPS),
                "sig_gamma_s_over_kBn": fmt(sig_gamma_mp, OUT_DPS),
                "sig_tot_cosmo_43pi4_over_495zeta3": fmt(sig_tot_cosmo_mp, OUT_DPS),
                "s0_tot_over_kB_cm_inv3": fmt(s0_tot_over_kB_cm3_mp, OUT_DPS),
                "nu_max_CMB_GHz": fmt(nu_max_CMB_GHz_mp, OUT_DPS),
                "wavenumber_max_CMB_cm_inv": fmt(wn_max_CMB_cm_inv_mp, OUT_DPS),
                "lam_at_nu_max_CMB_mm": fmt(lam_at_nu_max_CMB_mm_mp, OUT_DPS),
                "lam_max_CMB_mm": fmt(lam_max_CMB_mm_mp, OUT_DPS),
                "nu_at_lam_max_CMB_GHz": fmt(nu_at_lam_max_CMB_GHz_mp, OUT_DPS),
                "recombination_zstar_1089p92": {
                    "T_zstar_K": fmt(T_zstar_K_mp, OUT_DPS),
                    "nu_max_zstar_THz": fmt(nu_max_zstar_THz_mp, OUT_DPS),
                    "lam_max_zstar_um": fmt(lam_max_zstar_um_mp, OUT_DPS),
                    "comoving_s_over_n_rel_res": mp.nstr(comov_inv_rel_res, 8),
                },
            },
            "comparison_boundary_experimental": {
                "note": "Published CODATA-22, COBE/FIRAS (Fixsen 2009), and Planck 2018 values recorded strictly for zero-fit comparison; NEVER asserted.",
                "CODATA_2022_exact_SI2019": {
                    "sigma_SB_W_m2_K4": "5.670374419...e-8 (exact under 2019 SI)",
                    "b_lambda_mK": "2.897771955...e-3 (exact under 2019 SI)",
                    "b_nu_Hz_per_K": "5.878925757...e10 (exact under 2019 SI)",
                },
                "COBE_FIRAS_Fixsen_2009": {
                    "T_CMB_K": "2.72548 +/- 0.00057",
                    "spectral_distortion_mu_limit": "|mu| < 9e-5 (95% CL)",
                    "compton_y_limit": "|y| < 1.5e-5 (95% CL)",
                    "peak_frequency_GHz": "160.23 GHz (5.345 cm^-1)",
                    "peak_wavelength_mm": "1.063 mm (vs c/nu_max = 1.871 mm)",
                },
                "PDG_2024_Astrophysical_Constants": {
                    "n_gamma0_cm_inv3": "410.7 +/- 0.3",
                    "s0_over_kB_cm_inv3": "2891.2 +/- 1.8",
                    "s0_over_n_gamma0": "7.0394 (textbook 7.04 factor in eta_B = 7.04 Y_B)",
                },
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-25 Blackbody, Stefan-Boltzmann, Wien & CMB 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    p1 = data["pillar1_stefan_boltzmann_and_radiation_85dps"]
    p2 = data["pillar2_wien_displacement_and_uv_dominance_85dps"]
    p3 = data["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]
    pc = data["precision_config"]

    print("=== Wave-25 Blackbody Radiation, Stefan-Boltzmann, Wien & CMB 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['proton_q0_anchor_85dps']['q0_proton'][:22]}...")
    print(f"  sigma_SB   = {p1['sigma_SB_W_m2_K4'][:18]}... W/(m^2 K^4)  (#18978 rel_diff={p1['sigma_SB_18978_rel_diff']})")
    print(f"  a_rad      = {p1['a_rad_J_m3_K4'][:18]}... J/(m^3 K^4)")
    print(f"  x_nu       = {p2['x_nu_root'][:18]}...  (res={p2['x_nu_flint_residual']})")
    print(f"  x_lambda   = {p2['x_lambda_root'][:18]}...  (res={p2['x_lambda_flint_residual']})")
    print(f"  x_lam/x_nu = {p2['x_lambda_over_x_nu'][:14]}... | b_lam={p2['b_lambda_mK'][:16]}... m K")
    print(f"  CMB peaks  : nu_max={p3['nu_max_CMB_GHz'][:10]} GHz (c/nu_max={p3['lam_at_nu_max_CMB_mm'][:9]} mm) vs lam_max={p3['lam_max_CMB_mm'][:9]} mm")
    print(f"  CMB n_gam  = {p3['n_gamma0_cm_inv3'][:10]} cm^-3 | n_nu(1f)={p3['n_nu0_per_flavor_cm_inv3'][:10]} cm^-3 | <E>={p3['E_mean_CMB_meV'][:10]} meV")
    print(f"  Entropy    : s_gam/(kB n_gam)={p3['sig_gamma_s_over_kBn'][:10]} | s_tot/(kB n_gam)={p3['sig_tot_cosmo_43pi4_over_495zeta3'][:10]} | s0/kB={p3['s0_tot_over_kB_cm_inv3'][:10]} cm^-3")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']}")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {int(elapsed_ms)} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["proton_q0_anchor_85dps"]["q0_proton"]), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "blackbody-stefan-boltzmann-wien-and-cmb-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave25-blackbody-stefan-boltzmann-wien-and-cmb-spectrum.md"
        )
        wb.set_description(
            "Wave-25 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.BlackbodyStefanBoltzmannWienAndCMBBridge: exact SI 2019 "
            "Stefan-Boltzmann constant, radiation constant, 110-dps Wien displacement roots "
            "(x_nu and x_lambda), Rayleigh-Jeans ultraviolet dominance, COBE/FIRAS CMB photon "
            "density, universal 4/3 entropy-per-photon ratio, 43/22 cosmological entropy factor, "
            "and #18978/#19004 cross-certification."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
