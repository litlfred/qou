import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic.SubPosHy

/-!
# The Biot–Savart integral in hyperbolic space: the properties for all fields: `hyInv_mem`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Basic`.

Archimedean step: T3 `hyInv_mem`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma hyInv_mem (Y : T3) : hyInv Y ∈ half := by
  have := inv_pos.2 (sub_pos_hy Y); simpa [half, hyInv] using sub_pos_hy Y

end QOU.FluidDynamics.H3
