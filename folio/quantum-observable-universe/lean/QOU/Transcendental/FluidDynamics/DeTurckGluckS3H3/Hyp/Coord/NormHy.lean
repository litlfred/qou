import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.NormHySq

/-!
# The coordinates of the hyperboloid along the flows: `norm_hy`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `norm_hy`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma norm_hy (x : H3) : ‖hy x‖ = sinh (dist x 1) := by
  refine (pow_left_inj₀ (norm_nonneg _) (sinh_nonneg_iff.2 dist_nonneg) two_ne_zero).1 ?_
  rw [norm_hy_sq, ch, sinh_sq]

end H3

end QOU.FluidDynamics
