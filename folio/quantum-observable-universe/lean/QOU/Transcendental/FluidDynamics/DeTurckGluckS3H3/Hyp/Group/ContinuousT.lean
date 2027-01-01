import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group.Defs

/-!
# Hyperbolic 3-space as a group: `continuous_t`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Group`.

Archimedean step: T2 `continuous_t`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup

namespace QOU.FluidDynamics.H3

lemma continuous_t : Continuous H3.t := continuous_snd.comp isOpenEmbedding_coords.continuous

end QOU.FluidDynamics.H3
