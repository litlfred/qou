import QOU.Transcendental.MathlibExt.HermitianGrowth.NormIteratedFDerivPullLe

/-!
# The growth of the invariant primitive on the cone of Hermitian squares, step 3 of 11: `mem_bounded_end_iff`

The overview is in `QOU.Transcendental.MathlibExt.HermitianGrowth`.

Archimedean step: T3 `HermitianSquares.mem_bounded_end_iff`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped ContDiff Topology InnerProductSpace

section Bounded

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]

/-- The elements `g g*` with `‖g⁻¹‖ ≤ r`. -/
def bounded (r : ℝ) : Set (Herm A) :=
  {a | ∃ g : Aˣ, (a : A) = g * star (g : A) ∧ ‖((g⁻¹ : Aˣ) : A)‖ ≤ r}

end Bounded

section Convex

variable {𝕜 : Type*} {V : Type} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [FiniteDimensional 𝕜 V] [CompleteSpace V]

variable [NormedAlgebra ℝ (V →L[𝕜] V)] [IsScalarTower ℝ 𝕜 (V →L[𝕜] V)] [StarModule ℝ (V →L[𝕜] V)]

omit [IsScalarTower ℝ 𝕜 (V →L[𝕜] V)] in
theorem mem_bounded_end_iff {r : ℝ} (hr : 0 ≤ r) (T : Herm (V →L[𝕜] V)) :
    T ∈ bounded (V →L[𝕜] V) r ↔
      ∀ v, ‖v‖ ^ 2 ≤ r ^ 2 * RCLike.re ⟪(T : V →L[𝕜] V) v, v⟫_𝕜 := by
  have key (g : V →L[𝕜] V) (v : V) :
      RCLike.re ⟪(g * star g) v, v⟫_𝕜 = ‖star g v‖ ^ 2 := by
    rw [ContinuousLinearMap.mul_apply, ← ContinuousLinearMap.adjoint_inner_right,
      ← ContinuousLinearMap.star_eq_adjoint, inner_self_eq_norm_sq]
  constructor
  · rintro ⟨g, hg, hgr⟩ v
    rw [hg, key, ← mul_pow]
    refine pow_le_pow_left₀ (norm_nonneg _) ?_ 2
    have h : star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V) (star (g : V →L[𝕜] V) v) = v := by
      rw [← ContinuousLinearMap.mul_apply, ← star_mul, Units.mul_inv, star_one,
        ContinuousLinearMap.one_apply]
    calc ‖v‖ = ‖star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V) (star (g : V →L[𝕜] V) v)‖ := by rw [h]
      _ ≤ ‖star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V)‖ * ‖star (g : V →L[𝕜] V) v‖ :=
        ContinuousLinearMap.le_opNorm _ _
      _ ≤ _ := mul_le_mul_of_nonneg_right
        ((norm_star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V)).trans_le hgr) (norm_nonneg _)
  · intro h
    obtain ⟨g, hg⟩ := exists_unit_of_pos (T := (T : V →L[𝕜] V)) T.2 fun v hv => by
      have h₁ : 0 < ‖v‖ ^ 2 := pow_pos (norm_pos_iff.2 hv) 2
      exact pos_of_mul_pos_right (h₁.trans_le (h v)) (sq_nonneg r)
    refine ⟨g, hg, ?_⟩
    rw [← norm_star]
    refine ContinuousLinearMap.opNorm_le_bound _ hr fun w => ?_
    have h₁ := h (star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V) w)
    have h₂ : star (g : V →L[𝕜] V) (star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V) w) = w := by
      rw [← ContinuousLinearMap.mul_apply, ← star_mul, Units.inv_mul, star_one,
        ContinuousLinearMap.one_apply]
    rw [hg, key, h₂, ← mul_pow] at h₁
    exact (pow_le_pow_iff_left₀ (norm_nonneg _) (mul_nonneg hr (norm_nonneg _)) two_ne_zero).1 h₁

end Convex

end MathlibExt.HermitianSquares
