import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.DhyLApply

/-!
# Local integrability of the kernels in hyperbolic space: `kerL_apply`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `kerL_apply`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma kerL_apply (x : H3) (v : T3) : kerL x v = ker x v := by
  change kp (ch x) • cross (hy x) (dhyL x v) = _
  rw [dhyL_apply, ker]

end QOU.FluidDynamics.H3
