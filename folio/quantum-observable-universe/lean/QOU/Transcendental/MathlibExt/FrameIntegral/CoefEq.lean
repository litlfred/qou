import QOU.Transcendental.MathlibExt.FrameIntegral.DotGsSelf

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 11 of 19: `coef_eq`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.coef_eq`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

variable {w}

theorem coef_eq {i : ℕ} : coef (gs (extend w) i) (WithLp.ofLp x) =
    (((radius w i ^ 2)⁻¹ : ℝ) : 𝕜) * ⟪gsVec w i, x⟫_𝕜 := by
  rw [coef, dot_gs_self, Ring.inverse_eq_inv', inner_gsVec, RCLike.ofReal_inv]

end Snoc

end MathlibExt.FrameIntegral
