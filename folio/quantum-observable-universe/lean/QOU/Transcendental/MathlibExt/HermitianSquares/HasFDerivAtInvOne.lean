import QOU.Transcendental.MathlibExt.HermitianSquares.ExistsUnitOfMem

/-!
# The open set of Hermitian squares of units, step 17 of 18: `hasFDerivAt_inv_one`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.hasFDerivAt_inv_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

variable [CompleteSpace A]

variable {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

theorem hasFDerivAt_inv_one :
    HasFDerivAt (inv : Herm A → Herm A) (-ContinuousLinearMap.id ℝ (Herm A)) 1 := by
  have h₁ := (selfAdjoint.submodule ℝ A).subtypeL.hasFDerivAt (x := (1 : Herm A))
  have h₂ : HasFDerivAt Ring.inverse (-ContinuousLinearMap.mulLeftRight ℝ A ↑(1 : Aˣ)⁻¹
    ↑(1 : Aˣ)⁻¹) (((1 : Herm A) : A)) := hasFDerivAt_ringInverse (1 : Aˣ)
  refine ((proj A).hasFDerivAt.comp (1 : Herm A) (h₂.comp (1 : Herm A) h₁)).congr_fderiv ?_
  refine ContinuousLinearMap.ext fun a => ?_
  change proj A (-(((1 : Aˣ)⁻¹ : Aˣ) * (a : A) * ((1 : Aˣ)⁻¹ : Aˣ))) = -a
  rw [inv_one, Units.val_one, one_mul, mul_one, map_neg, proj_coe]

end MathlibExt.HermitianSquares
