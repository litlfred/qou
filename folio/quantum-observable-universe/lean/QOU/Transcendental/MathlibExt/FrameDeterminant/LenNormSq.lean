import QOU.Transcendental.MathlibExt.FrameDeterminant.LinearIndependentColumns

/-!
# The determinant of an operator and its Gram–Schmidt lengths, step 6 of 9: `len_normSq`

The overview is in `QOU.Transcendental.MathlibExt.FrameDeterminant`.

Archimedean step: T3 `FrameIntegral.len_normSq`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

/-- The squared length of a Gram–Schmidt vector. -/
theorem len_normSq (T : (Op 𝕜 N)ˣ) {j : ℕ} (hj : j < N) :
    len (stdVec 𝕜 N) (normSq T) j = ((radius (columns (T : Op 𝕜 N)) j ^ 2 : ℝ) : 𝕜) := by
  rw [normSq, len_star_mul (linearIndependent_frame (fun _ hk _ _ => inner_stdVec hk) T) hj,
    ← gs_columns _ hj, RCLike.ofReal_pow]
  exact (inner_gsVec _ _ _).symm.trans (inner_self_eq_norm_sq_to_K _)

end MathlibExt.FrameIntegral
