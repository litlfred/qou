import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume.Defs

/-!
# The volume of a ball in hyperbolic 3-space: `measurableEmbedding_coords`

Part of `QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume`.

Archimedean step: T3 `measurableEmbedding_coords`

-- Ref: [0406276v1] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in
--   hyperbolic 3-space*, §13.
-/

set_option autoImplicit false

open MeasureTheory Set

namespace QOU.FluidDynamics.H3

lemma measurableEmbedding_coords : MeasurableEmbedding coords :=
  isOpenEmbedding_coords.measurableEmbedding

end QOU.FluidDynamics.H3
