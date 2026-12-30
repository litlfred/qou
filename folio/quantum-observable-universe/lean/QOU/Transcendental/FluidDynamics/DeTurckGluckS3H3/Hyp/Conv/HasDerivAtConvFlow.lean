import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffHasFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.IsCompactTsupportMul

/-!
# Convolutions in hyperbolic space: `hasDerivAt_conv_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `hasDerivAt_conv_flow`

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

lemma hasDerivAt_conv_flow (hK : LocallyIntegrable K vol) (h : CDiff 1 V) (hs : HasCompactSupport V) (a : Fin 3) (y : H3) :
    HasDerivAt (fun s => conv K V (y * flow a s)) (∫ x, K x (D V (y * x) (fr a x)) ∂vol) 0 := by
  have := hasDerivAt_conv (μ := vol) flows (h.hasFlow y) (isCompact_tsupport_mul hs y) hK a
  simpa only [conv, mul_assoc] using this

end QOU.FluidDynamics.H3
