import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSCumulant

/-!
# `QCltMarkovSpectralMeasure`, step 16 of 21: `lawS_hasMGF`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 lawS_hasMGF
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

omit hann hpos in
theorem lawS_hasMGF : HasMGFNearZero (lawS T n Λ) :=
  ⟨1, one_pos, fun t _ => specMeasure_exp (T.τ n) t⟩

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
