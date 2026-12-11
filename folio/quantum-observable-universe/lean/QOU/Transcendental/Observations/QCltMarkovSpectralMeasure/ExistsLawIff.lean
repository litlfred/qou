import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.SpecWeightNonnegOfLaw

/-!
# `QCltMarkovSpectralMeasure`, step 12 of 21: `exists_law_iff`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 exists_law_iff
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Necessity
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) {s : A} {Λ : Finset ℝ}

/-- **Existence of a representing law ⇔ nonnegative spectral weights.** Under
`Π_{λ∈Λ}(s − λ) = 0` and `φ 1 = 1`, there is a probability measure on `ℝ` with every `x^k`
integrable and `∫ x^k dμ = φ(s^k)` for all `k` iff every `φ(P_λ) ≥ 0`. -/
theorem exists_law_iff (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1) :
    (∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧
        ∀ k : ℕ, ∫ x, x ^ k ∂μ = φ (s ^ k)) ↔ ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l := by
  constructor
  · rintro ⟨μ, _, hint, hmom⟩ l hl
    exact specWeight_nonneg_of_law φ hann μ hint hmom hl
  · intro hpos
    exact ⟨specMeasure φ s Λ, specMeasure_isProb φ hann h1 hpos,
      fun k => integrable_atomic _ _ _, specMeasure_moment φ hann hpos⟩

end Necessity

end QOU.Observations.QCltMarkovSpectralMeasure
