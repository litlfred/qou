import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.HasDerivAtKInt

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `hasDerivAt_kJ`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `hasDerivAt_kJ`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

lemma hasDerivAt_kJ {c : ℝ} (hc : c < 1) : HasDerivAt kJ (kP c) c := by
  refine (hasDerivAt_kInt 0 hc).congr_deriv ?_
  simp [kP]

end QOU.FluidDynamics.S3
