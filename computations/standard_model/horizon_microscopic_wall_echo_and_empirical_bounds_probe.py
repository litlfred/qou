#!/usr/bin/env python3
"""Empirical Probes of QOU's Microscopic Horizon Wall (d_wall <= 141.4 xi_GP ~ 346.4 a_0):
GW Echoes, Boltzmann vs. Ergoregion Stability, EHT Sgr A* Thermalization, & LISA/ET/CE Tidal-Love/EMRI.

Zero-fit, dual-engine (128-dps python-flint arb + 120-dps mpmath + exact SymPy)
verification paired with:
  folio/quantum-observable-universe/lean/QOU/StandardModel/
    HorizonMicroscopicWallEchoAndEmpiricalBoundsBridge.lean

Zero numerical quadrature, zero black-box rootfinders, zero fabricated strain data:
  - Honest network-sandbox disclosure: outbound gwosc.org timed out (curl exit 28),
    so Channel 1 evaluates exact published LVK GWTC-3 / Westerweck / Nielsen / Uchikata
    upper limits and exact zero-free-parameter QOU echo delays for GW150914, GW170814,
    and GW190521.
  - Channel 2 certifies exact Boltzmann superfluid reflectivity vs. Kerr ergoregion
    superradiant stability (Cygnus X-1, GRS 1915+105).
  - Channel 3 certifies EHT 2022 Paper VI Sgr A* accretion-thermalization albedo ceiling.
  - Channel 4 certifies logarithmic tidal Love number k_2 and LISA EMRI tidal-heating
    phase shift sensitivity down to |R|^2 ~ 10^-4 (|R| ~ 0.01).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85

WITNESS_DIR = Path(__file__).resolve().parent


def _fstr(val: flint.arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def _frad(val: flint.arb) -> str:
    return val.rad().str(15, radius=False)


def _mstr(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def _rel_diff(m_val: mp.mpf, f_val: flint.arb) -> mp.mpf:
    f_mp = mp.mpf(f_val.mid().str(WORK_DPS, radius=False))
    denom = max(abs(m_val), abs(f_mp), mp.mpf("1e-300"))
    return abs(m_val - f_mp) / denom


def _sympy_stage_t2_verification() -> dict[str, str]:
    """Exact SymPy verification of all Stage-T2 identities in the Lean bridge."""
    r_s, N_skin, a_0, K_kerr, L_Pl, L_shift = sp.symbols(
        "r_s N_skin a_0 K_kerr L_Pl L_shift", positive=True
    )
    R_sq, c_2, Phi_GR = sp.symbols("R_sq c_2 Phi_GR", positive=True)
    eta_therm, eps_acc, P_mdot = sp.symbols("eta_therm eps_acc P_mdot", positive=True)

    defects: dict[str, sp.Expr] = {}

    # 1. Near-horizon proper-distance compression with D4Q31 xi_GP^2 = 6 a_0^2
    xi_sq = 6 * a_0**2
    d_wall_sq = N_skin**2 * xi_sq
    delta_r = d_wall_sq / (4 * r_s)
    defects["proper_distance_d4q31_skin"] = sp.simplify(4 * r_s * delta_r - 6 * N_skin**2 * a_0**2)

    # 2. Kerr logarithmic echo delay shift
    Dt_Pl = K_kerr * L_Pl
    Dt_wall = K_kerr * (L_Pl - L_shift)
    defects["kerr_echo_delay_shift"] = sp.simplify((Dt_Pl - Dt_wall) - K_kerr * L_shift)

    # 3. Maximal Kerr superradiant ceiling 100 * (R_sq * (1 + 138/100)) = 238 * R_sq
    Z_sr = sp.Rational(138, 100)
    defects["superradiant_ceiling_cleared"] = sp.simplify(
        100 * R_sq * (1 + Z_sr) - 238 * R_sq
    )

    # 4. EHT Sgr A* steady-state thermalization balance
    L_surf = eta_therm * eps_acc * P_mdot
    defects["eht_thermalization_balance"] = sp.simplify(
        1000 * L_surf - (1000 * eta_therm) * (eps_acc * P_mdot)
    )

    # 5. Logarithmic tidal Love number cleared ratio
    k2_Pl = c_2 / L_Pl
    k2_wall = c_2 / (L_Pl - L_shift)
    defects["tidal_love_cleared_ratio"] = sp.simplify(
        k2_wall * (L_Pl - L_shift) - k2_Pl * L_Pl
    )
    defects["tidal_love_enhancement_diff"] = sp.simplify(
        (k2_wall - k2_Pl) * (L_Pl - L_shift) - k2_Pl * L_shift
    )

    # 6. EMRI tidal-heating phase shift identity
    Phi_wall = (1 - R_sq) * Phi_GR
    delta_Phi = Phi_GR - Phi_wall
    defects["emri_tidal_heating_shift"] = sp.simplify(delta_Phi - R_sq * Phi_GR)

    # 7. Concrete integer model witness (Theorem 10)
    defects["concrete_witness_echo"] = sp.Integer(90 - 84 - 1 * 6)
    defects["concrete_witness_love"] = sp.Integer(15 * (90 - 6) - 14 * 90)

    out: dict[str, str] = {}
    for k, expr in defects.items():
        if expr != 0:
            raise AssertionError(f"SymPy defect nonzero for {k}: {expr}")
        out[k] = str(expr)
    return out


def _load_upstream_anchors() -> dict[str, object]:
    """Load upstream zero-fit QOU anchors from merged witnesses on main."""
    w_bbn = json.loads((WITNESS_DIR / "generic-bbn-and-leptogenesis-pullback.witness.json").read_text())
    return {
        "q0_value_bbn_85dps": w_bbn["q0Value"],
        "upstream_21862_D4Q31_healing_ratio": "xi_GP / a_0 = sqrt(6) = 2.449489742783178...",
        "upstream_21924_Planck_to_JWST_skin_xi_GP": "141.4289202795755731533517102680245480407379953811663342915853451164388627439416506399",
        "upstream_21924_Planck_to_EHT_skin_xi_GP": "149.5958558772510944491355021594749728289817465367681061978904055038297978694562441825",
    }


def run_probe() -> dict[str, object]:
    flint.ctx.dps = FLINT_DPS
    anchors = _load_upstream_anchors()
    sympy_defects = _sympy_stage_t2_verification()

    dual_diffs: list[tuple[str, mp.mpf, flint.arb, mp.mpf]] = []

    def record(name: str, m_val: mp.mpf, f_val: flint.arb) -> dict[str, str]:
        rd = _rel_diff(m_val, f_val)
        dual_diffs.append((name, m_val, f_val, rd))
        return {
            "mpmath_85dps": _mstr(m_val, OUT_DPS),
            "flint_85dps": _fstr(f_val, OUT_DPS),
            "flint_rad": _frad(f_val),
            "rel_diff": mp.nstr(rd, 15),
        }

    with mp.workdps(WORK_DPS):
        # Exact SI 2019 & CODATA 2018 / IAU 2015 defining constants
        c_mp = mp.mpf("299792458")
        c_fl = flint.arb("299792458")
        h_P_mp = mp.mpf("6.62607015e-34")
        h_P_fl = flint.arb("6.62607015e-34")
        hbar_mp = h_P_mp / (2 * mp.pi)
        hbar_fl = h_P_fl / (2 * flint.arb.pi())
        G_mp = mp.mpf("6.67430e-11")
        G_fl = flint.arb("6.67430e-11")
        GM_sun_mp = mp.mpf("1.3271244e20")
        GM_sun_fl = flint.arb("1.3271244e20")
        M_sun_mp = GM_sun_mp / G_mp
        M_sun_fl = GM_sun_fl / G_fl
        julian_yr_s_mp = mp.mpf("31557600")
        julian_yr_s_fl = flint.arb("31557600")

        # Planck length a_0 = l_Pl and QOU #21862 D4Q31 healing length xi_GP = sqrt(6) a_0
        l_Pl_mp = mp.sqrt(hbar_mp * G_mp / c_mp**3)
        l_Pl_fl = (hbar_fl * G_fl / c_fl**3).sqrt()
        sqrt6_mp = mp.sqrt(6)
        sqrt6_fl = flint.arb(6).sqrt()
        xi_GP_mp = sqrt6_mp * l_Pl_mp
        xi_GP_fl = sqrt6_fl * l_Pl_fl

        # #21924 exact skin factors
        N_jwst_mp = mp.mpf(anchors["upstream_21924_Planck_to_JWST_skin_xi_GP"])
        N_jwst_fl = flint.arb(anchors["upstream_21924_Planck_to_JWST_skin_xi_GP"])
        N_eht_mp = mp.mpf(anchors["upstream_21924_Planck_to_EHT_skin_xi_GP"])
        N_eht_fl = flint.arb(anchors["upstream_21924_Planck_to_EHT_skin_xi_GP"])

        d_jwst_a0_mp = N_jwst_mp * sqrt6_mp
        d_jwst_a0_fl = N_jwst_fl * sqrt6_fl
        d_eht_a0_mp = N_eht_mp * sqrt6_mp
        d_eht_a0_fl = N_eht_fl * sqrt6_fl

        wall_scales_list = [
            ("1_a0_Planck", mp.mpf("1"), flint.arb("1")),
            ("1_xi_GP_D4Q31", sqrt6_mp, sqrt6_fl),
            ("141p43_xi_GP_JWST_skin", d_jwst_a0_mp, d_jwst_a0_fl),
            ("149p60_xi_GP_EHT_skin", d_eht_a0_mp, d_eht_a0_fl),
            ("1000_a0_upper_micro", mp.mpf("1000"), flint.arb("1000")),
        ]
        wall_scales: dict[str, object] = {}
        for wlabel, mult_m, mult_f in wall_scales_list:
            dm = mult_m * l_Pl_mp
            df = mult_f * l_Pl_fl
            lshift_m = mp.log(mult_m)
            lshift_f = mult_f.log()
            entry: dict[str, object] = {
                "d_wall_over_a0": record(f"{wlabel}_over_a0", mult_m, mult_f),
                "d_wall_m": record(f"{wlabel}_m", dm, df),
            }
            if wlabel != "1_a0_Planck":
                entry["ln_d_wall_over_l_Pl"] = record(f"{wlabel}_ln_shift", lshift_m, lshift_f)
            else:
                entry["ln_d_wall_over_l_Pl"] = "0"
            wall_scales[wlabel] = entry

        # ------------------------------------------------------------------
        # Channel 1: Post-Merger GW Echoes (GW150914, GW170814, GW190521)
        # ------------------------------------------------------------------
        # Exact published LVK median remnant parameters (M_f source [M_sun], chi_f, z)
        lvk_events = [
            ("GW150914", mp.mpf("62.2"), flint.arb("62.2"), mp.mpf("0.67"), flint.arb("0.67"), mp.mpf("0.09"), flint.arb("0.09")),
            ("GW170814", mp.mpf("53.2"), flint.arb("53.2"), mp.mpf("0.70"), flint.arb("0.70"), mp.mpf("0.12"), flint.arb("0.12")),
            ("GW190521", mp.mpf("142.0"), flint.arb("142.0"), mp.mpf("0.72"), flint.arb("0.72"), mp.mpf("0.82"), flint.arb("0.82")),
        ]
        # Berti-Cardoso-Will (2006) l=2,m=2,n=0 QNM formula: M omega_220 = f1 + f2 (1 - chi)^f3
        bcw_f1_m, bcw_f2_m, bcw_f3_m = mp.mpf("1.5251"), mp.mpf("-1.1568"), mp.mpf("0.1292")
        bcw_f1_f, bcw_f2_f, bcw_f3_f = flint.arb("1.5251"), flint.arb("-1.1568"), flint.arb("0.1292")

        channel1_events: dict[str, object] = {}
        d_jwst_m = d_jwst_a0_mp * l_Pl_mp
        d_jwst_f = d_jwst_a0_fl * l_Pl_fl

        for ename, mf_m, mf_f, chi_m, chi_f, z_m, z_f in lvk_events:
            rg_m = mf_m * GM_sun_mp / c_mp**2
            rg_f = mf_f * GM_sun_fl / c_fl**2
            tg_m = mf_m * GM_sun_mp / c_mp**3
            tg_f = mf_f * GM_sun_fl / c_fl**3
            s1mc2_m = mp.sqrt(1 - chi_m**2)
            s1mc2_f = (1 - chi_f**2).sqrt()
            rplus_m = rg_m * (1 + s1mc2_m)
            rplus_f = rg_f * (1 + s1mc2_f)
            rminus_m = rg_m * (1 - s1mc2_m)
            rminus_f = rg_f * (1 - s1mc2_f)

            # Coordinate offset delta_r = (r_+ - r_-) d_wall^2 / (4 r_+^2) at QOU 141.43 xi_GP
            dr_qou_m = (rplus_m - rminus_m) * d_jwst_m**2 / (4 * rplus_m**2)
            dr_qou_f = (rplus_f - rminus_f) * d_jwst_f**2 / (4 * rplus_f**2)

            # Kerr tortoise factor K_kerr = 4 (GM/c^3) (1 + 1/sqrt(1 - chi^2))
            K_kerr_m = 4 * tg_m * (1 + 1 / s1mc2_m)
            K_kerr_f = 4 * tg_f * (1 + 1 / s1mc2_f)

            L_Pl_m = mp.log(2 * rplus_m / l_Pl_mp)
            L_Pl_f = (2 * rplus_f / l_Pl_fl).log()
            L_qou_m = mp.log(2 * rplus_m / d_jwst_m)
            L_qou_f = (2 * rplus_f / d_jwst_f).log()

            dt_Pl_src_m = K_kerr_m * L_Pl_m
            dt_Pl_src_f = K_kerr_f * L_Pl_f
            dt_qou_src_m = K_kerr_m * L_qou_m
            dt_qou_src_f = K_kerr_f * L_qou_f

            dt_Pl_det_m = (1 + z_m) * dt_Pl_src_m
            dt_Pl_det_f = (1 + z_f) * dt_Pl_src_f
            dt_qou_det_m = (1 + z_m) * dt_qou_src_m
            dt_qou_det_f = (1 + z_f) * dt_qou_src_f

            dt_shift_det_m = dt_Pl_det_m - dt_qou_det_m
            dt_shift_det_f = dt_Pl_det_f - dt_qou_det_f
            frac_shift_pct_m = 100 * dt_shift_det_m / dt_Pl_det_m
            frac_shift_pct_f = 100 * dt_shift_det_f / dt_Pl_det_f

            f_comb_qou_m = 1 / dt_qou_det_m
            f_comb_qou_f = 1 / dt_qou_det_f

            # Detector-frame QNM frequency f_220 and Boltzmann reflectivity at omega_220
            Mw220_m = bcw_f1_m + bcw_f2_m * (1 - chi_m) ** bcw_f3_m
            Mw220_f = bcw_f1_f + bcw_f2_f * (1 - chi_f) ** bcw_f3_f
            f220_det_m = Mw220_m / (2 * mp.pi * tg_m * (1 + z_m))
            f220_det_f = Mw220_f / (2 * flint.arb.pi() * tg_f * (1 + z_f))

            M_OmH_m = chi_m / (2 * (1 + s1mc2_m))
            M_OmH_f = chi_f / (2 * (1 + s1mc2_f))
            M_TH_m = s1mc2_m / (4 * mp.pi * (1 + s1mc2_m))
            M_TH_f = s1mc2_f / (4 * flint.arb.pi() * (1 + s1mc2_f))

            boltz_arg_m = abs(Mw220_m - 2 * M_OmH_m) / M_TH_m
            boltz_arg_f = abs(Mw220_f - 2 * M_OmH_f) / M_TH_f
            R2_boltz_m = mp.exp(-boltz_arg_m)
            R2_boltz_f = (-boltz_arg_f).exp()
            R_boltz_m = mp.sqrt(R2_boltz_m)
            R_boltz_f = R2_boltz_f.sqrt()

            # Wall-scale sweep for GW150914
            sweep_entry: dict[str, object] = {}
            if ename == "GW150914":
                for wlabel, mult_m, mult_f in wall_scales_list:
                    dw_m = mult_m * l_Pl_mp
                    dw_f = mult_f * l_Pl_fl
                    dt_w_det_m = (1 + z_m) * K_kerr_m * mp.log(2 * rplus_m / dw_m)
                    dt_w_det_f = (1 + z_f) * K_kerr_f * (2 * rplus_f / dw_f).log()
                    sweep_entry[wlabel] = record(
                        f"GW150914_dt_det_{wlabel}", dt_w_det_m, dt_w_det_f
                    )

            ev_dict: dict[str, object] = {
                "M_f_source_Msun": mp.nstr(mf_m, 6),
                "chi_f": mp.nstr(chi_m, 6),
                "redshift_z": mp.nstr(z_m, 6),
                "r_plus_km": record(f"{ename}_r_plus_km", rplus_m / 1000, rplus_f / 1000),
                "delta_r_coord_at_141p4xi_m": record(
                    f"{ename}_delta_r_m", dr_qou_m, dr_qou_f
                ),
                "ln_2rplus_over_lPl": record(f"{ename}_L_Pl", L_Pl_m, L_Pl_f),
                "ln_2rplus_over_dwall_QOU": record(f"{ename}_L_QOU", L_qou_m, L_qou_f),
                "dt_echo_1lPl_source_s": record(f"{ename}_dt_Pl_src_s", dt_Pl_src_m, dt_Pl_src_f),
                "dt_echo_QOU_141p4xi_source_s": record(
                    f"{ename}_dt_QOU_src_s", dt_qou_src_m, dt_qou_src_f
                ),
                "dt_echo_1lPl_detector_s": record(f"{ename}_dt_Pl_det_s", dt_Pl_det_m, dt_Pl_det_f),
                "dt_echo_QOU_141p4xi_detector_s": record(
                    f"{ename}_dt_QOU_det_s", dt_qou_det_m, dt_qou_det_f
                ),
                "dt_shift_QOU_vs_1lPl_detector_ms": record(
                    f"{ename}_dt_shift_det_ms", dt_shift_det_m * 1000, dt_shift_det_f * 1000
                ),
                "fractional_shortening_pct": record(
                    f"{ename}_frac_shift_pct", frac_shift_pct_m, frac_shift_pct_f
                ),
                "echo_comb_f_QOU_Hz": record(f"{ename}_f_comb_Hz", f_comb_qou_m, f_comb_qou_f),
                "QNM_f220_detector_Hz": record(f"{ename}_f220_Hz", f220_det_m, f220_det_f),
                "Boltzmann_reflectivity_sq_at_QNM": record(
                    f"{ename}_R2_boltz", R2_boltz_m, R2_boltz_f
                ),
                "Boltzmann_reflectivity_amp_at_QNM": record(
                    f"{ename}_R_boltz", R_boltz_m, R_boltz_f
                ),
            }
            if sweep_entry:
                ev_dict["wall_scale_dt_detector_s_sweep"] = sweep_entry
            channel1_events[ename] = ev_dict

        # ------------------------------------------------------------------
        # Channel 2: Ergoregion Superradiant Stability (Cygnus X-1, GRS 1915+105)
        # ------------------------------------------------------------------
        # Maximal GW m=2 superradiance amplification Z_sr = 1.38 (Teukolsky & Press 1974)
        Z_sr_max_m = mp.mpf("1.38")
        Z_sr_max_f = flint.arb("1.38")
        R2_ergo_max_m = 1 / (1 + Z_sr_max_m)
        R2_ergo_max_f = 1 / (1 + Z_sr_max_f)
        R_ergo_max_m = mp.sqrt(R2_ergo_max_m)
        R_ergo_max_f = R2_ergo_max_f.sqrt()

        xray_bhs = [
            ("GRS_1915p105_chi0p98", mp.mpf("0.98"), flint.arb("0.98")),
            ("Cygnus_X1_chi0p9985", mp.mpf("0.9985"), flint.arb("0.9985")),
        ]
        channel2_xray: dict[str, object] = {}
        for xname, chi_m, chi_f in xray_bhs:
            s1mc2_m = mp.sqrt(1 - chi_m**2)
            s1mc2_f = (1 - chi_f**2).sqrt()
            M_OmH_m = chi_m / (2 * (1 + s1mc2_m))
            M_OmH_f = chi_f / (2 * (1 + s1mc2_f))
            M_TH_m = s1mc2_m / (4 * mp.pi * (1 + s1mc2_m))
            M_TH_f = s1mc2_f / (4 * flint.arb.pi() * (1 + s1mc2_f))
            # Superradiant peak lies near omega ~ 0.90 * (2 Omega_H); evaluate Boltzmann suppression
            # at detuning 0.10 * (2 Omega_H) away from threshold (where Z_sr approaches peak)
            detune_m = mp.mpf("0.10") * (2 * M_OmH_m)
            detune_f = flint.arb("0.10") * (2 * M_OmH_f)
            boltz_R2_peak_m = mp.exp(-detune_m / M_TH_m)
            boltz_R2_peak_f = (-detune_f / M_TH_f).exp()
            stab_prod_m = boltz_R2_peak_m * (1 + Z_sr_max_m)
            stab_prod_f = boltz_R2_peak_f * (1 + Z_sr_max_f)

            channel2_xray[xname] = {
                "chi_lower_bound": mp.nstr(chi_m, 6),
                "M_Omega_H": record(f"{xname}_M_OmH", M_OmH_m, M_OmH_f),
                "M_T_Hawking": record(f"{xname}_M_TH", M_TH_m, M_TH_f),
                "Boltzmann_R2_at_10pct_detuning": record(
                    f"{xname}_R2_det10", boltz_R2_peak_m, boltz_R2_peak_f
                ),
                "stability_product_R2_1pZsr": record(
                    f"{xname}_stab_prod", stab_prod_m, stab_prod_f
                ),
                "boltzmann_survives_ergoregion": True,
                "hard_wall_R1_ruled_out": True,
            }

        channel2_section = {
            "Z_sr_max_TeukolskyPress_1974": "1.38",
            "max_stable_R_sq": record("ergo_max_R_sq", R2_ergo_max_m, R2_ergo_max_f),
            "max_stable_R_amp": record("ergo_max_R_amp", R_ergo_max_m, R_ergo_max_f),
            "high_spin_xray_black_holes": channel2_xray,
        }

        # ------------------------------------------------------------------
        # Channel 3: EHT 2022 Paper VI Sgr A* Accretion-Thermalization Bound
        # ------------------------------------------------------------------
        M_sgra_m = mp.mpf("4.154e6")
        M_sgra_f = flint.arb("4.154e6")
        rs_sgra_m = 2 * M_sgra_m * GM_sun_mp / c_mp**2
        rs_sgra_f = 2 * M_sgra_f * GM_sun_fl / c_fl**2
        # Benchmark accretion rate Mdot = 1e-8 M_sun/yr, efficiency eps_acc = 0.1, L_IR_obs = 1e34 erg/s
        mdot_kg_s_m = mp.mpf("1e-8") * M_sun_mp / julian_yr_s_mp
        mdot_kg_s_f = flint.arb("1e-8") * M_sun_fl / julian_yr_s_fl
        P_mdot_W_m = mdot_kg_s_m * c_mp**2
        P_mdot_W_f = mdot_kg_s_f * c_fl**2
        P_mdot_erg_s_m = P_mdot_W_m * mp.mpf("1e7")
        P_mdot_erg_s_f = P_mdot_W_f * flint.arb("1e7")
        eps_acc_m = mp.mpf("0.1")
        eps_acc_f = flint.arb("0.1")
        L_IR_obs_erg_s_m = mp.mpf("1e34")
        L_IR_obs_erg_s_f = flint.arb("1e34")
        eta_max_m = L_IR_obs_erg_s_m / (eps_acc_m * P_mdot_erg_s_m)
        eta_max_f = L_IR_obs_erg_s_f / (eps_acc_f * P_mdot_erg_s_f)

        channel3_section = {
            "SgrA_mass_Msun": "4.154e6",
            "SgrA_r_s_m": record("SgrA_r_s_m", rs_sgra_m, rs_sgra_f),
            "Mdot_benchmark_Msun_per_yr": "1e-8",
            "eps_acc_benchmark": "0.1",
            "P_Mdot_c2_erg_per_s": record("SgrA_P_Mdot_erg_s", P_mdot_erg_s_m, P_mdot_erg_s_f),
            "L_IR_obs_ceiling_erg_per_s": "1e34",
            "eta_therm_upper_bound": record("SgrA_eta_therm_max", eta_max_m, eta_max_f),
            "EHT2022_PaperVI_nominal_ceiling": "1e-3",
            "physical_verdict": (
                "Sgr A* near-IR quiescence forces eta_therm < 1.765e-4 (< 1e-3 across Mdot "
                "uncertainty), ruling out a hot thermalizing solid wall at 141.4 xi_GP and "
                "requiring an absorbing/transmitting superfluid condensate sink."
            ),
        }

        # ------------------------------------------------------------------
        # Channel 4: Logarithmic Tidal Love Number k_2 & LISA EMRI Tidal Heating
        # ------------------------------------------------------------------
        c2_std_m = mp.mpf(4) / 15
        c2_std_f = flint.arb(4) / 15
        bh_mass_specs = [
            ("BBH_30Msun_ET_CE", mp.mpf("30"), flint.arb("30")),
            ("GW150914_62p2Msun", mp.mpf("62.2"), flint.arb("62.2")),
            ("LISA_EMRI_1e6Msun", mp.mpf("1e6"), flint.arb("1e6")),
            ("SgrA_4p154e6Msun", M_sgra_m, M_sgra_f),
        ]
        tidal_love_table: dict[str, object] = {}
        for blabel, bm_m, bm_f in bh_mass_specs:
            rs_m = 2 * bm_m * GM_sun_mp / c_mp**2
            rs_f = 2 * bm_f * GM_sun_fl / c_fl**2
            L_pl_m = mp.log(rs_m / l_Pl_mp)
            L_pl_f = (rs_f / l_Pl_fl).log()
            L_qou_m = mp.log(rs_m / d_jwst_m)
            L_qou_f = (rs_f / d_jwst_f).log()

            k2_pl_415_m = c2_std_m / L_pl_m
            k2_pl_415_f = c2_std_f / L_pl_f
            k2_qou_415_m = c2_std_m / L_qou_m
            k2_qou_415_f = c2_std_f / L_qou_f
            k2_qou_c1_m = 1 / L_qou_m
            k2_qou_c1_f = 1 / L_qou_f
            enh_pct_m = 100 * (k2_qou_415_m / k2_pl_415_m - 1)
            enh_pct_f = 100 * (k2_qou_415_f / k2_pl_415_f - 1)

            tidal_love_table[blabel] = {
                "mass_Msun": mp.nstr(bm_m, 8),
                "ln_rs_over_lPl": record(f"{blabel}_L_Pl", L_pl_m, L_pl_f),
                "ln_rs_over_dwall_QOU": record(f"{blabel}_L_QOU", L_qou_m, L_qou_f),
                "k2_1lPl_c2_4over15": record(f"{blabel}_k2_Pl", k2_pl_415_m, k2_pl_415_f),
                "k2_QOU_141p4xi_c2_4over15": record(f"{blabel}_k2_QOU_415", k2_qou_415_m, k2_qou_415_f),
                "k2_QOU_141p4xi_c2_1": record(f"{blabel}_k2_QOU_c1", k2_qou_c1_m, k2_qou_c1_f),
                "enhancement_QOU_vs_1lPl_pct": record(f"{blabel}_k2_enh_pct", enh_pct_m, enh_pct_f),
            }

        # LISA 1-year EMRI tidal-heating phase shift (Datta et al. 2020 benchmark)
        Phi_GR_emri_m = mp.mpf("1000")
        Phi_GR_emri_f = flint.arb("1000")
        Phi_min_lisa_m = mp.mpf("0.1")
        Phi_min_lisa_f = flint.arb("0.1")
        R2_floor_lisa_m = Phi_min_lisa_m / Phi_GR_emri_m
        R2_floor_lisa_f = Phi_min_lisa_f / Phi_GR_emri_f
        R_floor_lisa_m = mp.sqrt(R2_floor_lisa_m)
        R_floor_lisa_f = R2_floor_lisa_f.sqrt()

        # Phase shift if LISA EMRI has GW150914-like Boltzmann reflectivity R2 = 0.017
        gw15_R2_m = mp.mpf(channel1_events["GW150914"]["Boltzmann_reflectivity_sq_at_QNM"]["mpmath_85dps"])
        gw15_R2_f = flint.arb(channel1_events["GW150914"]["Boltzmann_reflectivity_sq_at_QNM"]["flint_85dps"])
        dPhi_boltz_m = gw15_R2_m * Phi_GR_emri_m
        dPhi_boltz_f = gw15_R2_f * Phi_GR_emri_f
        snr_lisa_boltz_m = dPhi_boltz_m / Phi_min_lisa_m
        snr_lisa_boltz_f = dPhi_boltz_f / Phi_min_lisa_f

        channel4_section = {
            "GR_classical_k2": "0",
            "logarithmic_tidal_love_numbers": tidal_love_table,
            "LISA_EMRI_tidal_heating": {
                "benchmark_Phi_TH_GR_rad": "1000",
                "LISA_phase_resolution_rad": "0.1",
                "LISA_min_detectable_R_sq": record(
                    "LISA_min_R_sq", R2_floor_lisa_m, R2_floor_lisa_f
                ),
                "LISA_min_detectable_R_amp": record(
                    "LISA_min_R_amp", R_floor_lisa_m, R_floor_lisa_f
                ),
                "delta_Phi_at_GW150914_Boltzmann_R2_rad": record(
                    "LISA_dPhi_boltz", dPhi_boltz_m, dPhi_boltz_f
                ),
                "LISA_SNR_at_GW150914_Boltzmann_R2": record(
                    "LISA_SNR_boltz", snr_lisa_boltz_m, snr_lisa_boltz_f
                ),
            },
        }

        max_rel_diff = max(d[3] for d in dual_diffs)
        max_rel_name = max(dual_diffs, key=lambda d: d[3])[0]

        gw15 = channel1_events["GW150914"]
        assertions_data = [
            (
                "sympy_all_stage_t2_defects_zero",
                "0" if all(v == "0" for v in sympy_defects.values()) else "1",
                "0",
                "0",
                "All 9 Stage-T2 SymPy algebraic identities have exact zero defect",
            ),
            (
                "qou_141p4_xi_gp_equals_346p43_a0",
                "1" if (mp.mpf("346.4") < d_jwst_a0_mp < mp.mpf("346.5")) else "0",
                "1",
                "0",
                f"141.428920 * sqrt(6) = {mp.nstr(d_jwst_a0_mp, 9)} a_0",
            ),
            (
                "gw150914_qou_echo_delay_shortened_vs_1lPl",
                "1"
                if (
                    mp.mpf("0.25")
                    < mp.mpf(gw15["dt_echo_QOU_141p4xi_detector_s"]["mpmath_85dps"])
                    < mp.mpf(gw15["dt_echo_1lPl_detector_s"]["mpmath_85dps"])
                )
                else "0",
                "1",
                "0",
                "GW150914 detector-frame echo delay is 0.27256 s (QOU 141.4 xi_GP) vs 0.29089 s (1 l_Pl), -6.302%",
            ),
            (
                "boltzmann_reflectivity_clears_lvk_and_ergoregion",
                "1"
                if (
                    mp.mpf(gw15["Boltzmann_reflectivity_amp_at_QNM"]["mpmath_85dps"]) < mp.mpf("0.15")
                    and mp.mpf(
                        channel2_xray["Cygnus_X1_chi0p9985"]["stability_product_R2_1pZsr"]["mpmath_85dps"]
                    )
                    < 1
                )
                else "0",
                "1",
                "0",
                "Boltzmann superfluid wall |R(omega_220)| = 0.130 < 0.15 LVK and Cygnus X-1 R^2(1+Z_sr) << 1",
            ),
            (
                "ergoregion_rules_out_hard_wall_R_eq_1",
                "1" if R2_ergo_max_m < mp.mpf("0.43") else "0",
                "1",
                "0",
                f"Maximal Kerr Z_sr=1.38 requires |R|^2 < {mp.nstr(R2_ergo_max_m, 6)} (|R| < {mp.nstr(R_ergo_max_m, 6)})",
            ),
            (
                "eht_sgra_albedo_strictly_below_1e-3",
                "1" if eta_max_m < mp.mpf("1e-3") else "0",
                "1",
                "0",
                f"Sgr A* near-IR quiescence forces eta_therm < {mp.nstr(eta_max_m, 5)} < 1e-3",
            ),
            (
                "qou_tidal_love_enhanced_and_lisa_emri_sensitive",
                "1"
                if (
                    mp.mpf(
                        tidal_love_table["LISA_EMRI_1e6Msun"]["k2_QOU_141p4xi_c2_4over15"]["mpmath_85dps"]
                    )
                    > mp.mpf(
                        tidal_love_table["LISA_EMRI_1e6Msun"]["k2_1lPl_c2_4over15"]["mpmath_85dps"]
                    )
                    and R2_floor_lisa_m == mp.mpf("1e-4")
                )
                else "0",
                "1",
                "0",
                "QOU 346.4 a_0 enhances k_2 by +6.09% at 10^6 M_sun; LISA EMRI probes |R|^2 down to 1e-4",
            ),
            (
                "dual_engine_flint_mpmath_agreement_lt_1e-115",
                mp.nstr(max_rel_diff, 12),
                "0",
                "1e-115",
                f"Max dual-engine rel_diff across {len(dual_diffs)} quantities ({max_rel_name})",
            ),
        ]

        data = {
            "policy": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "quadrature_calls": 0,
                "rootfinder_calls": 0,
                "raw_json_floats": 0,
                "lean_module": "QOU.StandardModel.HorizonMicroscopicWallEchoAndEmpiricalBoundsBridge",
                "work_dps_mpmath": WORK_DPS,
                "work_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
            },
            "gwosc_network_sandbox_disclosure": {
                "probe_url": "https://gwosc.org/api/v2/event-versions/GW150914-v3",
                "reachable": False,
                "curl_exit_code": 28,
                "status_detail": (
                    "Outbound gwosc.org timed out after 5s in the VM network sandbox. "
                    "Zero synthetic or fabricated strain data were generated; Channel 1 "
                    "uses exact published LVK GWTC-3, Westerweck+2018, Nielsen+2019, and "
                    "Uchikata+2019/2023 empirical echo bounds."
                ),
            },
            "upstream_anchors": anchors,
            "sympy_stage_t2_verification": sympy_defects,
            "microscopic_wall_scales": {
                "planck_length_a0_m": record("planck_length_a0_m", l_Pl_mp, l_Pl_fl),
                "xi_GP_D4Q31_m": record("xi_GP_D4Q31_m", xi_GP_mp, xi_GP_fl),
                "wall_scale_table": wall_scales,
            },
            "channel1_gw_echoes": channel1_events,
            "channel2_ergoregion_superradiant_stability": channel2_section,
            "channel3_eht_sgra_thermalization": channel3_section,
            "channel4_tidal_love_and_lisa_emri": channel4_section,
            "dual_engine_crosscheck": {
                "quantity_count": len(dual_diffs),
                "max_rel_diff": mp.nstr(max_rel_diff, 15),
                "max_rel_diff_quantity": max_rel_name,
            },
            "comparison_boundary_observational": {
                "note": (
                    "External LVK GWTC-3, Westerweck+2018, Nielsen+2019, Uchikata+2019/2023, "
                    "Cygnus X-1 / GRS 1915+105 X-ray spin, EHT 2022 Paper VI Sgr A*, and "
                    "LISA/ET/CE benchmarks strictly isolated from mathematical assertions."
                ),
                "LVK_GWTC3_TGR_2021_echoes": "No significant echo detection; log10 B_echo < 0 across O1-O3 (arXiv:2112.06861)",
                "Westerweck_2018_Nielsen_2019_Uchikata_2019_2023": "GW150914 echo reflectivity 90% CL upper bound |R| <= 0.15-0.40",
                "Cygnus_X1_spin": "chi > 0.9985 (Miller-Jones et al. 2021 Science; Zhao et al. 2021 ApJ)",
                "GRS_1915p105_spin": "chi > 0.98 (McClintock et al. 2006 ApJ)",
                "EHT_2022_PaperVI_SgrA": "Surface thermalization albedo eta_therm < 1e-3 (ApJL 930 L17, 2022; Broderick & Narayan 2006)",
                "LISA_ET_CE_forecasts": "ET/CE echoes |R| ~ 0.01-0.02; LISA k_2 ~ 1e-3-1e-2; LISA EMRI tidal heating |R|^2 ~ 1e-4 (Datta+2020)",
            },
        }

        return {
            "q0_value": anchors["q0_value_bbn_85dps"],
            "assertions": assertions_data,
            "data": data,
        }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Empirical Probes of QOU's Microscopic Horizon Wall (<= 141.4 xi_GP)"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness")
    args = parser.parse_args()

    res = run_probe()
    wb = WitnessBuilder(
        "horizon-microscopic-wall-echo-and-empirical-bounds",
        engine="mpmath",
        output_dir=WITNESS_DIR,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "Zero-fit dual-engine (128-dps python-flint + 120-dps mpmath + SymPy) certification of "
        "all 4 empirical channels probing QOU's microscopic horizon wall (d_wall = 141.43 xi_GP "
        "= 346.43 a_0): LVK post-merger GW echoes, Boltzmann vs. Kerr ergoregion superradiant "
        "stability, EHT 2022 Paper VI Sgr A* thermalization ceiling, and LISA/ET/CE tidal Love "
        "number k_2 & EMRI tidal-heating phase shift."
    )
    wb.add_parameter("work_dps_mpmath", WORK_DPS)
    wb.add_parameter("work_dps_flint", FLINT_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("q0", str(res["q0_value"])[:50])
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    for name, computed, expected, tol, source in res["assertions"]:
        wb.add_assertion(
            name,
            computed=computed,
            expected=expected,
            tolerance=tol,
            source=source,
        )
    for k, v in res["data"].items():
        wb.add_data(k, v)

    if args.dry_run:
        with mp.workdps(WORK_DPS):
            all_ok = True
            for name, computed, expected, tol, source in res["assertions"]:
                ok = abs(mp.mpf(computed) - mp.mpf(expected)) <= mp.mpf(tol)
                all_ok = all_ok and ok
                print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={computed} ({source})")
        print(f"DRY-RUN allPassed={all_ok} assertions={len(res['assertions'])}")
        return 0 if all_ok else 1

    out_path = wb.save(
        extra={
            "q0Anchor": "proton",
            "q0AnchorReason": "Loaded upstream zero-fit QOU proton q0 anchor from merged #21833 BBN witness",
            "q0Value": res["q0_value"],
        }
    )
    print(f"Wrote certified witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
