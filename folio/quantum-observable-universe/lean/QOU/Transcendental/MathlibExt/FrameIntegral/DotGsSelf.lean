import QOU.Transcendental.MathlibExt.FrameIntegral.InnerGsVec

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 10 of 19: `dot_gs_self`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.dot_gs_self`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

theorem dot_gs_self (i : ℕ) :
    dot (gs (extend w) i) (gs (extend w) i) = ((radius w i ^ 2 : ℝ) : 𝕜) := by
  rw [RCLike.ofReal_pow]
  exact (inner_gsVec w (gsVec w i) i).symm.trans (inner_self_eq_norm_sq_to_K _)

end Snoc

end MathlibExt.FrameIntegral
