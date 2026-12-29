#!/usr/bin/env python3
# polynomial_q_not_applicable: gauge running between given scales; the q-dependence enters only through the
# upstream witness that supplies the paper's m_H and m_t.
"""sin^2 theta_W at M_Z if the left-right stage begins where the Higgs self-coupling vanishes (conj:higgs-pair-scale).

Content: the Standard Model with one doublet up to M_R; above it SU(3) x SU(2)_L x SU(2)_R x U(1)_{B-L} with the pair
of doublets (2,1) and (1,2) and no bidoublet. All couplings meet at one energy M_U, which is an output.

M_R is read from `higgs-vacuum-stability-and-rge-bridge`: the energy where the running self-coupling is zero, for the
paper's m_H and m_t, in its two alpha_s arms, at two loops and with its estimated third-loop shift. Every combination
is reported and none is selected. Comparison only: nothing here enters a proof.

Arithmetic as in `proton_lifetime_unification_scales_probe`: exact rational slopes, Arb balls, the standard approximate
two-loop solution, and proved enclosures of the solutions of those approximate equations.

Usage: python3 computations/standard_model/higgs_pair_scale_probe.py
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

from fractions import Fraction
from pathlib import Path

import proton_lifetime_unification_scales_probe as base
from flint import arb
from qou_substrate.witness import WitnessBuilder

W_DIR = Path(__file__).resolve().parent
OUT_DPS = 15
# Measured inputs, Particle Data Group 2024: comparison only.
MEASURED = {
    "alpha_em_inv_MZ": "127.951", "alpha_s_MZ": "0.1180", "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"), "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
    "sigma_m_t_GeV": "0.29", "sigma_m_H_GeV": "0.11", "sigma_alpha_s": "0.0009",
}


def pair_stage():
    """Slopes above M_R for the pair of doublets, without a bidoublet."""
    third = Fraction(1) / 3
    fermions = [
        (3, {"c": base.F3, "l": base.F2, "x": base.b_minus_l(third)}),
        (3, {"c": base.F3, "r": base.F2, "x": base.b_minus_l(third)}),
        (3, {"l": base.F2, "x": base.b_minus_l(1)}), (3, {"r": base.F2, "x": base.b_minus_l(1)}),
    ]
    scalars = [(1, {"l": base.F2, "x": base.b_minus_l(1)}), (1, {"r": base.F2, "x": base.b_minus_l(1)})]
    return base.beta("xrlc", {"x": 0, "r": 2, "l": 2, "c": 3}, fermions, scalars)


def main() -> int:
    wb = WitnessBuilder("higgs-pair-scale", engine="python-flint", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    arms = wb.add_upstream(W_DIR / "higgs-vacuum-stability-and-rge-bridge.witness.json")["data"][
        "rge_integration_results_85dps"]
    em, strong, s2 = (base.ball(MEASURED[k]) for k in ("alpha_em_inv_MZ", "alpha_s_MZ", "sin2_thetaW_MSbar_MZ"))
    m_z, two_pi, ten = base.ball(MEASURED["M_Z_GeV"]), 2 * arb.pi(), arb(10).log()
    slopes = pair_stage()
    lr, sm = base.balls(slopes), base.balls(base.standard_model(1))

    def log10_scale(total):
        return (m_z.log() + two_pi * total) / ten

    def predict(log10_mr, alpha_s, two_loop):
        """(sin^2 theta_W, log10 M_U) for a given M_R."""
        low = (log10_mr * ten - m_z.log()) / two_pi

        def couplings(u, high):
            a1, a2, a3 = base.low_energy(u, (None, high, low), None, lr, sm, two_loop)
            return a1 * 5 / 3 + a2, a3

        u, high = base.solve(couplings, (em, 1 / alpha_s), (46, 2))
        a2 = base.low_energy(u, (None, high, low), None, lr, sm, two_loop)[1]
        return a2 / em, log10_scale(low + high)

    data = {}
    for loops in (1, 2):
        rows, two_loop = {}, loops == 2
        for arm, alpha_s in (("arm_upward_as_0_11795", "0.11795"), ("arm_cks_as_0_117702", "0.117702")):
            for order in ("2L", "3L_NNLO_est"):
                scale = base.ball(arms[arm][f"log10_Lambda_inst_{order}_GeV"])
                value, meet = predict(scale, base.ball(alpha_s), two_loop)
                rows[f"{arm}_{order}"] = {
                    "log10_MR_GeV": base.text(scale), "sin2_thetaW_MZ": base.text(value),
                    "log10_MU_GeV": base.text(meet),
                }
        values = [base.ball(r["sin2_thetaW_MZ"]) for r in rows.values()]
        scale = base.ball(rows["arm_upward_as_0_11795_3L_NNLO_est"]["log10_MR_GeV"])
        slope = arms["exact_2L_sensitivities_at_QOU"]
        d_mt, d_mh, d_as = (base.ball(slope[f"d_log10_Lambda_d_{k}"]) for k in ("mt_GeV_inv", "mH_GeV_inv", "alpha_s_MZ"))
        s_mt, s_mh, s_as = (base.ball(MEASURED[f"sigma_{k}"]) for k in ("m_t_GeV", "m_H_GeV", "alpha_s"))
        ref = base.ball("0.11795")
        centre = predict(scale, ref, two_loop)[0]
        shifts = {
            "m_t": predict(scale + d_mt * s_mt, ref, two_loop)[0] - centre,
            "m_H": predict(scale + d_mh * s_mh, ref, two_loop)[0] - centre,
            "alpha_s": predict(scale + d_as * s_as, ref + s_as, two_loop)[0] - centre,
        }
        _, high, low = base.solve(
            lambda u, a, c: base.low_energy(u, (None, a, c), None, lr, sm, two_loop),
            ((1 - s2) * em * 3 / 5, s2 * em, 1 / strong), (46, 2, 3))
        data[f"{loops}loop"] = {
            "rows": rows, "sin2_min": base.text(min(values)), "sin2_max": base.text(max(values)),
            "log10_MU_min": base.text(min(base.ball(r["log10_MU_GeV"]) for r in rows.values())),
            "one_sigma_shifts": {k: base.text(v) for k, v in shifts.items()},
            "one_sigma_total": base.text(sum((v * v for v in shifts.values()), arb(0)).sqrt()),
            "log10_MR_needed_by_measured_angle": base.text(log10_scale(low)),
            "log10_MU_at_measured_angle": base.text(log10_scale(low + high)),
        }
    wb.add_assertion(
        name="one_loop_slopes_of_the_pair_stage", computed=str([str(b) for b in slopes[0]]),
        expected=str(["9/2", "-19/6", "-19/6", "-7"]), tolerance="0",
        source="Hall and Harigaya, arXiv:1803.08119, eq. (27)",
    )
    wb.set_description(
        "sin^2 theta_W at M_Z when a left-right stage with a pair of Higgs doublets begins at the energy where the "
        "Higgs self-coupling vanishes, at one and two loops."
    )
    wb.set_content_block("rem:higgs-pair-scale-comparison")
    wb.add_caveat("Measured alpha_EM and alpha_s at M_Z; m_H and m_t are the paper's values. Not a prediction from q0.")
    wb.add_caveat("No corrections at M_R or M_U, neither to the self-coupling nor to the gauge couplings.")
    wb.add_caveat("The third-loop shift of the vanishing scale is an estimate in the upstream witness.")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("runs", data)
    wb.add_data("comparison_boundary", MEASURED)
    path = wb.save({"q0Anchor": "proton", "work_dps": base.WORK_DPS, "out_dps": OUT_DPS})
    for name, run in data.items():
        print(name, {k: v if isinstance(v, str) else "" for k, v in run.items()}, run["one_sigma_shifts"])
    print("->", path)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
