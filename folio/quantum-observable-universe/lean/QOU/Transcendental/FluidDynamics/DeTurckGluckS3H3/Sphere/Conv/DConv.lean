import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffConv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.CDiffHasDerivAtMulFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.HasDerivAtConvFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv.HasDerivAtMulFlow

/-!
# Convolutions on the 3-sphere: `D_conv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Sphere.Conv`.

Archimedean step: T2 `D_conv`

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

/-- **The derivative of the convolution.** -/
theorem D_conv [CompleteSpace F] (hK : Integrable K vol) (h : CDiff 1 V) (a : Fin 3) (y : S3) :
    D (S3.conv K V) y (bas a) = ∫ z, K z (D V (y * z) (rot z⁻¹ (bas a))) ∂vol :=
  ((h.conv hK).hasDerivAt_mul_flow a y).unique (hasDerivAt_conv_flow hK h a y)

end QOU.FluidDynamics.S3
