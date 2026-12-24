#!/usr/bin/env python3
"""Where can a factor above 1 enter the D-frame Q_beta row?  (bean qou-cds1, Dec 5 2026)

Follow-up to ``qbeta_d_frame_ck_ladder_exact_probe.py`` (PR #11616).  Audit:
``docs/audits/2026-12-05-qbeta-d-frame-factor-above-one.md``.

Question (lead relayed from the accuracy thread): the C-frame cos factor is <= 1, while the
ruled base needs a factor above 1.  Which object (base, assembly or element) can supply it?

What this probe computes (exact rationals; q0 enters only as the located cut, comparison only)
------------------------------------------------------------------------------------------
1. Ladder invariance.  Every ladder prod_k (1 + c_k x^k), x = hbar_q, equals 1 at x = 0, for
   any rungs c_k of either sign.  So no ladder, D-frame or C-frame, can change the classical
   value R(0) = 3/4.  The scored D-frame ladder is exactly the flow R(x0)/R(0) = 0.9129 at q0.
   (The D ladder does have positive rungs, c_2 = 3/2 and c_3 = 1/2, so it is outside the premise
   of ``LadderFactorBound.ladder_lt_of_rungs``; it still lands below 1 at q0.)
2. Every reading on record that changes R(0), written as a multiplier M(x) on the scored row:
      A  Markov trace, /[2]^3 (scored, C1)            M = 1                      M(0) = 1
      B  per-state expectation, /dim W = 3 (M6, #11677) M = [2]^3 / 3              M(0) = 8/3
      C  weak-current-inserted loop EF/FE (front G, #11656 §11)  M = 1 - q^4 (q^4+q^2+1)/P  M(0) = 2
      D  other loop order (control, same audit)         M = -q^4 (q^4+q^2+1)/P    M(0) = 1
   For each: the combined row R*M as one rational function of x, its product ladder
   (c_1..c_8, all exact), its smallest zero in (0, 1) (which sets the ladder's radius), and the
   value at q0 as a comparison only.
3. Nothing is selected.  Each reading is computed for every row the same way; the measured
   Q_beta appears only as a printed comparison column and is used in no test.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as Fr
from pathlib import Path
from qou_substrate.witness import q0_stamped  # noqa: E402

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent))

import qbeta_d_frame_ck_ladder_exact_probe as L  # noqa: E402
from codata_2022_source import M_E_MEV  # noqa: E402

N_RUNGS = 16
ONE_M_X = [Fr(1), Fr(-1)]
TWO_Q = [Fr(2), Fr(-2), Fr(1)]          # (1-x)^2 [2]_q = x^2 - 2x + 2


def pt0():
    """(1 - x)^12 P(q) with q = 1/(1 - x)."""
    out = [Fr(0)]
    for j, pj in enumerate(L.P_Q):
        if pj:
            out = L.padd(out, [pj * c for c in L.ppow(ONE_M_X, 12 - j)])
    return out


def loop_extra():
    """(1 - x)^12 q^4 (q^4 + q^2 + 1) = (1-x)^4 + (1-x)^6 + (1-x)^8."""
    return L.padd(L.padd(L.ppow(ONE_M_X, 4), L.ppow(ONE_M_X, 6)), L.ppow(ONE_M_X, 8))


def readings():
    """name -> (M_num, M_den) polynomials in x, multiplier on the scored row."""
    P0 = pt0()
    ex = loop_extra()
    return {
        "A_markov_scored": ([Fr(1)], [Fr(1)]),
        "B_per_state_dimW": (L.ppow(TWO_Q, 3), [3 * c for c in L.ppow(ONE_M_X, 3)]),
        "C_current_loop": (L.padd(P0, [-c for c in ex]), P0),
        "D_other_order_control": ([-c for c in ex], P0),
    }


def check_multipliers_against_q():
    """Each M(x) must equal its q-form at exact rational q (ties the x-forms to the audit's q-forms)."""
    ok = True
    for q in (Fr(11, 10), Fr(23, 20), Fr(7, 5)):
        x = 1 - 1 / q
        P = L.peval(L.P_Q, q)
        two = q + 1 / q
        three = q * q + 1 + 1 / (q * q)
        eps = (q * q - 1) * P / (q ** 4 * (q * q + 1) ** 3)
        extra = (1 / q - q) * three / two ** 3          # (q^-1 - q)[3]/[2]^3, #11656 §11
        want = {
            "A_markov_scored": Fr(1),
            "B_per_state_dimW": two ** 3 / 3,
            "C_current_loop": (eps + extra) / eps,
            "D_other_order_control": extra / eps,
        }
        for k, (mn, md) in readings().items():
            ok &= L.peval(mn, x) / L.peval(md, x) == want[k]
    return ok


def smallest_zero(poly, lo=Fr(0), hi=Fr(99, 100), steps=990):
    """Smallest sign change of poly on (lo, hi) by a grid then exact bisection; None if none."""
    prev_x, prev_v = lo + Fr(1, 10 ** 6), None
    prev_v = L.peval(poly, prev_x)
    for i in range(1, steps + 1):
        x = lo + (hi - lo) * Fr(i, steps)
        v = L.peval(poly, x)
        if prev_v * v < 0:
            a, b = prev_x, x
            for _ in range(70):
                m = (a + b) / 2
                if L.peval(poly, a) * L.peval(poly, m) <= 0:
                    b = m
                else:
                    a = m
            return (a + b) / 2
        prev_x, prev_v = x, v
    return None


def main() -> int:
    num, den = L.numerator_den()
    n_ser = N_RUNGS + 2
    q0w = json.loads(L.Q0_WITNESS.read_text())
    cut = q0w["data"]["q0_one_term"]["cut"]

    def parse(s):
        n_, p = s.split("/10^")
        return Fr(int(n_), 10 ** int(p))
    q0 = (parse(cut["lo"]) + parse(cut["hi"])) / 2
    x0 = 1 - 1 / q0
    me = Fr(str(M_E_MEV))
    q_meas = None
    try:
        from codata_2022_source import M_N_MEV, M_P_MEV  # comparison only
        q_meas = Fr(str(M_N_MEV)) - Fr(str(M_P_MEV)) - me
    except Exception:  # noqa: BLE001
        pass

    # 1. ladder invariance at x = 0 (any rungs) and the scored flow factor
    R0 = L.peval(num, Fr(0)) / L.peval(den, Fr(0))
    Rx0 = L.peval(num, x0) / L.peval(den, x0)
    arbitrary = [Fr(7), Fr(-3, 2), Fr(5), Fr(-11)]
    prod_at_0 = Fr(1)
    for k, c in enumerate(arbitrary, start=1):
        prod_at_0 *= 1 + c * Fr(0) ** k
    invariance_ok = prod_at_0 == 1 and R0 == Fr(3, 4)

    mult_ok = check_multipliers_against_q()
    rows = {}
    for name, (mn, md) in readings().items():
        rn, rd = L.pmul(num, mn), L.pmul(den, md)
        # cancel a common factor Pt0 when the reading divides by it (C, D): R num carries -Pt0
        ser = L.trunc(L.pmul(rn, L.series_inv(rd, n_ser)), n_ser)
        lead = ser[0]
        cs = L.product_ladder([c / lead for c in ser], N_RUNGS)
        # the combined row's numerator after cancelling Pt0 (R num = -Pt0*((1-x)^4+1)):
        if name in ("C_current_loop", "D_other_order_control"):
            zero_poly = L.pmul(mn, L.padd(L.ppow(ONE_M_X, 4), [Fr(1)]))
        else:
            zero_poly = L.pmul(num, mn)
        xz = smallest_zero(zero_poly)
        val = L.peval(rn, x0) / L.peval(rd, x0)
        rows[name] = {
            "M_at_0": str(L.peval(mn, Fr(0)) / L.peval(md, Fr(0))),
            "row_at_0_Qbeta_over_me": str(lead),
            "c_1_to_8": [str(c) for c in cs[:8]],
            "c_in_Z_1_6": all(L.den_pow6(c) for c in cs),
            "flow_factor_at_q0": f"{float(val / lead):.10f}",
            "smallest_zero_x": None if xz is None else f"{float(xz):.8f}",
            "smallest_zero_q": None if xz is None else f"{float(1 / (1 - xz)):.8f}",
            "rung_gain_x0_over_xstar": None if xz is None else f"{float(x0 / xz):.4f}",
            "Qbeta_MeV_at_q0_comparison_only": f"{float(val * me):.10f}",
        }

    # the per-state and current readings have the same classical class change? record ratio C/B
    print("ladder invariance at x=0, R(0)=3/4:", invariance_ok)
    print("multipliers match their q-forms:", mult_ok)
    print("scored flow factor R(x0)/R(0):", f"{float(Rx0 / R0):.10f}")
    for k, v in rows.items():
        print(k, json.dumps(v))
    if q_meas is not None:
        print("measured Q_beta (comparison only, used in no test):", f"{float(q_meas):.8f}")

    checks = {
        "ladder_invariance_at_zero": invariance_ok,
        "multipliers_match_q_forms": mult_ok,
        "scored_lead_3_4": rows["A_markov_scored"]["row_at_0_Qbeta_over_me"] == "3/4",
        "per_state_lead_2": rows["B_per_state_dimW"]["row_at_0_Qbeta_over_me"] == "2",
        "current_loop_lead_3_2": rows["C_current_loop"]["row_at_0_Qbeta_over_me"] == "3/2",
        "control_lead_3_4": rows["D_other_order_control"]["row_at_0_Qbeta_over_me"] == "3/4",
        "scored_rungs_match_pr11616": rows["A_markov_scored"]["c_1_to_8"][:4] == ["-1", "3/2", "1/2", "-15"],
    }
    out = {
        "kind": "probe-witness",
        "id": "qbeta-d-frame-factor-above-one",
        "bean": "qou-cds1",
        "audit": "docs/audits/2026-12-05-qbeta-d-frame-factor-above-one.md",
        "q0_source": "probes/q0-80dps-anchor-roundtrip.witness.json (cut midpoint; comparison only)",
        "scored_flow_factor_at_q0": f"{float(Rx0 / R0):.10f}",
        "readings": rows,
        "measured_Qbeta_MeV_comparison_only": None if q_meas is None else f"{float(q_meas):.8f}",
        "checks": checks,
        "not_claimed": [
            "No reading is selected or adopted; replacing C1 or the normalisation is the owner's card.",
            "The measured Q_beta is a comparison column only.",
        ],
    }
    (HERE / "qbeta-d-frame-factor-above-one.witness.json").write_text(json.dumps(q0_stamped(out, "proton"), indent=2) + "\n")
    print(f"{sum(checks.values())}/{len(checks)} checks pass")
    return 0 if all(checks.values()) else 1


if __name__ == "__main__":
    sys.exit(main())
