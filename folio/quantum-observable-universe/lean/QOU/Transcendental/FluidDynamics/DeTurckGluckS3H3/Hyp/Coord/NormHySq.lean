import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChSq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs

/-!
# The coordinates of the hyperboloid along the flows: `norm_hy_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `norm_hy_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma norm_hy_sq (x : H3) : ‖hy x‖ ^ 2 = ch x ^ 2 - 1 := by
  rw [ch_sq, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]; simp

end H3

end QOU.FluidDynamics
