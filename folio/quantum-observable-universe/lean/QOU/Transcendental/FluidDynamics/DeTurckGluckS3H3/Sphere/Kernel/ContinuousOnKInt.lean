import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKInt

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `continuousOn_kInt`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `continuousOn_kInt`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

lemma continuousOn_kInt (k : ℕ) : ContinuousOn (kInt k) (Iio 1) := fun _ hc => (hasDerivAt_kInt k hc).continuousAt.continuousWithinAt

end QOU.FluidDynamics.S3
