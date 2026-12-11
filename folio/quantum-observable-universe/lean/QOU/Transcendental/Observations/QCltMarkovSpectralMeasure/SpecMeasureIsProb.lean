import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.AtomicUniv

/-!
# `QCltMarkovSpectralMeasure`, step 6 of 21: `specMeasure_isProb`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 specMeasure_isProb
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders

/-! ## 3. A linear functional on a real algebra, and an element with real split spectrum -/

section Spectral

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) (s : A) (Λ : Finset ℝ)

/-- The candidate law `μ = Σ_{λ∈Λ} φ(P_λ) δ_λ`. -/
noncomputable def specMeasure : Measure ℝ := atomic Λ (specWeight φ s Λ)

variable {s Λ}

theorem specMeasure_isProb (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) : IsProbabilityMeasure (specMeasure φ s Λ) := by
  constructor
  rw [specMeasure, atomic_univ _ _ hpos]
  have := phi_aeval φ hann 1
  rw [map_one, h1] at this
  simp only [eval_one, mul_one] at this
  rw [← this, ENNReal.ofReal_one]

end Spectral
end QOU.Observations.QCltMarkovSpectralMeasure
