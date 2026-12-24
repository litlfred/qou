import QOU.Transcendental.MathlibExt.DeterminantNormalisation.DetMulLeftStar

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 3 of 9: `abs_det_act`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.abs_det_act`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

omit [Nontrivial A] [FiniteDimensional ℝ A] in
theorem abs_det_act (g : Aˣ) (y : Herm A) :
    |LinearMap.det (LinearMap.mulLeft ℝ (((action A).act g y : Herm A) : A))| =
      modulus ℝ g ^ 2 * |LinearMap.det (LinearMap.mulLeft ℝ (y : A))| := by
  have h₁ : (((action A).act g y : Herm A) : A) = g * y * star (g : A) := coe_sandwich _ _
  rw [h₁, LinearMap.mulLeft_mul, LinearMap.mulLeft_mul, LinearMap.det_comp, LinearMap.det_comp,
    det_mulLeft_star, abs_mul, abs_mul, hd, modulus]
  ring

end MathlibExt.HermitianSquares
