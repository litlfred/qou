#!/usr/bin/env python3
"""Lower bound on the unification period ln(M_U/M_Z)/(2 pi) (bean qou-mr0u).

If the three couplings meet at M_U, one-loop running through any chain of stages gives
    3/alpha_EM - 8/alpha_s = sum_s C_s L_s,   C_s = 5 b_1 + 3 b_2 - 8 b_3,
so the total period is at least (3/alpha_EM - 8/alpha_s)/max C (Lean:
QOU.StandardModel.ThresholdPeriodBound.period_excluded). This probe evaluates the bound at the
corpus's own couplings, taking the end of each range that makes the bound weakest, and compares the four
listed periods. No measured sin^2 theta_W and no unified coupling enter. selected = none. Couplings, slopes and the algebraic periods are
exact rationals; the numeric step is only for ordering against the Sweedler logarithm and for printing.
"""
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "tools" / "qou-substrate" / "python")]
import sympy as sp
from qou_substrate.constants import q_at
from qou_substrate.witness import WitnessBuilder

def show(v, k):
    return str(sp.N(v, k))


def slope_sm(n_h):
    return 66 + n_h


def slope_lr(n_phi, n_chi, n_delta):
    return 44 + 2 * n_phi + 2 * n_chi + 10 * n_delta


CONTENTS = {
    "SM_NH1": slope_sm(1),
    "SM_NH2": slope_sm(2),
    "LR_bidoublet": slope_lr(1, 0, 0),
    "LR_doublet": slope_lr(1, 1, 0),
    "LR_triplet": slope_lr(1, 0, 1),
}


def main():
    wb = WitnessBuilder("unification-period-lower-bound", engine="sympy")
    wb.set_content_block("ident:two-stage-weinberg-chiral-threshold-rg")
    wb.set_description(
        "One-loop lower bound on ln(M_U/M_Z)/(2 pi) from the corpus's alpha_EM(M_Z) and alpha_s(M_Z) when "
        "the three couplings meet at M_U, against the four listed periods (bean qou-mr0u)."
    )
    two = wb.add_upstream(ROOT / "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json")
    gqw = wb.add_upstream(ROOT / "computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json")
    qcd = wb.add_upstream(ROOT / "computations/standard_model/strong-coupling-upward-rg-audit.witness.json")

    arms = gqw["data"]["proton_anchor_evaluation"]["georgi_quinn_weinberg_1loop_trajectories_side_by_side"]
    first = next(iter(arms.values()))
    u_em = {k: sp.Rational(v["alpha_EM_inv_MZ"]) for k, v in first.items() if isinstance(v, dict) and "alpha_EM_inv_MZ" in v}
    u_em["qou_internal"] = sp.Rational(two["data"]["calibration_and_electroweak_scales"]["inv_alpha_EM_MZ_qou_internal_85dps"])
    flow = qcd["data"]["published_arm"]["flow"]
    a_s = {
        "2L": sp.Rational(flow["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"]),
        "4L": sp.Rational(flow["closed_form_4loop_cks_rundec_msbar"]["cks_3loop_matching_at_MZ"]["alpha_s_MZ"]),
    }
    k_max = max(CONTENTS.values())
    lhs = 3 * min(u_em.values()) - 8 / min(a_s.values())
    bound = lhs / k_max

    # Exact rational of the certified pin's binary mantissa; ln and pi stay symbolic.
    pin = q_at(60)
    q = sp.Integer(pin.man) * sp.Integer(2) ** pin.exp
    s = q + 1 / q
    periods = {
        "sweedler_4hop": 4 * sp.log(1 / (q**2 - 1)) / (2 * sp.pi),
        "bring_genus": sp.Integer(4),
        "fibre_dressed_genus": s**2,
        "quantum_genus": s**3 - 2 * s,
    }
    rows = {}
    for name, t in periods.items():
        rows[name] = {
            "period": show(t, 40),
            "largest_alpha_s_allowed": show(8 / (3 * min(u_em.values()) - k_max * t), 30),
            "excluded_if_colour_joins": bool(k_max * t < lhs),
        }
        wb.add_assertion(f"{name}_below_bound", int(bool(k_max * t < lhs)), 1, 0,
                         source="ThresholdPeriodBound.period_excluded")
    wb.add_parameter("q0", show(q, 50))
    wb.add_data("inv_alpha_EM_MZ_arms", {k: show(v, 30) for k, v in u_em.items()})
    wb.add_data("alpha_s_MZ_range", {k: show(v, 30) for k, v in a_s.items()})
    wb.add_data("content_slopes", CONTENTS)
    wb.add_data("period_lower_bound", show(bound, 40))
    wb.add_data("periods", rows)
    wb.add_data("doublets_needed_for_quantum_genus", show(lhs / periods["quantum_genus"] - 66, 20))
    wb.add_data("selected", "none")
    wb.add_caveat("One loop; SM or left-right stages only; every coupling of the top stage meets at M_U. SU(4)_C is not covered.")
    wb.add_caveat("alpha_s(M_Z) comes from the Selected row (dressed infrared anchor).")
    print("bound", show(bound, 12), {k: v["period"][:8] for k, v in rows.items()})
    print("witness ->", wb.save())
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
