import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnKq
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnKqPrime
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `continuousOn_kp'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `continuousOn_kp'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuousOn_kp' : ContinuousOn (fun x => kp' (ch x)) {1}ᶜ :=
  continuousOn_kq.add (continuous_ch.continuousOn.mul continuousOn_kq')

end QOU.FluidDynamics.H3
