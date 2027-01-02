import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff.Defs

/-!
# Cutoff functions at the identity of hyperbolic space: `continuousOn_flux`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Cutoff`.

Archimedean step: T2 `continuousOn_flux`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuousOn_flux : ContinuousOn flux {1}ᶜ :=
  continuousOn_const.mul (continuousOn_kq.mul ((continuous_ch.pow 2).sub continuous_const).continuousOn)

end QOU.FluidDynamics.H3
