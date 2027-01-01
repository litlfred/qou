import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.ContinuousV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.RayV
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.VNe

/-!
# Convolutions on the 3-sphere: `continuous`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `continuous`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

lemma CDiff.continuous {n : ℕ∞} (h : CDiff n V) : Continuous V := by
  have := h.continuousOn.comp_continuous continuous_v fun x => x.v_ne_zero
  simpa only [Function.comp_def, ray_v] using this

end QOU.FluidDynamics.S3
