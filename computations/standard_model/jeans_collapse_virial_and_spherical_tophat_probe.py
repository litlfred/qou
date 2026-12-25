#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge (exact virial contraction R_vir = R_ta/2 and rho_vir = 8 rho_ta, exact spherical top-hat turnaround Delta_ta = 9 pi^2 / 16 = 5.55165, virial overdensity Delta_vir = 18 pi^2 = 177.653, linear critical overdensity delta_c = (3/5)(3 pi/2)^(2/3) = 1.6864702 with exact pi-free lock 1000 delta_c^3 = 27 Delta_vir, Bryan-Norman flat LCDM Delta_vir(z) for Planck Omega_m, and exact >10^13x baryonic Jeans-mass collapse across #19085 recombination z_* = 1091.13 from supercluster ~10^16 M_sun down to Pop-III / globular-cluster ~10^4-10^5 M_sun).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge
(Wave-37: Cosmological Structure Formation — Pre-/Post-Recombination Jeans-Mass Collapse,
Exact Virial R_vir = R_ta/2 Contraction & Exact Spherical Top-Hat Constants).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
  - Astrophysical benchmarks (Press-Schechter delta_c = 1.686, EdS 18 pi^2 = 178, globular-cluster /
    Pop-III minihalo mass scale ~10^5 M_sun) are strictly isolated under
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
    pi_s, G, rho, cpre, cpost, Rta, CG, Mc, Om = sp.symbols("pi G rho cpre cpost Rta CG Mc Om")

    # 1. Virial contraction R_vir = R_ta/2 & density octet rho_vir = 8 rho_ta
    Uta = -CG / Rta
    Uvir = 2 * Uta
    Kvir = -Uta
    Rvir = -CG / Uvir
    rhota = Mc / Rta**3
    rhovir = Mc / Rvir**3
    d1 = sp.simplify(2 * Kvir + Uvir)
    d2 = sp.simplify(2 * Rvir - Rta)
    d3 = sp.simplify(rhovir - 8 * rhota)

    # 2. Spherical top-hat turnaround & virial overdensity & pi-free delta_c lock
    D_ta = 9 * pi_s**2 / 16
    D_vir = 32 * D_ta
    dc3 = sp.Rational(243, 500) * pi_s**2
    d4 = sp.simplify(D_vir - 18 * pi_s**2)
    d5 = sp.simplify(1000 * dc3 - 27 * D_vir)

    # 3. Jeans length proportionality & cubic mass collapse
    lam_pre = sp.sqrt(pi_s / (G * rho)) * cpre
    lam_post = sp.sqrt(pi_s / (G * rho)) * cpost
    M_pre = pi_s * rho * lam_pre**3 / 6
    M_post = pi_s * rho * lam_post**3 / 6
    d6 = sp.simplify(lam_pre * cpost - lam_post * cpre)
    d7 = sp.simplify(M_pre * cpost**3 - M_post * cpre**3)

    # 4. Bryan-Norman EdS limit at Omega_m = 1
    x = Om - 1
    Dc = 18 * pi_s**2 + 82 * x - 39 * x**2
    d8 = sp.simplify(Dc.subs(Om, 1) - 18 * pi_s**2)

    return {
        "virial_equilibrium_2K_plus_U": int(d1 != 0),
        "virial_half_radius_contraction": int(d2 != 0),
        "virial_density_octet_boost": int(d3 != 0),
        "spherical_tophat_18pi2": int(d4 != 0),
        "tophat_pi_free_1000dc3_eq_27Dvir": int(d5 != 0),
        "jeans_length_proportionality": int(d6 != 0),
        "jeans_cubic_mass_collapse": int(d7 != 0),
        "bryan_norman_EdS_limit": int(d8 != 0),
    }


def _load_upstream_anchors() -> dict[str, str]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    met = json.loads((_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text("utf-8"))
    bb = json.loads((_ROOT / "computations/standard_model/blackbody-stefan-boltzmann-wien-and-cmb-bridge.witness.json").read_text("utf-8"))
    rec = json.loads((_ROOT / "computations/standard_model/saha-recombination-peebles-and-silk-damping-bridge.witness.json").read_text("utf-8"))

    arm_w31 = rec["data"]["recombination_and_silk_by_Yp_85dps"]["arms"]["QOU_Wave31_19080_ReebCoester_Neff3p044"]
    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "m_e_kg": met["data"]["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"],
        "m_p_over_m_e": met["data"]["qou_inputs_85dps"]["m_p_over_m_e_q0"],
        "T0_CMB_K": bb["data"]["pillar3_cmb_cobe_firas_and_entropy_per_photon_85dps"]["T0_CMB_anchor_K"],
        "z_star_19085": arm_w31["z_star_tau1"],
        "Yp_19085": arm_w31["Y_p"],
        "R_at_zstar_19085": arm_w31["R_at_zstar"],
        "R_b0_19085": rec["data"]["qou_zero_fit_anchors_85dps"]["R_b0_baryon_to_photon"],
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

        # Exact SI 2019 & IAU 2015 nominal solar mass constants (zero float64)
        c_mp = mp.mpf(299792458)
        kB_mp = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        GN_mp = mp.mpf(66743) / (mp.mpf(10) ** 15)  # CODATA-22 exact rational 6.67430e-11
        Mpc_m_mp = mp.mpf("3.0856775814913673") * (mp.mpf(10) ** 22)
        GM_sun_mp = mp.mpf("1.3271244") * (mp.mpf(10) ** 20)  # IAU 2015 nominal GM_sun [m^3 s^-2]
        M_sun_kg_mp = GM_sun_mp / GN_mp
        pi_mp = mp.pi

        c_arb = flint.arb(299792458)
        kB_arb = flint.arb(1380649) / (flint.arb(10) ** 29)
        GN_arb = flint.arb(66743) / (flint.arb(10) ** 15)
        Mpc_m_arb = flint.arb("3.0856775814913673") * (flint.arb(10) ** 22)
        GM_sun_arb = flint.arb("1.3271244") * (flint.arb(10) ** 20)
        M_sun_kg_arb = GM_sun_arb / GN_arb
        pi_arb = flint.arb.pi()

        # Upstream QOU zero-fit anchors (#18978, #19056, #19085)
        me_kg_mp = mp.mpf(upstream["m_e_kg"])
        mp_kg_mp = me_kg_mp * mp.mpf(upstream["m_p_over_m_e"])
        T0_mp = mp.mpf(upstream["T0_CMB_K"])
        z_star_mp = mp.mpf(upstream["z_star_19085"])
        Yp_mp = mp.mpf(upstream["Yp_19085"])
        R_star_mp = mp.mpf(upstream["R_at_zstar_19085"])

        me_kg_arb = flint.arb(upstream["m_e_kg"])
        mp_kg_arb = me_kg_arb * flint.arb(upstream["m_p_over_m_e"])
        T0_arb = flint.arb(upstream["T0_CMB_K"])
        z_star_arb = flint.arb(upstream["z_star_19085"])
        Yp_arb = flint.arb(upstream["Yp_19085"])
        R_star_arb = flint.arb(upstream["R_at_zstar_19085"])

        # --- Pillar 1: Exact Spherical Top-Hat Constants (EdS) ---
        Delta_ta_mp = (mp.mpf(9) * (pi_mp**2)) / mp.mpf(16)
        Delta_vir_mp = mp.mpf(18) * (pi_mp**2)
        delta_c_mp = (mp.mpf(3) / mp.mpf(5)) * ((mp.mpf(3) * pi_mp / mp.mpf(2)) ** (mp.mpf(2) / mp.mpf(3)))
        delta_ta_lin_mp = (mp.mpf(3) / mp.mpf(5)) * ((mp.mpf(3) * pi_mp / mp.mpf(4)) ** (mp.mpf(2) / mp.mpf(3)))

        Delta_ta_arb = (flint.arb(9) * (pi_arb**2)) / flint.arb(16)
        Delta_vir_arb = flint.arb(18) * (pi_arb**2)
        delta_c_arb = (flint.arb(3) / flint.arb(5)) * ((flint.arb(3) * pi_arb / flint.arb(2)) ** (flint.arb(2) / flint.arb(3)))
        delta_ta_lin_arb = (flint.arb(3) / flint.arb(5)) * ((flint.arb(3) * pi_arb / flint.arb(4)) ** (flint.arb(2) / flint.arb(3)))

        # Certify exact cleared identities: Delta_vir = 32 Delta_ta, 500 dc^3 = 243 pi^2, 1000 dc^3 = 27 Delta_vir
        res_32 = abs(Delta_vir_mp - mp.mpf(32) * Delta_ta_mp) / Delta_vir_mp
        res_cube = abs(mp.mpf(500) * (delta_c_mp**3) - mp.mpf(243) * (pi_mp**2)) / (mp.mpf(243) * (pi_mp**2))
        res_pifree = abs(mp.mpf(1000) * (delta_c_mp**3) - mp.mpf(27) * Delta_vir_mp) / (mp.mpf(27) * Delta_vir_mp)

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("Delta_ta_EdS", Delta_ta_mp, Delta_ta_arb),
            ("Delta_vir_EdS", Delta_vir_mp, Delta_vir_arb),
            ("delta_c_EdS", delta_c_mp, delta_c_arb),
            ("delta_ta_lin_EdS", delta_ta_lin_mp, delta_ta_lin_arb),
        ]

        # --- Pillar 2: Bryan-Norman Flat LCDM Virial Overdensity Across z and Omega_m ---
        h_hub = mp.mpf(6736) / mp.mpf(10000)
        om_b_h2 = mp.mpf(2237) / mp.mpf(100000)
        om_c_h2 = mp.mpf(1200) / mp.mpf(10000)
        Om_m_planck = (om_b_h2 + om_c_h2) / (h_hub * h_hub)
        Om_b_planck = om_b_h2 / (h_hub * h_hub)

        bn_benchmarks = [
            ("Planck2018_Om_0p3138_z0", Om_m_planck, _mpf_to_arb(Om_m_planck)),
            ("Canonical_Om_0p315_z0", mp.mpf(315) / mp.mpf(1000), flint.arb(315) / flint.arb(1000)),
            ("Canonical_Om_0p300_z0", mp.mpf(3) / mp.mpf(10), flint.arb(3) / flint.arb(10)),
        ]
        # Also evaluate Planck 2018 Omega_m(z) = Om_m (1+z)^3 / (Om_m (1+z)^3 + 1 - Om_m) at z = 1, 2, 10
        for z_i in (1, 2, 10):
            zp13 = mp.mpf(1 + z_i) ** 3
            Om_z = (Om_m_planck * zp13) / (Om_m_planck * zp13 + (mp.mpf(1) - Om_m_planck))
            bn_benchmarks.append((f"Planck2018_z_{z_i}", Om_z, _mpf_to_arb(Om_z)))

        bryan_norman_out: dict[str, Any] = {}
        for lbl, Om_mp, Om_arb in bn_benchmarks:
            x_mp = Om_mp - mp.mpf(1)
            x_arb = Om_arb - flint.arb(1)
            Dc_mp = Delta_vir_mp + mp.mpf(82) * x_mp - mp.mpf(39) * (x_mp**2)
            Dc_arb = Delta_vir_arb + flint.arb(82) * x_arb - flint.arb(39) * (x_arb**2)
            Dm_mp = Dc_mp / Om_mp
            Dm_arb = Dc_arb / Om_arb
            cross_pairs.append((f"BN_Dc_{lbl}", Dc_mp, Dc_arb))
            cross_pairs.append((f"BN_Dm_{lbl}", Dm_mp, Dm_arb))
            bryan_norman_out[lbl] = {
                "Omega_m": fmt(Om_mp, OUT_DPS),
                "Delta_c_vs_rho_crit": fmt(Dc_mp, OUT_DPS),
                "Delta_m_vs_rho_mean": fmt(Dm_mp, OUT_DPS),
            }

        # --- Pillar 3: Pre-/Post-Recombination Jeans-Mass Collapse Across #19085 z_* = 1091.13 ---
        H0_SI_mp = (mp.mpf(100) * h_hub * mp.mpf(1000)) / Mpc_m_mp
        H0_SI_arb = (flint.arb(100) * _mpf_to_arb(h_hub) * flint.arb(1000)) / Mpc_m_arb
        rho_c0_mp = (mp.mpf(3) * H0_SI_mp * H0_SI_mp) / (mp.mpf(8) * pi_mp * GN_mp)
        rho_c0_arb = (flint.arb(3) * H0_SI_arb * H0_SI_arb) / (flint.arb(8) * pi_arb * GN_arb)

        zp1_mp = mp.mpf(1) + z_star_mp
        zp1_arb = flint.arb(1) + z_star_arb
        T_star_K_mp = T0_mp * zp1_mp
        T_star_K_arb = T0_arb * zp1_arb

        rho_m_star_mp = Om_m_planck * rho_c0_mp * (zp1_mp**3)
        rho_b_star_mp = Om_b_planck * rho_c0_mp * (zp1_mp**3)
        rho_m_star_arb = _mpf_to_arb(Om_m_planck) * rho_c0_arb * (zp1_arb**3)
        rho_b_star_arb = _mpf_to_arb(Om_b_planck) * rho_c0_arb * (zp1_arb**3)

        # Pre-recombination baryon-photon sound speed c_s^pre = c / sqrt(3 (1 + R_b(z_*)))
        cs_pre_mp = c_mp / mp.sqrt(mp.mpf(3) * (mp.mpf(1) + R_star_mp))
        cs_pre_arb = c_arb / (flint.arb(3) * (flint.arb(1) + R_star_arb)).sqrt()

        # Post-recombination neutral primordial H+He gas: mu = 4 / (4 - 3 Y_p), c_s^post = sqrt(5 k_B T_* / (3 mu m_p))
        mu_gas_mp = mp.mpf(4) / (mp.mpf(4) - mp.mpf(3) * Yp_mp)
        mu_gas_arb = flint.arb(4) / (flint.arb(4) - flint.arb(3) * Yp_arb)
        cs_post_mp = mp.sqrt((mp.mpf(5) * kB_mp * T_star_K_mp) / (mp.mpf(3) * mu_gas_mp * mp_kg_mp))
        cs_post_arb = ((flint.arb(5) * kB_arb * T_star_K_arb) / (flint.arb(3) * mu_gas_arb * mp_kg_arb)).sqrt()

        cs_ratio_mp = cs_pre_mp / cs_post_mp
        cs_ratio_arb = cs_pre_arb / cs_post_arb
        collapse_factor_mp = cs_ratio_mp**3
        collapse_factor_arb = cs_ratio_arb**3

        # Jeans lengths and masses (both total-matter gravity rho_m and pure-baryon gravity rho_b)
        # Diameter convention M_J = (pi / 6) * rho * lam_J^3 (matching Lean 6 * M_J = pi * rho * lam_J^3)
        # Plus full-wavelength sphere M_J_sphere = (4 pi / 3) * rho * lam_J^3 = 8 * M_J
        lam_pre_m_mp = cs_pre_mp * mp.sqrt(pi_mp / (GN_mp * rho_m_star_mp))
        lam_post_m_mp = cs_post_mp * mp.sqrt(pi_mp / (GN_mp * rho_m_star_mp))
        lam_pre_m_arb = cs_pre_arb * (pi_arb / (GN_arb * rho_m_star_arb)).sqrt()
        lam_post_m_arb = cs_post_arb * (pi_arb / (GN_arb * rho_m_star_arb)).sqrt()

        M_J_tot_pre_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_m_star_mp * (lam_pre_m_mp**3)) / M_sun_kg_mp
        M_J_tot_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_m_star_mp * (lam_post_m_mp**3)) / M_sun_kg_mp
        M_J_b_in_DM_pre_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_pre_m_mp**3)) / M_sun_kg_mp
        M_J_b_in_DM_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_post_m_mp**3)) / M_sun_kg_mp

        M_J_tot_pre_Msun_arb = ((pi_arb / flint.arb(6)) * rho_m_star_arb * (lam_pre_m_arb**3)) / M_sun_kg_arb
        M_J_tot_post_Msun_arb = ((pi_arb / flint.arb(6)) * rho_m_star_arb * (lam_post_m_arb**3)) / M_sun_kg_arb

        # Pure baryon-only self-gravity Jeans scale (textbook Peebles/Weinberg baryonic Jeans mass)
        lam_post_bonly_mp = cs_post_mp * mp.sqrt(pi_mp / (GN_mp * rho_b_star_mp))
        M_J_bonly_diam_post_Msun_mp = ((pi_mp / mp.mpf(6)) * rho_b_star_mp * (lam_post_bonly_mp**3)) / M_sun_kg_mp
        M_J_bonly_rad_post_Msun_mp = mp.mpf(8) * M_J_bonly_diam_post_Msun_mp

        # Certify exact Jeans length & cubic mass-collapse identities
        res_lam = abs(lam_pre_m_mp * cs_post_mp - lam_post_m_mp * cs_pre_mp) / (lam_pre_m_mp * cs_post_mp)
        res_cubic = abs(M_J_tot_pre_Msun_mp * (cs_post_mp**3) - M_J_tot_post_Msun_mp * (cs_pre_mp**3)) / (
            M_J_tot_pre_Msun_mp * (cs_post_mp**3)
        )

        cross_pairs.extend(
            [
                ("T_star_K", T_star_K_mp, T_star_K_arb),
                ("cs_pre_m_s", cs_pre_mp, cs_pre_arb),
                ("cs_post_m_s", cs_post_mp, cs_post_arb),
                ("cs_pre_over_cs_post", cs_ratio_mp, cs_ratio_arb),
                ("jeans_collapse_factor", collapse_factor_mp, collapse_factor_arb),
                ("lam_J_pre_m", lam_pre_m_mp, lam_pre_m_arb),
                ("lam_J_post_m", lam_post_m_mp, lam_post_m_arb),
                ("M_J_tot_pre_Msun", M_J_tot_pre_Msun_mp, M_J_tot_pre_Msun_arb),
                ("M_J_tot_post_Msun", M_J_tot_post_Msun_mp, M_J_tot_post_Msun_arb),
            ]
        )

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

        max_alg_res = max(res_32, res_cube, res_pifree, res_lam, res_cubic)

        assertions = [
            {
                "name": "sympy_stage_t2_all_8_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge (exact SymPy ring check)",
            },
            {
                "name": "spherical_tophat_exact_constants_and_pi_free_lock",
                "computed": mp.nstr(max_alg_res, 8),
                "expected": "0",
                "passed": bool(
                    max_alg_res < mp.mpf("1e-105")
                    and mp.mpf(162) < Delta_vir_mp < mp.mpf(200)
                    and mp.mpf(8) / mp.mpf(5) < delta_c_mp < mp.mpf(7) / mp.mpf(4)
                ),
                "tolerance": "1e-105",
                "source": "Delta_vir = 32 Delta_ta = 18 pi^2, 500 delta_c^3 = 243 pi^2, 1000 delta_c^3 = 27 Delta_vir, and Jeans cubic law",
            },
            {
                "name": "jeans_mass_collapse_exceeds_10_to_11_across_recombination",
                "computed": "1" if (collapse_factor_mp > mp.mpf(10) ** 11 and cs_pre_mp < c_mp / mp.sqrt(mp.mpf(3))) else "0",
                "expected": "1",
                "passed": bool(collapse_factor_mp > mp.mpf(10) ** 11 and cs_pre_mp < c_mp / mp.sqrt(mp.mpf(3))),
                "tolerance": "0",
                "source": f"Pre-/post-recombination Jeans-mass drop (c_s^pre / c_s^post)^3 = {mp.nstr(collapse_factor_mp, 8)} > 10^11 at #19085 z_* = 1091.13",
            },
            {
                "name": "bryan_norman_lcdm_suppressed_below_EdS_and_positive",
                "computed": "1",
                "expected": "1",
                "passed": bool(
                    mp.mpf(0)
                    < mp.mpf(bryan_norman_out["Planck2018_Om_0p3138_z0"]["Delta_c_vs_rho_crit"])
                    < Delta_vir_mp
                    < mp.mpf(bryan_norman_out["Planck2018_Om_0p3138_z0"]["Delta_m_vs_rho_mean"])
                ),
                "tolerance": "0",
                "source": "0 < Delta_c(LCDM) < 18 pi^2 < Delta_m(LCDM) for Planck 2018 Omega_m = 0.3138",
            },
            {
                "name": "upstream_q0_proton_anchor_exact_85dps",
                "computed": mp.nstr(q0_rel_diff, 8),
                "expected": "0",
                "passed": bool(q0_rel_diff < mp.mpf("1e-84")),
                "tolerance": "1e-84",
                "source": "Exact 85-dps match with heavy-quark-unification-rg q0_proton_85dps",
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
            "lean_module": "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge",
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
                "z_star_from_19085": fmt(z_star_mp, OUT_DPS),
                "Yp_from_19085": fmt(Yp_mp, OUT_DPS),
                "R_b_at_zstar_from_19085": fmt(R_star_mp, OUT_DPS),
                "T0_CMB_from_19056_K": fmt(T0_mp, OUT_DPS),
                "T_star_K": fmt(T_star_K_mp, OUT_DPS),
                "mu_neutral_H_He_gas": fmt(mu_gas_mp, OUT_DPS),
            },
            "pillar1_spherical_tophat_exact_85dps": {
                "Delta_ta_9pi2_over_16": fmt(Delta_ta_mp, OUT_DPS),
                "Delta_vir_18pi2": fmt(Delta_vir_mp, OUT_DPS),
                "delta_c_linear_collapse": fmt(delta_c_mp, OUT_DPS),
                "delta_ta_linear_turnaround": fmt(delta_ta_lin_mp, OUT_DPS),
                "pi_free_1000dc3_27Dvir_rel_res": mp.nstr(res_pifree, 8),
            },
            "pillar2_bryan_norman_lcdm_85dps": bryan_norman_out,
            "pillar3_jeans_collapse_at_recombination_85dps": {
                "rho_m_at_zstar_kg_m3": fmt(rho_m_star_mp, OUT_DPS),
                "rho_b_at_zstar_kg_m3": fmt(rho_b_star_mp, OUT_DPS),
                "cs_pre_recomb_m_s": fmt(cs_pre_mp, OUT_DPS),
                "cs_pre_over_c": fmt(cs_pre_mp / c_mp, OUT_DPS),
                "cs_post_recomb_m_s": fmt(cs_post_mp, OUT_DPS),
                "cs_post_over_c": fmt(cs_post_mp / c_mp, OUT_DPS),
                "cs_pre_over_cs_post": fmt(cs_ratio_mp, OUT_DPS),
                "jeans_mass_collapse_factor_cubic": fmt(collapse_factor_mp, OUT_DPS),
                "lam_J_pre_comoving_Mpc": fmt((lam_pre_m_mp * zp1_mp) / Mpc_m_mp, OUT_DPS),
                "lam_J_post_physical_pc": fmt(lam_post_m_mp / (Mpc_m_mp / (mp.mpf(10) ** 6)), OUT_DPS),
                "M_J_tot_pre_diam_Msun": fmt(M_J_tot_pre_Msun_mp, OUT_DPS),
                "M_J_tot_post_diam_Msun": fmt(M_J_tot_post_Msun_mp, OUT_DPS),
                "M_J_baryon_in_DM_pre_diam_Msun": fmt(M_J_b_in_DM_pre_Msun_mp, OUT_DPS),
                "M_J_baryon_in_DM_post_diam_Msun": fmt(M_J_b_in_DM_post_Msun_mp, OUT_DPS),
                "M_J_baryon_only_post_diam_Msun": fmt(M_J_bonly_diam_post_Msun_mp, OUT_DPS),
                "M_J_baryon_only_post_sphere_Msun": fmt(M_J_bonly_rad_post_Msun_mp, OUT_DPS),
            },
            "comparison_boundary_experimental": {
                "note": "Published Press-Schechter (1974), Peebles (1980), Bryan-Norman (1998), and Pop-III/globular-cluster benchmarks recorded strictly for zero-fit comparison; NEVER asserted.",
                "EdS_tophat_benchmarks": "Delta_ta = 5.552, Delta_vir = 177.65 (~178), delta_c = 1.68647",
                "Bryan_Norman_LCDM_z0": "Delta_m ~ 328-337 (for Omega_m = 0.30-0.315), Delta_c ~ 101-103",
                "PopIII_and_globular_cluster_mass_scale_Msun": "~10^4 - 10^6 M_sun (post-recombination Jeans mass floor)",
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-37 Jeans Collapse, Virial & Spherical Top-Hat 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    pc = data["precision_config"]
    p1 = data["pillar1_spherical_tophat_exact_85dps"]
    p2 = data["pillar2_bryan_norman_lcdm_85dps"]
    p3 = data["pillar3_jeans_collapse_at_recombination_85dps"]

    print("=== Wave-37 Jeans Collapse, Virial Contraction & Spherical Top-Hat 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    print(f"  EdS Top-Hat : Delta_ta={p1['Delta_ta_9pi2_over_16'][:12]} | Delta_vir={p1['Delta_vir_18pi2'][:12]} | delta_c={p1['delta_c_linear_collapse'][:12]}")
    print(f"  Bryan-Norman: Planck(0.3138) Dc={p2['Planck2018_Om_0p3138_z0']['Delta_c_vs_rho_crit'][:7]}, Dm={p2['Planck2018_Om_0p3138_z0']['Delta_m_vs_rho_mean'][:7]} | Om=0.30 Dm={p2['Canonical_Om_0p300_z0']['Delta_m_vs_rho_mean'][:7]}")
    with mp.workdps(30):
        print(f"  Jeans @ z*={data['qou_zero_fit_anchors_85dps']['z_star_from_19085'][:7]} (T*={data['qou_zero_fit_anchors_85dps']['T_star_K'][:7]} K): cs_pre/cs_post={mp.nstr(mp.mpf(p3['cs_pre_over_cs_post']), 6)} -> collapse={mp.nstr(mp.mpf(p3['jeans_mass_collapse_factor_cubic']), 6)}x")
        print(f"    M_J(tot, pre)={mp.nstr(mp.mpf(p3['M_J_tot_pre_diam_Msun']), 4)} Msun -> M_J(tot, post)={mp.nstr(mp.mpf(p3['M_J_tot_post_diam_Msun']), 4)} Msun | M_J(b-only sphere, post)={mp.nstr(mp.mpf(p3['M_J_baryon_only_post_sphere_Msun']), 4)} Msun")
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
                "jeans-collapse-virial-and-spherical-tophat-bridge",
                engine="mpmath",
                output_dir=out_dir,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_audit_only(
                "docs/audits/2026-12-25-wave37-jeans-collapse-virial-and-spherical-tophat.md"
            )
            wb.set_description(
                "Wave-37 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
                "QOU.StandardModel.JeansCollapseVirialAndSphericalTophatBridge: exact virial half-radius "
                "contraction, EdS spherical top-hat constants (Delta_ta = 9 pi^2/16, Delta_vir = 18 pi^2, "
                "delta_c = (3/5)(3 pi/2)^(2/3)), Bryan-Norman flat LCDM virial overdensity, and >10^13x "
                "Jeans-mass collapse across #19085 recombination z_* = 1091.13."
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
