import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousOnCompCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `continuousOn_kq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `continuousOn_kq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuousOn_kq : ContinuousOn (fun x => kq (ch x)) {1}ᶜ :=
  continuousOn_comp_ch fun _ hc => (hasDerivAt_kq hc).continuousAt.continuousWithinAt

end QOU.FluidDynamics.H3
