#!/usr/bin/env python3
"""95-dps Zero-Fit Differential-q Redshift & Gabriel's-Horn Throat Probe (`qou-lr2s`, `LRD-1`..`LRD-5`).

Companion to Stage-`T2` Lean module `folio/quantum-observable-universe/lean/QOU/Observations/GabrielsHornDifferentialRedshift.lean`
and pre-registration `computations/cosmology/PREREGISTRATION_jwst_lrd_q_throat.md`.

STRICT ANTI-FIT & EPISTEMIC POSTURE (`NO FITTING, EXCEPT CAL-1/2/3`, `selected = "none"`):
- Zero fitted parameters and zero fitted per-galaxy `Delta q`.
- Evaluates at `set_compute_dps(100)` (`>= 95` output dps, `0 float64`) anchored at `q_0 = q_at(105)`
  (`q0Anchor = "proton"`, with `q_muon_at(105)` recorded alongside for cross-anchor transparency).
- Reports Bring-Schwinger `alpha_EM(q)` logarithmic elasticities `LRD-OI-02` across all three
  zero-parameter arms (`Form A`, `Form B`, `Form C`) with `selected = "none"` (`qou-aemx`).
"""
from __future__ import annotations

import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "100")
os.environ.setdefault("QOU_OUTPUT_DPS", "95")
os.environ.setdefault("QOU_PRECISION_GUARD", "5")

_ROOT = Path(__file__).resolve().parent.parent.parent
for _p in (
    str(_ROOT / "computations"),
    str(_ROOT / "computations" / "substrate"),
    str(_ROOT / "tools" / "qou-substrate" / "python"),
):
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: F401, E402
from _precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(100)

import mpmath as mp  # noqa: E402
from mpmath import exp, fabs, log, mpf, polylog, sqrt, zeta  # noqa: E402

from q_parameter import q_at, q_muon_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

OUT_DPS = 95
WORK_DPS = 115
C_LIGHT_KMS = mpf("299792.458")
THERMAL_REF_FWHM_KMS = mpf("100")


def _f95(val: mpf) -> str:
    return fmt(val, dps=OUT_DPS)


def _qbal(n: int, qv: mpf) -> mpf:
    """Balanced quantum integer `[n]_q = (q^n - q^-n) / (q - q^-1)`."""
    return (qv ** n - qv ** (-n)) / (qv - mpf(1) / qv)


def _dln_qbal(n: int, qv: mpf) -> mpf:
    """Exact logarithmic Euler derivative `D_ln([n]_q) = q * d/dq([n]_q)`."""
    h = qv - mpf(1) / qv
    d = qv + mpf(1) / qv
    num_der = mpf(n) * (qv ** n + qv ** (-n))
    qn = _qbal(n, qv)
    return (num_der - qn * d) / h


def _solve_cubic_newton(c3: mpf, h_norm: mpf, t_em: mpf) -> mpf:
    """Solve `c3 * a^3 + h_norm * a^2 + t_em * a - 1 = 0` for `a > 0` via pure-mpmath Newton steps."""
    tol = mpf(10) ** (-(mp.mp.dps - 5))
    a = mpf(1) / t_em
    for _ in range(24):
        p_val = ((c3 * a + h_norm) * a + t_em) * a - mpf(1)
        dp_val = (mpf(3) * c3 * a + mpf(2) * h_norm) * a + t_em
        step = p_val / dp_val
        a = a - step
        if fabs(step) < tol:
            break
    return a


def _alpha_em_arms(qv: mpf) -> dict[str, mpf]:
    """Evaluate zero-parameter Bring-Schwinger `alpha_EM(q)` across Forms A, B, and C."""
    with mp.workdps(max(mp.mp.dps, WORK_DPS)):
        pi = mp.pi
        h_q = qv - mpf(1) / qv
        t_em = qv * _qbal(9, qv) * _qbal(10, qv) + mpf(2) / (mpf(3) * pi)
        h_norm = _qbal(2, qv) / (mpf(8) * pi)

        # Form A: quadratic H * a^2 + T_EM * a - 1 = 0
        a_a = (-t_em + sqrt(t_em * t_em + mpf(4) * h_norm)) / (mpf(2) * h_norm)

        # Form B: derived 4-topology EmFermionLoop cubic (-H * h_q^2) * a^3 + H * a^2 + T_EM * a - 1 = 0
        c3_b = -h_norm * (h_q ** 2)
        a_b = _solve_cubic_newton(c3_b, h_norm, t_em)

        # Form C: conditional two-loop Bloch-B_3(C) trilogarithm defect c2 = H * (zeta(3) - Li_3(q^-2)) / (8*pi)
        delta_b3 = zeta(3) - polylog(3, qv ** (-2))
        c2_c = h_norm * delta_b3 / (mpf(8) * pi)
        c3_c = c2_c - h_norm * (h_q ** 2)
        a_c = _solve_cubic_newton(c3_c, h_norm, t_em)

        return {
            "Form_A": a_a,
            "Form_B": a_b,
            "Form_C": a_c,
        }


def _alpha_em_analytic_elasticities(qv: mpf) -> dict[str, dict[str, mpf]]:
    """Closed-form implicit logarithmic Euler elasticities `kappa_alpha = D_ln(alpha) / alpha`
    for Bring-Schwinger Forms A, B, and C, cross-checked against numerical `mp.diff`."""
    with mp.workdps(WORK_DPS):
        pi = mp.pi
        h_q = qv - mpf(1) / qv
        d_q = qv + mpf(1) / qv
        q9 = _qbal(9, qv)
        q10 = _qbal(10, qv)
        q2 = _qbal(2, qv)
        dln_q9 = _dln_qbal(9, qv)
        dln_q10 = _dln_qbal(10, qv)
        dln_q2 = _dln_qbal(2, qv)

        t_tree = qv * q9 * q10
        dln_t_tree = t_tree + qv * dln_q9 * q10 + qv * q9 * dln_q10
        t_em = t_tree + mpf(2) / (mpf(3) * pi)
        dln_t_em = dln_t_tree

        h_norm = q2 / (mpf(8) * pi)
        dln_h_norm = dln_q2 / (mpf(8) * pi)

        # D_ln(h_q^2) = 2 * h_q * D_ln(h_q) = 2 * h_q * d_q
        dln_hq_sq = mpf(2) * h_q * d_q

        # D_ln(zeta(3) - Li_3(q^-2)) = +2 * Li_2(q^-2) since D_ln(Li_3(q^-2)) = -2 * Li_2(q^-2)
        delta_b3 = zeta(3) - polylog(3, qv ** (-2))
        dln_delta_b3 = mpf(2) * polylog(2, qv ** (-2))

        arms = _alpha_em_arms(qv)

        # For P(a, q) = c3(q)*a^3 + H(q)*a^2 + T(q)*a - 1 = 0:
        # D_ln(a) = -(D_ln(c3)*a^3 + D_ln(H)*a^2 + D_ln(T)*a) / (3*c3*a^2 + 2*H*a + T)
        c3_map = {
            "Form_A": (mpf(0), mpf(0)),
            "Form_B": (
                -h_norm * (h_q ** 2),
                -(dln_h_norm * (h_q ** 2) + h_norm * dln_hq_sq),
            ),
            "Form_C": (
                h_norm * delta_b3 / (mpf(8) * pi) - h_norm * (h_q ** 2),
                (dln_h_norm * delta_b3 + h_norm * dln_delta_b3) / (mpf(8) * pi)
                - (dln_h_norm * (h_q ** 2) + h_norm * dln_hq_sq),
            ),
        }

        lq0 = log(qv)
        out: dict[str, dict[str, mpf]] = {}
        for arm_key in ("Form_A", "Form_B", "Form_C"):
            a_val = arms[arm_key]
            c3_val, dln_c3 = c3_map[arm_key]
            d_p_dlnq = ((dln_c3 * a_val + dln_h_norm) * a_val + dln_t_em) * a_val
            d_p_da = (mpf(3) * c3_val * a_val + mpf(2) * h_norm) * a_val + t_em
            dln_a = -d_p_dlnq / d_p_da
            kappa_analytic = dln_a / a_val

            kappa_numeric = mp.diff(
                lambda lq, k=arm_key: log(_alpha_em_arms(exp(lq))[k]),
                lq0,
            )
            out[arm_key] = {
                "alpha": a_val,
                "alpha_inv": mpf(1) / a_val,
                "kappa_alpha_analytic": kappa_analytic,
                "kappa_alpha_numeric": kappa_numeric,
                "analytic_vs_numeric_abs_diff": fabs(kappa_analytic - kappa_numeric),
                "kappa_rydberg_2_kappa_alpha": mpf(2) * kappa_analytic,
            }
        return out


def evaluate_pin(pin_name: str, q0: mpf) -> dict:
    """Evaluate all LRD-1..LRD-5 differential-q observables at a given substrate pin `q0`."""
    with mp.workdps(WORK_DPS):
        h0 = q0 - mpf(1) / q0
        d0 = q0 + mpf(1) / q0
        hbar0 = mpf(1) - mpf(1) / q0

        kappa_hecke = d0 / h0
        kappa_reeb = mpf(1) / (q0 - mpf(1))
        lever_margin_cleared = mpf(2) * d0 - mpf(19) * h0

        arms_info = _alpha_em_analytic_elasticities(q0)

        arms_payload = {}
        slope_ratios = {}
        for arm_key, info in arms_info.items():
            kap_a = info["kappa_alpha_analytic"]
            kap_ryd = info["kappa_rydberg_2_kappa_alpha"]
            diff_lever = kappa_hecke - kap_ryd
            ratio_hecke_balmer = kappa_hecke / kap_ryd
            ratio_reeb_balmer = kappa_reeb / kap_ryd
            arms_payload[arm_key] = {
                "alpha_em": _f95(info["alpha"]),
                "alpha_em_inv": _f95(info["alpha_inv"]),
                "kappa_alpha": _f95(kap_a),
                "kappa_alpha_numeric_crosscheck": _f95(info["kappa_alpha_numeric"]),
                "analytic_vs_numeric_abs_diff": _f95(info["analytic_vs_numeric_abs_diff"]),
                "kappa_rydberg": _f95(kap_ryd),
                "differential_lever_arm_hecke_minus_rydberg": _f95(diff_lever),
                "differential_lever_arm_reeb_minus_rydberg": _f95(kappa_reeb - kap_ryd),
            }
            slope_ratios[arm_key] = {
                "dz_hecke_over_dz_balmer_linear_limit": _f95(ratio_hecke_balmer),
                "dz_reeb_over_dz_balmer_linear_limit": _f95(ratio_reeb_balmer),
            }

        spin_orbit_ladder = {}
        kap_ryd_c = arms_info["Form_C"]["kappa_rydberg_2_kappa_alpha"]
        for ell in (0, 1, 2, 3):
            k_twist = mpf(2 * ell + 1)
            spin_orbit_ladder[f"ell_{ell}"] = {
                "ell": ell,
                "kappa_ribbon_twist_2ell_plus_1": str(2 * ell + 1),
                "differential_lever_vs_rydberg_form_c": _f95(k_twist - kap_ryd_c),
                "dz_twist_over_dz_balmer_form_c": _f95(k_twist / kap_ryd_c),
            }

        # Pre-registered non-fitted diagnostic excursion grid Delta q / q_0
        grid_labels = ("1e-4", "5e-4", "7.3e-4", "1e-3")
        excursion_grid = {}
        ln2 = log(mpf(2))
        ln10 = log(mpf(10))
        for u_str in grid_labels:
            u = mpf(u_str)
            qt = q0 * (mpf(1) + u)
            ht = qt - mpf(1) / qt
            hbart = mpf(1) - mpf(1) / qt
            dz_hecke = h0 / ht - mpf(1)
            arms_t = _alpha_em_arms(qt)

            # Tsallis / Jackson q-Gaussian Gabriel's-horn profile inflation (entropic excess q_T - 1 = hbar_q(q_throat))
            fwhm_qgauss_over_gauss = sqrt(((mpf(2) ** hbart) - mpf(1)) / (hbart * ln2))
            fw10m_qgauss_over_gauss = sqrt(((mpf(10) ** hbart) - mpf(1)) / (hbart * ln10))
            wing_kurtosis_excess = (fw10m_qgauss_over_gauss / fwhm_qgauss_over_gauss)

            per_arm_shifts = {}
            for arm_key in ("Form_A", "Form_B", "Form_C"):
                a0 = arms_info[arm_key]["alpha"]
                at = arms_t[arm_key]
                # Rydberg photon energy scales as alpha_EM(q)^2 => 1 + dz_Balmer = E(q_0) / E(q_throat) = (a0 / at)^2
                dz_balmer = (a0 / at) ** 2 - mpf(1)
                dv_balmer_kms = C_LIGHT_KMS * dz_balmer
                throat_fwhm_inflation_vs_100kms = sqrt(
                    mpf(1) + (dv_balmer_kms / THERMAL_REF_FWHM_KMS) ** 2
                )
                per_arm_shifts[arm_key] = {
                    "delta_z_balmer": _f95(dz_balmer),
                    "apparent_velocity_width_kms": _f95(dv_balmer_kms),
                    "nonlinear_ratio_dz_hecke_over_dz_balmer": _f95(dz_hecke / dz_balmer),
                    "throat_fwhm_inflation_over_100kms_core": _f95(throat_fwhm_inflation_vs_100kms),
                }

            excursion_grid[u_str] = {
                "delta_q_over_q0": u_str,
                "q_throat": _f95(qt),
                "delta_z_hecke": _f95(dz_hecke),
                "apparent_hecke_velocity_shift_kms": _f95(C_LIGHT_KMS * dz_hecke),
                "q_gaussian_fwhm_inflation_factor": _f95(fwhm_qgauss_over_gauss),
                "q_gaussian_fw10m_wing_inflation_factor": _f95(fw10m_qgauss_over_gauss),
                "q_gaussian_wing_to_core_inflation_ratio": _f95(wing_kurtosis_excess),
                "arms": per_arm_shifts,
            }

        # Phase-1 outer-rim VLT/Keck narrow absorption-line guard (Delta q / q_0 <= 1e-6 => |Delta alpha / alpha| < 1e-5)
        u_rim = mpf("1e-6")
        q_rim = q0 * (mpf(1) + u_rim)
        arms_rim = _alpha_em_arms(q_rim)
        vlt_keck_guard = {}
        for arm_key in ("Form_A", "Form_B", "Form_C"):
            a0 = arms_info[arm_key]["alpha"]
            ar = arms_rim[arm_key]
            rel_da = fabs(ar - a0) / a0
            vlt_keck_guard[arm_key] = {
                "abs_delta_alpha_over_alpha_at_1e_minus_6": _f95(rel_da),
                "satisfies_vlt_keck_1e_minus_5_bound": bool(rel_da < mpf("1e-5")),
            }

        kap_vals = [arms_info[k]["kappa_alpha_analytic"] for k in ("Form_A", "Form_B", "Form_C")]
        cross_arm_spread = max(kap_vals) - min(kap_vals)

        return {
            "pin": pin_name,
            "q0": _f95(q0),
            "h_q0": _f95(h0),
            "d_q0": _f95(d0),
            "hbar_q0": _f95(hbar0),
            "skein_discriminant_d2_minus_h2": _f95(d0 * d0 - h0 * h0),
            "hecke_lever_cleared_margin_2d_minus_19h": _f95(lever_margin_cleared),
            "kappa_hecke_d_over_h": _f95(kappa_hecke),
            "kappa_reeb_1_over_q_minus_1": _f95(kappa_reeb),
            "selected_alpha_em_arm": "none",
            "alpha_em_arms": arms_payload,
            "kappa_alpha_cross_arm_max_spread": _f95(cross_arm_spread),
            "delta_q_eliminated_linear_slope_ratios": slope_ratios,
            "spin_orbit_ribbon_twist_ladder": spin_orbit_ladder,
            "diagnostic_throat_excursion_grid": excursion_grid,
            "phase1_outer_rim_vlt_keck_guard": vlt_keck_guard,
            "_raw": {
                "arms_info": arms_info,
                "kappa_hecke": kappa_hecke,
                "kappa_reeb": kappa_reeb,
                "lever_margin_cleared": lever_margin_cleared,
                "cross_arm_spread": cross_arm_spread,
                "vlt_keck_max_rel_da": max(
                    fabs(arms_rim[k] - arms_info[k]["alpha"]) / arms_info[k]["alpha"]
                    for k in ("Form_A", "Form_B", "Form_C")
                ),
                "d2_minus_h2": d0 * d0 - h0 * h0,
            },
        }


def main() -> int:
    q_proton = q_at(105)
    q_muon = q_muon_at(105)

    proton_eval = evaluate_pin("proton", q_proton)
    muon_eval = evaluate_pin("muon", q_muon)

    raw_p = proton_eval.pop("_raw")
    muon_eval.pop("_raw")

    arms_p = raw_p["arms_info"]
    max_deriv_diff = max(
        arms_p[k]["analytic_vs_numeric_abs_diff"] for k in ("Form_A", "Form_B", "Form_C")
    )
    all_kap_negative = all(
        arms_p[k]["kappa_alpha_analytic"] < mpf(0) for k in ("Form_A", "Form_B", "Form_C")
    )
    hecke_gt_nine_half = bool(raw_p["lever_margin_cleared"] > mpf(0))
    vlt_keck_ok = bool(raw_p["vlt_keck_max_rel_da"] < mpf("1e-5"))
    cross_arm_stable = bool(raw_p["cross_arm_spread"] < mpf("1e-8"))

    # Verify positive bulk Balmer redshift and opposite-sign Hecke shift across the diagnostic grid
    grid_p = proton_eval["diagnostic_throat_excursion_grid"]
    balmer_positive_all = all(
        mpf(grid_p[u]["arms"][k]["delta_z_balmer"]) > mpf(0)
        for u in ("1e-4", "5e-4", "7.3e-4", "1e-3")
        for k in ("Form_A", "Form_B", "Form_C")
    )
    hecke_negative_all = all(
        mpf(grid_p[u]["delta_z_hecke"]) < mpf(0)
        for u in ("1e-4", "5e-4", "7.3e-4", "1e-3")
    )

    wb = WitnessBuilder("jwst-lrd-q-throat", engine="mpmath")
    wb.set_content_block("thm:gabriels-horn-differential-redshift")
    wb.set_description(
        "95-dps (100 compute dps via set_compute_dps(100), zero float64, zero fitted parameters, selected = none) "
        "differential-q redshift and Gabriel's-horn throat probe for JWST Little Red Dots "
        "(qou-lr2s, LRD-1..LRD-5, LRD-OI-02): evaluates exact Bring-Schwinger alpha_EM(q) "
        "logarithmic elasticities across Form A, Form B, and conditional Bloch-B_3 Form C, "
        "Hecke 2-strand and Reeb lever arms, Delta-q-eliminated intra-object differential "
        "slope ratios, q-Gaussian Gabriel's-horn wing FWHM inflation factors across "
        "Delta q / q_0 in {1e-4, 5e-4, 7.3e-4, 1e-3}, and Phase-1 outer-rim VLT/Keck "
        "|Delta alpha / alpha| < 1e-5 compliance."
    )

    wb.add_parameter("compute_dps", 100)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("selected_alpha_em_arm", "none")
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("fitted_per_galaxy_delta_q", 0)
    wb.add_parameter("diagnostic_delta_q_over_q0_grid", ["1e-4", "5e-4", "7.3e-4", "1e-3"])
    wb.add_parameter("phase1_outer_rim_delta_q_over_q0_ceiling", "1e-6")

    wb.add_data("epistemic_posture", {
        "anti_fit_rule": "NO FITTING, EXCEPT CAL-1/2/3",
        "selected": "none",
        "fitted_per_galaxy_delta_q": 0,
        "preregistration": "computations/cosmology/PREREGISTRATION_jwst_lrd_q_throat.md",
        "lean_stage_t2_module": (
            "folio/quantum-observable-universe/lean/QOU/Observations/"
            "GabrielsHornDifferentialRedshift.lean"
        ),
    })
    wb.add_data("proton_anchor_evaluation", proton_eval)
    wb.add_data("muon_anchor_comparison", muon_eval)

    wb.add_assertion(
        name="skein_discriminant_d_sq_minus_h_sq_eq_4_exact",
        computed=_f95(raw_p["d2_minus_h2"]),
        expected="4",
        tolerance="1e-90",
        source="QOU.Observations.GabrielsHornDifferentialRedshift.eulerLog_skein_duality",
    )
    wb.add_assertion(
        name="analytic_vs_numeric_kappa_alpha_crosscheck_all_arms",
        computed=_f95(max_deriv_diff),
        expected="0",
        tolerance="1e-85",
        source="Implicit differentiation of P_{A,B,C}(alpha, q) = 0 vs 115-dps mp.diff",
    )
    wb.add_assertion(
        name="kappa_alpha_negative_across_forms_A_B_C_positive_balmer_redshift",
        computed="1" if (all_kap_negative and balmer_positive_all and hecke_negative_all) else "0",
        expected="1",
        tolerance="0.1",
        source="LRD-OI-02: kappa_Ryd(q_0) = 2 * kappa_alpha(q_0) < 0 => q_throat > q_0 redshifts Balmer lines",
    )
    wb.add_assertion(
        name="kappa_alpha_cross_arm_stability_below_1e_minus_8",
        computed="1" if cross_arm_stable else "0",
        expected="1",
        tolerance="0.1",
        source="Forms A, B, C agree on kappa_alpha(q_0) = -6.83339029... within 4.24e-9",
    )
    wb.add_assertion(
        name="hecke_lever_arm_cleared_2d_gt_19h_at_q0",
        computed="1" if hecke_gt_nine_half else "0",
        expected="1",
        tolerance="0.1",
        source="QOU.Observations.GabrielsHornDifferentialRedshift.hecke_lever_arm_gt_nine",
    )
    wb.add_assertion(
        name="phase1_outer_rim_1e_minus_6_satisfies_vlt_keck_1e_minus_5",
        computed="1" if vlt_keck_ok else "0",
        expected="1",
        tolerance="0.1",
        source="Phase-1 outer halo Delta q / q_0 <= 1e-6 => |Delta alpha / alpha| = 6.833e-6 < 1e-5",
    )

    out_path = wb.save({
        "q0Anchor": "proton",
        "q0Value": _f95(q_proton),
        "q0AnchorReason": (
            "evaluates 95-dps Bring-Schwinger Form A/B/C, Hecke 2-strand, and backward Reeb "
            "logarithmic elasticities and zero-fit Delta-q-eliminated JWST LRD differential "
            "redshift slope ratios at proton-anchored q_0 (with muon-anchored cross-check in data)"
        ),
    })

    print("=" * 92)
    print("JWST LRD DIFFERENTIAL-q REDSHIFT & GABRIEL'S-HORN THROAT PROBE (95-dps output / 100-dps mp)")
    print("=" * 92)
    print(f"q_0 (proton)                     = {proton_eval['q0'][:32]}...")
    for k in ("Form_A", "Form_B", "Form_C"):
        row = proton_eval["alpha_em_arms"][k]
        sr = proton_eval["delta_q_eliminated_linear_slope_ratios"][k]
        print(
            f"  {k:6s}: kappa_alpha = {row['kappa_alpha'][:18]} | "
            f"kappa_Ryd = {row['kappa_rydberg'][:19]} | "
            f"kappa_Hecke - kappa_Ryd = +{row['differential_lever_arm_hecke_minus_rydberg'][:18]} | "
            f"dz_H/dz_B = {sr['dz_hecke_over_dz_balmer_linear_limit'][:18]}"
        )
    print(f"kappa_Hecke(q_0)                 = +{proton_eval['kappa_hecke_d_over_h'][:28]}...")
    print(f"kappa_Reeb(q_0)                  = +{proton_eval['kappa_reeb_1_over_q_minus_1'][:28]}...")
    print(f"VLT/Keck max |da/a| at u=1e-6    = {_f95(raw_p['vlt_keck_max_rel_da'])[:24]} (< 1e-5: {vlt_keck_ok})")
    print(f"Witness written to               : {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
