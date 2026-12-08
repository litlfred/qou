import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.IntegralAtomic

/-!
# `QCltMarkovSpectralMeasure`, step 5 of 21: `atomic_univ`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 atomic_univ
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Atomic

theorem atomic_univ (Λ : Finset ℝ) (w : ℝ → ℝ) (hw : ∀ l ∈ Λ, 0 ≤ w l) :
    atomic Λ w Set.univ = ENNReal.ofReal (∑ l ∈ Λ, w l) := by
  unfold atomic
  rw [Measure.coe_finset_sum, Finset.sum_apply, ENNReal.ofReal_sum_of_nonneg hw]
  refine sum_congr rfl fun l _ => ?_
  simp

end Atomic

end QOU.Observations.QCltMarkovSpectralMeasure
