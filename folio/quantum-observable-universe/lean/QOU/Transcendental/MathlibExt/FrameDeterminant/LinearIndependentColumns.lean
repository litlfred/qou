import QOU.Transcendental.MathlibExt.FrameDeterminant.GsColumns

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 5 of 9: `linearIndependent_columns`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.linearIndependent_columns`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

theorem linearIndependent_columns (T : (Op 𝕜 N)ˣ) :
    LinearIndependent 𝕜 (columns (T : Op 𝕜 N)) :=
  LinearIndependent.of_comp (WithLp.linearEquiv 2 𝕜 (Fin N → 𝕜)).toLinearMap
    (linearIndependent_frame (fun _ hk _ _ => inner_stdVec hk) T)

end MathlibExt.FrameIntegral
