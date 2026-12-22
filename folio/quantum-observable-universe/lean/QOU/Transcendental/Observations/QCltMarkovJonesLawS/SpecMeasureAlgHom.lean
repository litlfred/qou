import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe
import QOU.Core.LagrangeSpectralWeight

/-!
# `QCltMarkovJonesLawS`, step 1 of 9: `specMeasure_algHom`

Split from `QOU.Transcendental.Observations.QCltMarkovJonesLawS` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 specMeasure_algHom
-/

namespace QOU.Observations.QCltMarkovJonesLawS

open Polynomial Finset MeasureTheory ProbabilityTheory
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesPositivity
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltBerryEsseenCited
open QOU.Observations.QCltMarkovCumulantBound
open QOU.Core.LagrangeSpectralWeight (specWeight_eq_zero_of_not_mem specWeight_indep)

/-! The Lagrange-projector lemmas are algebraic (any field) and live in
`QOU.Core.LagrangeSpectralWeight`; they are re-exported here under their old names. -/
export QOU.Core.LagrangeSpectralWeight (specWeight_algHom basis_self basis_ne
  aeval_basis_eq_zero aeval_basis_eq)

/-! ## 1. Generic facts about spectral laws -/

section Generic

variable {A : Type*} [Ring A] [Algebra ℝ A] (φ : A →ₗ[ℝ] ℝ)

/-- **Spectral laws transport along an algebra map intertwining the functionals.** -/
theorem specMeasure_algHom {B : Type*} [Ring B] [Algebra ℝ B] (ρ : A →ₐ[ℝ] B)
    (ψ : B →ₗ[ℝ] ℝ) (hφ : ∀ x, φ x = ψ (ρ x)) (s : A) (Λ : Finset ℝ) :
    specMeasure φ s Λ = specMeasure ψ (ρ s) Λ := by
  unfold specMeasure
  congr 1
  funext l
  exact QOU.Core.LagrangeSpectralWeight.specWeight_algHom φ ρ ψ hφ s Λ l
end Generic
end QOU.Observations.QCltMarkovJonesLawS
