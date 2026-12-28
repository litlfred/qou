#!/usr/bin/env python3
# polynomial_q_not_applicable: gauge running and integer algebra; no q-dependence.
"""Bottom-to-tau ratio when the top's partner is one complete 45 of SO(10) with one mass m and one coupling x at M_U.

The right-handed tau then mixes with an isospin triplet exactly as the quark doublet mixes with its partner (3,2,2),
so y_b / y_tau = R c_Q / c_T at v_R, with c = m / sqrt(m^2 + x^2 v_R^2) for each. R is the growth of the ratio of the
couplings of the bottom's and the tau's partner, which lie in one 10 with equal couplings at M_U. Between M_U and v_R
the values of x/m of the two mixings run apart by the factor rho. As t = x v_R / m runs over all positive numbers,
c_Q / c_T lies between 1 and 1/rho. One loop, gauge couplings only.

Also: the energy where the couplings diverge if a complete 210 is light, and the action of the colour four-form
e0123 + e0145 + e2345 on the parts of the 45, in integers.

Usage: python3 computations/standard_model/higgs_pair_plain_45_probe.py
"""
from __future__ import annotations

from itertools import combinations
from pathlib import Path

import higgs_pair_bottom_tau_probe as bottom_tau
import higgs_pair_matching_probe as matching
import proton_lifetime_unification_scales_probe as base
from flint import arb, ctx
from qou_substrate.witness import WitnessBuilder

W_DIR = Path(__file__).resolve().parent
OUT_DPS, STEPS = 12, 400
FOUR_FORM = ((0, 1, 2, 3), (0, 1, 4, 5), (2, 3, 4, 5))
PARTS = {  # one two-form in each part (colour, left, right) of the 45; planes (0,1), (2,3), (4,5) are colour, the last four directions isospin
    "c8_l1_r1": {(0, 1): 1, (2, 3): -1}, "c3_l1_r1": {(0, 2): 1, (1, 3): -1}, "c1_l1_r1": {(0, 1): 1, (2, 3): 1, (4, 5): 1},
    "c3_l2_r2": {(0, 6): 1}, "c1_l3_r1": {(6, 7): 1, (8, 9): 1}, "c1_l1_r3": {(6, 7): 1, (8, 9): -1}}


def four_form_value(two_form):
    """The eigenvalue of X_ij -> sum over k<l of Omega_ijkl X_kl; raises if X is not an eigenvector."""
    image = {}
    for (k, m), value in two_form.items():
        for i, j in combinations(range(10), 2):
            q = (i, j, k, m)
            if tuple(sorted(q)) in FOUR_FORM:
                sign = (-1) ** sum(q[a] > q[b] for a, b in combinations(range(4), 2))
                image[i, j] = image.get((i, j), 0) + sign * value
    image = {key: v for key, v in image.items() if v}
    if not image:
        return 0
    (value,) = {image[key] * two_form.get(key, 0) for key in image}  # entries of two_form are 1 or -1
    if set(image) != set(two_form):
        raise ValueError("not an eigenvector")
    return value


def running(state, index, log_span):
    """(R, rho, None) at v_R, or (None, None, log(mu/v_R)) where a gauge coupling diverges before the span ends."""
    pi = arb.pi()
    g_y, g_2, g_3 = state[:3]
    a3, a2, ay = (4 * pi / g**2 for g in (g_3, g_2, g_y))
    extra = arb(2 * index) / 3
    lines = [(a3, 7 - extra), (a2, arb(19) / 6 - extra), (ay - a2, -3 - 2 * extra / 3)]
    poles = [-2 * pi * a / b for a, b in lines if b < 0]
    first = min(poles, key=lambda z: float(z.mid())) if poles else None
    if first is not None and first < log_span:
        return None, None, first
    grow, apart, h = arb(0), arb(0), log_span / STEPS
    for i in range(STEPS):
        t = (i + arb("0.5")) * h / (2 * pi)
        s3, s2, sx = (4 * pi / (a + b * t) for a, b in lines)
        grow += 8 * s3 - arb(9) / 2 * s2 - sx / 3
        # x: 8 g3^2 - 3/2 g2^2 - 1/3 gX^2 and m: 8 g3^2 - 3 g2^2 + 2/3 gX^2, quark minus lepton partner
        apart += arb(3) / 2 * s2 - sx
    scale = h / (16 * pi**2)
    return (grow * scale).exp(), (apart * scale).exp(), None


def main() -> int:
    wb = WitnessBuilder("higgs-pair-plain-45", engine="python-flint", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    data = wb.add_upstream(W_DIR / "higgs-vacuum-stability-and-rge-bridge.witness.json")["data"]
    stage = wb.add_upstream(W_DIR / "higgs-pair-bottom-tau.witness.json")["data"]["rows"]
    ctx.dps = 40
    ten = arb(10).log()
    log10_mt = arb(data["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"]).log() / ten
    tracks = {arm: matching.trajectory(data["rge_integration_results_85dps"][arm]["y0_mt"], log10_mt)
              for arm in matching.ALPHA_S}
    measured_at = {arm: bottom_tau.mass_ratio(states, dt, log10_mt) for arm, (states, dt) in tracks.items()}
    rows, poles = [], []
    for r in stage:
        if r["partner"] != "45" or r["k"] != "1":
            continue
        states, dt = tracks[r["arm"]]
        log_v, log_u = base.ball(r["log10_vR_GeV"]), base.ball(r["log10_MU_GeV"])
        state = states[int(((log_v - log10_mt) * ten / dt).mid().floor().unique_fmpz())]
        index = bottom_tau.CONTENTS["45"][r["content"]]
        grow, rho, _ = running(state, index, (log_u - log_v) * ten)
        measured = measured_at[r["arm"]](log_v).exp()
        low, high = sorted((grow, grow / rho), key=lambda z: float(z.mid()))
        rows.append({"arm": r["arm"], "order": r["order"], "content": r["content"], "log10_vR_GeV": r["log10_vR_GeV"],
                     "R": base.text(grow), "rho": base.text(rho), "predicted_low": base.text(low),
                     "predicted_high": base.text(high), "measured": base.text(measured),
                     "needed_low": base.text(measured / high), "needed_high": base.text(measured / low),
                     "miss": base.text(low / measured - 1)})
        poles.append(log_v + running(state, 56, (log_u - log_v) * ten)[2] / ten)

    def span(low, high):
        a, b = ([base.ball(r[key]) for r in rows] for key in (low, high))
        return {"min": base.text(min(a, key=lambda z: float(z.mid()))), "max": base.text(max(b, key=lambda z: float(z.mid())))}

    poles.sort(key=lambda z: float(z.mid()))
    values = {part: four_form_value(x) for part, x in PARTS.items()}
    summary = {"predicted": span("predicted_low", "predicted_high"), "measured": span("measured", "measured"),
               "needed_coupling_ratio": span("needed_low", "needed_high"), "miss": span("miss", "miss"),
               "rho": span("rho", "rho"), "epsilon": {
                   "min": base.text(1 / max((base.ball(r["needed_high"]) for r in rows), key=lambda z: float(z.mid())) - 1),
                   "max": base.text(1 / min((base.ball(r["needed_low"]) for r in rows), key=lambda z: float(z.mid())) - 1)},
               "log10_pole_210": {"min": base.text(poles[0]), "max": base.text(poles[-1])}}
    wb.add_assertion(name="four_form_values", computed=str(list(values.values())), expected="[-1, 1, 2, 0, 0, 0]",
                     tolerance="0", source="integer action on two-forms of R^10")
    wb.add_assertion(name="four_form_traceless", computed=str(8 * values["c8_l1_r1"] + 6 * values["c3_l1_r1"]
                                                               + values["c1_l1_r1"]), expected="0", tolerance="0",
                     source="the 210 contains no singlet")
    wb.set_description("Bottom-to-tau coupling ratio for a top partner in one complete 45 of SO(10) with one mass and "
                       "one coupling at M_U, against the measured masses; four-form values on the 45; pole of a light 210.")
    wb.set_content_block("rem:higgs-pair-plain-45")
    wb.add_caveat("m_b, m_tau, alpha_EM and M_Z are measured inputs. A test of a mechanism, not a prediction from q0.")
    wb.add_caveat("Assumes equal couplings of the bottom's and the tau's partner at M_U and small mass terms for them.")
    wb.add_caveat("One loop above v_R, gauge couplings only.")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("summary", summary)
    wb.add_data("four_form_on_45", values)
    wb.add_data("rows", rows)
    path = wb.save({"q0Anchor": "proton", "work_dps": 40, "out_dps": OUT_DPS})
    for r in rows:
        print(r)
    print(summary, values, "->", path)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
