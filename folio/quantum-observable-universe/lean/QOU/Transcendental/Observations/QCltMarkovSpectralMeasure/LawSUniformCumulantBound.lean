import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LawSVariance

/-!
# `QCltMarkovSpectralMeasure`, step 19 of 21: `lawS_uniformCumulantBound`

Split from `QOU.Transcendental.Observations.QCltMarkovSpectralMeasure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `QCltMarkovSpectralMeasure.lean`.

Archimedean step: T1 lawS_uniformCumulantBound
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

/-- **The FMN uniform cumulant bound, conditional on the tree-graph bound.** -/
theorem lawS_uniformCumulantBound (hT : TreeGraphBound T) :
    UniformCumulantBound (lawS T n Λ) n 12 (AB δ ε) := by
  intro r hr
  rw [lawS_cumulant hann hpos]
  exact abs_kap_mom_le_fmn_of_treeGraphBound T hT n r hr

end Tower
end QOU.Observations.QCltMarkovSpectralMeasure
