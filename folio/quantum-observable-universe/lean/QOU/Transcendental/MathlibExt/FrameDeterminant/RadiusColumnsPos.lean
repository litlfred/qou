import QOU.Transcendental.MathlibExt.FrameDeterminant.CoordNormSq

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 8 of 9: `radius_columns_pos`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.radius_columns_pos`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

theorem radius_columns_pos (T : (Op 𝕜 N)ˣ) (j : Fin N) :
    0 < radius (columns (T : Op 𝕜 N)) j := by
  rw [radius, gsVec_eq]
  exact norm_pos_iff.2 (gramSchmidt_ne_zero j (linearIndependent_columns T))

end MathlibExt.FrameIntegral
