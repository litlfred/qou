import QOU.Transcendental.MathlibExt.FrameIntegral.InnerUnitVec

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 13 of 19: `orthonormal_unitVec`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.orthonormal_unitVec`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

variable {w}

variable {c : ℝ}

theorem orthonormal_unitVec (hw : ∀ i < k, 0 < radius w i) : Orthonormal 𝕜 (unitVec w) := by
  have hu : ∀ m < k, IsUnit (dot (gs (extend w) m) (gs (extend w) m)) := fun m hm => by
    rw [dot_gs_self]
    exact isUnit_iff_ne_zero.2 (RCLike.ofReal_ne_zero.2 (pow_pos (hw m hm) 2).ne')
  refine ⟨fun i => ?_, fun i j hij => ?_⟩
  · rw [unitVec, norm_smul, RCLike.norm_ofReal, abs_of_nonneg (inv_nonneg.2 (norm_nonneg _))]
    exact inv_mul_cancel₀ (hw i i.2).ne'
  · change ⟪unitVec w i, unitVec w j⟫_𝕜 = 0
    rw [unitVec, unitVec, inner_smul_left, inner_smul_right, inner_gsVec]
    have h : dot (gs (extend w) i) (WithLp.ofLp (gsVec w j)) = 0 :=
      dot_gs_gs _ hu i.2 j.2 fun h => hij (Fin.ext h)
    rw [h, mul_zero, mul_zero]

end Snoc

end MathlibExt.FrameIntegral
