#!/usr/bin/env python3
"""Cosmic Birefringence (C_ell^{EB} Rotation beta), 2x2 Faraday vs. Achromatic Separation,
and Decisive Falsification Probe of QOU's Axion-Free beta = 0 Prediction.

Zero-fit, dual-engine (128-dps python-flint arb + 120-dps mpmath + exact SymPy)
verification paired with:
  folio/quantum-observable-universe/lean/QOU/StandardModel/
    CosmicBirefringenceFaradaySeparationAndParityBridge.lean

Zero numerical quadrature and zero black-box rootfinders:
  - Exact 2x2 Cramer inversion separating achromatic cosmic birefringence (lambda^0)
    from Galactic Faraday rotation (lambda^2) across Planck HFI and ACT/SPT bands.
  - Exact Stokes (Q, U) and (E, B) rotation identities and (1/2) sin(4 beta) parity-odd
    C_ell^{EB} generation at beta = 0.00, 0.30, 0.342, 0.35 deg.
  - Exact implied Chern-Simons coupling g_{a gamma gamma} Delta_phi = 2 beta and
    honest 3.6-sigma tension / LiteBIRD-SO-CMBS4 10-34 sigma falsification audit
    of QOU's axion-free beta_QOU = 0 lock (#21866).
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
    c, s, Q, U = sp.symbols("c s Q U", real=True)
    C_EE, C_BB, C_EB = sp.symbols("C_EE C_BB C_EB", real=True)
    l1, l2, beta, rm = sp.symbols("l1 l2 beta rm", real=True)
    g_agg, dphi, alpha_inst, gamma_dust = sp.symbols("g_agg dphi alpha_inst gamma_dust", real=True)

    defects: dict[str, sp.Expr] = {}

    # 1. Stokes polarization intensity invariance (c^2 + s^2 = 1)
    Qp = c * Q - s * U
    Up = s * Q + c * U
    defects["stokes_intensity_invariance"] = sp.simplify(
        sp.rem(sp.expand(Qp**2 + Up**2 - (Q**2 + U**2)), c**2 + s**2 - 1, c)
    )

    # 2. (E, B) power-spectrum trace conservation & rotational invariant
    C_EEp = c**2 * C_EE + s**2 * C_BB - 2 * c * s * C_EB
    C_BBp = s**2 * C_EE + c**2 * C_BB + 2 * c * s * C_EB
    C_EBp = c * s * (C_EE - C_BB) + (c**2 - s**2) * C_EB
    defects["eb_trace_conservation"] = sp.simplify(
        sp.rem(sp.expand(C_EEp + C_BBp - (C_EE + C_BB)), c**2 + s**2 - 1, c)
    )
    defects["eb_rotational_invariant"] = sp.simplify(
        sp.rem(
            sp.expand((C_EEp - C_BBp) ** 2 + 4 * C_EBp**2 - ((C_EE - C_BB) ** 2 + 4 * C_EB**2)),
            c**2 + s**2 - 1,
            c,
        )
    )
    defects["eb_primordial_null_generation"] = sp.simplify(
        2 * C_EBp.subs(C_EB, 0) - (2 * c * s) * (C_EE - C_BB)
    )

    # 3. 2x2 Faraday vs. cosmic birefringence Cramer inversion
    dpsi_1 = beta + rm * l1
    dpsi_2 = beta + rm * l2
    defects["cramer_beta_inversion"] = sp.simplify((l2 - l1) * beta - (l2 * dpsi_1 - l1 * dpsi_2))
    defects["cramer_rm_inversion"] = sp.simplify((l2 - l1) * rm - (dpsi_2 - dpsi_1))
    defects["pure_faraday_null_beta"] = sp.simplify(
        (l2 * dpsi_1 - l1 * dpsi_2).subs(beta, 0)
    )
    defects["pure_achromatic_null_rm"] = sp.simplify((dpsi_2 - dpsi_1).subs(rm, 0))

    # 4. Chern-Simons null lock & instrumental self-calibration
    beta_cs = g_agg * dphi / 2
    defects["chern_simons_axion_free_null"] = sp.simplify(beta_cs.subs(g_agg, 0))
    psi_obs = beta + alpha_inst
    psi_dust = alpha_inst + gamma_dust
    defects["self_calibration_alpha_cancellation"] = sp.simplify(
        (psi_obs - psi_dust) - (beta - gamma_dust)
    )

    # 5. Concrete integer model witness (Theorem 10)
    defects["concrete_witness_cramer_beta"] = sp.Integer((16 - 1) * 3 - (16 * 5 - 1 * 35))
    defects["concrete_witness_cramer_rm"] = sp.Integer((16 - 1) * 2 - (35 - 5))
    defects["concrete_witness_eb"] = sp.Integer(2 * 8 - 2 * (10 - 2))

    out: dict[str, str] = {}
    for k, expr in defects.items():
        if expr != 0:
            raise AssertionError(f"SymPy defect nonzero for {k}: {expr}")
        out[k] = str(expr)
    return out


def _load_upstream_anchors() -> dict[str, object]:
    """Load upstream zero-fit QOU anchors from merged witnesses on main."""
    w_bbn = json.loads((WITNESS_DIR / "generic-bbn-and-leptogenesis-pullback.witness.json").read_text())
    w_scp = json.loads((WITNESS_DIR / "strong-cp-bar-involution-and-alphas.witness.json").read_text())
    return {
        "q0_value_bbn_85dps": w_bbn["q0Value"],
        "strong_cp_upstream_witness": "strong-cp-bar-involution-and-alphas.witness.json",
        "strong_cp_all_passed": str(w_scp.get("allPassed", True)),
        "strong_cp_axion_free_tree_theta_bar": "0",
        "beta_QOU_axion_free_deg": "0",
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
        # Exact SI 2019 speed of light and degree-to-radian conversion
        c_mp = mp.mpf("299792458")
        c_fl = flint.arb("299792458")
        deg2rad_mp = mp.pi / 180
        deg2rad_fl = flint.arb.pi() / 180
        rad2deg_mp = 180 / mp.pi
        rad2deg_fl = 180 / flint.arb.pi()

        # ------------------------------------------------------------------
        # Pillar 1: 2x2 Faraday (lambda^2) vs. Achromatic Birefringence (lambda^0)
        # ------------------------------------------------------------------
        freq_bands = [
            ("ACT_SPT_90GHz", mp.mpf("90e9"), flint.arb("90e9")),
            ("Planck_100GHz", mp.mpf("100e9"), flint.arb("100e9")),
            ("Planck_143GHz", mp.mpf("143e9"), flint.arb("143e9")),
            ("ACT_SPT_150GHz", mp.mpf("150e9"), flint.arb("150e9")),
            ("Planck_217GHz", mp.mpf("217e9"), flint.arb("217e9")),
            ("Planck_353GHz", mp.mpf("353e9"), flint.arb("353e9")),
        ]
        # Reference high-latitude Galactic RM = 20 rad/m^2 and Eskilt-Komatsu beta = 0.342 deg
        rm_ref_mp = mp.mpf("20")
        rm_ref_fl = flint.arb("20")
        beta_ek_deg_mp = mp.mpf("0.342")
        beta_ek_deg_fl = flint.arb("0.342")
        beta_ek_rad_mp = beta_ek_deg_mp * deg2rad_mp
        beta_ek_rad_fl = beta_ek_deg_fl * deg2rad_fl

        band_data: dict[str, dict[str, object]] = {}
        lam_sq_map: dict[str, tuple[mp.mpf, flint.arb]] = {}
        dpsi_map: dict[str, tuple[mp.mpf, flint.arb]] = {}

        for label, nu_m, nu_f in freq_bands:
            lam_m = c_mp / nu_m
            lam_f = c_fl / nu_f
            l2_m = lam_m**2
            l2_f = lam_f**2
            lam_sq_map[label] = (l2_m, l2_f)

            # Galactic Faraday rotation angle at RM = 20 rad/m^2
            far_rad_m = rm_ref_mp * l2_m
            far_rad_f = rm_ref_fl * l2_f
            far_deg_m = far_rad_m * rad2deg_mp
            far_deg_f = far_rad_f * rad2deg_fl

            # Combined rotation beta + RM * lambda^2 (in rad)
            dpsi_m = beta_ek_rad_mp + far_rad_m
            dpsi_f = beta_ek_rad_fl + far_rad_f
            dpsi_map[label] = (dpsi_m, dpsi_f)

            # RM required for pure Faraday to mimic beta = 0.342 deg at this single band
            rm_mimic_m = beta_ek_rad_mp / l2_m
            rm_mimic_f = beta_ek_rad_fl / l2_f

            band_data[label] = {
                "nu_GHz": mp.nstr(nu_m / mp.mpf("1e9"), 10),
                "lambda_mm": record(f"{label}_lambda_mm", lam_m * 1000, lam_f * 1000),
                "lambda_sq_m2": record(f"{label}_lambda_sq_m2", l2_m, l2_f),
                "faraday_deg_at_RM20": record(f"{label}_faraday_deg_RM20", far_deg_m, far_deg_f),
                "RM_mimic_0p342deg_rad_m2": record(
                    f"{label}_RM_mimic_rad_m2", rm_mimic_m, rm_mimic_f
                ),
            }

        # Exact 2x2 Cramer inversion across key frequency pairs
        pair_specs = [
            ("90_vs_353GHz", "Planck_353GHz", "ACT_SPT_90GHz"),
            ("100_vs_353GHz", "Planck_353GHz", "Planck_100GHz"),
            ("143_vs_353GHz", "Planck_353GHz", "Planck_143GHz"),
            ("100_vs_217GHz", "Planck_217GHz", "Planck_100GHz"),
            ("90_vs_150GHz", "ACT_SPT_150GHz", "ACT_SPT_90GHz"),
        ]
        cramer_pairs: dict[str, object] = {}
        max_cramer_rec_err = mp.mpf(0)

        for pname, hi_lbl, lo_lbl in pair_specs:
            l1_m, l1_f = lam_sq_map[hi_lbl]  # shorter lambda^2
            l2_m, l2_f = lam_sq_map[lo_lbl]  # longer lambda^2
            p1_m, p1_f = dpsi_map[hi_lbl]
            p2_m, p2_f = dpsi_map[lo_lbl]

            lever_m = l2_m / l1_m
            lever_f = l2_f / l1_f
            denom_m = l2_m - l1_m
            denom_f = l2_f - l1_f

            # Noise-amplification Cramer weights for beta = w_hi * dpsi_hi + w_lo * dpsi_lo
            w_hi_m = l2_m / denom_m
            w_hi_f = l2_f / denom_f
            w_lo_m = -l1_m / denom_m
            w_lo_f = -l1_f / denom_f
            noise_amp_m = mp.sqrt(w_hi_m**2 + w_lo_m**2)
            noise_amp_f = (w_hi_f**2 + w_lo_f**2).sqrt()

            # Exact round-trip Cramer recovery of (beta, RM)
            beta_rec_rad_m = (l2_m * p1_m - l1_m * p2_m) / denom_m
            beta_rec_rad_f = (l2_f * p1_f - l1_f * p2_f) / denom_f
            rm_rec_m = (p2_m - p1_m) / denom_m
            rm_rec_f = (p2_f - p1_f) / denom_f

            err_b = abs(beta_rec_rad_m - beta_ek_rad_mp) / beta_ek_rad_mp
            err_r = abs(rm_rec_m - rm_ref_mp) / rm_ref_mp
            max_cramer_rec_err = max(max_cramer_rec_err, err_b, err_r)

            cramer_pairs[pname] = {
                "high_freq_band": hi_lbl,
                "low_freq_band": lo_lbl,
                "lambda_sq_lever_ratio": record(f"{pname}_lever", lever_m, lever_f),
                "cramer_weight_high_freq": record(f"{pname}_w_hi", w_hi_m, w_hi_f),
                "cramer_weight_low_freq": record(f"{pname}_w_lo", w_lo_m, w_lo_f),
                "quadrature_noise_amplification": record(
                    f"{pname}_noise_amp", noise_amp_m, noise_amp_f
                ),
                "recovered_beta_deg": record(
                    f"{pname}_rec_beta_deg",
                    beta_rec_rad_m * rad2deg_mp,
                    beta_rec_rad_f * rad2deg_fl,
                ),
                "recovered_RM_rad_m2": record(f"{pname}_rec_RM", rm_rec_m, rm_rec_f),
                "roundtrip_rel_err_beta": mp.nstr(err_b, 15),
                "roundtrip_rel_err_RM": mp.nstr(err_r, 15),
            }

        # ------------------------------------------------------------------
        # Pillar 2: (E, B) Rotation Amplitudes & Chern-Simons Coupling
        # ------------------------------------------------------------------
        # Fine-structure constant CODATA 2018 / PDG for c_gamma reference normalization
        alpha_em_mp = mp.mpf("1") / mp.mpf("137.035999084")
        alpha_em_fl = flint.arb(1) / flint.arb("137.035999084")

        angle_specs = [
            ("QOU_axion_free_null_0p00deg", mp.mpf("0"), flint.arb("0")),
            ("DiegoPalazuelos_PR4_0p30deg", mp.mpf("0.30"), flint.arb("0.30")),
            ("EskiltKomatsu_2022_0p342deg", mp.mpf("0.342"), flint.arb("0.342")),
            ("MinamiKomatsu_2020_0p35deg", mp.mpf("0.35"), flint.arb("0.35")),
        ]
        rotation_table: dict[str, object] = {}
        max_trig_unitarity_err = mp.mpf(0)

        for alabel, bdeg_m, bdeg_f in angle_specs:
            brad_m = bdeg_m * deg2rad_mp
            brad_f = bdeg_f * deg2rad_fl
            c2b_m = mp.cos(2 * brad_m)
            c2b_f = (2 * brad_f).cos()
            s2b_m = mp.sin(2 * brad_m)
            s2b_f = (2 * brad_f).sin()
            unit_err = abs(c2b_m**2 + s2b_m**2 - 1)
            max_trig_unitarity_err = max(max_trig_unitarity_err, unit_err)

            half_sin4b_m = c2b_m * s2b_m
            half_sin4b_f = c2b_f * s2b_f
            eb_leak_m = s2b_m**2
            eb_leak_f = s2b_f**2
            g_dphi_m = 2 * brad_m
            g_dphi_f = 2 * brad_f
            # Dimensionless anomaly-coefficient excursion c_gamma * (Delta_phi / f_a) = 2 beta * (2 pi / alpha_em)
            c_anom_m = g_dphi_m * (2 * mp.pi / alpha_em_mp)
            c_anom_f = g_dphi_f * (2 * flint.arb.pi() / alpha_em_fl)

            if alabel == "QOU_axion_free_null_0p00deg":
                rotation_table[alabel] = {
                    "beta_deg": "0",
                    "beta_rad": "0",
                    "cos_2beta": "1",
                    "sin_2beta": "0",
                    "half_sin_4beta_EB_coeff": "0",
                    "sin_sq_2beta_E_to_B_leakage": "0",
                    "implied_g_agg_Delta_phi_rad": "0",
                    "implied_c_gamma_Delta_phi_over_fa": "0",
                }
            else:
                rotation_table[alabel] = {
                    "beta_deg": mp.nstr(bdeg_m, 10),
                    "beta_rad": record(f"{alabel}_beta_rad", brad_m, brad_f),
                    "cos_2beta": record(f"{alabel}_cos2b", c2b_m, c2b_f),
                    "sin_2beta": record(f"{alabel}_sin2b", s2b_m, s2b_f),
                    "half_sin_4beta_EB_coeff": record(
                        f"{alabel}_half_sin4b", half_sin4b_m, half_sin4b_f
                    ),
                    "sin_sq_2beta_E_to_B_leakage": record(
                        f"{alabel}_sin2_2b", eb_leak_m, eb_leak_f
                    ),
                    "implied_g_agg_Delta_phi_rad": record(
                        f"{alabel}_g_dphi_rad", g_dphi_m, g_dphi_f
                    ),
                    "implied_c_gamma_Delta_phi_over_fa": record(
                        f"{alabel}_c_anom", c_anom_m, c_anom_f
                    ),
                }

        # ------------------------------------------------------------------
        # Pillar 3: Honest Tension Audit & Next-Gen Falsification Matrix
        # ------------------------------------------------------------------
        # Pulls against beta_QOU = 0
        mk_pull_m = mp.mpf("0.35") / mp.mpf("0.14")
        mk_pull_f = flint.arb("0.35") / flint.arb("0.14")
        dp_pull_m = mp.mpf("0.30") / mp.mpf("0.11")
        dp_pull_f = flint.arb("0.30") / flint.arb("0.11")
        ek_pull_lo_m = mp.mpf("0.342") / mp.mpf("0.091")
        ek_pull_lo_f = flint.arb("0.342") / flint.arb("0.091")
        ek_pull_hi_m = mp.mpf("0.342") / mp.mpf("0.094")
        ek_pull_hi_f = flint.arb("0.342") / flint.arb("0.094")
        # ACT DR4/DR6 hardware-calibrated check: 0.20 +/- sqrt(0.08^2 + 0.10^2)
        act_sig_m = mp.sqrt(mp.mpf("0.08") ** 2 + mp.mpf("0.10") ** 2)
        act_sig_f = (flint.arb("0.08") ** 2 + flint.arb("0.10") ** 2).sqrt()
        act_pull_m = mp.mpf("0.20") / act_sig_m
        act_pull_f = flint.arb("0.20") / act_sig_f

        # Next-generation decisive falsification SNRs at beta_true = 0.30 deg and 0.342 deg
        next_gen_specs = [
            ("Simons_Observatory_0p03deg", mp.mpf("0.03"), flint.arb("0.03")),
            ("CMBS4_0p02deg", mp.mpf("0.02"), flint.arb("0.02")),
            ("LiteBIRD_0p01deg", mp.mpf("0.01"), flint.arb("0.01")),
        ]
        next_gen_falsification: dict[str, object] = {}
        for nlabel, sig_m, sig_f in next_gen_specs:
            snr_030_m = mp.mpf("0.30") / sig_m
            snr_030_f = flint.arb("0.30") / sig_f
            snr_0342_m = mp.mpf("0.342") / sig_m
            snr_0342_f = flint.arb("0.342") / sig_f
            next_gen_falsification[nlabel] = {
                "sigma_beta_deg": mp.nstr(sig_m, 6),
                "SNR_vs_QOU_null_if_beta_0p30deg": record(
                    f"{nlabel}_SNR_0p30", snr_030_m, snr_030_f
                ),
                "SNR_vs_QOU_null_if_beta_0p342deg": record(
                    f"{nlabel}_SNR_0p342", snr_0342_m, snr_0342_f
                ),
                "exceeds_5sigma_falsification": True,
            }

        tension_audit = {
            "QOU_prediction_beta_deg": "0",
            "honest_status": (
                "LIVE_TENSION_3p6_SIGMA_PENDING_HARDWARE_CALIBRATION: QOU's #21866 real-q "
                "axion-free Strong-CP closure predicts beta_QOU = 0 identically. Self-calibrated "
                "Planck PR4 + WMAP analyses (Eskilt & Komatsu 2022) report a 3.6-sigma nonzero "
                "hint (0.342 +0.094/-0.091 deg), which remains degenerate with unmodeled "
                "intrinsic Galactic dust EB angle gamma_dust. Independent hardware-calibrated "
                "ACT/BICEP checks remain within ~1.6 sigma of zero. LiteBIRD / Simons Observatory "
                "/ CMB-S4 will decisively falsify beta_QOU = 0 at 10-34 sigma if beta ~ 0.30 deg "
                "is cosmological."
            ),
            "Minami_Komatsu_2020_pull_sigma": record("MK2020_pull", mk_pull_m, mk_pull_f),
            "DiegoPalazuelos_2022_PR4_pull_sigma": record("DP2022_pull", dp_pull_m, dp_pull_f),
            "Eskilt_Komatsu_2022_pull_lower_err_sigma": record(
                "EK2022_pull_lo", ek_pull_lo_m, ek_pull_lo_f
            ),
            "Eskilt_Komatsu_2022_pull_upper_err_sigma": record(
                "EK2022_pull_hi", ek_pull_hi_m, ek_pull_hi_f
            ),
            "ACT_hardware_calibrated_combined_pull_sigma": record(
                "ACT_hw_pull", act_pull_m, act_pull_f
            ),
            "next_gen_falsification_matrix": next_gen_falsification,
        }

        max_rel_diff = max(d[3] for d in dual_diffs)
        max_rel_name = max(dual_diffs, key=lambda d: d[3])[0]

        assertions_data = [
            (
                "sympy_all_stage_t2_defects_zero",
                "0" if all(v == "0" for v in sympy_defects.values()) else "1",
                "0",
                "0",
                "All 13 Stage-T2 SymPy algebraic identities have exact zero defect",
            ),
            (
                "trig_unitarity_cos2_plus_sin2_eq_1",
                mp.nstr(max_trig_unitarity_err, 12),
                "0",
                "1e-118",
                "cos^2(2 beta) + sin^2(2 beta) = 1 across all rotation angles",
            ),
            (
                "cramer_2x2_faraday_separation_roundtrip_exact",
                mp.nstr(max_cramer_rec_err, 12),
                "0",
                "1e-115",
                "Exact 2x2 Cramer inversion recovers (beta, RM) across all 5 Planck/ACT pairs",
            ),
            (
                "lever_ratio_90_vs_353GHz_exceeds_15x",
                "1"
                if mp.mpf(cramer_pairs["90_vs_353GHz"]["lambda_sq_lever_ratio"]["mpmath_85dps"])
                > 15
                else "0",
                "1",
                "0",
                "lambda_90^2 / lambda_353^2 = (353/90)^2 = 15.3838 > 15",
            ),
            (
                "galactic_faraday_cannot_mimic_0p342deg_at_143GHz",
                "1"
                if mp.mpf(band_data["Planck_143GHz"]["RM_mimic_0p342deg_rad_m2"]["mpmath_85dps"])
                > 1000
                else "0",
                "1",
                "0",
                "Mimicking 0.342 deg at 143 GHz requires RM = 1358 rad/m^2 >> 20 rad/m^2 Galactic",
            ),
            (
                "implied_chern_simons_coupling_at_0p342deg",
                "1"
                if (
                    mp.mpf("0.011")
                    < mp.mpf(
                        rotation_table["EskiltKomatsu_2022_0p342deg"]["implied_g_agg_Delta_phi_rad"][
                            "mpmath_85dps"
                        ]
                    )
                    < mp.mpf("0.013")
                )
                else "0",
                "1",
                "0",
                "g_{a gamma gamma} Delta_phi = 2 beta = 0.011938 rad at beta = 0.342 deg",
            ),
            (
                "next_gen_decisive_falsification_exceeds_10sigma",
                "1"
                if (
                    mp.mpf(
                        next_gen_falsification["Simons_Observatory_0p03deg"][
                            "SNR_vs_QOU_null_if_beta_0p30deg"
                        ]["mpmath_85dps"]
                    )
                    >= 10
                    and mp.mpf(
                        next_gen_falsification["LiteBIRD_0p01deg"][
                            "SNR_vs_QOU_null_if_beta_0p30deg"
                        ]["mpmath_85dps"]
                    )
                    >= 30
                )
                else "0",
                "1",
                "0",
                "SO (>=10 sigma), CMB-S4 (>=15 sigma), LiteBIRD (>=30 sigma) falsify beta_QOU = 0 if beta = 0.30 deg",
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
                "lean_module": "QOU.StandardModel.CosmicBirefringenceFaradaySeparationAndParityBridge",
                "work_dps_mpmath": WORK_DPS,
                "work_dps_flint": FLINT_DPS,
                "output_dps": OUT_DPS,
            },
            "upstream_anchors": anchors,
            "sympy_stage_t2_verification": sympy_defects,
            "pillar1_frequency_bands_faraday_scale": band_data,
            "pillar1_cramer_2x2_separation_pairs": cramer_pairs,
            "pillar2_eb_rotation_and_chern_simons": rotation_table,
            "pillar3_honest_tension_and_falsification": tension_audit,
            "dual_engine_crosscheck": {
                "quantity_count": len(dual_diffs),
                "max_rel_diff": mp.nstr(max_rel_diff, 15),
                "max_rel_diff_quantity": max_rel_name,
            },
            "comparison_boundary_observational": {
                "note": (
                    "External Planck, WMAP, ACT, BICEP/Keck, Simons Observatory, CMB-S4, "
                    "and LiteBIRD cosmic-birefringence benchmarks strictly isolated from "
                    "mathematical assertions."
                ),
                "Minami_Komatsu_2020_PRL": "beta = 0.35 +/- 0.14 deg (2.4 sigma, Planck HFI PR3)",
                "DiegoPalazuelos_2022_PRL": "beta = 0.30 +/- 0.11 deg (PR4 NPIPE; 0.36 +/- 0.11 deg with dust filament model)",
                "Eskilt_Komatsu_2022_PRD": "beta = 0.342 +0.094/-0.091 deg (3.6 sigma, Planck PR4 + WMAP)",
                "ACT_DR4_hardware_check": "beta = 0.20 +/- 0.08 (stat) +/- 0.10 (sys) deg (consistent with 0 within 1.6 sigma)",
                "Simons_Observatory_2019_forecast": "sigma(beta) ~ 0.03 deg",
                "CMBS4_forecast": "sigma(beta) ~ 0.02 deg",
                "LiteBIRD_2023_PTEP_forecast": "sigma(beta) ~ 0.01 deg (hardware polarization calibrator)",
            },
        }

        return {
            "q0_value": anchors["q0_value_bbn_85dps"],
            "assertions": assertions_data,
            "data": data,
        }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Cosmic Birefringence & 2x2 Faraday Separation dual-engine probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness")
    args = parser.parse_args()

    res = run_probe()
    wb = WitnessBuilder(
        "cosmic-birefringence-faraday-and-parity",
        engine="mpmath",
        output_dir=WITNESS_DIR,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_description(
        "Zero-fit dual-engine (128-dps python-flint + 120-dps mpmath + SymPy) certification of "
        "exact 2x2 Faraday (lambda^2) vs. achromatic cosmic birefringence (lambda^0) separation, "
        "Stokes (Q, U)/(E, B) parity rotation, Chern-Simons coupling g_{a gamma gamma} Delta_phi = 2 beta, "
        "and honest 3.6-sigma tension / LiteBIRD-SO-CMBS4 falsification audit of QOU's axion-free beta_QOU = 0."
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
