import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `gch_inv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `gch_inv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma gch_inv (y : H3) : gch y⁻¹ = -hy y := by
  have h1 := y.pos.ne'
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [gch, hy, ch_eq, inv_z, inv_t] <;> field_simp; ring

end QOU.FluidDynamics.H3
