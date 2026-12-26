import QOU.Transcendental.MathlibExt.FrameDeterminant.GsVecEq

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 3 of 9: `extend_columns`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.extend_columns`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

/-- The images of the standard basis. -/
noncomputable def columns (T : Op 𝕜 N) (j : Fin N) : EuclideanSpace 𝕜 (Fin N) :=
  T (stdVec 𝕜 N j)

theorem extend_columns (T : Op 𝕜 N) {j : ℕ} (hj : j < N) :
    extend (columns T) j = frame (stdVec 𝕜 N) T j := dif_pos hj

end MathlibExt.FrameIntegral
