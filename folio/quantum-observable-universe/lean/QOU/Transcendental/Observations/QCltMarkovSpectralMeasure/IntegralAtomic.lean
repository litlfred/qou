import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.IntegrableAtomic

/-!
# `QCltMarkovSpectralMeasure`, step 4 of 21: `integral_atomic`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 integral_atomic
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Atomic

theorem integral_atomic (Λ : Finset ℝ) (w : ℝ → ℝ) (hw : ∀ l ∈ Λ, 0 ≤ w l) (g : ℝ → ℝ) :
    ∫ x, g x ∂(atomic Λ w) = ∑ l ∈ Λ, w l * g l := by
  unfold atomic
  rw [integral_finset_sum_measure (fun l _ =>
    (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top)]
  refine sum_congr rfl fun l hl => ?_
  rw [integral_smul_measure, integral_dirac, ENNReal.toReal_ofReal (hw l hl), smul_eq_mul]

end Atomic
end QOU.Observations.QCltMarkovSpectralMeasure
