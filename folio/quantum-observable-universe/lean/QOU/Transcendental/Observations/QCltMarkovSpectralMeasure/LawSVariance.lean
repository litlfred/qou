import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSMean

/-!
# `QCltMarkovSpectralMeasure`, step 18 of 21: `lawS_variance`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 lawS_variance
-/

namespace QOU.Observations.QCltMarkovSpectralMeasure
open MeasureTheory ProbabilityTheory Real Finset Polynomial
open scoped ContDiff
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovCumulantsAllOrders
section Tower
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovCumulants
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound
variable {δ ε : ℝ} (T : MarkovTower δ ε)
variable {T}
variable {n : ℕ} {Λ : Finset ℝ}
  (hann : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ id) = 0)
  (hpos : ∀ l ∈ Λ, 0 ≤ wS T n Λ l)
include hann hpos

/-- **Variance.** `Var(lawS) = n·(δε − ε²)`. -/
theorem lawS_variance : variance id (lawS T n Λ) = n * (δ * ε - ε ^ 2) := by
  haveI := lawS_isProb hann hpos
  rw [variance_eq_integral measurable_id.aemeasurable]
  simp only [id]
  rw [lawS_mean hann hpos]
  simp only [sub_zero]
  rw [lawS_moment hann hpos 2, mom_two]

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
