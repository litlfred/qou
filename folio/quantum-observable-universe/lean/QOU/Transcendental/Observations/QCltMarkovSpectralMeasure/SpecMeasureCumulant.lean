import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.SpecMeasureExp

/-!
# `QCltMarkovSpectralMeasure`, step 9 of 21: `specMeasure_cumulant`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 specMeasure_cumulant
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Spectral
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) (s : A) (Λ : Finset ℝ)
variable {s Λ}

/-- **The cumulants of the spectral law are the moment-recursion cumulants of `φ(s^k)`.** -/
theorem specMeasure_cumulant (hann : aeval s (Lagrange.nodal Λ id) = 0) (h1 : φ 1 = 1)
    (hpos : ∀ l ∈ Λ, 0 ≤ specWeight φ s Λ l) (r : ℕ) :
    @cumulant (specMeasure φ s Λ) r = kap (fun k => φ (s ^ k)) r := by
  haveI := specMeasure_isProb φ hann h1 hpos
  rw [cumulant_eq_kap _ (specMeasure_exp φ) r]
  congr 1
  funext k
  exact specMeasure_moment φ hann hpos k

end Spectral

end QOU.Observations.QCltMarkovSpectralMeasure
