import Mathlib.Analysis.InnerProductSpace.GramSchmidtOrtho
import QOU.Transcendental.MathlibExt.FrameIntegral
import QOU.Transcendental.MathlibExt.GramTriangular

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 1 of 9: `coef_gs`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.coef_gs`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

theorem coef_gs (v : Fin k → EuclideanSpace 𝕜 (Fin n)) (i : ℕ) (x : EuclideanSpace 𝕜 (Fin n)) :
    coef (gs (extend v) i) (WithLp.ofLp x) = ⟪gsVec v i, x⟫_𝕜 / ((‖gsVec v i‖ ^ 2 : ℝ) : 𝕜) := by
  rw [coef, dot_gs_self, Ring.inverse_eq_inv', div_eq_inv_mul, ← inner_gsVec]
  rfl

end MathlibExt.FrameIntegral
