import QOU.Transcendental.MathlibExt.FrameIntegral.CoefEq

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 12 of 19: `inner_unitVec`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.inner_unitVec`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

variable {w}

variable {c : ℝ}

theorem inner_unitVec {i : Fin k} (hi : 0 < radius w i) : ⟪unitVec w i, x⟫_𝕜 =
    ((radius w i : ℝ) : 𝕜) * coef (gs (extend w) i) (WithLp.ofLp x) := by
  have h : (radius w i) * (radius w i ^ 2)⁻¹ = (radius w i)⁻¹ := by
    field_simp
  rw [coef_eq, ← mul_assoc, ← RCLike.ofReal_mul, h, unitVec, inner_smul_left, RCLike.conj_ofReal]
  rfl

end Snoc

end MathlibExt.FrameIntegral
