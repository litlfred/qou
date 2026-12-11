import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.SpecMeasureMoment

/-!
# `QCltMarkovSpectralMeasure`, step 8 of 21: `specMeasure_exp`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 specMeasure_exp
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Spectral
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ) (s : A) (Λ : Finset ℝ)
variable {s Λ}

theorem specMeasure_exp (t : ℝ) :
    Integrable (fun x => Real.exp (t * x)) (specMeasure φ s Λ) :=
  integrable_atomic _ _ _

end Spectral
end QOU.Observations.QCltMarkovSpectralMeasure
