import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffConv
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffHasDerivAtMulFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.HasDerivAtConvFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.HasDerivAtMulFlow

/-!
# Convolutions in hyperbolic space: `D_conv`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `D_conv`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open scoped Pointwise

namespace QOU.FluidDynamics.H3

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]

variable {V : H3 → E}

variable {K : H3 → E →L[ℝ] F}

/-- **The derivative of the convolution.** -/
theorem D_conv (hK : LocallyIntegrable K vol) (h : CDiff 1 V) (hs : HasCompactSupport V) (a : Fin 3) (y : H3) :
    D (H3.conv K V) y (bas a) = ∫ x, K x (D V (y * x) (fr a x)) ∂vol :=
  ((h.conv hK hs).hasDerivAt_mul_flow a y).unique (hasDerivAt_conv_flow hK h hs a y)

end QOU.FluidDynamics.H3
