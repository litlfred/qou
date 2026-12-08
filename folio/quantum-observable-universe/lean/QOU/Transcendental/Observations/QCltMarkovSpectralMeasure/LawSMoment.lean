import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSIsProb

/-!
# `QCltMarkovSpectralMeasure`, step 14 of 21: `lawS_moment`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T3 lawS_moment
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

/-- **Moments.** `∫ x^k d(lawS) = τ_n(S_n^k)`. -/
theorem lawS_moment (k : ℕ) : ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k :=
  specMeasure_moment (T.τ n) hann hpos k

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
