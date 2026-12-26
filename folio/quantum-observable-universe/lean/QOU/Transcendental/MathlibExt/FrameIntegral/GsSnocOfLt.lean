import QOU.Transcendental.MathlibExt.FrameIntegral.ExtendSnocSelf

/-!
# Integrals over frames in Gram–Schmidt coordinates, step 7 of 19: `gs_snoc_of_lt`

The overview is in `QOU.Transcendental.MathlibExt.FrameIntegral`.

Archimedean step: T3 `FrameIntegral.gs_snoc_of_lt`
-/

namespace MathlibExt.FrameIntegral

open Set MeasureTheory Measure Module StarDot GramCoordinates
open scoped ENNReal InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

section Snoc

variable (w : Fin k → EuclideanSpace 𝕜 (Fin n)) (x : EuclideanSpace 𝕜 (Fin n))

theorem gs_snoc_of_lt {j : ℕ} (hj : j < k) :
    gs (extend (Fin.snoc w x : Fin (k + 1) → EuclideanSpace 𝕜 (Fin n))) j = gs (extend w) j :=
  gs_congr (fun _ hi => extend_snoc_of_lt w x hi) j hj

end Snoc

end MathlibExt.FrameIntegral
