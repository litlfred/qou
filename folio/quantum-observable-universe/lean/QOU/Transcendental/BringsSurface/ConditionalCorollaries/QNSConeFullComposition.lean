import QOU.Transcendental.BringsSurface.ConditionalCorollaries

/-!
# `ConditionalCorollaries`, step 1 of 1: `qNS_cone_full_composition`

Split from `QOU.Transcendental.BringsSurface.ConditionalCorollaries` so that each module carries one archimedean step.
The file's overview is in `ConditionalCorollaries.lean`. Statement and proof unchanged.

Archimedean step: T3 qNS_cone_full_composition
-/

namespace QOU.AlgebraicSubstrate

/-- **Full q-NS-cone composition** (all 5 classes).

    Until 2026-08-30 this concluded that "every conjectural existential field
    admits a witness simultaneously" — five existentials, all witnessed by
    zero, so the conjunction was provable with none of the hypotheses. Four of
    the five conjuncts now say something the corresponding class is needed for:
    a determined zero-energy compactness, an unbounded vorticity, the exponent's
    value, a null breakdown locus.

    **The fourth conjunct WAS the exception and no longer is.** It read
    `∃ r, 0 ≤ r` — satisfied by zero, the one place this composition stayed as
    weak as the whole thing used to be — because `BlowupYekutieli` had not been
    re-encoded. On 2026-08-30 that carrier was **replaced** by the upstream
    obstruction statement (`qou-88nf`), so all five conjuncts now need their
    class. Note the replacement is not a strengthening of the old leg: a
    blow-up *rate* and obstruction-class *vanishing* are different
    propositions that shared a name.

    The third conjunct read `α = 4/3` until 2026-08-30. That was a projection
    of a class field asserting a value the corpus calls open; both the field
    and this conjunct are gone (`qou-4670`). What replaces it is the
    divergence consequence, which is derived rather than returned. -/
theorem qNS_cone_full_composition (α : ℝ) (K ω enstrophy : ℝ → ℝ) (S : Set ℝ)
    (obstruction : ℕ → ℕ) (smooth : Prop)
    [QAubinLions K] [NSCounterexample ω] [CriticalExponent enstrophy α]
    [BlowupYekutieli obstruction smooth] [RegularityBreakdown S] :
    K 0 = 0 ∧
    (∀ M : ℝ, ∃ t : ℝ, M < ω t) ∧
    (∀ M : ℝ, ∃ q : ℝ, 1 < q ∧ M < enstrophy q) ∧
    (¬ smooth ↔ ∃ n : ℕ, obstruction n ≠ 0) ∧
    MeasureTheory.volume S = 0 :=
  ⟨qAubinLions_zero_energy K, ns_counterexample_unbounded ω,
   critical_exponent_enstrophy_unbounded enstrophy α,
   blowup_yekutieli_iff_obstruction obstruction smooth,
   RegularityBreakdown.breakdown_measure_zero⟩

end QOU.AlgebraicSubstrate
