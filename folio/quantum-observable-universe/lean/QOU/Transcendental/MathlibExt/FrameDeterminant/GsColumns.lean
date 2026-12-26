import QOU.Transcendental.MathlibExt.FrameDeterminant.ExtendColumns

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 4 of 9: `gs_columns`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.gs_columns`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

theorem gs_columns (T : Op 𝕜 N) {j : ℕ} (hj : j < N) :
    gs (extend (columns T)) j = gs (frame (stdVec 𝕜 N) T) j :=
  gs_congr (k := N) (fun _ hi => extend_columns T hi) j hj

end MathlibExt.FrameIntegral
