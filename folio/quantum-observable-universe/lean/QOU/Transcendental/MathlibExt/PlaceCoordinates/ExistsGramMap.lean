import QOU.Transcendental.MathlibExt.PlaceCoordinates.FramesNormEqOne

/-!
# The derivatives of Gram–Schmidt coordinates, step 2 of 4: `exists_gramMap`

The overview is in `QOU.Transcendental.MathlibExt.PlaceCoordinates`.

Archimedean step: T3 `GramCoordinates.exists_gramMap`
-/

namespace MathlibExt.GramCoordinates

open StarDot SmoothForms
open scoped InnerProductSpace ContDiff Topology

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] {𝕜 : Type*} [RCLike 𝕜]
  {N : ℕ} (π : A →+* Op 𝕜 N) (hπ : ∀ a, ‖π a‖ ≤ ‖a‖)
include hπ

omit [CompleteSpace A] in
/-- The products along an orthonormal family, as a continuous linear map of norm at most `1`. -/
theorem exists_gramMap (u : Frames 𝕜 N) : ∃ M : A →L[ℝ] Fin N → Fin N → 𝕜, ‖M‖ ≤ 1 ∧
    ∀ y k l, M y k l = gram u.1 (π y) k l := by
  have h₁ (k l : Fin N) (y : A) : ‖gram u.1 (π y) k l‖ ≤ 1 * ‖y‖ := by
    refine (norm_inner_le_norm _ _).trans ?_
    rw [u.norm_eq_one k.2]
    refine mul_le_mul_of_nonneg_left ((ContinuousLinearMap.le_opNorm _ _).trans ?_) zero_le_one
    rw [u.norm_eq_one l.2, mul_one]
    exact hπ y
  let m (k l : Fin N) : A →+ 𝕜 :=
    { toFun y := gram u.1 (π y) k l
      map_zero' := by simp [gram]
      map_add' y z := by simp [gram, inner_add_right] }
  let M₀ (k l : Fin N) : A →L[ℝ] 𝕜 :=
    (m k l).toRealLinearMap (AddMonoidHomClass.continuous_of_bound (m k l) 1 (h₁ k l))
  refine ⟨ContinuousLinearMap.pi fun k => ContinuousLinearMap.pi fun l => M₀ k l, ?_,
    fun y k l => rfl⟩
  refine ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun y => ?_
  refine (pi_norm_le_iff_of_nonneg (by positivity)).2 fun k => ?_
  exact (pi_norm_le_iff_of_nonneg (by positivity)).2 fun l => h₁ k l y

end MathlibExt.GramCoordinates
