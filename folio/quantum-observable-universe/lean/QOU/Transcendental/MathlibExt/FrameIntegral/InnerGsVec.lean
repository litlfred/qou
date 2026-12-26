import QOU.Transcendental.MathlibExt.FrameIntegral.RadiusSnocOfLt

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 9 of 19: `inner_gsVec`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.inner_gsVec`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

/-- The normalised Gram–Schmidt vectors. -/
noncomputable def unitVec (i : Fin k) : EuclideanSpace 𝕜 (Fin n) :=
  ((‖gsVec w i‖⁻¹ : ℝ) : 𝕜) • gsVec w i

theorem inner_gsVec (i : ℕ) : ⟪gsVec w i, x⟫_𝕜 = dot (gs (extend w) i) (WithLp.ofLp x) :=
  inner_eq_dot _ _

end Snoc

end MathlibExt.FrameIntegral
