import QOU.Transcendental.MathlibExt.FrameNorm.SumSmulStdVec

/-!
# The norm of an operator with bounded Gram–Schmidt coefficients, step 3 of 4: `inner_stdVec_right`

The overview is in `QOU.Transcendental.MathlibExt.FrameNorm`.

Archimedean step: T3 `GramCoordinates.inner_stdVec_right`
-/

namespace MathlibExt.GramCoordinates

open Finset
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

theorem inner_stdVec_right (T : Op 𝕜 N) (j : ℕ) (y : EuclideanSpace 𝕜 (Fin N)) :
    ⟪y, T (stdVec 𝕜 N j)⟫_𝕜 = ⟪star T y, stdVec 𝕜 N j⟫_𝕜 :=
  (ContinuousLinearMap.adjoint_inner_left T _ y).symm

end MathlibExt.GramCoordinates
