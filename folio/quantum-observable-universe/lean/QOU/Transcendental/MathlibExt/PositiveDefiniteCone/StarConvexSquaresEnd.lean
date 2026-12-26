import QOU.Transcendental.MathlibExt.PositiveDefiniteCone.ExistsUnitOfPos

/-!
# The cone of positive definite operators, step 2 of 3: `starConvex_squares_end`

The overview is in `QOU.Transcendental.MathlibExt.PositiveDefiniteCone`.

Archimedean step: T3 `HermitianSquares.starConvex_squares_end`
-/

namespace MathlibExt.HermitianSquares

open Set
open scoped InnerProductSpace

section End

variable {𝕜 : Type*} {V : Type} [RCLike 𝕜] [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [FiniteDimensional 𝕜 V] [CompleteSpace V]

variable [NormedAlgebra ℝ (V →L[𝕜] V)] [IsScalarTower ℝ 𝕜 (V →L[𝕜] V)] [StarModule ℝ (V →L[𝕜] V)]

/-- The cone of positive definite operators is star-shaped about `1`. -/
theorem starConvex_squares_end : StarConvex ℝ 1 (squares (V →L[𝕜] V)) := by
  rintro y ⟨g, hg⟩ a b ha hb hab
  refine exists_unit_of_pos (a • (1 : Herm (V →L[𝕜] V)) + b • y).2 fun v hv => ?_
  have h : (((a • (1 : Herm (V →L[𝕜] V)) + b • y : Herm (V →L[𝕜] V)) : V →L[𝕜] V)) v =
      (a : 𝕜) • v + (b : 𝕜) • (g : V →L[𝕜] V) (star (g : V →L[𝕜] V) v) := by
    change (a • (1 : V →L[𝕜] V) + b • (y : V →L[𝕜] V)) v = _
    rw [hg, ← algebraMap_smul 𝕜 a (1 : V →L[𝕜] V), ← algebraMap_smul 𝕜 b ((g : V →L[𝕜] V) * _)]
    rfl
  have h₂ : ⟪(g : V →L[𝕜] V) (star (g : V →L[𝕜] V) v), v⟫_𝕜 =
      ⟪star (g : V →L[𝕜] V) v, star (g : V →L[𝕜] V) v⟫_𝕜 := by
    rw [ContinuousLinearMap.star_eq_adjoint, ContinuousLinearMap.adjoint_inner_right]
  rw [h, inner_add_left, inner_smul_left, inner_smul_left, RCLike.conj_ofReal, RCLike.conj_ofReal,
    h₂, map_add, RCLike.re_ofReal_mul, RCLike.re_ofReal_mul, inner_self_eq_norm_sq,
    inner_self_eq_norm_sq]
  have hv' : 0 < ‖v‖ ^ 2 := by positivity
  have hw : 0 < ‖star (g : V →L[𝕜] V) v‖ ^ 2 := by
    have : star (g : V →L[𝕜] V) v ≠ 0 := fun h0 => hv (by
      have h1 : star ((g⁻¹ : (V →L[𝕜] V)ˣ) : V →L[𝕜] V) (star (g : V →L[𝕜] V) v) = v := by
        rw [← ContinuousLinearMap.mul_apply, ← star_mul, Units.mul_inv, star_one,
          ContinuousLinearMap.one_apply]
      rw [← h1, h0, map_zero])
    positivity
  rcases ha.eq_or_lt with rfl | ha
  · rw [zero_add] at hab
    rw [hab, zero_mul, zero_add, one_mul]
    exact hw
  · exact add_pos_of_pos_of_nonneg (mul_pos ha hv') (mul_nonneg hb hw.le)

end End

end MathlibExt.HermitianSquares
