#!/usr/bin/env python3
"""EXPLORATORY / DIAGNOSTIC scope-(a) probe: one additive (log) energy scale on
charge-sector weights cannot carry both the electron and the n-p split.

Audit: docs/audits/2026-11-28-charge-sector-log-energy.md.
Lean:  QOU.Nuclear.ChargeSectorWeights (generic field) and
       QOU.Nuclear.ChargeSectorLogEnergy (archimedean half).

Every trace is exact in Q(q) (sympy, the 2x2 R-matrix of def:mass-identity with
K = diag(q, 1/q)); q enters numerically only at the end, at the proton pin
q_at(80). The scale is fixed by CAL-1 on the same functional,
Lambda = m_e / (-log Z_e), so (m_n - m_p)/m_e = (log Z_p - log Z_n)/(-log Z_e)
is a pure function of q. Measured masses enter only the comparison field.

Not pre-registered: the three normalisations (B, A, A') were listed before the
first run, but the first run already printed the comparison. No normalisation,
sector or scale is selected by the comparison; all are reported.
"""
from __future__ import annotations

import sys
from pathlib import Path

_ROOT = Path(__file__).resolve().parents[3]
if str(_ROOT / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_ROOT / "tools" / "qou-substrate" / "python"))

import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate import constants as C  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 80
OUT_DPS = 50
set_compute_dps(WORK_DPS)

q = sp.symbols("q", positive=True)


def r_matrix():
    R = sp.zeros(4, 4)
    R[0, 0] = q
    R[3, 3] = q
    R[1, 2] = 1
    R[2, 1] = 1
    R[1, 1] = q - 1 / q
    return R


R = r_matrix()
RI = R.inv()


def gen(n: int, i: int, inv: bool):
    return sp.kronecker_product(sp.eye(2 ** i), RI if inv else R, sp.eye(2 ** (n - i - 2)))


def sector_traces(n: int, word: list[int]) -> dict[int, sp.Expr]:
    """tr_W rho(word) on each K-weight sector K = q^k, k = n - 2d."""
    M = sp.eye(2 ** n)
    for a in word:
        M = M * gen(n, abs(a) - 1, a < 0)
    out: dict[int, sp.Expr] = {}
    for s in range(2 ** n):
        k = n - 2 * bin(s).count("1")
        out[k] = out.get(k, 0) + M[s, s]
    return {k: sp.factor(sp.simplify(v)) for k, v in out.items()}


def writhe(word: list[int]) -> int:
    return sum(1 if a > 0 else -1 for a in word)


NUCLEON = [1, -2] * 3          # beta_Bor = (s1 s2^-1)^3, same word for p and n
ELECTRON = [1, 2, 1]           # s0 s1 s0, Hopf closure (ruling 2026-11-21)
TWO = q + 1 / q


def weight(k: int, t: sp.Expr, w: int, norm: str) -> sp.Expr:
    frame = q ** (-2 * w)
    if norm == "B":
        return frame * q ** k * t
    if norm == "A":
        return q ** k * t / TWO ** 3
    if norm == "A'":
        return frame * q ** k * t / TWO ** 3
    raise ValueError(norm)


def main() -> int:
    q0 = q_at(WORK_DPS)
    tn = sector_traces(3, NUCLEON)
    te = sector_traces(3, ELECTRON)
    wn, we = writhe(NUCLEON), writhe(ELECTRON)

    measured = (mp.mpf(C.M_N_MEV_STR) - mp.mpf(C.M_P_MEV_STR)) / mp.mpf(C.M_E_MEV_STR)

    rows = {}
    for norm in ("B", "A", "A'"):
        Zp = weight(1, tn[1], wn, norm)
        Zn = weight(-1, tn[-1], wn, norm)
        Ze = weight(-3, te[-3], we, norm)
        ratio_np = sp.simplify(Zn / Zp)
        r = sp.simplify((sp.log(Zp) - sp.log(Zn)) / (-sp.log(Ze)))
        f = sp.lambdify(q, r, "mpmath")
        fp = sp.lambdify(q, sp.simplify(-sp.log(Zp) / (-sp.log(Ze))), "mpmath")
        sectors = {}
        for k in sorted(te, reverse=True):
            Zek = weight(k, te[k], we, norm)
            ee = -mp.log(sp.lambdify(q, Zek, "mpmath")(q0))
            # Z_e = 1 on a sector means zero electron energy: CAL-1 cannot fix a scale there.
            sectors[str(k)] = "undefined (E_e = 0)" if ee == 0 else fmt(2 * mp.log(q0) / ee, dps=OUT_DPS)
        # Euler (mass) chart of the energy-scale bridge (docs/audits/2026-11-27-energy-scale-bridge.md):
        # E1(X) = m_e * w_X / w_e, w = q d/dq log Z. Also additive on split unions.
        wfun = lambda Z: sp.simplify(q * sp.diff(sp.log(Z), q))
        wp_, wn_, we_ = wfun(Zp), wfun(Zn), wfun(Ze)
        r1 = sp.simplify((wn_ - wp_) / we_)
        mass_chart = {
            "w_e": str(sp.factor(we_)),
            "ratio_np_over_me_exact": str(sp.factor(r1)),
            "ratio_np_over_me_at_q0": fmt(sp.lambdify(q, r1, "mpmath")(q0), dps=OUT_DPS),
            "limit_q_to_1": str(sp.limit(r1, q, 1)),
            "proton_energy_over_me_at_q0": fmt(sp.lambdify(q, sp.simplify(wp_ / we_), "mpmath")(q0), dps=OUT_DPS),
        }
        print("   mass chart:", mass_chart["ratio_np_over_me_exact"], "| E_p/m_e:",
              mp.nstr(mp.mpf(mass_chart["proton_energy_over_me_at_q0"]), 8))
        rows[norm] = {
            "mass_chart_euler": mass_chart,
            "Zn_over_Zp": str(ratio_np),
            "Ze": str(sp.factor(Ze)),
            "ratio_np_over_me_exact": str(r),
            "ratio_np_over_me_at_q0": fmt(f(q0), dps=OUT_DPS),
            "limit_q_to_1": str(sp.limit(r, q, 1)),
            "limit_q_to_infinity": str(sp.limit(r, q, sp.oo)),
            "proton_energy_over_electron_at_q0": fmt(fp(q0), dps=OUT_DPS),
            "ratio_np_over_me_by_electron_sector_at_q0": sectors,
            "comparison_measured_over_model": fmt(measured / f(q0), dps=20),
        }
        print(norm, rows[norm]["ratio_np_over_me_exact"], "at q0:", mp.nstr(f(q0), 15),
              "| E_p/E_e:", mp.nstr(fp(q0), 10))

    ev = lambda e: sp.lambdify(q, e, "mpmath")(q0)
    # Legendre family E_c = -log Z - c q d/dq log Z in every normalisation; window where e and p > 0.
    legendre_all = {}
    for norm in ("B", "A", "A'"):
        zp, ze = weight(1, tn[1], wn, norm), weight(-3, te[-3], we, norm)
        le, lp = ev(-sp.log(ze)), ev(-sp.log(zp))
        w_e, w_p = ev(-q * sp.diff(sp.log(ze), q)), ev(-q * sp.diff(sp.log(zp), q))
        lo = -le / w_e if w_e > 0 else -mp.inf
        hi = -lp / w_p if w_p < 0 else mp.inf
        entry = {"c_window": [fmt(lo, dps=20), fmt(hi, dps=20)], "window_empty": bool(lo >= hi)}
        if lo < hi:
            entry["ratio_sup_on_window"] = fmt((2 * mp.log(q0) + 2 * hi) / (le + hi * w_e), dps=OUT_DPS)
        legendre_all[norm] = entry
        print("Legendre", norm, entry)
    # Markov stabilisation changes the parity of every K-sector label (k = n - 2d), so no sector of
    # a word on n strands has a same-label counterpart after stabilisation.
    te4 = sector_traces(4, ELECTRON + [3])
    parity_shift = all((k % 2) != (kk % 2) for k in te for kk in te4)
    # Full framing-corrected traces (def:mass-identity) are Markov invariant: check on the electron.
    full = lambda n, word: sp.simplify(q ** (-2 * writhe(word)) * sum(q ** k * v for k, v in sector_traces(n, word).items()))
    markov_full = sp.simplify(full(3, ELECTRON) - full(4, ELECTRON + [3])) == 0

    # Legendre family E_c = -log Z - c q d/dq log Z under A' (Lean bound).
    Zp_, Ze_ = weight(1, tn[1], wn, "A'"), weight(-3, te[-3], we, "A'")
    Le, Lp = ev(-sp.log(Ze_)), ev(-sp.log(Zp_))
    we_, wp_ = ev(-q * sp.diff(sp.log(Ze_), q)), ev(-q * sp.diff(sp.log(Zp_), q))
    c_min = -Le / we_                       # electron positive above this
    c_max = -Lp / wp_ if wp_ < 0 else mp.inf  # proton positive below this
    ratio_c = lambda cv: (2 * mp.log(q0) + 2 * cv) / (Le + cv * we_)
    legendre = {
        "electron_log_energy": fmt(Le, dps=OUT_DPS),
        "electron_euler_weight": fmt(we_, dps=OUT_DPS),
        "proton_log_energy": fmt(Lp, dps=OUT_DPS),
        "proton_euler_weight": fmt(wp_, dps=OUT_DPS),
        "c_window_electron_and_proton_positive": [fmt(c_min, dps=20), fmt(c_max, dps=20)],
        "ratio_at_c0_log_chart": fmt(ratio_c(0), dps=OUT_DPS),
        "ratio_sup_on_window": fmt(ratio_c(c_max), dps=OUT_DPS),
        "lean_bound_two_over_we": fmt(2 / we_, dps=OUT_DPS),
    }
    print("Legendre family A':", mp.nstr(ratio_c(c_max), 10), "sup; Lean bound 2/w_e =", mp.nstr(2 / we_, 10))

    needed_Ze_A = mp.e ** (-2 * mp.log(q0) / measured)
    lam_N = measured / (2 * mp.log(q0))
    e0_over_me = 1 / (q0 * (q0 - 1))
    abind_over_me = 8 * mp.catalan

    wb = WitnessBuilder(Path(__file__).stem, engine="mpmath+sympy")
    wb.set_description(
        "Exact charge-sector weights of beta_Bor (K = q^{+-1}) and the electron s0 s1 s0 "
        "(K = q^-3, from the affine charge map k = 2Q - 1 fixed by p and n), read with the "
        "additive energy E = -Lambda log Z and Lambda fixed by CAL-1 on the same functional. "
        "Reports (m_n - m_p)/m_e in normalisations B, A, A' (Lean QOU.Nuclear.ChargeSectorLogEnergy)."
    )
    wb.add_parameter("q0", fmt(q0, dps=OUT_DPS))
    wb.add_parameter("q0_pin", "proton (qou_substrate.constants.q_at)")
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_data("nucleon_sector_traces", {str(k): str(v) for k, v in tn.items()})
    wb.add_data("electron_sector_traces", {str(k): str(v) for k, v in te.items()})
    wb.add_data("normalisations", rows)
    wb.add_data("legendre_family_Aprime", legendre)
    wb.add_data("legendre_family_all_normalisations", legendre_all)
    wb.add_data("markov", {"sector_label_parity_flips_on_stabilisation": parity_shift,
                           "full_framed_trace_invariant_electron": bool(markov_full)})
    wb.add_data("comparison_only", {
        "measured_np_over_me": fmt(measured, dps=20),
        "Ze_A_that_would_match": fmt(needed_Ze_A, dps=20),
        "nucleon_scale_that_would_match_over_me": fmt(lam_N, dps=20),
        "E0_over_me": fmt(e0_over_me, dps=20),
        "alpha_bind_8G_over_me": fmt(abind_over_me, dps=20),
    })
    wb.add_assertion("nucleon_sectors_equal_trace", str(sp.simplify(tn[1] - tn[-1])), "0", 0,
                     source="QOU.BraidsAndKnots.NucleonWeightSpaceTraces.trace_word_eq")
    wb.add_assertion("electron_all_down_sector_trace_is_q3", str(sp.simplify(te[-3] - q ** 3)), "0", 0,
                     source="QOU.Nuclear.ChargeSectorWeights.electron_weight_A")
    wb.add_assertion("ratio_B_is_one_third", rows["B"]["ratio_np_over_me_exact"], "1/3", 0,
                     source="QOU.Nuclear.ChargeSectorLogEnergy.ratioB_eq_third")
    wb.add_assertion("ratio_A_below_two_thirds_at_q0",
                     int(mp.mpf(rows["A"]["ratio_np_over_me_at_q0"]) < mp.mpf(2) / 3), 1, 0,
                     source="QOU.Nuclear.ChargeSectorLogEnergy.ratioA_lt_two_thirds")
    wb.add_assertion("ratio_Aprime_below_two_ninths_at_q0",
                     int(mp.mpf(rows["A'"]["ratio_np_over_me_at_q0"]) < mp.mpf(2) / 9), 1, 0,
                     source="QOU.Nuclear.ChargeSectorLogEnergy.ratioA'_lt_two_ninths")
    wb.add_assertion("B_gives_negative_proton_energy",
                     int(mp.mpf(rows["B"]["proton_energy_over_electron_at_q0"]) < 0), 1, 0,
                     source="positivity excludes normalisation B")
    wb.add_assertion("mass_chart_gives_negative_proton_energy_in_every_normalisation",
                     int(all(mp.mpf(rows[k]["mass_chart_euler"]["proton_energy_over_me_at_q0"]) < 0
                             for k in rows)), 1, 0,
                     source="Euler chart E1 = m_e w_X / w_e (QOU.Observations.EnergyScaleBridge)")
    wb.add_assertion("sector_labels_not_markov_stable", int(parity_shift), 1, 0,
                     source="k = n - 2d changes parity with n")
    wb.add_assertion("full_framed_trace_markov_invariant", int(markov_full), 1, 0,
                     source="def:mass-identity")
    wb.add_assertion("legendre_B_window_empty", int(legendre_all["B"]["window_empty"]), 1, 0,
                     source="no c makes e and p both positive under B")
    wb.add_assertion("legendre_sup_below_lean_bound",
                     int(ratio_c(c_max) < 2 / we_ <= mp.mpf(1) / 3), 1, 0,
                     source="QOU.Nuclear.ChargeSectorLogEnergy.legendre_ratio_lt_third")
    wb.add_caveat(
        "Diagnostic, scope (a). Measured masses enter only comparison_only and the "
        "comparison_measured_over_model fields. Not pre-registered (see docstring). "
        "The antineutrino energy is taken as 0; the 6-strand pair word fixes none."
    )
    out = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, dps=OUT_DPS)})
    print(f"witness -> {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
