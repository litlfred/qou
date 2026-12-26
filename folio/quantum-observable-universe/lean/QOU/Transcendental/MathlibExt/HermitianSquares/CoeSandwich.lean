import QOU.Transcendental.MathlibExt.HermitianSquares.ProjCoe

/-!
# The open set of Hermitian squares of units, step 2 of 18: `coe_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.coe_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

/-- The linear map `a ↦ x a y` followed by the projection. -/
noncomputable def sandwich (x y : A) : Herm A →L[ℝ] Herm A :=
  (proj A).comp ((ContinuousLinearMap.mulLeftRight ℝ A x y).comp
    (selfAdjoint.submodule ℝ A).subtypeL)

theorem coe_sandwich (g : A) (a : Herm A) : (sandwich g (star g) a : A) = g * a * star g :=
  IsSelfAdjoint.coe_selfAdjointPart_apply ℝ (by
    change star (g * a * star g) = g * a * star g
    rw [star_mul, star_mul, star_star, show star (a : A) = a from a.2, mul_assoc])

end MathlibExt.HermitianSquares
