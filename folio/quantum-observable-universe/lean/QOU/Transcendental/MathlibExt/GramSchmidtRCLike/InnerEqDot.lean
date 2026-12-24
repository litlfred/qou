import Mathlib.Analysis.InnerProductSpace.PiL2
import MathlibExt.StarGramSchmidtTriangular

/-!
# The Gram–Schmidt recursion over the real and the complex numbers, step 1 of 2: `inner_eq_dot`

The overview is in `QOU.Transcendental.MathlibExt.GramSchmidtRCLike`.

Archimedean step: T3 `GramCoordinates.inner_eq_dot`
-/

namespace MathlibExt.GramCoordinates

open StarDot
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {N : ℕ}

/-- The product `dot` is the inner product. -/
theorem inner_eq_dot (x y : EuclideanSpace 𝕜 (Fin N)) :
    ⟪x, y⟫_𝕜 = dot (fun i => x i) (fun i => y i) := by
  rw [PiLp.inner_apply, dot]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [RCLike.inner_apply, mul_comm]
  rfl

end MathlibExt.GramCoordinates
