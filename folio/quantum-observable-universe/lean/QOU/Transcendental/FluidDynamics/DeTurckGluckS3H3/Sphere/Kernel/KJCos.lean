import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel.Defs

/-!
# The kernels on the 3-sphere as functions of the cosine of the distance: `kJ_cos`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Kernel`.

Archimedean step: T2 `kJ_cos`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§4–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.Core

namespace QOU.FluidDynamics.S3

lemma kJ_cos {α : ℝ} (h0 : 0 < α) (h1 : α < π) : kJ (cos α) = (π - α) * (sin α)⁻¹ := by
  rw [← integral_quad h0 h1]; simp [kJ, kInt, den]

end QOU.FluidDynamics.S3
