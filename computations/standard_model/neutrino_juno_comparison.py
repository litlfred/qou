#!/usr/bin/env python3
"""Neutrino predictions of the seesaw, F3 and F10 rows compared with JUNO (bean qou-nurv). Comparison only.

Reads predictions already stored in four witnesses and compares them with the JUNO measurement
(arXiv:2609.37895v2, normal ordering). Nothing is chosen, fitted or recomputed here, every listed arm is
reported whether it agrees or not, and no assertion tests agreement with experiment.
Arithmetic is exact over the rationals; a square root is its rational lower cut (`root_cut`, error below 1e-60).
The JUNO ratio dm21^2/dm31^2 is formed from the two published values with their correlation ignored.
"""
import json
import sys
from decimal import Decimal
from fractions import Fraction as Q
from math import isqrt
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "tools" / "qou-substrate" / "python")]
from qou_substrate.constants import Q_50_DIGIT_STR
from qou_substrate.witness import WitnessBuilder

CUT = 10**60
SM = ROOT / "computations/standard_model"
JUNO = {  # arXiv:2609.37895v2, abstract; normal ordering
    "dm21_sq_eV2": ("7.388e-5", "0.078e-5", "0.078e-5"),
    "dm31_sq_eV2": ("2.509e-3", "0.027e-3", "0.025e-3"),
    "sin2_theta12": ("0.3036", "0.0064", "0.0064"),
}


def root_cut(x):
    """Largest multiple of 1/CUT below sqrt(x): 0 <= sqrt(x) - root_cut(x) < 1/CUT, for rational x >= 0."""
    return Q(isqrt(x.numerator * CUT**2 // x.denominator), CUT)


def show(x, digits):
    """The rational x as a decimal string with `digits` significant digits, trailing zeros dropped (exact rounding)."""
    if x == 0:
        return "0.0"
    n, d = abs(x.numerator), x.denominator
    e = len(str(n)) - len(str(d))
    e -= Q(n, d) < Q(10) ** e
    m = round(Q(n, d) * Q(10) ** (digits - 1 - e))
    if m == 10**digits:
        m, e = m // 10, e + 1
    sign = "-" if x < 0 else ""
    if min(-(digits // 3), -5) < e < digits:
        text = format(Decimal(m).scaleb(e - digits + 1), "f")
        text = text.rstrip("0") if "." in text else text + "."
        return sign + (text + "0" if text.endswith(".") else text)
    frac = str(m)[1:].rstrip("0") or "0"
    return f"{sign}{str(m)[0]}.{frac}e{e:+d}"


def pull(pred, key, table):
    """(prediction - value)/sigma, with the upper error for a high prediction and the lower error for a low one."""
    value, up, low = (Q(x) for x in table[key])
    d = pred - value
    return {"predicted": show(pred, 20), "pull_sigma": show(d / (up if d > 0 else low), 12),
            "rel_pct": show(100 * d / value, 12)}


def main():
    wb = WitnessBuilder("neutrino-juno-comparison", engine="python", output_dir=SM)
    wb.set_description("Seesaw, F3 and F10 neutrino predictions against JUNO (comparison only, every arm listed, bean qou-nurv).")
    lock = wb.add_upstream(SM / "seesaw-pmns-weinberg-lock.witness.json")["data"]
    f3 = wb.add_upstream(SM / "f3-bring-doublet-mean-selection.witness.json")["data"]
    triad = wb.add_upstream(SM / "f3-f6-neutrino-mass-scale-triad.witness.json")["data"]
    f10 = wb.add_upstream(SM / "f10-octant-leptogenesis-symmetry.witness.json")["data"]
    run = json.loads((ROOT / "computations/probes/neutrino_scale_running/out.json").read_text("utf-8"))

    v21, u21, l21 = (Q(x) for x in JUNO["dm21_sq_eV2"])
    v31, u31, l31 = (Q(x) for x in JUNO["dm31_sq_eV2"])
    r = v21 / v31
    table = dict(JUNO)
    table["ratio"] = (r, r * root_cut((u21 / v21) ** 2 + (l31 / v31) ** 2), r * root_cut((l21 / v21) ** 2 + (u31 / v31) ** 2))
    root = root_cut(v31)
    table["sqrt_dm31_eV"] = (root, u31 / (2 * root), l31 / (2 * root))

    s1 = lock["weinberg_locked_type_i_seesaw_spectrum"]["arms"]["Arm_S1_MR_k14_q0_framed_tau_Hecke4h2"]
    c3 = lock["bring_a4_tbm_and_charged_lepton_pmns"]["arms"]["PMNS_C3_reciprocal_3x_GJ_Clebsch"]
    r_inv = Q(triad["qou_f3_bring_substrate_85dps"]["r_F3_dm21_over_dm31"])
    s_r = Q(triad["qou_f3_bring_substrate_85dps"]["s_r_F3_linear_m2_over_m3"])
    r_0 = Q(s1["dm21_over_dm31_ratio_85dps"])
    ladder = {e["exponent_k"]: Q(e["r_k_sq_at_q0_85dps"]) for e in f3["f3_mu_phi_z_ladder_classification"]["entries"]}
    m3_run = Q(run["variants"]["one_loop_lambda_running"]["R1"]["m3_meV"]) / 1000
    dm31_unrun = Q(s1["dm31_sq_eV2_85dps"])

    wb.add_data("policy", "comparison only; selected = none; the table keys are the experiment, the arms are read from other witnesses")
    wb.add_data("juno", {"citation": "JUNO Collaboration, arXiv:2609.37895v2 (2026), normal ordering",
                         "ratio_note": "dm21^2/dm31^2 formed from the two published values, correlation ignored",
                         **{k: {"value": show(Q(v[0]), 12), "err_up": show(Q(v[1]), 6), "err_low": show(Q(v[2]), 6)}
                            for k, v in table.items()}})
    wb.add_data("ratio_f3", {
        "k_minus_1_markov_normalised": pull(r_inv, "ratio", table),
        "k_0_classical_16h4": pull(r_0, "ratio", table),
        "k_plus_1_unnormalised": pull(ladder[1], "ratio", table),
    })
    wb.add_data("scale", {
        "without_running": {"sqrt_dm31_eV": pull(root_cut(dm31_unrun), "sqrt_dm31_eV", table),
                            "dm31_sq_eV2": pull(dm31_unrun, "dm31_sq_eV2", table),
                            "dm21_sq_eV2_k_0": pull(r_0 * dm31_unrun, "dm21_sq_eV2", table),
                            "dm21_sq_eV2_k_minus_1": pull(r_inv * dm31_unrun, "dm21_sq_eV2", table)},
        "with_running": {"sqrt_dm31_eV": pull(m3_run, "sqrt_dm31_eV", table),
                         "dm31_sq_eV2": pull(m3_run**2, "dm31_sq_eV2", table),
                         "dm21_sq_eV2_k_minus_1": pull(r_inv * m3_run**2, "dm21_sq_eV2", table)},
    })
    br = f10["branches"]
    wb.add_data("sin2_theta12", {
        "f10_branch_A": pull(Q(br["branch_A_upper_octant_ke0_eps_plus1"]["pmns_observables_85dps"]["sin2_theta12"]), "sin2_theta12", table),
        "f10_branch_B": pull(Q(br["branch_B_lower_octant_ke1_eps_minus1"]["pmns_observables_85dps"]["sin2_theta12"]), "sin2_theta12", table),
        "arm_C3_bring_z5_phase": pull(Q(c3["sin2_theta12_bring_z5_2pi5_85dps"]), "sin2_theta12", table),
        "arm_C3_TM2_slice": pull(Q(c3["sin2_theta12_TM2_orth_85dps"]), "sin2_theta12", table),
        "TM2_lower_bound_one_third": pull(Q(1, 3), "sin2_theta12", table),
    })
    floor = 1000 * (root_cut(v21) + root)
    wb.add_data("minimum_mass_sum_NO_meV", show(floor, 8))

    # Internal consistency only; none of these compares with an experiment.
    wb.add_assertion("f3_ratio_is_square_of_mass_ratio", show(abs(s_r**2 - r_inv), 20), "0", "1e-20", source="r = (m2/m3)^2 at m1 = 0")
    wb.add_assertion("f3_ladder_geometric_mean", show(abs(ladder[-1] * ladder[1] - ladder[0] ** 2), 20), "0", "1e-20",
                     source="r_inv r_mul = r_0^2 (F3BringDoubletMeanSelection)")
    wb.add_assertion("tm2_slice_above_one_third", int(Q(c3["sin2_theta12_TM2_orth_85dps"]) > Q(1, 3)), 1, 0,
                     source="3 s12^2 (1 - s13^2) = 1")
    wb.add_caveat("Measured values enter only the comparison. The F2 scale, the F3 rule and the F10 branches are selected elsewhere.")
    print("witness ->", wb.save({"q0Anchor": "proton", "q0Value": Q_50_DIGIT_STR}))
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
