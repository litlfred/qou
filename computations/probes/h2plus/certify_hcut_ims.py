#!/usr/bin/env python3
"""H_cut, part 2 (issue 16411): localise the Kato-Temple gap step to the C3 window.

Exact rationals. The C5.4c lower bounds need, for the effective Hamiltonian with the corrections
switched on for every R (H_full), the gap fact lambda_{k+1}(H_full) >= beta_k = E_{k+1}(M'), the
re-scaled Morse level. C5.4c proves it for H_cut (corrections on the window [3/5, 61/10] only) through
H_cut >= c_min (-d^2) + M' on the whole half-line. For H_full that route needs c(R) >= c_min for every
R, i.e. a global bound on W_par. This script replaces it by an IMS localisation in R.

Partition. J_in = sin(theta), J_out = cos(theta), theta(R) = 0 for R <= a0 and R >= b1, = pi/2 on
[a1, b0], linear on the two transitions T_lo = [a0, a1] = [3/5, 9/10] and T_hi = [b0, b1] = [4, 61/10].
So J_in is supported in the window and J_in^2 + J_out^2 = 1. For -(d/dR) c (d/dR):
    H_full = J_in H_full J_in + J_out H_full J_out - e,   e = c theta'^2,
and theta' = (pi/2)/L on a transition of length L, 0 elsewhere. W_par >= 0 (a sum of non-negative
terms), so c <= 1/(2 mu) and e <= e_max(L) = (11/7)^2 / (2 mu L^2) (pi/2 < 11/7).

Inside (J_in f is supported in the window, where H_full = H_cut, c >= c_min and c_perp >= 0):
    <J_in f, H_full J_in f> >= c_min ||(J_in f)'||^2 + int (U_lo + dU_lo) |J_in f|^2.
  Check (a): on every C2 cell of the window, U_lo + dU_lo - M'_hi >= e_max on T_lo, T_hi and >= 0
  elsewhere (the latter is C5.4c's own check). Then J_in (H_full - e) J_in >= J_in h J_in with
  h = c_min (-d^2) + M'.
Outside (J_out f is supported in [0, a1] u [b0, inf)): IF c >= 0 and c_perp >= 0 there, then
    <J_out f, H_full J_out f> >= int (U + dU) |J_out f|^2.
  Check (b): U~ + dU_lo - e >= beta_max on the transition cells, and U~ - delta >= beta_max on every
  region outside the window (delta = 114 alpha^2 from certify_hcut_potential.py; U~ the C2 envelope,
  1/R - 2 below the C2 range, E_el,lo(R_last) beyond it).
Count. With (a) and (b), q_full(f) >= q_h(J_in f) + beta ||J_out f||^2, so the number of eigenvalues of
H_full below beta is at most that of h (min-max: f -> (J_in f, J_out f) is an isometry). That is the
gap fact, for every v <= 2 and N <= 2.

What is left (named hypothesis H_pos): c >= 0 and c_perp >= 0 outside the window, that is
W_par(R) <= mu/2 and W_perp(R)/R^2 <= mu/2 for R < 3/5 and R > 61/10 (mu/2 ~ 459; the probe values are
~ 0.1). The old requirement was W_par <= ~8 everywhere plus the potential shift DC; both are gone.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as F
from pathlib import Path
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB  # q0Anchor stamp (qou-3f7a)

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parents[1]))
import certify_c2_envelope as ENV  # noqa: E402
import certify_c3_levels as C3  # noqa: E402
import certify_c3_lower as C3L  # noqa: E402
import certify_c54_levels as L  # noqa: E402
import certify_hcut_potential as HP  # noqa: E402

MU = C3.MU
WIT = HERE / "h2plus-hcut-ims.witness.json"
T_LO = (F(3, 5), F(9, 10))
T_HI = (F(4), F(61, 10))
PI_HALF_UP = F(11, 7)


def e_max(T):
    L_ = T[1] - T[0]
    return PI_HALF_UP ** 2 / (2 * MU * L_ * L_)


def inside(R0, R1, T):
    return T[0] <= R0 and R1 <= T[1]


def run():
    rows = L.load_corr()
    keys = [r[0] for r in rows]
    _, wmax = L.mass_minorant(rows)
    c_min = 1 / (2 * MU) - wmax / MU ** 2
    ok_morse, _, levels = L.check_morse_corr(rows, c_min)
    beta = levels[3]                                 # E_{k+1} for k <= 2: the largest beta used
    Dp = C3L.M_L ** 2 * C3L.M_A ** 2 * c_min

    def mh(R):
        zl, zh = C3L.exp_bounds(-C3L.M_A * (R - C3L.M_RE))
        return C3L.M_C + Dp * max((1 - zl) ** 2, (1 - zh) ** 2)

    e_lo, e_hi = e_max(T_LO), e_max(T_HI)
    _, _, _, delta = HP.delta()
    a_in, b_out, off = {}, {}, None
    pts = ENV.load()
    for R0, R1, (A, B), _ in ENV.cells(pts):
        U = C3L.qmin(A, B + 1, 1 / R1, 1 / R0)
        if R0 < C3.A_ or R1 > C3.B_:
            g = U - delta - beta
            off = g if off is None else min(off, g)
            continue
        dU = L.lookup(rows, keys, R0, R1)[2][0]
        for name, T, e in (("lo", T_LO, e_lo), ("hi", T_HI, e_hi)):
            if inside(R0, R1, T):
                m_in = U + dU - max(mh(R0), mh(R1)) - e
                m_out = U + dU - e - beta
                a_in[name] = m_in if name not in a_in else min(a_in[name], m_in)
                b_out[name] = m_out if name not in b_out else min(b_out[name], m_out)
    R_first, R_last = pts[0][0], pts[-1][0]
    small = None                                     # [1/5, R_first]: U~ = 1/R - 2 >= 1/R_first - 2
    small = 1 / R_first - 2 - delta - beta
    tiny = 3 - delta - beta                          # R < 1/5: U~ >= 1/R - 2 >= 3
    tail = pts[-1][1][0] / (R_last * R_last) - delta - beta
    checks = {"morse_window": ok_morse, "a_lo": a_in["lo"] > 0, "a_hi": a_in["hi"] > 0,
              "b_lo": b_out["lo"] > 0, "b_hi": b_out["hi"] > 0, "off_cells": off > 0,
              "small": small > 0, "tiny": tiny > 0, "tail": tail > 0}
    return {"c_min": c_min, "beta": beta, "e_lo": e_lo, "e_hi": e_hi, "a": a_in, "b": b_out,
            "off": off, "small": small, "tiny": tiny, "tail": tail, "checks": checks}


if __name__ == "__main__":
    r = run()
    from decimal import Decimal
    f = lambda x: str(Decimal(f"{Decimal(x.numerator) / Decimal(x.denominator):.6g}").normalize())  # noqa: E731  (display only; every comparison is exact)
    ok = all(r["checks"].values())
    out = {"computation": "h2plus-hcut-ims", "issue": 16411, "arithmetic": "exact rationals",
           "transitions": {"low": [str(x) for x in T_LO], "high": [str(x) for x in T_HI]},
           "beta_max_Eh": f(r["beta"]), "e_max_Eh": {"low": f(r["e_lo"]), "high": f(r["e_hi"])},
           "margins_Eh": {"inside_low": f(r["a"]["lo"]), "inside_high": f(r["a"]["hi"]),
                          "outside_low_transition": f(r["b"]["lo"]), "outside_high_transition": f(r["b"]["hi"]),
                          "envelope_cells_off_window": f(r["off"]), "R_in_[1/5,R_first]": f(r["small"]),
                          "R_below_1/5": f(r["tiny"]), "R_above_R_last": f(r["tail"])},
           "theorem": "if c >= 0 and c_perp >= 0 outside the window (W_par <= mu/2, W_perp/R^2 <= mu/2), "
                      "H_full has at most k+1 eigenvalues below E_{k+1}(M') for k <= 2, N <= 2: the C5.4c "
                      "Kato-Temple bounds hold for the corrections switched on at every R",
           "open": "H_pos: W_par <= mu/2 and W_perp/R^2 <= mu/2 for R outside [3/5, 61/10]",
           "assertions": [{"name": k, "passed": v} for k, v in r["checks"].items()]}
    out["allPassed"] = ok
    WIT.write_text(json.dumps(_WB.stamp_staleness_metadata(q0_stamped(
        out,
        "independent",
        reason="reads no value of q0: certified H2+ IMS operator localisation cut bounds in atomic units",
    ), script_path=__file__, engine=None, q0_anchor=False), indent=2) + "\n")
    print(json.dumps(out, indent=2))
    sys.exit(0 if ok else 1)
