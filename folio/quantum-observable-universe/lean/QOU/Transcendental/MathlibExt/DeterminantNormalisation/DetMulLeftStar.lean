import QOU.Transcendental.MathlibExt.DeterminantNormalisation.ContDiffDetMulLeft

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 2 of 9: `det_mulLeft_star`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.det_mulLeft_star`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

omit [CompleteSpace A] [FiniteDimensional ℝ A] [ContinuousStar A] in
theorem det_mulLeft_star (g : A) : LinearMap.det (LinearMap.mulLeft ℝ (star g)) =
    LinearMap.det (LinearMap.mulRight ℝ g) := by
  let s : A ≃ₗ[ℝ] A := { starAddEquiv (R := A) with map_smul' := fun r x => by simp }
  rw [← LinearMap.det_conj (LinearMap.mulRight ℝ g) s]
  refine congrArg _ (LinearMap.ext fun x => ?_)
  change star g * x = star (star x * g)
  rw [star_mul, star_star]

end MathlibExt.HermitianSquares
