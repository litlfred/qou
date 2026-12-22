import QOU.Transcendental.Observations.QCltMarkovJonesLawS.SpecMeasureEqInter
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 3 of 9: `specMeasure_indep`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 specMeasure_indep
-/

namespace QOU.Observations.QCltMarkovJonesLawS
open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)
section Generic
variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ)
variable {s : A} {Λ₁ Λ₂ : Finset ℝ}

/-- **The spectral law does not depend on the annihilating set.** -/
theorem specMeasure_indep (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) : specMeasure φ s Λ₁ = specMeasure φ s Λ₂ := by
  rw [specMeasure_eq_inter φ h₁ h₂, specMeasure_eq_inter φ h₂ h₁, inter_comm]
  refine sum_congr rfl fun l hl => ?_
  rw [mem_inter] at hl
  rw [specWeight_indep φ h₂ h₁ hl.1 hl.2]
end Generic
end QOU.Observations.QCltMarkovJonesLawS
