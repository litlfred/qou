import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.CumulantEqKap

/-!
# `QCltMarkovSpectralMeasure`, step 3 of 21: `integrable_atomic`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 integrable_atomic
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 2. Finite atomic laws -/

section Atomic

/-- The finite atomic measure `Σ_{λ∈Λ} w(λ) δ_λ` (weights clipped at `0`). -/
noncomputable def atomic (Λ : Finset ℝ) (w : ℝ → ℝ) : Measure ℝ :=
  ∑ l ∈ Λ, ENNReal.ofReal (w l) • Measure.dirac l

theorem integrable_atomic (Λ : Finset ℝ) (w : ℝ → ℝ) (g : ℝ → ℝ) :
    Integrable g (atomic Λ w) := by
  unfold atomic
  rw [integrable_finset_sum_measure]
  intro l _
  exact (integrable_dirac (by simp)).smul_measure ENNReal.ofReal_ne_top

end Atomic
end QOU.Observations.QCltMarkovSpectralMeasure
