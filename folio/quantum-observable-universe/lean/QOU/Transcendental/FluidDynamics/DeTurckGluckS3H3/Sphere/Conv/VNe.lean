import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs

/-!
# Convolutions on the 3-sphere: `v_ne_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `v_ne_zero`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

lemma v_ne_zero (x : S3) : x.v ≠ 0 := norm_ne_zero_iff.1 (by rw [x.norm_v]; exact one_ne_zero)

end QOU.FluidDynamics.S3
