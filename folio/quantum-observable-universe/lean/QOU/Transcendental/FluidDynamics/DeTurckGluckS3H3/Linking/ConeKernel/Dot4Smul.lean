import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel.Defs

/-!
# The kernels of the linking integrals as integrals over a segment: `dot4_smul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel`.

Archimedean step: T2 `dot4_smul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open QOU.Core.ConeQuadratic

namespace QOU.FluidDynamics.S3

lemma dot4_smul (c : ℝ) (z : E4) : dot4 (c • z) (c • z) = c ^ 2 * dot4 z z := by simp [dot4]; ring

end QOU.FluidDynamics.S3
