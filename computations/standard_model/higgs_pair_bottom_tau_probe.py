#!/usr/bin/env python3
# polynomial_q_not_applicable: running of measured masses; the q-dependence enters only through the upstream
# witness that supplies the paper's m_H and m_t.
"""Do the measured bottom and tau masses fix the ratio r = x/y_t of the heavy top partner, and with it sin^2 theta_W?

Relation of Hall and Harigaya, arXiv:1905.12722, section V.F. The bottom quark and the tau couple to partners in one 10
of SO(10), with equal couplings at the unification scale M_U and with partner mass terms small against x v_R. Then
y_b / y_tau = c_Q R at v_R, where R is the growth of the ratio of the two couplings from M_U down to v_R, and c_Q is the
cosine of the mixing of the quark doublet with the partner of the top:
  54: c_Q^2 = 1 - 1/r^2;
  45: 2 s_Q c_Q = 1/r, so c_Q >= 1/sqrt 2 for m >= x v_R and c_Q <= 1/sqrt 2 for m <= x v_R.

Running of y_b / y_tau. Up to v_R: the multi-loop table of Huang and Zhou, arXiv:2009.04851. The one-loop running is
corrected by a quadratic in log mu through its three points at 1e5, 1e8 and 1e12 GeV.
Above v_R: one loop in SU(3) x SU(2)_L x SU(2)_R x U(1)_X, X = (B-L)/2, for the couplings q H_L D^c and l H_R Delta,
plus the loops of the top's partner on the quark doublet. Not included: loops of the lepton partners, thresholds at
M_U, two loops above v_R. The factor k scales the wanted c_Q, to show how the answer moves when the relation is off;
a tau suppressed by its own mixing cosine c_T acts as k = c_T.

The masses are inputs, so this is a relation and not a derivation. Everything is reported and nothing is selected.

Usage: python3 computations/standard_model/higgs_pair_bottom_tau_probe.py
"""
from __future__ import annotations

from pathlib import Path

import higgs_pair_matching_probe as matching
import higgs_pair_scale_probe as pair
import proton_lifetime_unification_scales_probe as base
from flint import arb, ctx
from qou_substrate.witness import WitnessBuilder

W_DIR = Path(__file__).resolve().parent
OUT_DPS = 12
# (mu in GeV, m_b, m_tau) in the full Standard Model, tables 2 and 3 of arXiv:2009.04851
MASSES = (("1e5", "1.908", "1.78412"), ("1e8", "1.502", "1.77852"), ("1e12", "1.194", "1.73194"))
# light complete multiplets above v_R: Dynkin index (10 -> 1, 45 -> 8, 54 -> 12) summed over Weyl fermions
CONTENTS = {"54": {"54 + 10": 13, "54 + 3x10": 15}, "45": {"45 + 10": 9, "2x45 + 3x10": 19}}
FACTORS = ("0.7", "0.95", "1", "1.05", "1.3", "1.4")
TRIPLET_MASS_RATIO = 3  # illustration: mass of the isospin triplets of the 45 over that of the top's partner
RUN_STEPS, ITERATIONS = 400, 16


def mid(z):
    return arb(z.mid())


def mass_ratio(states, dt, log10_mt):
    """Function log10(mu) -> log(m_b/m_tau): one-loop running plus the table's residual, interpolated in log mu."""
    ten, pi2 = arb(10).log(), arb.pi() ** 2
    rate = [(-arb(3) / 2 * s[3] ** 2 - 8 * s[2] ** 2 + arb(10) / 3 * s[0] ** 2) / (16 * pi2) for s in states]
    total = [arb(0)]
    for a, b in zip(rate, rate[1:]):
        total.append(mid(total[-1] + (a + b) / 2 * dt))

    def one_loop(x):
        at = (x - log10_mt) * ten / dt
        n = int(at.mid().floor().unique_fmpz())
        return total[n] + (at - n) * (total[n + 1] - total[n])

    points = [(arb(mu).log() / ten, (arb(b) / arb(t)).log()) for mu, b, t in MASSES]
    points = [(x, value - one_loop(x)) for x, value in points]

    def value(x):
        result = one_loop(x)
        for i, (xi, yi) in enumerate(points):
            for j, (xj, _) in enumerate(points):
                if j != i:
                    yi = yi * (x - xj) / (xi - xj)
            result += yi
        return result

    return value


def growth(case, ratio, state, index, log_span):
    """log of (x_D/x_Delta at v_R) / (the same at M_U); None if a coupling leaves the perturbative range."""
    pi = arb.pi()
    g_y, g_2, g_3, y = state[:4]
    a3, a2, ay = (4 * pi / g**2 for g in (g_3, g_2, g_y))
    ax, extra = ay - a2, arb(2 * index) / 3
    b3, b2, bx = 7 - extra, arb(19) / 6 - extra, -3 - 2 * extra / 3
    # field renormalisation from the partner's loops, and for the 45 the vertex with the charged Higgs
    partner = (ratio * y) ** 2 * (arb(1) if case == "54" else -arb(1) / 2)
    total, h = arb(0), log_span / RUN_STEPS
    for i in range(RUN_STEPS):
        t = (i + arb("0.5")) * h / (2 * pi)
        inverse = (a3 + b3 * t, a2 + b2 * t, ax + bx * t)
        if not all(z > 2 for z in inverse):
            return None
        s3, s2, sx = (4 * pi / z for z in inverse)
        total += 8 * s3 - arb(9) / 2 * s2 - sx / 3 - partner
    return mid(total * h / (16 * pi**2))


def ratio_from_cosine(case, c):
    """(matching case, r) with c_Q(r) = c."""
    if case == "54":
        return "54", 1 / (1 - c**2).sqrt()
    return ("45" if c >= 1 / arb(2).sqrt() else "45-"), 1 / (2 * c * (1 - c**2).sqrt())


def main() -> int:
    wb = WitnessBuilder("higgs-pair-bottom-tau", engine="python-flint", output_dir=W_DIR)
    wb.set_output_dps(OUT_DPS)
    data = wb.add_upstream(W_DIR / "higgs-vacuum-stability-and-rge-bridge.witness.json")["data"]
    arms = data["rge_integration_results_85dps"]
    ctx.dps = 40
    ten = arb(10).log()
    log10_mt = arb(data["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"]).log() / ten
    em, m_z = base.ball(pair.MEASURED["alpha_em_inv_MZ"]), base.ball(pair.MEASURED["M_Z_GeV"])
    two_pi = 2 * arb.pi()
    sm, lr = base.balls(base.standard_model(1)), base.balls(pair.pair_stage())

    def angle(log10_mr, alpha_s):
        low = (mid(log10_mr) * ten - m_z.log()) / two_pi

        def couplings(u, high):
            a1, a2, a3 = base.low_energy(u, (None, high, low), None, lr, sm, True)
            return a1 * 5 / 3 + a2, a3

        u, high = base.solve(couplings, (em, 1 / base.ball(alpha_s)), (46, 2))
        a2 = base.low_energy(u, (None, high, low), None, lr, sm, True)[1]
        return a2 / em, (m_z.log() + two_pi * (low + high)) / ten

    rows, unsolved, residual = [], [], arb(0)
    for arm, alpha_s in matching.ALPHA_S.items():
        states, dt = matching.trajectory(arms[arm]["y0_mt"], log10_mt)
        log_ratio = mass_ratio(states, dt, log10_mt)
        for order, shift in (("2L", "0"), ("3L", matching.LOOP3)):

            def stage(kind, ratio):
                hit = matching.crossing(states, dt, log10_mt, lambda s: matching.delta_gauge(s[1], s[0])
                                        + matching.delta_top(kind, ratio, s[3])[0])
                if hit is None:
                    return None
                log10_v, s = mid(hit[0] + arb(shift)), hit[1]
                return log10_v, s, *angle(log10_v + (s[1] / arb(2).sqrt()).log() / ten, alpha_s)

            for case, contents in CONTENTS.items():
                for content, index in contents.items():
                    for k in FACTORS:
                        c = arb("0.65")
                        for _ in range(ITERATIONS):
                            kind, ratio = ratio_from_cosine(case, c)
                            at = stage(kind, mid(ratio))
                            grown = at and growth(case, ratio, at[1], index, (at[3] - at[0]) * ten)
                            if grown is None:
                                break
                            previous, c = c, mid(arb(k) * (log_ratio(at[0]) - grown).exp())
                            if not c < arb("0.95"):
                                grown = None
                                break
                        if grown is None:
                            unsolved.append([arm, order, case, content, k])
                            continue
                        residual = max(residual, abs(c - previous), key=lambda z: float(z.mid()))
                        rows.append({
                            "arm": arm, "order": order, "partner": case, "content": content, "k": k,
                            "solution": {"54": "single", "45": "m >= x v_R", "45-": "m <= x v_R"}[kind],
                            "log10_vR_GeV": base.text(at[0]), "log10_MU_GeV": base.text(at[3]),
                            "yb_over_ytau_at_vR": base.text(log_ratio(at[0]).exp()),
                            "growth_MU_to_vR": base.text(grown.exp()), "cos_Q": base.text(c),
                            "x_over_yt": base.text(ratio), "sin2": base.text(at[2])})

    def span(case, factors, key):
        values = [base.ball(r[key]) for r in rows if r["partner"] == case and r["k"] in factors]
        return {"min": base.text(min(values)), "max": base.text(max(values))}

    near = ("0.95", "1", "1.05")
    summary = {f"partner_{case}": {
        **{key: span(case, ("1",), key) for key in ("cos_Q", "x_over_yt", "sin2")},
        "sin2_five_percent": span(case, near, "sin2")} for case in CONTENTS}
    summary["partner_45_k07_sin2"] = span("45", ("0.7",), "sin2")
    summary["partner_45_k13_sin2"] = span("45", ("1.3",), "sin2")
    summary["partner_45_k14_sin2"] = span("45", ("1.4",), "sin2")
    # One loop: without the triplets (1,3,1) and (1,1,3) the slopes of both isospins change by 4/3 over log(m_T/m_Q).
    # With alpha_EM and alpha_s fixed, 1/alpha_2 at M_Z falls by (2/3) log(m_T/m_Q) / 2 pi.
    summary["triplet_shift_45"] = base.text(-arb(2) / 3 * arb(TRIPLET_MASS_RATIO).log() / two_pi / em)
    summary["input_one_sigma"] = wb.add_upstream(W_DIR / "higgs-pair-scale.witness.json")["data"][
        "runs"]["2loop"]["one_sigma_total"]
    wb.add_assertion(name="fixed_point_reached", computed=str(bool(residual < arb("1e-6"))), expected="True",
                     tolerance="0", source="iteration c -> r -> c")
    main_rows = [u for u in unsolved if u[4] in near]
    wb.add_assertion(name="every_row_within_five_percent_solved", computed=str(len(main_rows)), expected="0",
                     tolerance="0", source="c_Q < 0.95 and perturbative couplings")
    wb.set_description("Ratio x/y_t of the heavy top partner's coupling from the measured bottom and tau masses, for a "
                       "partner in the 54 and in the 45 of SO(10), and the resulting sin^2 theta_W at M_Z.")
    wb.set_content_block("rem:higgs-pair-bottom-tau")
    wb.add_caveat("m_b, m_tau, alpha_EM and M_Z are measured inputs. A relation, not a prediction from q0.")
    wb.add_caveat("Assumes equal couplings of the bottom's and the tau's partner at M_U, and an unsuppressed tau.")
    wb.add_caveat("The errors of m_t, m_H and alpha_s are not in the ranges; input_one_sigma is larger than the gap "
                  "between the two partners.")
    wb.add_caveat("One loop above v_R; no loops of lepton partners and no thresholds at M_U. The 5% is a guess.")
    wb.add_data("selected", "none")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("summary", summary)
    wb.add_data("unsolved", unsolved)
    wb.add_data("rows", rows)
    path = wb.save({"q0Anchor": "proton", "work_dps": 40, "out_dps": OUT_DPS})
    for r in rows:
        print(r["arm"][4:7], r["order"], r["partner"], r["content"], r["k"], r["solution"], *(
            r[key][:7] for key in ("yb_over_ytau_at_vR", "growth_MU_to_vR", "cos_Q", "x_over_yt", "sin2")))
    for key, value in summary.items():
        print(key, value)
    print("residual", residual.str(3), "unsolved", unsolved, "->", path)
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
