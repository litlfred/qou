import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChCore
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HyCore

/-!
# The coordinates of the hyperboloid along the flows: `t_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `t_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

/-- `t (c - Y₂) = 1`. -/
lemma t_mul (x : H3) : x.t * (ch x - hy x 2) = 1 := by
  rw [ch_core, hy_core]; exact mul_sub_eq_one (by norm_num) (mul_inv_cancel₀ x.pos.ne')

end H3

end QOU.FluidDynamics
