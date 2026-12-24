import QOU.Transcendental.MathlibExt.FrameDeterminant.LenNormSq

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 7 of 9: `coord_normSq`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.coord_normSq`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

/-- The coefficients. -/
theorem coord_normSq (T : (Op 𝕜 N)ˣ) {i j : ℕ} (hi : i < N) (hj : j < N) :
    coord (stdVec 𝕜 N) (normSq T) i j =
      coef (gs (extend (columns (T : Op 𝕜 N))) i) (extend (columns (T : Op 𝕜 N)) j) := by
  rw [normSq, coord_star_mul (linearIndependent_frame (fun _ hk _ _ => inner_stdVec hk) T) hi,
    ← gs_columns _ hi, ← extend_columns _ hj]

end MathlibExt.FrameIntegral
