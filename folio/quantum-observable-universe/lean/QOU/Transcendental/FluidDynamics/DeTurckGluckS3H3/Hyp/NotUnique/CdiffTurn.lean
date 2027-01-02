import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique.Defs

/-!
# The four properties do not determine the operator on `H³`: `cdiff_turn`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.NotUnique`.

Archimedean step: T2 `cdiff_turn`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma cdiff_turn (n : ℕ∞) : CDiff n turnField := by
  refine ContDiffOn.smul (cdiff_bu n) (contDiffOn_euclidean.2 fun j => ?_)
  fin_cases j
  · simpa using (cdiff_hy n 1).neg
  · first | simpa using cdiff_hy n 0 | exact cdiff_hy n 0 | simpa [CDiff] using cdiff_hy n 0
  · simpa using contDiffOn_const

end QOU.FluidDynamics.H3
