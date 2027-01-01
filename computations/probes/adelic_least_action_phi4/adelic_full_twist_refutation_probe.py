#!/usr/bin/env python3
"""Exact-arithmetic verification of the Phi_4 and Phi_8 non-cancelling counterexamples
to conj:adelic-least-action (issue #21641, bean qou-0fgy).

Exact integer and Fraction arithmetic only; zero floats.
Verifies:
1. Central pure positive 3-braid family F_M = {Delta^(2r) = (s1 s2)^(3r) : 1 <= r <= 6}:
   - Exact cleared trace identity (q^2 + 1)^2 * tr_M(T_{(s1 s2)^k}) = q^(2k+4) + q^(2k) + c_k q^2.
   - At Phi_4(q) = q^2 + 1:
       odd r (Delta^2, Delta^6, Delta^10):  a_{Phi_4} = 2, init = -4
       even r = 2m (Delta^4, Delta^8, Delta^12): a_{Phi_4} = 1, init = -12*m
   - All initial coefficients are strictly negative integers, hence lie in (-1) * Q_{>0}
     (strictly non-cancelling at Phi_4), yet a_{Phi_4}(Delta^4) = 1 < 2 = a_{Phi_4}(Delta^2)
     while a_inf(Delta^2) = 6 < 12 = a_inf(Delta^4).
2. Pure positive 8-braid pair F_{Phi_8} = {s1^4, s1^2 s3^2 s5^2 s7^2}:
   - At Phi_8(q) = q^4 + 1:
       s1^4:            a_{Phi_8} = 0,  init = -1
       s1^2 s3^2 s5^2 s7^2: a_{Phi_8} = -4, init = -1/4
   - Both initial coefficients lie in (-1) * Q_{>0} (strictly non-cancelling at Phi_8),
     yet a_{Phi_8}(s1^2 s3^2 s5^2 s7^2) = -4 < 0 = a_{Phi_8}(s1^4) while a_inf(s1^4) = 4 < 8.
3. Universal triviality at Phi_1(q) = q - 1 and Phi_2(q) = q + 1 (every tested word is a unit).

Run from repo root:
  python3 -I computations/probes/adelic_least_action_phi4/adelic_full_twist_refutation_probe.py
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction as Fr
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "adelic_least_action"))
from adelic_least_action_probe import (  # noqa: E402
    cancelling_status, cyclotomic, pdivmod, pmul, trace_parts, valuation_and_initial)


def main() -> None:
    # 1. Verify closed-form 3-strand Markov trace on (s1 s2)^k for k = 1..18
    closed_form_ok = True
    for k in range(1, 19):
        w = [1, 2] * k
        lo, P, J = trace_parts(w)
        assert J <= 2, f"unexpected J={J} for k={k}"
        num = P
        for _ in range(2 - J):
            num = pmul(num, [1, 0, 1])
        got = {lo + i: c for i, c in enumerate(num) if c != 0}
        ck = 2 if k % 3 == 0 else -1
        exp: dict[int, int] = {}
        for e, val in ((2 * k + 4, 1), (2 * k, 1), (2, ck)):
            exp[e] = exp.get(e, 0) + val
        exp = {e: val for e, val in exp.items() if val != 0}
        if got != exp:
            closed_form_ok = False
            raise AssertionError(f"closed-form mismatch at k={k}: {got} vs {exp}")

    # 2. Central pure positive 3-braid family F_6 = {Delta^(2r) : r = 1..6}
    phi4_rows = []
    phi4_inits = []
    for r in range(1, 7):
        k = 3 * r
        w = [1, 2] * k
        lo, P, J = trace_parts(w)
        v_inf, i_inf = valuation_and_initial(lo, P, J, "inf")
        v_4, i_4 = valuation_and_initial(lo, P, J, "Phi4")
        v_1, i_1 = valuation_and_initial(lo, P, J, "Phi1")
        v_2, i_2 = valuation_and_initial(lo, P, J, "Phi2")
        assert isinstance(i_4, Fr) and i_4 < 0
        expected_v4 = -2 if r % 2 == 1 else -1
        expected_i4 = Fr(-4) if r % 2 == 1 else Fr(-6 * r)
        assert v_4 == expected_v4 and i_4 == expected_i4
        assert v_1 == 0 and v_2 == 0
        phi4_inits.append(i_4)
        phi4_rows.append({
            "word": f"Delta^{2*r} = (s1 s2)^{k}",
            "crossings": 2 * k,
            "a_inf": -v_inf,
            "init_inf": str(i_inf),
            "a_Phi4": -v_4,
            "init_Phi4": str(i_4),
            "a_Phi1": -v_1,
            "a_Phi2": -v_2,
        })

    phi4_status = cancelling_status(phi4_inits)
    assert phi4_status == "non-cancelling (up to the unit -1)", phi4_status
    phi4_selected = phi4_rows[0]  # Delta^2 (6 crossings)
    phi4_min_action = min(row["a_Phi4"] for row in phi4_rows)
    phi4_refuted = (phi4_status.startswith("non-cancelling")
                    and phi4_min_action < phi4_selected["a_Phi4"])
    assert phi4_refuted

    # 3. Pure positive 8-braid pair {s1^4, s1^2 s3^2 s5^2 s7^2} at Phi_8(q) = q^4 + 1
    # Note: disjoint generators commute and factor in the Markov trace, so
    # tr(T_{s1^2 s3^2 s5^2 s7^2}) = tr(T_{s1^2})^4 = ((q^4 + 1) / (q^2 + 1))^4.
    lo_s14, P_s14, J_s14 = trace_parts([1, 1, 1, 1])
    v8_s14, i8_s14 = valuation_and_initial(lo_s14, P_s14, J_s14, "Phi8")
    vinf_s14, _ = valuation_and_initial(lo_s14, P_s14, J_s14, "inf")
    assert v8_s14 == 0 and i8_s14 == Fr(-1) and -vinf_s14 == 4

    lo_s12, P_s12, J_s12 = trace_parts([1, 1])
    assert lo_s12 == 0 and P_s12 == [1, 0, 0, 0, 1] and J_s12 == 1
    # Fourth power: (q^4 + 1)^4 / (q^2 + 1)^4
    P_prod = [1]
    for _ in range(4):
        P_prod = pmul(P_prod, P_s12)
    v8_prod, i8_prod = valuation_and_initial(0, P_prod, 4, "Phi8")
    vinf_prod, _ = valuation_and_initial(0, P_prod, 4, "inf")
    assert v8_prod == 4 and i8_prod == Fr(-1, 4) and -vinf_prod == 8

    # Cross-check exact quotient (q^2 + 1)^4 + 4 = (q^4 + 1)(q^4 + 4q^2 + 5)
    q_rem, r_rem = pdivmod([5, 0, 4, 0, 6, 0, 4, 0, 1], cyclotomic(8))
    assert r_rem == [] and q_rem == [Fr(5), Fr(0), Fr(4), Fr(0), Fr(1)]

    phi8_status = cancelling_status([i8_s14, i8_prod])
    assert phi8_status == "non-cancelling (up to the unit -1)", phi8_status
    phi8_refuted = (phi8_status.startswith("non-cancelling")
                    and (-v8_prod) < (-v8_s14))
    assert phi8_refuted

    summary = {
        "closed_form_3strand_k_1_to_18": closed_form_ok,
        "phi4_family_F6": {
            "status": phi4_status,
            "selected_by_inf": phi4_selected["word"],
            "selected_a_Phi4": phi4_selected["a_Phi4"],
            "min_a_Phi4": phi4_min_action,
            "refutes_adelic_least_action": phi4_refuted,
            "rows": phi4_rows,
        },
        "phi8_pure_8braid_pair": {
            "status": phi8_status,
            "w1": {"word": "s1^4", "crossings": 4, "a_inf": -vinf_s14,
                   "a_Phi8": -v8_s14, "init_Phi8": str(i8_s14)},
            "w2": {"word": "s1^2 s3^2 s5^2 s7^2", "crossings": 8, "a_inf": -vinf_prod,
                   "a_Phi8": -v8_prod, "init_Phi8": str(i8_prod)},
            "refutes_adelic_least_action": phi8_refuted,
        },
    }
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
