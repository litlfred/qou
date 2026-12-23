import QOU.Transcendental.MathlibExt.FrameIntegral.GsSnocOfLt

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 8 of 19: `radius_snoc_of_lt`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.radius_snoc_of_lt`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

theorem radius_snoc_of_lt {j : ℕ} (hj : j < k) :
    radius (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n)) j = radius w j :=
  congrArg (fun y => ‖(WithLp.toLp 2 y : EuclideanSpace 𝕜 (Fin n))‖) (gs_snoc_of_lt w x hj)

end Snoc

end MathlibExt.FrameIntegral
