import QOU.Nuclear.SeparableInterfaceHypothesesHaveContent
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Field.Basic

/-!
# The Pauli-lock release survives positivity — the archimedean half

Sibling of `QOU.QBeta.SeparableInterfaceHypothesesHaveContent`, which carries the generic
statements. Split per AGENTS.md §7c: the ordering (`0 < μ`) is archimedean, so it lives here and consume the generic results at
`R := ℝ` rather than specialising them in place.

**What the split buys.** The generic file's three results hold over any commutative ring,
monoid or field — so the finding that `separable_interface_degenerate`'s conclusion is
unconstrained once its antecedent is dropped is *not* an artefact of the real numbers.
This file adds what genuinely needs `ℝ`: that the escape stays inside the physically
admissible positive-weight regime. Every positive ratio is reached, so in particular the
measured channel asymmetry is; no measured value appears in a statement.

-- Ref: [leitner2026] quantum-observable-universe/lean/QOU/QBeta/InterfaceScalar.lean
-/

namespace QOU.QBeta.SeparableInterfaceContent

/-- The generic content theorem specialised to the reals; the non-degeneracy hypothesis
`(5 : ℝ) ≠ 6` is discharged by `norm_num`. Recorded so that the ring the corpus actually
reasons over is on the record as an *instance* of the generic result, not a separate claim.

Written in the named-argument form `(R := ℝ)` that AGENTS.md §7c prescribes for the
archimedean sibling. An earlier revision used `@f ℝ _` to dodge `check-sidecars.sh`,
which counted the literal `(R :=` as evidence a file declares a *generic* result and so
reported this correctly-split file as "§7c MIXED". That detector bug is fixed
(`scripts/check-sidecars.sh`, fourth false-positive class), so the workaround is gone and
the prescribed spelling is back. -/
theorem separability_hypotheses_have_content_real :
    ∃ (fSpin fIso : Bool → ℝ) (fSpace : Unit → ℝ),
      fSpin true * fIso false * fSpace () ≠ fSpin false * fIso true * fSpace () :=
  separability_hypotheses_have_content (R := ℝ) (by norm_num)

/-- **The escape survives positivity.**

Over `ℝ` with all four weights strictly positive — the physically admissible regime, since
the interface projector scalars satisfy `μ₊ + μ₋ = 1` with both positive for `q > 0`
(`InterfaceScalar.proj_add_eq_one` and its ordering companions) — every positive ratio is
still attainable. So the release of the conclusion is not an artefact of admitting
negative or zero projector weights, which is the first objection it would meet. The equal-scalars
hypothesis is therefore load-bearing: it excludes the whole measured asymmetry, not a small
correction. -/
theorem distinct_positive_scalars_reach_any_ratio
    (μp μm r : ℝ) (hμp : 0 < μp) (hμm : 0 < μm) (hr : 0 < r) :
    ∃ νp νm : ℝ, 0 < νp ∧ 0 < νm ∧ μp * νm = r * (μm * νp) :=
  ⟨μp, r * μm, hμp, mul_pos hr hμm, by ring⟩

end QOU.QBeta.SeparableInterfaceContent
