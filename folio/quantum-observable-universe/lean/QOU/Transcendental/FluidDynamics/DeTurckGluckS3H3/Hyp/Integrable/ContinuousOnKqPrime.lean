import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnKq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `continuousOn_kq'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `continuousOn_kq'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuousOn_kq' : ContinuousOn (fun x => kq' (ch x)) {1}ᶜ := by
  refine ContinuousOn.div (((continuousOn_const.mul continuous_ch.continuousOn).mul continuousOn_kq).neg)
    ((continuous_ch.pow 2).sub continuous_const).continuousOn fun x hx => ?_
  have := one_lt_ch hx; nlinarith

end QOU.FluidDynamics.H3
