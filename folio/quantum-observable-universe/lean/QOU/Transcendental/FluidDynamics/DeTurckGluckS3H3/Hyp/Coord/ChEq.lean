import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs

/-!
# The coordinates of the hyperboloid along the flows: `ch_eq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `ch_eq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma ch_eq (x : H3) : ch x = (x.z.re ^ 2 + x.z.im ^ 2 + x.t ^ 2 + 1) * x.t⁻¹ / 2 := by
  have := x.pos.ne'
  rw [ch, cosh_dist, one_z, one_t, sub_zero, Complex.sq_norm, Complex.normSq_apply]; field_simp; ring

end H3

end QOU.FluidDynamics
