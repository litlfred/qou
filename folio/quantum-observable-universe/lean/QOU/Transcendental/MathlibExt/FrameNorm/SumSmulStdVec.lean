import QOU.Transcendental.MathlibExt.FrameNorm.NormStdVec

/-!
# The norm of an operator with bounded Gram–Schmidt coefficients, step 2 of 4: `sum_smul_stdVec`

The overview is in `QOU.Transcendental.MathlibExt.FrameNorm`.

Archimedean step: T3 `GramCoordinates.sum_smul_stdVec`
-/

namespace MathlibExt.GramCoordinates

open Finset
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

theorem sum_smul_stdVec (x : EuclideanSpace 𝕜 (Fin N)) :
    x = ∑ j : Fin N, x j • stdVec 𝕜 N j := by
  conv_lhs => rw [← (EuclideanSpace.basisFun (Fin N) 𝕜).sum_repr x]
  refine sum_congr rfl fun j _ => ?_
  rw [EuclideanSpace.basisFun_repr, EuclideanSpace.basisFun_apply, stdVec, dif_pos j.2]

end MathlibExt.GramCoordinates
