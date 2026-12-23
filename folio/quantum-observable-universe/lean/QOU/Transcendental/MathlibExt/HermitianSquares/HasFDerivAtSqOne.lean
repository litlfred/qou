import QOU.Transcendental.MathlibExt.HermitianSquares.SandwichOneOne

/-!
# The open set of Hermitian squares of units, step 8 of 18: `hasFDerivAt_sq_one`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.hasFDerivAt_sq_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

/-- Multiplication by `2`. -/
noncomputable def double : Herm A ≃L[ℝ] Herm A :=
  ContinuousLinearEquiv.smulLeft (Units.mk0 (2 : ℝ) two_ne_zero)

theorem hasFDerivAt_sq_one :
    HasFDerivAt (sq : Herm A → Herm A) ((double : Herm A ≃L[ℝ] Herm A) : Herm A →L[ℝ] Herm A) 1 := by
  have h₁ := (selfAdjoint.submodule ℝ A).subtypeL.hasFDerivAt (x := (1 : Herm A))
  have h₂ := (proj A).hasFDerivAt.comp (1 : Herm A) (h₁.mul' h₁)
  refine h₂.congr_fderiv (ContinuousLinearMap.ext fun a => Subtype.ext ?_)
  change (proj A ((1 : A) • (a : A) + (a : A) * (1 : A)) : A) = (2 : ℝ) • (a : A)
  rw [one_smul, mul_one, map_add, Submodule.coe_add, proj_coe, two_smul]

end MathlibExt.HermitianSquares
