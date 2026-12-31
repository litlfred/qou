import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs

/-!
# The coordinates of the hyperboloid along the flows: `one_lt_ch`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `one_lt_ch`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma one_lt_ch {x : H3} (h : x ≠ 1) : 1 < ch x := by
  rw [ch, one_lt_cosh]; exact (dist_pos.2 h).ne'

end H3

end QOU.FluidDynamics
