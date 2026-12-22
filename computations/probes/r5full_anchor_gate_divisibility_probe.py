#!/usr/bin/env python3
"""The r5full anchor gate holds — but its stated test is miscalibrated.

Bean qou-5vhf, which is `completed` and hands over exactly one target:

    "For whoever attacks conj:canonical-knot-id-sdp: aim at the ratio being a
     pure power of -q^{1/2}."

That target comes from `atom_nf_symbolic_D.py:289-290`:

    # Ratio test: even if they differ by a writhe/normalization factor,
    # the ratio should be a pure power of -q^{1/2}.  Check.

TWO STATEMENTS IN THAT FILE CANNOT BOTH BE RIGHT. Ninety lines earlier, the
same file's `markov_trace_to_jones` docstring names the omitted factor as

    Jones(K) = ((-1/sqrt q)^{n-1} * (q/(1-q^2))^{n-1})...   (line 194)

`(q/(1-q^2))^{n-1}` is a RATIONAL FUNCTION with a `(1-q^2)^{n-1}` denominator.
A pure power of `-q^{1/2}` is a MONOMIAL. If the docstring's factor is the one
omitted, then "the ratio is not a monomial" is exactly what a CORRECT
identification would produce, and the ratio test as written cannot distinguish
anything.

WHAT THE RATIO ACTUALLY IS. The committed `symbolic_ratio` (witness
of 2026-12-19) has 51 numerator terms over

    192 * q^18 * (q^2+1)^3 * (q^6 - q^5 + 2q^4 - 2q^3 + 2q^2 - 2q + 1)

  * `(q^2+1)^3` is a power of the quantum integer [2] = q + q^-1 times a
    monomial. It is the whole non-monomial denominator of the trace itself, so
    it comes from the trace normalisation and says nothing about the knot.

  * the degree-6 factor is EXACTLY `q^5 * J(6_2)`, the numerator of the very
    Jones polynomial being compared against. It survives in the DENOMINATOR,
    which says J(6_2) does not divide the trace.

(The first version of this probe, 2026-09-04, read an earlier
version of that witness, whose ratio had denominator 32*q^1327*(q+1)^5*(the same sextic), and
took the exponent 5 = n-1 as the omitted normalisation. That factor is absent
from the current trace, so that reading is withdrawn. The divisibility test
below gave the same answer on both.)

THE GATE STANDS, ON A SHARPER TEST. The Hecke variable q and the Jones variable
t are related by t = q or t = q^2 according to convention, and a mirror image
inverts t, so the test is run for all four of J(q), J(1/q), J(q^2), J(q^-2).
Each numerator is IRREDUCIBLE over Q, does NOT divide the trace's numerator,
and is COPRIME to q, q-1, q+1 and q^2+1. So no normalisation of the shape
`c * q^m * (q-1)^a * (q+1)^b * (q^2+1)^e`, with integer exponents, can supply
the missing factor:

    tr != N * J(6_2)  for every N of that shape, in any of the four readings.

That is stronger than "the ratio is not a monomial", and unlike it, it cannot be
dismissed as an artifact of the omitted normalisation.

SCOPE (a), on the EVIDENCE, not on the knot. This does not show D's atom link is
not 6_2 by some other route; it shows the Hecke-level identification fails in a
way that no normalisation of that shape can repair. Nothing wired.
"""

from __future__ import annotations

import json
import pathlib
import sys

import sympy as sp

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import _path_bridge  # noqa: F401
from witness_base import WitnessBuilder  # noqa: E402

HERE = pathlib.Path(__file__).resolve().parent
REPO = HERE.parent.parent
WITNESS = REPO / "computations" / "atom-nf-symbolic-D.witness.json"

q = sp.Symbol("q", positive=True)

N_STRANDS = 6  # A = 2 deuterium atom word: 3A strands


def jones_62_numerator() -> sp.Expr:
    """`q^5 * J(6_2)`, from the same Kawauchi/KnotInfo form the producer uses."""
    j = q**-5 - 2*q**-4 + 2*q**-3 - 2*q**-2 + 2*q**-1 - 1 + q
    return sp.expand(sp.together(j * q**5))


def jones_readings() -> dict[str, sp.Poly]:
    """Numerators of J(6_2) at t = q, 1/q, q^2, q^-2 (convention and mirror)."""
    base = jones_62_numerator()
    mirror = sp.expand(q**6 * base.subs(q, 1 / q))
    return {
        "t=q": sp.Poly(base, q),
        "t=q^-1": sp.Poly(mirror, q),
        "t=q^2": sp.Poly(base.subs(q, q**2), q),
        "t=q^-2": sp.Poly(mirror.subs(q, q**2), q),
    }


def main() -> int:
    committed = json.loads(WITNESS.read_text())
    ratio = sp.sympify(committed["symbolic_ratio"], locals={"q": q})
    trace = sp.sympify(committed["markov_trace"], locals={"q": q})
    num, den = sp.fraction(sp.together(ratio))
    num_terms = len(sp.Add.make_args(sp.expand(num)))
    den_terms = len(sp.Add.make_args(sp.expand(den)))
    den_factored = sp.factor(den)

    # --- the degree-6 denominator factor of the ratio is J(6_2) ----------
    P = q**6 - q**5 + 2*q**4 - 2*q**3 + 2*q**2 - 2*q + 1
    deg6_is_jones = (sp.expand(P - jones_62_numerator()) == 0
                     and sp.rem(sp.Poly(sp.expand(den), q), sp.Poly(P, q)).is_zero)

    # --- the trace's own denominator is c * q^m * (q^2+1)^e --------------
    tr_num, tr_den = sp.fraction(sp.together(trace))
    tr_num = sp.Poly(sp.expand(tr_num), q)
    _, den_factors = sp.factor_list(sp.expand(tr_den), q)
    non_monomial = [(f, m) for f, m in den_factors if f != q]
    trace_den_is_quantum_two_power = [f for f, _ in non_monomial] == [q**2 + 1]
    quantum_two_exponent = dict(non_monomial).get(q**2 + 1, 0)

    # --- the sharp test, in all four readings of J(6_2) ------------------
    norm_factors = [q, q - 1, q + 1, q**2 + 1]
    tests = {}
    for reading, p in jones_readings().items():
        rem = sp.rem(tr_num, p)
        tests[reading] = {
            "divides_the_trace": bool(rem.is_zero),
            "remainder_terms": 0 if rem.is_zero else len(rem.terms()),
            "irreducible_over_Q": bool(p.is_irreducible),
            "coprime_to_normalisation_factors": all(
                sp.gcd(p, sp.Poly(f, q)).degree() == 0 for f in norm_factors),
        }
    n_not_dividing = sum(not v["divides_the_trace"] for v in tests.values())
    all_coprime = all(v["irreducible_over_Q"]
                      and v["coprime_to_normalisation_factors"]
                      for v in tests.values())

    b = WitnessBuilder(
        name="r5full-anchor-gate-divisibility",
        _script_path=pathlib.Path(__file__),
        output_dir=HERE,
    )
    b.set_audit_only("docs/audits/2026-07-13-atom-knot-rule-a5plus-constraints.md")
    b.set_description(
        "EXPLORATORY. qou-5vhf hands over the target 'aim at the ratio being a pure "
        "power of -q^{1/2}', taken from atom_nf_symbolic_D.py:290. That test is "
        "MISCALIBRATED: the same file's docstring (line 194) names the omitted factor "
        "as ((-1/sqrt q)^{n-1} * (q/(1-q^2))^{n-1}), a RATIONAL function, so a "
        "non-monomial ratio is what a CORRECT identification would give. In the "
        "committed ratio the only non-monomial denominator factors are (q^2+1)^3, a "
        "power of the quantum integer [2] carried by the trace itself, and the "
        "degree-6 numerator of J(6_2). The gate STANDS on a sharper test: that "
        "numerator, read at t = q, 1/q, q^2 or q^-2, does not divide the trace, and "
        "being irreducible over Q and coprime to q, q-1, q+1 and q^2+1 it cannot be "
        "supplied by any normalisation c*q^m*(q-1)^a*(q+1)^b*(q^2+1)^e. "
        "Scope (a) on the EVIDENCE, not on the knot. Nothing wired."
    )

    b.add_data("the_contradiction_inside_one_file", {
        "line_194_docstring": "Jones(K) = ((-1/sqrt q)^{n-1} * (q/(1-q^2))^{n-1})...",
        "line_290_comment": "the ratio should be a pure power of -q^{1/2}",
        "why_incompatible": ("(q/(1-q^2))^{n-1} is a rational function with a "
                             "(1-q^2)^{n-1} denominator; a pure power of -q^{1/2} is a "
                             "monomial. If the docstring names the omitted factor, a "
                             "non-monomial ratio is what a CORRECT identification gives, "
                             "and the stated test cannot discriminate."),
        "consequence_for_the_handover": ("qou-5vhf's closing recommendation points the "
                                         "next agent at the miscalibrated target; this "
                                         "probe replaces it with the divisibility test."),
    })
    b.add_data("ratio_structure", {
        "numerator_terms": num_terms,
        "denominator_terms": den_terms,
        "denominator_factored": str(den_factored),
        "trace_denominator_factored": str(sp.factor(tr_den)),
        "quantum_two_exponent": int(quantum_two_exponent),
        "n_strands": N_STRANDS,
        "reading": ("(q^2+1)^e is a monomial times [2]^e and is the whole "
                    "non-monomial denominator of the trace, so it belongs to the "
                    "trace normalisation. No claim is made that this matches the "
                    "docstring's omitted factor."),
    })
    b.add_data("the_sharp_test", {
        "divisor": "q^5 * J(6_2) = q^6 - q^5 + 2q^4 - 2q^3 + 2q^2 - 2q + 1",
        "readings": tests,
        "conclusion": ("tr != N*J(6_2) for every N = c*q^m*(q-1)^a*(q+1)^b*(q^2+1)^e "
                       "with integer exponents, in each of the four readings."),
    })
    b.add_data("scope", {
        "kind": "(a), on the evidence rather than on the knot",
        "not_shown": ("that D's atom link is not 6_2 by some other route. What is shown "
                      "is that the HECKE-LEVEL identification fails in a way no "
                      "normalisation of the stated shape can repair."),
    })

    b.add_assertion(
        name="denominator_degree6_factor_is_exactly_the_numerator_of_J_62",
        computed="1" if deg6_is_jones else "0", expected="1", tolerance="0", unit="bool",
        source=("q^6-q^5+2q^4-2q^3+2q^2-2q+1 equals q^5*J(6_2) identically. The Jones "
                "polynomial being compared against survives in the ratio's DENOMINATOR."),
    )
    b.add_assertion(
        name="trace_denominator_is_monomial_times_a_power_of_quantum_two",
        computed="1" if trace_den_is_quantum_two_power else "0",
        expected="1", tolerance="0", unit="bool",
        source=("the only non-monomial factor of the trace's denominator is q^2+1, "
                "that is q*[2], so it belongs to the normalisation."),
    )
    b.add_assertion(
        name="J62_numerator_does_NOT_divide_the_trace_in_any_reading",
        computed=str(n_not_dividing), expected=str(len(tests)), tolerance="0",
        unit="readings",
        source=("THE RESULT. Exact polynomial division over Q leaves a nonzero "
                "remainder at t = q, 1/q, q^2 and q^-2."),
    )
    b.add_assertion(
        name="J62_numerator_irreducible_and_coprime_to_the_normalisation_factors",
        computed="1" if all_coprime else "0", expected="1", tolerance="0", unit="bool",
        source=("irreducible over Q and coprime to q, q-1, q+1 and q^2+1 in all four "
                "readings, so no normalisation built from those factors can "
                "contribute the missing one."),
    )

    # `independent`, added 2026-09-04 after this omission was caught on a
    # SIBLING probe. This file works entirely in the polynomial ring ℚ[q] —
    # sympy factorisation, division and gcd on a symbolic `q` — and never
    # substitutes a numerical pin, so there is no `q0Value` and recording one
    # would be a contradiction.
    #
    # It was missing when this probe merged (#6515), and the PR body's claim
    # that "the new files appear nowhere in the gate log" was too weak to catch
    # it: the q0-anchor refill ratchet reports a COUNT, not filenames, so the
    # only line naming this file was a `skipped:` notice. The reliable check is
    # to A/B the gate with the files removed and diff the counts.
    out = b.save({
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "reads no q0. Works entirely in Q[q]: sympy factorisation, "
            "polynomial division, gcd and irreducibility over Q "
            "on a symbolic q. No numerical substitution occurs on any path, so "
            "no q0Value exists."
        ),
    })
    print(f"wrote {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
