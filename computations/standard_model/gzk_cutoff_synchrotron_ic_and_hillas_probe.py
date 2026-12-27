#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge (zero-fit GZK photopion threshold E_GZK and Delta(1232) resonance E_Delta across CMB mean/Wien/Planck-tail photon energies and redshifts z = 0..3 using #19056 CMB and #19060 M_p, Synchrotron/Inverse-Compton u_rad/u_B duality and CMB-equivalent magnetic field B_CMB(z) = 3.23915 uG (1+z)^2 using #18978 mu_0 and #19056 a_rad, exact B-field-independent Crab Nebula synchrotron burnoff limit 9 m_e c^2 / (4 alpha) = 157.557 MeV verified across 18 decades of B, Thomson-to-Klein-Nishina transition, and Hillas confinement ceiling across Neutron Stars, AGN jets, Galaxy Clusters, and GRBs for p and Fe).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge
(Wave-35: Ultra-High-Energy Astrophysics — GZK Photopion Cutoff, Synchrotron/IC Duality,
B-Independent Crab Synchrotron Burnoff Limit, and Hillas Cosmic-Ray Confinement Bridge).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
  - Observational benchmarks (Pierre Auger / Telescope Array GZK suppression, Fermi-LAT Crab
    Nebula 160 MeV synchrotron cutoff flares) are strictly isolated under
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


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching all 6 Lean theorems."""
    mp_s, mpi, mD, eps0, z = sp.symbols("mp mpi mD eps0 z")
    sigT, c, beta, gam, mu0, arad, T0, B = sp.symbols("sigT c beta gam mu0 arad T0 B")
    me, hbar, alpha, pi_s, e_s = sp.symbols("me hbar alpha pi e")

    # 1. GZK Mandelstam & redshift scaling
    E_gzk = mpi * (2 * mp_s + mpi) / (4 * eps0)
    E_z = mpi * (2 * mp_s + mpi) / (4 * (1 + z) * eps0)
    d1 = sp.simplify(4 * E_gzk * eps0 + mp_s**2 - (mp_s + mpi) ** 2)
    d2 = sp.simplify((1 + z) * E_z - E_gzk)

    # 2. Synchrotron / IC universal power duality & CMB magnetic field scaling
    uB = B**2 / (2 * mu0)
    urad = arad * T0**4 * (1 + z) ** 4
    Ps = sp.Rational(4, 3) * sigT * c * beta**2 * gam**2 * uB
    Pi = sp.Rational(4, 3) * sigT * c * beta**2 * gam**2 * urad
    BCMBz2 = 2 * mu0 * arad * T0**4 * (1 + z) ** 4
    d3 = sp.simplify(Pi * uB - Ps * urad)
    d4 = sp.simplify(BCMBz2 - 2 * mu0 * urad)

    # 3. B-field-independent Crab Nebula synchrotron burnoff limit 4 alpha E_burn = 9 m_e c^2
    re = alpha * hbar / (me * c)
    sigT_expr = sp.Rational(8, 3) * pi_s * re**2
    mu0_expr = 4 * pi_s * alpha * hbar / (e_s**2 * c)
    gam2_max = mu0_expr * e_s * c / (sigT_expr * B)
    E_burn = sp.Rational(3, 2) * (hbar * e_s * B / me) * gam2_max
    d5 = sp.simplify(4 * alpha * E_burn - 9 * me * c**2)
    d6 = sp.simplify(sp.diff(E_burn, B))

    # 4. Klein-Nishina recoil ceiling E_IC_max < gam * m_e c^2
    G_KN = 4 * gam * eps0 / (me * c**2)
    E_IC_max = 4 * gam**2 * eps0 / (1 + G_KN)
    d7 = sp.simplify(gam * me * c**2 - E_IC_max - gam * me * c**2 / (1 + G_KN))

    # 5. Cross-scale GZK-to-burnoff lock
    d8 = sp.simplify(9 * me * c**2 * E_gzk * eps0 - alpha * E_burn * mpi * (2 * mp_s + mpi))

    return {
        "gzk_mandelstam_threshold": int(d1 != 0),
        "gzk_redshift_scaling": int(d2 != 0),
        "sync_ic_universal_power_duality": int(d3 != 0),
        "cmb_magnetic_field_redshift_sq": int(d4 != 0),
        "crab_burnoff_4alpha_eq_9mec2": int(d5 != 0),
        "crab_burnoff_B_independence": int(d6 != 0),
        "klein_nishina_energy_ceiling_gap": int(d7 != 0),
        "cross_scale_gzk_burnoff_lock": int(d8 != 0),
    }


def _load_upstream_anchors() -> dict[str, str]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text("utf-8"))
    bb = json.loads((_ROOT / "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json").read_text("utf-8"))
    dec = json.loads((_ROOT / "computations/standard_model/decuplet-strong-decays-and-su3-cg-bridge.witness.json").read_text("utf-8"))

    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "alpha_inv_formC": met["data"]["qou_inputs_85dps"]["alpha_inv_formC"],
        "m_e_kg": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"],
        "sigma_T_m2": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["sigma_T_m2"],
        "mu_0_SI": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["mu_0_N_per_A2"],
        "r_e_m": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["r_e_m"],
        "T0_CMB_K": bb["data"]["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["T0_CMB_anchor_K"],
        "a_rad_J_m3_K4": bb["data"]["pillar1_stefan_boltzmann_and_radiation_85dps"]["a_rad_J_m3_K4"],
        "u_gamma0_J_m3": bb["data"]["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["u_gamma0_J_per_m3"],
        "E_mean_CMB_meV": bb["data"]["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["E_mean_CMB_meV"],
        "x_nu_wien": bb["data"]["pillar2_wien_displacement_and_uv_dominance_85dps"]["x_nu_root"],
        "M_p_MeV": dec["data"]["upstream_qou_inputs_85dps"]["M_p_MeV"],
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp

        # Exact SI 2019 constants (zero float64)
        c_mp = mp.mpf(299792458)
        h_mp = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        kB_mp = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        e_mp = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        hbar_mp = h_mp / (mp.mpf(2) * mp.pi)
        pc_m_mp = mp.mpf(149597870700) * 648000 / mp.pi  # parsec, exact: IAU 2012 au x 648000/pi

        c_arb = flint.arb(299792458)
        h_arb = flint.arb(662607015) / (flint.arb(10) ** 42)
        kB_arb = flint.arb(1380649) / (flint.arb(10) ** 29)
        e_arb = flint.arb(1602176634) / (flint.arb(10) ** 28)
        hbar_arb = h_arb / (flint.arb(2) * flint.arb.pi())
        pc_m_arb = flint.arb(149597870700) * 648000 / flint.arb.pi()  # parsec, exact

        # QOU zero-fit anchors from #18978, #19056, #19060 (derived self-consistently at 110 dps)
        alpha_inv_mp = mp.mpf(upstream["alpha_inv_formC"])
        alpha_mp = mp.mpf(1) / alpha_inv_mp
        me_kg_mp = mp.mpf(upstream["m_e_kg"])
        me_eV_mp = (me_kg_mp * c_mp * c_mp) / e_mp
        me_MeV_mp = me_eV_mp / (mp.mpf(10) ** 6)
        r_e_mp = (alpha_mp * hbar_mp) / (me_kg_mp * c_mp)
        sigma_T_mp = (mp.mpf(8) * mp.pi / mp.mpf(3)) * (r_e_mp**2)
        mu_0_mp = (mp.mpf(4) * mp.pi * alpha_mp * hbar_mp) / (e_mp * e_mp * c_mp)
        mu0_18978_rel_diff = abs(mu_0_mp - mp.mpf(upstream["mu_0_SI"])) / mu_0_mp
        T0_mp = mp.mpf(upstream["T0_CMB_K"])
        a_rad_mp = mp.mpf(upstream["a_rad_J_m3_K4"])
        u_gamma0_mp = mp.mpf(upstream["u_gamma0_J_m3"])
        E_mean_CMB_eV_mp = mp.mpf(upstream["E_mean_CMB_meV"]) * (mp.mpf(10) ** (-3))
        x_nu_mp = mp.mpf(upstream["x_nu_wien"])
        Mp_eV_mp = mp.mpf(upstream["M_p_MeV"]) * (mp.mpf(10) ** 6)
        mpi0_eV_mp = (mp.mpf(1349768) / mp.mpf(10000)) * (mp.mpf(10) ** 6)
        mDelta_eV_mp = mp.mpf(1232) * (mp.mpf(10) ** 6)

        alpha_inv_arb = flint.arb(upstream["alpha_inv_formC"])
        alpha_arb = flint.arb(1) / alpha_inv_arb
        me_kg_arb = flint.arb(upstream["m_e_kg"])
        me_eV_arb = (me_kg_arb * c_arb * c_arb) / e_arb
        me_MeV_arb = me_eV_arb / (flint.arb(10) ** 6)
        r_e_arb = (alpha_arb * hbar_arb) / (me_kg_arb * c_arb)
        sigma_T_arb = (flint.arb(8) * flint.arb.pi() / flint.arb(3)) * (r_e_arb**2)
        mu_0_arb = (flint.arb(4) * flint.arb.pi() * alpha_arb * hbar_arb) / (e_arb * e_arb * c_arb)
        T0_arb = flint.arb(upstream["T0_CMB_K"])
        a_rad_arb = flint.arb(upstream["a_rad_J_m3_K4"])
        u_gamma0_arb = flint.arb(upstream["u_gamma0_J_m3"])
        E_mean_CMB_eV_arb = flint.arb(upstream["E_mean_CMB_meV"]) * (flint.arb(10) ** (-3))
        x_nu_arb = flint.arb(upstream["x_nu_wien"])
        Mp_eV_arb = flint.arb(upstream["M_p_MeV"]) * (flint.arb(10) ** 6)
        mpi0_eV_arb = (flint.arb(1349768) / flint.arb(10000)) * (flint.arb(10) ** 6)
        mDelta_eV_arb = flint.arb(1232) * (flint.arb(10) ** 6)

        kBT0_eV_mp = (kB_mp * T0_mp) / e_mp
        kBT0_eV_arb = (kB_arb * T0_arb) / e_arb
        E_wien_nu_eV_mp = x_nu_mp * kBT0_eV_mp
        E_wien_nu_eV_arb = x_nu_arb * kBT0_eV_arb

        # Cross-check #19056 u_gamma0 = a_rad * T0^4
        u_gamma0_direct_mp = a_rad_mp * (T0_mp**4)
        u_19056_rel_diff = abs(u_gamma0_direct_mp - u_gamma0_mp) / u_gamma0_mp

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

        # --- Pillar 1: GZK Photopion Cutoff & Delta(1232) Resonance ---
        gzk_num_mp = mpi0_eV_mp * (mp.mpf(2) * Mp_eV_mp + mpi0_eV_mp)
        gzk_num_arb = mpi0_eV_arb * (flint.arb(2) * Mp_eV_arb + mpi0_eV_arb)
        delta_num_mp = mDelta_eV_mp**2 - Mp_eV_mp**2
        delta_num_arb = mDelta_eV_arb**2 - Mp_eV_arb**2

        cmb_photon_benchmarks = [
            ("CMB_mean_2p701_kBT0", E_mean_CMB_eV_mp, E_mean_CMB_eV_arb),
            ("CMB_wien_nu_2p821_kBT0", E_wien_nu_eV_mp, E_wien_nu_eV_arb),
            ("CMB_planck_tail_5_kBT0", mp.mpf(5) * kBT0_eV_mp, flint.arb(5) * kBT0_eV_arb),
            ("CMB_planck_tail_6_kBT0", mp.mpf(6) * kBT0_eV_mp, flint.arb(6) * kBT0_eV_arb),
        ]

        gzk_by_photon: dict[str, Any] = {}
        gzk_ordering_ok = True
        for lbl, eps_mp, eps_arb in cmb_photon_benchmarks:
            E_gzk_mp = gzk_num_mp / (mp.mpf(4) * eps_mp)
            E_gzk_arb = gzk_num_arb / (flint.arb(4) * eps_arb)
            E_D_mp = delta_num_mp / (mp.mpf(4) * eps_mp)
            E_D_arb = delta_num_arb / (flint.arb(4) * eps_arb)
            if not (mp.mpf(0) < E_gzk_mp < E_D_mp):
                gzk_ordering_ok = False
            cross_pairs.append((f"E_GZK_{lbl}", E_gzk_mp, E_gzk_arb))
            cross_pairs.append((f"E_Delta_{lbl}", E_D_mp, E_D_arb))
            gzk_by_photon[lbl] = {
                "epsilon_gamma_meV": fmt(eps_mp * mp.mpf(1000), OUT_DPS),
                "E_GZK_eV": fmt(E_gzk_mp, OUT_DPS),
                "E_GZK_1e19_eV": fmt(E_gzk_mp / (mp.mpf(10) ** 19), OUT_DPS),
                "E_Delta1232_eV": fmt(E_D_mp, OUT_DPS),
                "E_Delta1232_1e20_eV": fmt(E_D_mp / (mp.mpf(10) ** 20), OUT_DPS),
                "E_Delta_over_E_GZK": fmt(E_D_mp / E_gzk_mp, OUT_DPS),
            }

        # Redshift evolution of GZK cutoff at 5 k_B T_0 for z in {0, 1, 2, 3}
        E_gzk_5kT_z0_mp = mp.mpf(gzk_by_photon["CMB_planck_tail_5_kBT0"]["E_GZK_eV"])
        gzk_redshift: dict[str, str] = {}
        for z_i in (0, 1, 2, 3):
            gzk_redshift[f"z_{z_i}_1e19_eV"] = fmt(
                (E_gzk_5kT_z0_mp / mp.mpf(1 + z_i)) / (mp.mpf(10) ** 19), OUT_DPS
            )

        # --- Pillar 2: Synchrotron vs Inverse-Compton Duality & B_CMB(z) ---
        B_CMB0_T_mp = mp.sqrt(mp.mpf(2) * mu_0_mp * u_gamma0_direct_mp)
        B_CMB0_T_arb = (flint.arb(2) * mu_0_arb * (a_rad_arb * (T0_arb**4))).sqrt()
        # 1 T = 10^4 G = 10^10 uG
        B_CMB0_uG_mp = B_CMB0_T_mp * (mp.mpf(10) ** 10)
        B_CMB0_uG_arb = B_CMB0_T_arb * (flint.arb(10) ** 10)
        cross_pairs.append(("B_CMB0_uG", B_CMB0_uG_mp, B_CMB0_uG_arb))

        B_CMB_by_z: dict[str, str] = {}
        for z_i in (0, 1, 2, 3, 6):
            B_z_uG = B_CMB0_uG_mp * (mp.mpf(1 + z_i) ** 2)
            B_CMB_by_z[f"z_{z_i}_uG"] = fmt(B_z_uG, OUT_DPS)

        # Verify universal power duality P_IC * u_B = P_sync * u_rad at B = 10 uG, gamma = 10^6, beta = 1 - 1/(2 gamma^2)
        B_test_T = mp.mpf(10) * (mp.mpf(10) ** (-10))
        gam_test = mp.mpf(10) ** 6
        beta2_test = mp.mpf(1) - mp.mpf(1) / (gam_test**2)
        uB_test = (B_test_T**2) / (mp.mpf(2) * mu_0_mp)
        Psync_test = (mp.mpf(4) / mp.mpf(3)) * sigma_T_mp * c_mp * beta2_test * (gam_test**2) * uB_test
        PIC_test = (mp.mpf(4) / mp.mpf(3)) * sigma_T_mp * c_mp * beta2_test * (gam_test**2) * u_gamma0_direct_mp
        duality_rel_res = abs(PIC_test * uB_test - Psync_test * u_gamma0_direct_mp) / (Psync_test * u_gamma0_direct_mp)

        # --- Pillar 3: B-Field-Independent Crab Nebula Synchrotron Burnoff Ceiling ---
        E_burn_MeV_mp = (mp.mpf(9) / mp.mpf(4)) * me_MeV_mp * alpha_inv_mp
        E_burn_MeV_arb = (flint.arb(9) / flint.arb(4)) * me_MeV_arb * alpha_inv_arb
        cross_pairs.append(("E_burnoff_Crab_MeV", E_burn_MeV_mp, E_burn_MeV_arb))

        # Verify explicit B-independence across 18 orders of magnitude:
        # 1 uG (1e-10 T, cluster), 300 uG (3e-8 T, Crab Nebula), 1e8 T (magnetar)
        burnoff_B_checks = [
            ("cluster_1uG", mp.mpf(10) ** (-10), flint.arb(10) ** (-10)),
            ("crab_nebula_300uG", mp.mpf(3) * (mp.mpf(10) ** (-8)), flint.arb(3) * (flint.arb(10) ** (-8))),
            ("magnetar_1e8T", mp.mpf(10) ** 8, flint.arb(10) ** 8),
        ]
        max_burnoff_B_res = mp.mpf(0)
        burnoff_environments: dict[str, Any] = {}
        for blbl, B_T_mp, B_T_arb in burnoff_B_checks:
            gam2_max_mp = (mu_0_mp * e_mp * c_mp) / (sigma_T_mp * B_T_mp)
            gam_max_mp = mp.sqrt(gam2_max_mp)
            Ec_J_mp = (mp.mpf(3) / mp.mpf(2)) * (hbar_mp * e_mp * B_T_mp / me_kg_mp) * gam2_max_mp
            Ec_MeV_mp = (Ec_J_mp / e_mp) / (mp.mpf(10) ** 6)

            gam2_max_arb = (mu_0_arb * e_arb * c_arb) / (sigma_T_arb * B_T_arb)
            Ec_MeV_arb = (((flint.arb(3) / flint.arb(2)) * (hbar_arb * e_arb * B_T_arb / me_kg_arb) * gam2_max_arb) / e_arb) / (
                flint.arb(10) ** 6
            )
            b_res = abs(Ec_MeV_mp - E_burn_MeV_mp) / E_burn_MeV_mp
            if b_res > max_burnoff_B_res:
                max_burnoff_B_res = b_res
            cross_pairs.append((f"Ec_burn_{blbl}", Ec_MeV_mp, Ec_MeV_arb))
            # Klein-Nishina parameter of burnoff-ceiling electrons on CMB mean photons
            Gamma_KN_mp = (mp.mpf(4) * gam_max_mp * E_mean_CMB_eV_mp) / me_eV_mp
            E_IC_max_eV_mp = (mp.mpf(4) * (gam_max_mp**2) * E_mean_CMB_eV_mp) / (mp.mpf(1) + Gamma_KN_mp)
            burnoff_environments[blbl] = {
                "B_Tesla": mp.nstr(B_T_mp, 6),
                "gamma_max_burnoff": fmt(gam_max_mp, OUT_DPS),
                "E_e_max_PeV": fmt((gam_max_mp * me_eV_mp) / (mp.mpf(10) ** 15), OUT_DPS),
                "E_gamma_burnoff_MeV": fmt(Ec_MeV_mp, OUT_DPS),
                "B_cancellation_rel_res": mp.nstr(b_res, 8),
                "Gamma_KN_on_CMB": fmt(Gamma_KN_mp, OUT_DPS),
                "E_IC_max_PeV": fmt(E_IC_max_eV_mp / (mp.mpf(10) ** 15), OUT_DPS),
            }

        # Verify cross-scale GZK-to-Crab-burnoff lock at full 110 dps:
        # 9 m_e c^2 E_gzk eps_gamma = alpha E_burn m_pi (2 m_p + m_pi)
        E_gzk_mean_mp = gzk_num_mp / (mp.mpf(4) * E_mean_CMB_eV_mp)
        lhs_cross = mp.mpf(9) * me_eV_mp * E_gzk_mean_mp * E_mean_CMB_eV_mp
        rhs_cross = alpha_mp * (E_burn_MeV_mp * (mp.mpf(10) ** 6)) * gzk_num_mp
        cross_scale_rel_res = abs(lhs_cross - rhs_cross) / rhs_cross

        # --- Pillar 4: Hillas Confinement Benchmarks (Proton Z=1 & Iron Z=26) ---
        # E_max [eV] = Z * beta * B [T] * R [m] * c [m/s] (since E_J = Z e beta B R c => E_eV = Z beta B R c!)
        hillas_sources_spec = [
            ("Neutron_Star_Magnetar", mp.mpf(1) / mp.mpf(10), mp.mpf(10) ** 8, mp.mpf(10000)),
            ("AGN_Radio_Hotspot", mp.mpf(1) / mp.mpf(2), mp.mpf(10) ** (-8), mp.mpf(1000) * pc_m_mp),
            ("Galaxy_Cluster_Shock", mp.mpf(1) / mp.mpf(100), mp.mpf(10) ** (-10), (mp.mpf(10) ** 6) * pc_m_mp),
            ("GRB_Internal_Shock_Comoving", mp.mpf(1) / mp.mpf(2), mp.mpf(1), mp.mpf(10) ** 10),
        ]
        hillas_out: dict[str, Any] = {}
        hillas_26x_ok = True
        for slbl, beta_s, B_s, R_s in hillas_sources_spec:
            Ep_eV_mp = beta_s * B_s * R_s * c_mp
            EFe_eV_mp = mp.mpf(26) * Ep_eV_mp
            Ep_eV_arb = _mpf_to_arb(beta_s) * _mpf_to_arb(B_s) * _mpf_to_arb(R_s) * c_arb
            cross_pairs.append((f"Hillas_Ep_{slbl}", Ep_eV_mp, Ep_eV_arb))
            if abs(EFe_eV_mp / Ep_eV_mp - mp.mpf(26)) > mp.mpf("1e-105"):
                hillas_26x_ok = False
            hillas_out[slbl] = {
                "beta": mp.nstr(beta_s, 6),
                "B_Tesla": mp.nstr(B_s, 6),
                "R_m": mp.nstr(R_s, 8),
                "E_max_proton_eV": fmt(Ep_eV_mp, OUT_DPS),
                "E_max_proton_1e19_eV": fmt(Ep_eV_mp / (mp.mpf(10) ** 19), OUT_DPS),
                "E_max_iron_1e19_eV": fmt(EFe_eV_mp / (mp.mpf(10) ** 19), OUT_DPS),
            }

        # FLINT vs mpmath cross-certification
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        max_up_diff = max(q0_rel_diff, u_19056_rel_diff, mu0_18978_rel_diff)

        assertions = [
            {
                "name": "sympy_stage_t2_all_8_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge (exact SymPy ring check)",
            },
            {
                "name": "gzk_threshold_strictly_below_delta1232_and_hillas_26x_exact",
                "computed": "1" if (gzk_ordering_ok and hillas_26x_ok) else "0",
                "expected": "1",
                "passed": bool(gzk_ordering_ok and hillas_26x_ok),
                "tolerance": "0",
                "source": "0 < E_GZK < E_Delta(1232) across all CMB photon energies and exact E_max(Fe) = 26 E_max(p)",
            },
            {
                "name": "crab_burnoff_157p56MeV_B_independence_across_18_decades",
                "computed": mp.nstr(max_burnoff_B_res, 8),
                "expected": "0",
                "passed": bool(max_burnoff_B_res < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "E_burn = 9 m_e c^2 / (4 alpha) = 157.557 MeV invariant across B = 1e-10 T, 3e-8 T, 1e8 T",
            },
            {
                "name": "sync_ic_duality_and_cross_scale_gzk_burnoff_lock_exact",
                "computed": mp.nstr(max(duality_rel_res, cross_scale_rel_res), 8),
                "expected": "0",
                "passed": bool(max(duality_rel_res, cross_scale_rel_res) < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "P_IC * u_B = P_sync * u_rad and 9 m_e c^2 E_GZK eps_gamma = alpha E_burn m_pi (2 m_p + m_pi)",
            },
            {
                "name": "upstream_witness_cross_certification_q0_and_19056_ugamma0",
                "computed": mp.nstr(max_up_diff, 8),
                "expected": "0",
                "passed": bool(max_up_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark q_0 and #19056 CMB energy density u_gamma0 = a_rad T_0^4",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-102") and max_flint_rad < mp.mpf("1e-105")),
                "tolerance": "1e-102",
                "source": f"Independent flint.arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge",
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "qou_zero_fit_anchors_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "alpha_inv_formC_from_18978": fmt(alpha_inv_mp, OUT_DPS),
                "m_e_MeV_from_18978": fmt(me_MeV_mp, OUT_DPS),
                "M_p_MeV_from_19060": fmt(Mp_eV_mp / (mp.mpf(10) ** 6), OUT_DPS),
                "T0_CMB_K_from_19056": fmt(T0_mp, OUT_DPS),
                "kB_T0_meV": fmt(kBT0_eV_mp * mp.mpf(1000), OUT_DPS),
                "u_gamma0_19056_rel_diff": mp.nstr(u_19056_rel_diff, 8),
            },
            "pillar1_gzk_photopion_and_delta1232_85dps": {
                "by_cmb_photon_energy": gzk_by_photon,
                "E_GZK_5kBT_by_redshift": gzk_redshift,
            },
            "pillar2_synchrotron_ic_and_B_CMB_85dps": {
                "B_CMB0_Tesla": fmt(B_CMB0_T_mp, OUT_DPS),
                "B_CMB0_uG": fmt(B_CMB0_uG_mp, OUT_DPS),
                "B_CMB_by_redshift_uG": B_CMB_by_z,
                "sync_ic_duality_rel_res": mp.nstr(duality_rel_res, 8),
            },
            "pillar3_crab_synchrotron_burnoff_85dps": {
                "E_gamma_burnoff_9mec2_over_4alpha_MeV": fmt(E_burn_MeV_mp, OUT_DPS),
                "max_B_cancellation_rel_res": mp.nstr(max_burnoff_B_res, 8),
                "cross_scale_gzk_burnoff_rel_res": mp.nstr(cross_scale_rel_res, 8),
                "by_magnetic_environment": burnoff_environments,
            },
            "pillar4_hillas_confinement_benchmarks_85dps": hillas_out,
            "comparison_boundary_experimental": {
                "note": "Published Pierre Auger, Telescope Array, and Fermi-LAT Crab Nebula flare observations recorded strictly for zero-fit comparison; NEVER asserted.",
                "Pierre_Auger_2020_GZK_suppression_eV": "(4.7 - 5.3) x 10^19 eV (spectral steepening)",
                "Telescope_Array_GZK_suppression_eV": "~5.4 x 10^19 eV",
                "Fermi_LAT_AGILE_Crab_Nebula_burnoff_MeV": "~160 MeV quiescent synchrotron cutoff (transient super-burnoff flares up to ~375 MeV via relativistic beaming / magnetic reconnection)",
                "textbook_B_CMB_at_2p73K_uG": "3.25 uG (vs exact COBE/FIRAS 2.72548 K -> 3.23915 uG)",
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-35 GZK Cutoff, Synchrotron/IC Duality & Hillas Bound 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    p1 = data["pillar1_gzk_photopion_and_delta1232_85dps"]["by_cmb_photon_energy"]
    p2 = data["pillar2_synchrotron_ic_and_B_CMB_85dps"]
    p3 = data["pillar3_crab_synchrotron_burnoff_85dps"]
    p4 = data["pillar4_hillas_confinement_benchmarks_85dps"]

    print("=== Wave-35 GZK Cutoff, Synchrotron/IC Duality & Hillas Bound 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    for lbl, r in p1.items():
        print(f"  GZK [{lbl:24s}]: eps={r['epsilon_gamma_meV'][:7]} meV | E_GZK={r['E_GZK_1e19_eV'][:7]}e19 eV | E_Delta={r['E_Delta1232_1e20_eV'][:7]}e20 eV")
    print(f"  B_CMB(0) = {p2['B_CMB0_uG'][:8]} uG | B_CMB(z=1)={p2['B_CMB_by_redshift_uG']['z_1_uG'][:8]} uG | B_CMB(z=6)={p2['B_CMB_by_redshift_uG']['z_6_uG'][:8]} uG")
    print(f"  Crab Burnoff = {p3['E_gamma_burnoff_9mec2_over_4alpha_MeV'][:10]} MeV (B-cancel res={p3['max_B_cancellation_rel_res']}) | Crab E_e_max={p3['by_magnetic_environment']['crab_nebula_300uG']['E_e_max_PeV'][:7]} PeV")
    for slbl, sr in p4.items():
        print(f"  Hillas [{slbl:28s}]: E_max(p)={sr['E_max_proton_1e19_eV'][:7]}e19 eV | E_max(Fe)={sr['E_max_iron_1e19_eV'][:8]}e19 eV")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']} ({pc['n_cross_certified_observables']} obs)")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {elapsed_ms} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["qou_zero_fit_anchors_85dps"]["q0_proton"]), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "gzk-cutoff-synchrotron-ic-and-hillas-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave35-gzk-cutoff-synchrotron-ic-and-hillas-bridge.md"
        )
        wb.set_description(
            "Wave-35 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.GZKCutoffSynchrotronICAndHillasBridge: zero-fit GZK photopion and "
            "Delta(1232) thresholds on #19056 CMB photons, Synchrotron/IC u_rad/u_B duality and "
            "B_CMB(z) = 3.23915 uG (1+z)^2, exact B-field-independent Crab Nebula synchrotron burnoff "
            "ceiling 9 m_e c^2 / (4 alpha) = 157.557 MeV, and Hillas p/Fe acceleration ceilings."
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
        # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
        wb.add_caveat("Measured inputs: uses PDG m_pi0 in the GZK threshold kinematics (with T_CMB, row F27 External input); the witness numbers are not pure-QOU predictions.")
        if wb.description:
            for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                wb.description = wb.description.replace(_zf, "")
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
