import QOU.Transcendental.Observations.QCltMarkovJonesLawS.LawSIndep
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 6 of 9: `lawS_isProb_jones`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 lawS_isProb_jones
-/

namespace QOU.Observations.QCltMarkovJonesLawS
open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)
section Jones
variable {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹) (T : MarkovTower δ δ⁻¹)
variable {n : ℕ} {Λ : Finset ℝ}

include hq hδ in
/-- Under `hann`, `lawS T n Λ` is a probability measure: `hpos` is discharged. -/
theorem lawS_isProb_jones (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    IsProbabilityMeasure (lawS T n Λ) :=
  lawS_isProb hann (wS_nonneg_jones hq hδ T hann)
end Jones
end QOU.Observations.QCltMarkovJonesLawS
