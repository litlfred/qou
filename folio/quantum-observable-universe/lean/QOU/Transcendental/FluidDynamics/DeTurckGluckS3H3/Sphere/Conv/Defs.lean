import Mathlib.Analysis.SpecialFunctions.SmoothTransition
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.SmoothIntegral
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Integrable

/-!
# Convolutions on the 3-sphere: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

/-- The convolution. -/
noncomputable def conv (K : S3 → E →L[ℝ] F) (V : S3 → E) (y : S3) : F := ∫ z, K z (V (y * z)) ∂vol

end QOU.FluidDynamics.S3
