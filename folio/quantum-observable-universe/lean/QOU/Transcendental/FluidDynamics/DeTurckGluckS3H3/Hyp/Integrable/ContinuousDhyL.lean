import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.ContinuousDhy
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable.Defs

/-!
# Local integrability of the kernels in hyperbolic space: `continuous_dhyL`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Integrable`.

Archimedean step: T3 `continuous_dhyL`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuous_dhyL : Continuous dhyL :=
  continuous_finset_sum _ fun i _ => ((ContinuousLinearMap.smulRightL ℝ T3 T3) (EuclideanSpace.proj (𝕜 := ℝ) i)).continuous.comp
    (continuous_dhy continuous_const)

end QOU.FluidDynamics.H3
