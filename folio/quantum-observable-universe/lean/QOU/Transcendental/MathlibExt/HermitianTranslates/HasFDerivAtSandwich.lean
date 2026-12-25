import QOU.Transcendental.MathlibExt.HermitianTranslates.SandwichDerivApply

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 4 of 7: `hasFDerivAt_sandwich`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.hasFDerivAt_sandwich`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

theorem hasFDerivAt_sandwich (x : Herm A) :
    HasFDerivAt (fun c : A => sandwich c (star c) x) (sandwichDeriv A x) 1 := by
  have h₁ : HasFDerivAt (fun c : A => c * (x : A)) ((ContinuousLinearMap.mul ℝ A).flip x) 1 :=
    ((ContinuousLinearMap.mul ℝ A).flip x).hasFDerivAt
  have h₂ : HasFDerivAt (fun c : A => star c) (starMap A) 1 := (starMap A).hasFDerivAt
  have h₃ := (proj A).hasFDerivAt.comp (1 : A) (h₁.mul' h₂)
  refine h₃.congr_fderiv (ContinuousLinearMap.ext fun β => ?_)
  change proj A ((1 * (x : A)) * star β + (β * (x : A)) * star 1) = proj A (β * x + x * star β)
  rw [one_mul, star_one, mul_one, add_comm]

end MathlibExt.HermitianSquares
