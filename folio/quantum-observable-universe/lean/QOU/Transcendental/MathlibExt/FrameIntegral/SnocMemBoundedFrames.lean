import QOU.Transcendental.MathlibExt.FrameIntegral.RadiusSnocSelf

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 15 of 19: `snoc_mem_boundedFrames`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.snoc_mem_boundedFrames`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

variable {w}

variable {c : ℝ}

theorem snoc_mem_boundedFrames (h : (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n)) ∈
    boundedFrames 𝕜 n (k + 1) c) : w ∈ boundedFrames 𝕜 n k c ∧
      ∀ i, ‖⟪unitVec w i, x⟫_𝕜‖ ≤ c * radius w i := by
  have hw : w ∈ boundedFrames 𝕜 n k c := fun j hj => by
    have h₁ := h j (by omega)
    rw [radius_snoc_of_lt w x hj] at h₁
    refine ⟨h₁.1, fun i hi => ?_⟩
    have h₂ := h₁.2 i hi
    rwa [gs_snoc_of_lt w x (hi.trans hj), extend_snoc_of_lt w x hj] at h₂
  refine ⟨hw, fun i => ?_⟩
  have h₁ := (h k (by omega)).2 i i.2
  rw [gs_snoc_of_lt w x i.2, extend_snoc_self] at h₁
  have h₂ := (hw i i.2).1
  rw [inner_unitVec x h₂, norm_mul, RCLike.norm_ofReal, abs_of_pos h₂, mul_comm]
  exact mul_le_mul_of_nonneg_right h₁ h₂.le

end Snoc

end MathlibExt.FrameIntegral
