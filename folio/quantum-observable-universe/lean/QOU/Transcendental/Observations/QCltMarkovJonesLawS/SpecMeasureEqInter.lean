import QOU.Transcendental.Observations.QCltMarkovJonesLawS.SpecMeasureAlgHom
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 2 of 9: `specMeasure_eq_inter`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 specMeasure_eq_inter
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

theorem specMeasure_eq_inter (h₁ : aeval s (Lagrange.nodal Λ₁ id) = 0)
    (h₂ : aeval s (Lagrange.nodal Λ₂ id) = 0) :
    specMeasure φ s Λ₁ =
      ∑ l ∈ Λ₁ ∩ Λ₂, ENNReal.ofReal (specWeight φ s Λ₁ l) • Measure.dirac l := by
  rw [specMeasure, atomic]
  refine (sum_subset inter_subset_left fun l hl hn => ?_).symm
  have h2 : l ∉ Λ₂ := fun h => hn (mem_inter.2 ⟨hl, h⟩)
  rw [specWeight_eq_zero_of_not_mem φ h₁ h₂ hl h2, ENNReal.ofReal_zero, zero_smul]
end Generic
end QOU.Observations.QCltMarkovJonesLawS
