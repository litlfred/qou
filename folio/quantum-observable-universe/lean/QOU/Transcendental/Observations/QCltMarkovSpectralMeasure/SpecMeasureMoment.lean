import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.SpecMeasureIsProb

/-!
# `QCltMarkovSpectralMeasure`, step 7 of 21: `specMeasure_moment`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 specMeasure_moment
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Spectral
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) (s : A) (Λ : Finset ℝ)
variable {s Λ}

theorem specMeasure_moment (hann : aeval s (Lagrange.nodal Λ id) = 0)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (k : ℕ) :
    ∫ x, x ^ k ∂(specMeasure φ s Λ) = φ (s ^ k) := by
  rw [specMeasure, integral_atomic _ _ hpos,
    ← aeval_X_pow (R := ℝ) s (n := k), phi_aeval φ hann]
  simp

end Spectral
end QOU.Observations.QCltMarkovSpectralMeasure
