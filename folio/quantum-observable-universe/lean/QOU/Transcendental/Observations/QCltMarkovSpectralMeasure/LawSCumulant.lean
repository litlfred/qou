import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSMoment

/-!
# `QCltMarkovSpectralMeasure`, step 15 of 21: `lawS_cumulant`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 lawS_cumulant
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

/-- **Cumulants.** The classical cumulants of the law are the moment-recursion cumulants
`kap (mom T n) r` of `QCltMarkovCumulantsAllOrders`. -/
theorem lawS_cumulant (r : ℕ) : cumulant (lawS T n Λ) r = kap (mom T n) r :=
  specMeasure_cumulant (T.τ n) hann (tau_one T n) hpos r

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
