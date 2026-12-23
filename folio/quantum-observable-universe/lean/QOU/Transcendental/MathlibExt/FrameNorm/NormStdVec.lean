import MathlibExt.BackwardRecursion
import QOU.Transcendental.MathlibExt.GramTriangular

/-!
# The norm of an operator with bounded Gram–Schmidt coefficients, step 1 of 4: `norm_stdVec`

The overview is in `QOU.Transcendental.MathlibExt.FrameNorm`.

Archimedean step: T3 `GramCoordinates.norm_stdVec`
-/

namespace MathlibExt.GramCoordinates

open Finset
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

theorem norm_stdVec {k : ℕ} (hk : k < N) : ‖stdVec 𝕜 N k‖ = 1 := by
  rw [stdVec, dif_pos hk, EuclideanSpace.norm_single, norm_one]

end MathlibExt.GramCoordinates
