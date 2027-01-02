#!/usr/bin/env python3
# polynomial_q_not_applicable: gauge running and one-loop matching; the q-dependence enters only through the
# upstream witness that supplies the paper's m_H and m_t.
"""sin^2 theta_W for conj:higgs-pair-scale with the one-loop corrections where the left-right stage begins.

The tree-level condition "self-coupling lambda = 0" at v_R = <H_R> becomes lambda(v_R) = delta, with one-loop
contributions from W and Z of both isospins (no free number) and from the top quark and its heavy partner (one free
ratio r = x/y_t). The stage begins at the mass of W_R, g v_R / sqrt 2. Method of Hall and Harigaya, arXiv:1905.12722,
section VI: the potential of the pair on the line |H_L|^2 + |H_R|^2 = v_R^2 with the mass term of H_L tuned to zero,
matched to the potential of the Standard Model. MS-bar constants 3/2 (fermions) and 5/6 (vector bosons).

Partner cases, with mass parameter m and coupling x:
  54:  a partner in (3,2,2,-1/3),              y_t = x^2 v_R / sqrt(m^2 + x^2 v_R^2);
  311: a partner in (3,1,1,2/3),               y_t as for the 54;
  45:  partners in (3,2,2,-1/3) and (3,1,1,2/3), y_t = 2 x^2 m v_R / (m^2 + x^2 v_R^2), the solution with m >= x v_R.
  45-: the same with m <= x v_R; not run here, used by higgs_pair_bottom_tau_probe.py.
The 54 and the 45 are complete SO(10) multiplets in the main table, so they drop out of the relative one-loop running.
A second table lets only a part of the 45 be light, each part with its own matching.

Everything is reported and nothing is selected. Comparison only: nothing here enters a proof.

Usage: python3 computations/standard_model/higgs_pair_matching_probe.py
"""
from __future__ import annotations

from fractions import Fraction
from pathlib import Path

import higgs_pair_scale_probe as pair
import higgs_vacuum_stability_and_rge_bridge_probe as higgs
import proton_lifetime_unification_scales_probe as base
from flint import arb, ctx
from qou_substrate.witness import WitnessBuilder

W_DIR = Path(__file__).resolve().parent
OUT_DPS = 12
STEPS, LOG10_TOP = 160, "12.6"
RATIOS = ("1.01", "1.1", "1.25", "1.5", "1.75", "2")
LOOP3 = "0.25"  # literature shift of log10 of the vanishing scale from the third loop, as in the upstream witness
KINDS = {"54": ("complete", "bidoublet"), "45": ("complete", "both"), "311": ("singlet",)}
ALPHA_S = {"arm_upward_as_0_11795": "0.11795", "arm_cks_as_0_117702": "0.117702"}


def delta_gauge(g, g_y):
    """W and Z of both isospins; units v_R = 1 and renormalisation scale v_R."""
    pi2, total = arb.pi() ** 2, g**2 + g_y**2
    w = 3 * g**4 / (64 * pi2) * ((arb(2).sqrt() / g).log() + arb(2) / 3)
    z = 3 * total**2 / (256 * pi2) * ((2 / total).log() + arb(4) / 3 - (g**4 / (g**4 - g_y**4)).log())
    return w + z


def delta_top(case, ratio, y):
    """Top quark and partner; returns the correction and the mass of the heaviest state that mixes with the top."""
    pi2, x = arb.pi() ** 2, ratio * y
    if case == "54":
        r2 = ratio**2
        f = r2**2 - r2.log() + (r2**3 - r2**2 / 2) * (1 - 1 / r2).log()
        return -3 * y**4 / (8 * pi2) * (1 - y.log() + f), x**2 / y
    if case == "311":
        h = x**4 / y**2
        return -3 * y**4 / (16 * pi2) * (2 - h.log()), h.sqrt()
    root = (1 - 1 / ratio**2).sqrt()
    m = x**2 / y * (1 - root if case == "45-" else 1 + root)
    h = m**2 + x**2
    log_m, log_h = (m**2).log(), h.log()
    bracket = (y**4 * (arb(17) / 6 - log_h) + 2 * x**2 * (m**2 * (log_m - 1) - h * (log_h - 1))
               + x**4 * (log_m + log_h))
    return -3 * bracket / (16 * pi2), h.sqrt()


def trajectory(y0, log10_mt):
    """Two-loop running of (g_Y, g, g_3, y_t, lambda) in STEPS Runge-Kutta steps."""
    dt = (arb(LOG10_TOP) - log10_mt) * arb(10).log() / STEPS
    states = [[arb(v) for v in y0]]
    for _ in range(STEPS):
        states.append([arb(v.mid()) for v in higgs.rk4_step(states[-1], dt, True)])
    return states, dt


def crossing(states, dt, log10_mt, target):
    """First energy above 10^6 GeV where lambda meets target(state); None if it does not up to the end."""
    ten, previous = arb(10).log(), None
    for n, state in enumerate(states):
        if log10_mt + n * dt / ten < 6:
            continue
        gap = state[4] - target(state)
        if previous is not None and previous > 0 and gap <= 0:
            low, high = arb(0), dt
            for _ in range(24):
                middle = arb(((low + high) / 2).mid())
                trial = higgs.rk4_step(states[n - 1], middle, True)
                low, high = (middle, high) if trial[4] - target(trial) > 0 else (low, middle)
            return log10_mt + ((n - 1) * dt + low) / ten, trial
        previous = gap
    return None


def slopes(singlet=0, bidoublet=0):
    """Slopes above M_R for the pair of doublets, with light (3,1,1,2/3) and (3,2,2,-1/3) partners if asked."""
    third = Fraction(1) / 3
    fermions = [
        (3, {"c": base.F3, "l": base.F2, "x": base.b_minus_l(third)}),
        (3, {"c": base.F3, "r": base.F2, "x": base.b_minus_l(third)}),
        (3, {"l": base.F2, "x": base.b_minus_l(1)}), (3, {"r": base.F2, "x": base.b_minus_l(1)}),
        (2 * singlet, {"c": base.F3, "x": base.b_minus_l(4 * third)}),
        (2 * bidoublet, {"c": base.F3, "l": base.F2, "r": base.F2, "x": base.b_minus_l(2 * third)}),
    ]
    scalars = [(1, {"l": base.F2, "x": base.b_minus_l(1)}), (1, {"r": base.F2, "x": base.b_minus_l(1)})]
    return base.beta("xrlc", {"x": 0, "r": 2, "l": 2, "c": 3}, [f for f in fermions if f[0]], scalars)


def main() -> int:
    wb = WitnessBuilder("higgs-pair-matching", engine="python-flint", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    data = wb.add_upstream(W_DIR / "higgs-vacuum-stability-and-rge-bridge.witness.json")["data"]
    arms = data["rge_integration_results_85dps"]
    ctx.dps = 40
    log10_mt = arb(data["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"]).log() / arb(10).log()
    em, m_z = base.ball(pair.MEASURED["alpha_em_inv_MZ"]), base.ball(pair.MEASURED["M_Z_GeV"])
    two_pi, ten = 2 * arb.pi(), arb(10).log()
    sm = base.balls(base.standard_model(1))
    contents = {"complete": pair.pair_stage(), "singlet": slopes(1, 0), "bidoublet": slopes(0, 1), "both": slopes(1, 1)}
    lr = {k: base.balls(v) for k, v in contents.items()}

    def angle(log10_mr, alpha_s, content):
        """(sin^2 theta_W(M_Z), log10 M_U) with two-loop gauge running."""
        low = (arb(log10_mr.mid()) * ten - m_z.log()) / two_pi

        def couplings(u, high):
            a1, a2, a3 = base.low_energy(u, (None, high, low), None, lr[content], sm, True)
            return a1 * 5 / 3 + a2, a3

        u, high = base.solve(couplings, (em, 1 / base.ball(alpha_s)), (46, 2))
        a2 = base.low_energy(u, (None, high, low), None, lr[content], sm, True)[1]
        return a2 / em, (m_z.log() + two_pi * (low + high)) / ten

    rows, unmatched = [], []
    y_at_stage = []
    for arm, alpha_s in ALPHA_S.items():
        states, dt = trajectory(arms[arm]["y0_mt"], log10_mt)
        for case, ratio in [("none", None), ("gauge", None)] + [(c, r) for c in ("54", "45", "311") for r in RATIOS]:
            def target(s, case=case, ratio=ratio):
                if case == "none":
                    return arb(0)
                gauge = delta_gauge(s[1], s[0])
                return gauge if case == "gauge" else gauge + delta_top(case, arb(ratio), s[3])[0]

            hit = crossing(states, dt, log10_mt, target)
            if hit is None:
                unmatched.append([arm, case, ratio])
                continue
            log10_v, s = hit
            log10_mr = log10_v if case == "none" else log10_v + (s[1] / arb(2).sqrt()).log() / ten
            y_at_stage.append(s[3])
            for order, shift in (("2L", "0"), ("3L", LOOP3)):
                row = {"arm": arm, "case": case, "ratio": ratio, "order": order,
                       "delta_lambda": base.text(target(s)), "log10_vR_GeV": base.text(log10_v + arb(shift)),
                       "log10_MR_GeV": base.text(log10_mr + arb(shift))}
                kinds = KINDS.get(case, ("complete",))
                for kind in kinds:
                    value, meet = angle(log10_mr + arb(shift), alpha_s, kind)
                    row[kind] = {"sin2": base.text(value), "log10_MU_GeV": base.text(meet)}
                if ratio:
                    row["log10_partner_GeV"] = base.text(
                        log10_v + arb(shift) + delta_top(case, arb(ratio), s[3])[1].log() / ten)
                rows.append(row)

    def span(cases, kind="complete", key="sin2"):
        values = [base.ball(r[kind][key]) for r in rows if r["case"] in cases]
        return {"min": base.text(min(values)), "max": base.text(max(values))}

    def column(cases, key):
        values = [base.ball(r[key]) for r in rows if r["case"] in cases]
        return {"min": base.text(min(values)), "max": base.text(max(values))}

    summary = {
        "uncorrected": span(("none",)), "gauge_only": span(("gauge",)), "top_54": span(("54",)), "top_45": span(("45",)),
        "with_top": span(("54", "45")),
        "log10_MR": {"uncorrected": column(("none",), "log10_MR_GeV"), "gauge_only": column(("gauge",), "log10_MR_GeV"),
                     "with_top": column(("54", "45"), "log10_MR_GeV")},
        "delta_lambda_gauge": column(("gauge",), "delta_lambda"),
        "partial_45": {k: {"sin2": span((c,), k), "log10_MU": span((c,), k, "log10_MU_GeV")}
                       for c, k in (("311", "singlet"), ("54", "bidoublet"), ("45", "both"), ("45", "complete"))},
        "top_coupling_at_stage": {"min": base.text(min(y_at_stage)), "max": base.text(max(y_at_stage))},
    }
    first = base.ball(rows[0]["log10_vR_GeV"])
    known = base.ball(arms["arm_upward_as_0_11795"]["log10_Lambda_inst_2L_GeV"])
    wb.add_assertion(name="uncorrected_zero_agrees_with_upstream", computed=str(bool(abs(first - known) < arb("1e-5"))),
                     expected="True", tolerance="0", source="higgs-vacuum-stability-and-rge-bridge")
    wb.add_assertion(name="every_case_has_a_solution", computed=str(len(unmatched)), expected="0", tolerance="0",
                     source="crossing below 10^12.6 GeV")
    wb.set_description("sin^2 theta_W at M_Z when the left-right stage of the Higgs pair begins where the self-coupling "
                       "equals its one-loop matching value, with and without the top quark and its partner.")
    wb.set_content_block("rem:higgs-pair-scale-comparison")
    wb.add_caveat("Measured alpha_EM and M_Z; m_H, m_t and alpha_s are the paper's values. Not a prediction from q0.")
    wb.add_caveat("The ratio x/y_t of the partner's coupling to the top coupling is free; six values from 1.01 to 2 are run.")
    wb.add_caveat("For the 45 the second solution, with m < x v_R, is not run; it widens the range further.")
    wb.add_caveat("The running of the self-coupling uses midpoints of Runge-Kutta steps, checked against the upstream zero.")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("summary", summary)
    wb.add_data("rows", rows)
    path = wb.save({"q0Anchor": "proton", "work_dps": 40, "out_dps": OUT_DPS})
    for r in rows:
        print(r["arm"][4:7], r["case"], r["ratio"], r["order"], r["delta_lambda"][:9], r["log10_MR_GeV"][:6],
              {k: (r[k]["sin2"][:7], r[k]["log10_MU_GeV"][:5]) for k in contents if k in r})
    print(summary, unmatched, "->", path)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
