import QOU.Transcendental.BringsSurface.ConditionalClasses
import QOU.Core.ConditionalCorollaries

/-!
# ConditionalCorollaries: the archimedean step

The algebraic part of this module lives in `QOU.Core.ConditionalCorollaries` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `regularity_breakdown_subset_null` (kept with it, because their statements or proofs are analytic or use it: `qNS_cone_full_composition`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 regularity_breakdown_subset_null
-/
namespace QOU.AlgebraicSubstrate

/-- **Every subset of the breakdown locus is null** — monotonicity of measure.

    Until 2026-08-30 this concluded `∃ μ, 0 ≤ μ ∧ μ ≤ 0`, satisfied by `0`
    regardless. The class now asserts the locus is Lebesgue-null, so what
    follows is a genuine statement about subsets of it. Bean `qou-m7a2`. -/
theorem regularity_breakdown_subset_null (S : Set ℝ) [h : RegularityBreakdown S]
    {A : Set ℝ} (hA : A ⊆ S) :
    MeasureTheory.volume A = 0 :=
  MeasureTheory.measure_mono_null hA h.breakdown_measure_zero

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
