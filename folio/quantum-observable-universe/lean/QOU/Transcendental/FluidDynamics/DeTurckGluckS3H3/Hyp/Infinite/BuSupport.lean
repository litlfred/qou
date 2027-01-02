import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `bu_support`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `bu_support`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma bu_support {p : H3} (h : bu p ≠ 0) : ch p < 1 + 1 / 4096 := by
  by_contra h1
  exact h (smoothTransition.zero_of_nonpos (by linarith [not_lt.1 h1]))

end QOU.FluidDynamics.H3
