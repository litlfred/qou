#!/usr/bin/env python3
"""The light-neutrino mass scale at seesaw exponent 14 with the Standard Model running included.

Preregistration: docs/preregistrations/2026-12-26-neutrino-running-and-exponent.md.
Every input is the paper's own coupling, read from a committed witness. Couplings are integrated together
from M_Z to M_R (classical Runge-Kutta, step halving reported). Equations: one-loop Weinberg operator from
Antusch et al., hep-ph/0108005, eq. (finalrge), with their lambda = 4 lambda_H; Standard Model couplings
from Buttazzo et al., arXiv:1307.3536, appendix "SM RGE equations" (one loop, and two loops as a check).
No measured value enters before the last block, which is a labelled comparison.
"""
import json
from pathlib import Path

from mpmath import mp, mpf
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

ROOT = Path(__file__).resolve().parents[3]
SM = ROOT / "computations" / "standard_model"
DPS = 30


def load(name):
    return json.loads((SM / name).read_text(encoding="utf-8"))["data"]


def rhs(y, loops):
    """d/d(ln mu^2) of (g1^2, g2^2, g3^2, yt^2, yb^2, ytau^2, lambda, ln kappa_3, ln kappa_2)."""
    a, b, c, t, d, u, lam = y[:7]
    k = 1 / (16 * mp.pi**2)
    r = [
        a * a * k * mpf(41) / 10,
        -b * b * k * mpf(19) / 6,
        -7 * c * c * k,
        t * k * (9 * t / 2 + 3 * d / 2 + u - 8 * c - 9 * b / 4 - 17 * a / 20),
        d * k * (9 * d / 2 + 3 * t / 2 + u - 8 * c - 9 * b / 4 - a / 4),
        u * k * (5 * u / 2 + 3 * t + 3 * d - 9 * b / 4 - 9 * a / 4),
        k * (lam * (12 * lam + 6 * t + 6 * d + 2 * u - 9 * b / 2 - 9 * a / 10) - 3 * t * t - 3 * d * d - u * u
             + 9 * b * b / 16 + 27 * a * a / 400 + 9 * a * b / 40),
    ]
    if loops == 2:  # gauge, top and quartic; bottom and tau terms are below 1e-3 of these and are dropped
        kk = k * k
        r[0] += a * a * kk * (44 * c / 5 + 27 * b / 10 + 199 * a / 50 - 17 * t / 10)
        r[1] += b * b * kk * (12 * c + 35 * b / 6 + 9 * a / 10 - 3 * t / 2)
        r[2] += c * c * kk * (-26 * c + 9 * b / 2 + 11 * a / 10 - 2 * t)
        r[3] += t * kk * (t * (-12 * t - 12 * lam + 36 * c + 225 * b / 16 + 393 * a / 80) + 6 * lam**2 - 108 * c * c
                          - 23 * b * b / 4 + 1187 * a * a / 600 + 9 * c * b + 19 * c * a / 15 - 9 * a * b / 20)
        r[6] += kk * (lam**2 * (-156 * lam - 72 * t + 54 * b + 54 * a / 5)
                      + lam * t * (-3 * t / 2 + 40 * c + 45 * b / 4 + 17 * a / 4)
                      + lam * (-73 * b * b / 16 + 1887 * a * a / 400 + 117 * a * b / 40)
                      + t * t * (15 * t - 16 * c - 4 * a / 5)
                      + t * (-9 * b * b / 8 - 171 * a * a / 200 + 63 * a * b / 20)
                      + 305 * b**3 / 32 - 3411 * a**3 / 4000 - 289 * b * b * a / 160 - 1677 * b * a * a / 800)
    alpha = -3 * b + 4 * lam + 6 * t + 6 * d + 2 * u
    return r + [k * (alpha - 3 * u) / 2, k * alpha / 2]


def integrate(y, length, steps, loops, freeze_lambda):
    h = length / steps

    def f(v):
        r = rhs(v, loops)
        if freeze_lambda:
            r[6] = mpf(0)
        return r

    for _ in range(steps):
        k1 = f(y)
        k2 = f([p + h * s / 2 for p, s in zip(y, k1)])
        k3 = f([p + h * s / 2 for p, s in zip(y, k2)])
        k4 = f([p + h * s for p, s in zip(y, k3)])
        y = [p + h * (s1 + 2 * s2 + 2 * s3 + s4) / 6 for p, s1, s2, s3, s4 in zip(y, k1, k2, k3, k4)]
    return y


def main():
    with mp.workdps(DPS):
        w = load("weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json")
        s = {k: mpf(v) for k, v in w["derived_scales_and_couplings_85dps"].items()}
        arms = {a["arm_id"]: a for a in w["seesaw_neutrino_spectrum_arms"]["arms"]}
        m3_tree = mpf(arms["LR_k14_ribbon_q0_mtau_tree_no_RG"]["m3_meV"])
        length = 2 * mp.log(s["mr_k14_gev"] / s["mz_gev"])
        base = [s[f"{g}_mz"] ** 2 for g in ("g1", "g2", "g3", "yt", "yb", "ytau")]
        variants = {
            "one_loop_lambda_running": (1, s["lam_h_plancherel_ir"], False),
            "one_loop_lambda_witness_midpoint": (1, s["lam_h_log_mid"], True),
            "two_loop_couplings_lambda_running": (2, s["lam_h_plancherel_ir"], False),
        }
        out = {"M_R_GeV": mp.nstr(s["mr_k14_gev"], 12), "m3_tree_meV": mp.nstr(m3_tree, 12), "variants": {}}
        for name, (loops, lam, freeze) in variants.items():
            y0 = base + [lam, mpf(0), mpf(0)]
            y = integrate(y0, length, 200, loops, freeze)
            coarse = integrate(y0, length, 100, loops, freeze)
            down = mp.exp(-y[7])
            tau = y[5] / y0[5]
            row = {"lambda_at_MR": mp.nstr(y[6], 8), "yt_at_MR": mp.nstr(mp.sqrt(y[3]), 8),
                   "kappa3_MZ_over_MR": mp.nstr(down, 10), "ytau_sq_MR_over_MZ": mp.nstr(tau, 10),
                   "step_halving_change": mp.nstr(abs(coarse[7] - y[7]), 3),
                   # kappa_2/kappa_3 is lowered towards M_Z by exp(-(y8 - y7)); the ratio of squares by its square
                   "splitting_ratio_relative_change": mp.nstr(mp.exp(-2 * (y[8] - y[7])) - 1, 5)}
            row["dm21_over_dm31_factor"] = mp.nstr(mp.exp(-2 * (y[8] - y[7])), 15)
            for arm, factor in (("R1", down * tau), ("R2", down)):
                m3 = m3_tree * factor
                row[arm] = {"m3_meV": mp.nstr(m3, 15), "dm31_eV2": mp.nstr((m3 / 1000) ** 2, 10)}
            out["variants"][name] = row

        # The predictions chapter uses another seesaw arm (heavy mass M_R^2/Lambda_15, Yukawa already evaluated at M_R).
        # Only the Weinberg operator still has to run, from its own heavy mass to M_Z. Same equations, headline variant.
        d5 = load("f6-optiona-seesaw-and-yukawa-unification.witness.json")["suppressed_ynu_f6_d5_double_seesaw"]["arms"]
        d5 = d5["d5_2L_MR_over_Lam15"]
        heavy = mpf(d5["MN3_GeV"])
        y = integrate(base + [s["lam_h_plancherel_ir"], mpf(0), mpf(0)], 2 * mp.log(heavy / s["mz_gev"]), 200, 1, False)
        out["predictions_chapter_arm"] = {
            "arm_id": "d5_2L_MR_over_Lam15", "heavy_mass_GeV": mp.nstr(heavy, 12), "m3_tree_meV": d5["mnu3_meV"],
            "kappa3_MZ_over_heavy_mass": mp.nstr(mp.exp(-y[7]), 15),
            "m3_with_running_meV": mp.nstr(mpf(d5["mnu3_meV"]) * mp.exp(-y[7]), 15),
        }

        # --- comparison only: NuFIT 6.0 and the published neutrino numbers ---
        dm31, err, lo, hi = mpf("2.513e-3"), mpf("0.021e-3"), mpf("2.451e-3"), mpf("2.578e-3")
        msw = load("neutrino-msw-and-majorana-bridge.witness.json")
        inp = msw["qou_zero_fit_solar_and_scale_inputs_85dps"]
        ratio = mpf(inp["F3_markov_dm21_over_dm31_85dps"])
        vcc = mpf(inp["V_CC_solar_core_eV_85dps"])
        ang = msw["pmns_oscillation_and_mass_predictions"]["arms"][0]["pmns_inputs_12dps"]
        s12, s13 = mpf(ang["sin2_theta12"]), mpf(ang["sin2_theta13"])

        def survival(dm21, energy_mev):
            c2 = 1 - 2 * s12
            x = 2 * energy_mev * 10**6 * vcc * (1 - s13) / dm21
            cm = (c2 - x) / mp.sqrt((c2 - x) ** 2 + 4 * s12 * (1 - s12))
            return (1 - s13) ** 2 * (1 + c2 * cm) / 2 + s13**2

        def numbers(value):
            m2, m3 = mp.sqrt(ratio * value) * 1000, mp.sqrt(value) * 1000
            heavy, light = m3 * s13, m2 * s12 * (1 - s13)
            return {"dm31_deviation_pct": mp.nstr(100 * (value / dm31 - 1), 5), "dm31_pull_sigma": mp.nstr((value - dm31) / err, 4),
                    "outside_3sigma": bool(value < lo or value > hi), "dm21_eV2": mp.nstr(ratio * value, 6),
                    "dm21_pull_sigma": mp.nstr((ratio * value - mpf("7.49e-5")) / mpf("0.19e-5"), 4),
                    "sum_m_nu_NO_meV": mp.nstr(m2 + m3, 6), "m_bb_NO_meV": [mp.nstr(light - heavy, 4), mp.nstr(light + heavy, 4)],
                    "P_ee_7Be_pull": mp.nstr((survival(ratio * value, mpf("0.862")) - mpf("0.53")) / mpf("0.05"), 4),
                    "P_ee_8B_pull": mp.nstr((survival(ratio * value, mpf(10)) - mpf("0.317")) / mpf("0.016"), 4)}

        out["comparison"] = {"source": "NuFIT 6.0 normal ordering; 3 sigma 2.451-2.578 (1e-3 eV^2)",
                             "tree_as_published": numbers((m3_tree / 1000) ** 2)}
        for name, row in out["variants"].items():
            for arm in ("R1", "R2"):
                out["comparison"][f"{name}/{arm}"] = numbers(mpf(row[arm]["dm31_eV2"]))
        out["comparison"]["predictions_chapter_arm"] = numbers((mpf(out["predictions_chapter_arm"]["m3_with_running_meV"]) / 1000) ** 2)
        Path(__file__).with_name("out.json").write_text(json.dumps(out, indent=2, default=_mpf_strict_json_default) + "\n")
        print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    main()
