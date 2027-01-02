import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable.Defs

/-!
# Integrability of the kernels on the 3-sphere: `Q_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable`.

Archimedean step: T3 `Q_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open QOU.Core
open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {z : S3} (hz : z ≠ 1)

include hz

/-- `Q ‖Z‖² = J + c`. -/
lemma Q_mul : kQ (re z) * ‖im z‖ ^ 2 = kJ (re z) + re z := by
  have h1 := rel_p hz
  rw [norm_im_sq, kQ]; linear_combination re z * h1

end QOU.FluidDynamics.S3
