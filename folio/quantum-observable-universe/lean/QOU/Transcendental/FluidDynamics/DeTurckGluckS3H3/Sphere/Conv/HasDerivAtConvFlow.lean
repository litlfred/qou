import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffHasFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs

/-!
# Convolutions on the 3-sphere: `hasDerivAt_conv_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `hasDerivAt_conv_flow`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §§5–6.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.S3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : S3 → E}

variable {K : S3 → E →L[ℝ] F}

lemma hasDerivAt_conv_flow (hK : Integrable K vol) (h : CDiff 1 V) (a : Fin 3) (y : S3) :
    HasDerivAt (fun s => conv K V (y * flow a s)) (∫ z, K z (D V (y * z) (rot z⁻¹ (bas a))) ∂vol) 0 := by
  have := hasDerivAt_conv (μ := vol) flows (h.hasFlow y) (HasCompactSupport.of_compactSpace _) hK.locallyIntegrable a
  simpa only [conv, mul_assoc] using this

end QOU.FluidDynamics.S3
