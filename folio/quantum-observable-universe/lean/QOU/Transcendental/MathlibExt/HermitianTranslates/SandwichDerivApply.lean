import QOU.Transcendental.MathlibExt.HermitianTranslates.TranslateMulUnitary

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 3 of 7: `sandwichDeriv_apply`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.sandwichDeriv_apply`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

variable (A) in
/-- The involution as a continuous linear map. -/
def starMap : A →L[ℝ] A where
  toFun := star
  map_add' := star_add
  map_smul' c x := by rw [star_smul, star_trivial, RingHom.id_apply]
  cont := continuous_star

variable (A) in
/-- The derivative of `c ↦ c x c*` at `1`. -/
noncomputable def sandwichDeriv : Herm A →ₗ[ℝ] A →L[ℝ] Herm A where
  toFun x := (proj A).comp ((ContinuousLinearMap.mul ℝ A).flip x +
    (ContinuousLinearMap.mul ℝ A x).comp (starMap A))
  map_add' x y := ContinuousLinearMap.ext fun β => by
    change proj A (β * (x + y : A) + (x + y : A) * star β) =
      proj A (β * x + x * star β) + proj A (β * y + y * star β)
    rw [← map_add]
    congr 1
    rw [mul_add, add_mul]
    abel
  map_smul' c x := ContinuousLinearMap.ext fun β => by
    change proj A (β * (c • (x : A)) + (c • (x : A)) * star β) =
      c • proj A (β * x + x * star β)
    rw [← map_smul, mul_smul_comm, smul_mul_assoc, smul_add]

theorem sandwichDeriv_apply (x : Herm A) (β : A) :
    sandwichDeriv A x β = proj A (β * x + x * star β) := rfl

end MathlibExt.HermitianSquares
