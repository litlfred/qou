import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ChCore
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.HyCore

/-!
# The coordinates of the hyperboloid along the flows: `ch_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `ch_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

/-- `c² = 1 + |Y|²`. -/
lemma ch_sq (x : H3) : ch x ^ 2 = 1 + (hy x 0 ^ 2 + hy x 1 ^ 2 + hy x 2 ^ 2) := by
  rw [ch_core, hy_core]; exact sq_eq (by norm_num) (mul_inv_cancel₀ x.pos.ne')

end H3

end QOU.FluidDynamics
