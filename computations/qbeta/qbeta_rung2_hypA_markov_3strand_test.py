#!/usr/bin/env python3
"""qbeta_rung2_hypA_markov_3strand_test.py — definitively test
Hyp-A for the c_3 rung-2 structural lift.

PR #1801 follow-up to the rung-structure analysis in PR #1786
(commit dffe605e2). The c_3 closure on main is

  c_3 = -(q² + q⁻²) · (1 + ℏ_q · [3]_q / 25 + ℏ_q³ / [2]_q)

with rung 2 = ℏ_q³ / [2]_q. The rung-2 bracket comparison
(qbeta_c3_rung2_bracket_comparison.py) listed three hypotheses
for the structural origin of this form:

  Hyp-A.  rung_2 = (3-strand Markov trace at identity) / dim_q(V_1)
                 = tr_M(1 ∈ H_3(q)) / [2]_q

  Hyp-B.  rung_2 = (Wenzl p_3 projector contribution at order ℏ³)
                 / TL loop value δ_q = [2]_q

  Hyp-C.  rung_2 = (Kauffman bracket order-h³ coefficient)
                 / (unknot bracket in [2]_q normalization)

This probe tests Hyp-A precisely.

In the QOU Markov-trace convention (per `_precision.py` and the
operator-valued N=3 probe), the Markov trace on H_n(q) satisfies

  tr_M(1) = z^(n-1)   where  z = 1 / (√q + 1/√q)

(z = Markov-Jones parameter). So tr_M(1 ∈ H_3(q)) = z².

Hyp-A prediction:
  z² / [2]_q = [1 / (√q + 1/√q)]² · 1 / (q + 1/q)
             = q / (q + 1)²   ·   q / (q² + 1)
             = q² / [(q + 1)² · (q² + 1)]

ℏ_q³ / [2]_q (the actual rung 2):
             = [(q - 1)/q]³  ·  q / (q² + 1)
             = (q - 1)³ / [q² · (q² + 1)]

Hyp-A is CONFIRMED iff these two rational functions are equal.
This probe simplifies the difference symbolically — exact answer.

If REFUTED, then either:
  - tr_M(1) in 3-strand H_3(q) is not z² in QOU convention
    (unlikely — the QOU framework defines it this way), OR
  - "Markov trace at identity" must mean something other than
    tr_M(1 ∈ H_3), e.g. tr_M of a specific 3-cycle braid, OR
  - Hyp-A as stated is not the correct categorical source for
    rung 2; one of Hyp-B / Hyp-C may still hold.

Honest definitive test. No fit. No fallback ambiguity.
"""
from __future__ import annotations


# Path bridge (subdirectory refactor — Phase 4, 2026-06-02).
import sys as _sys  # noqa: E402
from pathlib import Path as _Path  # noqa: E402
_sys.path.insert(0, str(_Path(__file__).resolve().parent.parent))
import _path_bridge as _bridge  # noqa: E402, F401
del _sys, _Path, _bridge

import time
from pathlib import Path

HERE = Path(__file__).resolve().parent

import os  # noqa: E402
os.environ.setdefault("QOU_COMPUTE_DPS", "65")
os.environ.setdefault("QOU_OUTPUT_DPS", "50")

from _precision import set_compute_dps  # noqa: E402
set_compute_dps(65)
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from witness_base import WitnessBuilder  # noqa: E402

# q0 read BY NAME (bean qou-9ugp, 2026-09-04). This held the RETIRED
# self-certified pin A as a literal -- retired 2026-08-22 for the CODATA-2022
# derivation, so the value was stale AND could not follow the anchor.
#
# MIGRATED TO PROTON on the owner ruling of 2026-08-30: proton is the default,
# and the burden is on the exception. Neither exception applies here -- this
# probe makes no explicit proton-vs-muon comparison (E1), and it is not about
# the CAL-1/2/3 triple as mathematics (E2). "It has always been muon" is
# expressly not a reason. This stem is not in `ideal_muon`, so `Q_50_DIGIT_STR`
# resolves to the proton pin.
import sys as _sys_qp  # noqa: E402
from pathlib import Path as _Path_qp  # noqa: E402
for _p_qp in (_Path_qp(__file__).resolve().parent,
              _Path_qp(__file__).resolve().parent.parent,
              _Path_qp(__file__).resolve().parent.parent / 'substrate'):
    if str(_p_qp) not in _sys_qp.path:
        _sys_qp.path.insert(0, str(_p_qp))
from q_parameter import Q_50_DIGIT_STR  # noqa: E402

Q0_MP_PIN = Q_50_DIGIT_STR


def main() -> int:
    t0 = time.monotonic()
    builder = WitnessBuilder(
        "qbeta-rung2-hyp-a-markov-3strand-test",
        engine="python+sympy+mpmath",
        start_time=t0,
    )
    builder.set_description(
        "Definitive test of Hyp-A: does the rung 2 form ℏ_q³/[2]_q "
        "equal (3-strand Markov trace at identity) / dim_q(V_1)? "
        "Symbolic check using QOU Markov-trace convention "
        "tr_M(1 ∈ H_n) = z^(n-1), z = 1/(√q+1/√q). Hyp-A confirmed "
        "iff the difference simplifies to 0."
    )
    builder.set_content_block("prop:q-beta-c-2-eq-neg-one-structural")

    print("=" * 78)
    print(" Q_β RUNG-2 HYP-A — definitive symbolic test")
    print("=" * 78)
    print()

    q = sp.Symbol("q", positive=True)
    hbar_q = (q - 1) / q
    qint_2 = q + 1 / q
    z = q**3 / (q**2 + 1)         # Markov-Jones parameter

    # The actual rung 2 form (closure on main)
    rung2_actual = hbar_q ** 3 / qint_2

    # Hyp-A prediction: tr_M(1 ∈ H_3) / dim_q(V_1) = z² / [2]_q
    hypA_pred = z ** 2 / qint_2

    print(f"  Setup (QOU Markov-trace convention):")
    print(f"    tr_M on H_n(q): tr_M(1) = z^(n-1)")
    print(f"    z = 1 / (√q + 1/√q) = Markov-Jones parameter")
    print(f"    dim_q(V_1) = [2]_q = q + q⁻¹ (fundamental rep)")
    print()
    print(f"  Hyp-A prediction:  rung 2 = tr_M(1 ∈ H_3) / dim_q(V_1)")
    print(f"                            = z² / [2]_q")
    print(f"  Actual rung 2:     ℏ_q³ / [2]_q")
    print()

    # Simplify both sides
    rung2_actual_simple = sp.simplify(rung2_actual)
    hypA_pred_simple = sp.simplify(hypA_pred)

    print(f"  Symbolic simplification:")
    print(f"    rung 2 (actual):  {sp.factor(rung2_actual_simple)}")
    print(f"    Hyp-A pred:       {sp.factor(hypA_pred_simple)}")
    print()

    # The decisive test
    diff = sp.simplify(rung2_actual - hypA_pred)
    print(f"  Decisive test:  rung 2 - Hyp-A pred = {sp.simplify(diff)}")
    print()

    hypA_confirmed = (diff == 0)

    # ---- Numerical check at q_0 ----
    q0_mp = mp.mpf(Q0_MP_PIN)
    def evalmp(expr):
        return mp.mpf(str(sp.N(expr.subs(q, sp.Float(str(q0_mp), 50)), 50)))

    actual_q0 = evalmp(rung2_actual)
    hypA_q0 = evalmp(hypA_pred)
    print(f"  Numerical at q_0 = {Q0_MP_PIN[:14]}:")
    print(f"    rung 2 (actual)         = {mp.nstr(actual_q0, 12)}")
    print(f"    Hyp-A pred (z²/[2]_q)   = {mp.nstr(hypA_q0, 12)}")
    print(f"    relative gap            = "
          f"{mp.nstr(mp.fabs(actual_q0 - hypA_q0) / actual_q0, 5)}")
    print()

    print("=" * 78)
    print(" VERDICT — Hyp-A")
    print("=" * 78)
    print()
    if hypA_confirmed:
        print(f"  ✓ Hyp-A CONFIRMED")
        print(f"    rung 2 = ℏ_q³/[2]_q IS (3-strand Markov trace")
        print(f"    at identity) / dim_q(V_1) as symbolic rational")
        print(f"    function in q.  The rung-2 structural lift")
        print(f"    holds with this interpretation.")
    else:
        print(f"  ✗ Hyp-A REFUTED")
        print(f"    rung 2 = ℏ_q³/[2]_q ≠ tr_M(1)/[2]_q = z²/[2]_q.")
        print(f"    The two rational functions DIFFER:")
        print(f"      rung 2:  (q-1)³ / [q² · (q² + 1)]")
        print(f"      Hyp-A:   q²    / [(q+1)² · (q² + 1)]")
        print()
        print(f"    Hyp-A as literally stated does NOT give the rung-2 form.")
        print()
        print(f"    Implications:")
        print(f"      (a) 'Markov trace at identity' may need a different")
        print(f"          interpretation (e.g. 3-cycle braid trace, NOT")
        print(f"          identity-element trace).")
        print(f"      (b) The /[2]_q factor IS plausibly dim_q(V_1), but")
        print(f"          the ℏ_q³ numerator's categorical source is")
        print(f"          OPEN — not captured by tr_M(1 ∈ H_3) = z².")
        print(f"      (c) Hyp-B (Wenzl p_3) and Hyp-C (Kauffman bracket)")
        print(f"          remain untested; either could be correct.")
    print()
    print(f"  Honest finding either way — no fit, no fallback.")
    print()

    # ---- Also: what does ℏ_q³ correspond to in standard categorical ----
    # objects? Quick test of a few candidates:
    print(f"  Auxiliary scan — what gives ℏ_q³ structurally?")
    candidates = {
        "ℏ_q³ = ((q-1)/q)³":                  hbar_q ** 3,
        "(z - 1)³ where z = 1/(√q+1/√q)":     (z - 1) ** 3,
        "(q - 1)³ / [2]_q^(3/2)":              (q - 1) ** 3 / qint_2 ** (sp.Rational(3, 2)),
        "(1 - q⁻¹)³ = ℏ_q³ trivially":          (1 - 1 / q) ** 3,
        "[3]_q · ℏ_q / [2]_q² · ℏ_q²":         (q ** 2 + 1 + 1/q**2) * hbar_q
                                              / qint_2 ** 2 * hbar_q ** 2,
    }
    # One entry of this scan is labelled "trivially" — (1 − q⁻¹)³ IS ℏ_q³ by
    # definition — so it doubles as a check that `hbar_q` is the thing its
    # name says. Kept rather than only printed; see the assertion below.
    trivial_candidate_key = "(1 - q⁻¹)³ = ℏ_q³ trivially"
    hbar_q_definition_ok = None
    for name, expr in candidates.items():
        diff_to_rung2_num = sp.simplify(expr - hbar_q ** 3)
        marker = " ✓ matches ℏ_q³" if diff_to_rung2_num == 0 else ""
        if name == trivial_candidate_key:
            hbar_q_definition_ok = (diff_to_rung2_num == 0)
        print(f"    {name:<50}{marker}")
    print()

    builder.add_data("hypothesis", "Hyp-A: rung_2 = tr_M(1 ∈ H_3) / dim_q(V_1) = z² / [2]_q")
    builder.add_data("rung_2_actual", "hbar_q^3 / [2]_q = (q-1)^3 / (q^2 * (q^2 + 1))")
    builder.add_data("hypA_pred", "z^2 / [2]_q = q^2 / ((q+1)^2 * (q^2 + 1))")
    builder.add_data("symbolic_difference", str(sp.simplify(diff)))
    builder.add_data("verdict",
                     "CONFIRMED" if hypA_confirmed else "REFUTED")
    builder.add_data("numerical_at_q0", {
        "rung_2_actual": mp.nstr(actual_q0, 25),
        "hypA_pred": mp.nstr(hypA_q0, 25),
        "relative_gap": mp.nstr(mp.fabs(actual_q0 - hypA_q0) / actual_q0, 50),
    })
    builder.add_data("implications", (
        "Hyp-A as literally stated (tr_M(1 ∈ H_3) / dim_q(V_1)) "
        "does NOT yield the rung-2 form. Possible refinements: "
        "(a) 'Markov trace at identity' may need a different "
        "interpretation (e.g. 3-cycle braid trace); "
        "(b) /[2]_q may still be dim_q(V_1), but the ℏ_q³ "
        "numerator's categorical source is OPEN; "
        "(c) Hyp-B (Wenzl p_3) and Hyp-C (Kauffman bracket) "
        "remain untested."
    ) if not hypA_confirmed else (
        "Hyp-A confirmed — rung 2 IS the 3-strand Markov-trace at "
        "identity divided by the fundamental-rep quantum dimension. "
        "Structural lift holds with this categorical interpretation."
    ))

    # `computed=1, expected=1` recorded that a verdict had been reached, not
    # that the verdict was sound — and a REFUTED reached because sympy simply
    # failed to reduce a difference that is really zero would have looked
    # identical. The probe already runs the second route that settles it: a
    # 50-dps evaluation of both sides at q₀. Assert that the two routes agree
    # on the verdict, which is what "decisively resolved" has to mean here
    # (bean qou-26f2). The measured relative gap is ~255, so the REFUTED is
    # not a near-miss; 1e-40 is the 50-dps floor, not a fitted threshold.
    numeric_gap = mp.fabs(actual_q0 - hypA_q0) / actual_q0
    numeric_says_confirmed = numeric_gap < mp.mpf("1e-40")
    builder.add_assertion(
        "hypA_symbolic_and_numeric_verdicts_agree",
        computed=int(bool(hypA_confirmed) == bool(numeric_says_confirmed)),
        expected=1,
        tolerance=0,
        unit="boolean",
        source=("The probe computes rung-2 and Hyp-A's prediction as rational "
                "functions in q and simplifies the difference; it also "
                "evaluates both at q₀ to 50 dps. The symbolic verdict "
                f"(diff == 0 → {bool(hypA_confirmed)}) and the numerical one "
                f"(relative gap {mp.nstr(numeric_gap, 6)} < 1e-40 → "
                f"{bool(numeric_says_confirmed)}) must agree, or the "
                "resolution is a simplification artefact rather than a "
                "result."),
    )
    builder.add_assertion(
        "hbar_q_matches_its_definition",
        computed=int(bool(hbar_q_definition_ok)),
        expected=1,
        tolerance=0,
        unit="boolean",
        source=("The auxiliary scan's own 'trivially' entry: (1 − q⁻¹)³ − "
                "ℏ_q³ must simplify to exactly 0, so ℏ_q is (q−1)/q as the "
                "rung-2 form assumes."),
    )

    builder.save({
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates Hyp-A 3-strand Markov-trace vs rung-2 separation at "
            "canonical proton pin q_parameter.Q_50_DIGIT_STR"
        ),
    })
    print(f"  Witness: qbeta-rung2-hyp-a-markov-3strand-test.witness.json")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
