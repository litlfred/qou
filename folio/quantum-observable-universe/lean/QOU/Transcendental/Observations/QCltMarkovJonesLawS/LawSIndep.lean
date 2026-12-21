import QOU.Transcendental.Observations.QCltMarkovJonesLawS.LawSEqSpecMeasureJones
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 5 of 9: `lawS_indep`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 lawS_indep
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

omit hq hδ T in
/-- Under `hann` for both, `lawS` does not depend on the annihilating set (any `δ`, `ε`). -/
theorem lawS_indep {ε : ℝ} (T : MarkovTower δ ε) {Λ₁ Λ₂ : Finset ℝ}
    (h₁ : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval (S (δ := δ) ε n) (Lagrange.nodal Λ₂ id) = 0) : lawS T n Λ₁ = lawS T n Λ₂ :=
  specMeasure_indep _ h₁ h₂
end Jones
end QOU.Observations.QCltMarkovJonesLawS
