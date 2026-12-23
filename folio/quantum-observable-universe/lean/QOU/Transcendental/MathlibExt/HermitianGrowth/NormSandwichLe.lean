import QOU.Transcendental.MathlibExt.HermitianGrowth.ConvexBoundedPi

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 6 of 11: `norm_sandwich_le`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.norm_sandwich_le`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [NormedStarGroup A] [CompleteSpace A] {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

omit [CompleteSpace A] in
theorem norm_sandwich_le (g : A) : ‖sandwich g (star g)‖ ≤ ‖g‖ ^ 2 := by
  refine ContinuousLinearMap.opNorm_le_bound _ (by positivity) fun a => ?_
  change ‖(sandwich g (star g) a : A)‖ ≤ _ * ‖(a : A)‖
  rw [coe_sandwich]
  calc _ ≤ ‖g‖ * ‖(a : A)‖ * ‖star g‖ :=
        (norm_mul_le _ _).trans (mul_le_mul_of_nonneg_right (norm_mul_le _ _) (norm_nonneg _))
    _ = _ := by rw [norm_star]; ring

end MathlibExt.HermitianSquares
