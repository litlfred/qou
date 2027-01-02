import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.CDiffCompCurve
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.HasDerivAtMulFlow
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.MulFlowZero

/-!
# Convolutions in hyperbolic space: `hasDerivAt_mul_flow`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `hasDerivAt_mul_flow`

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

/-- The derivative along a frame vector. -/
lemma CDiff.hasDerivAt_mul_flow (h : CDiff 1 V) (a : Fin 3) (y : H3) : HasDerivAt (fun s => V (y * flow a s)) (D V y (bas a)) 0 := by
  have := h.comp_curve (c := fun s => y * flow a s) (t := 0) (b := bas a) (by simpa only [mul_flow_zero] using H3.hasDerivAt_mul_flow a y)
  simpa only [mul_flow_zero] using this

end QOU.FluidDynamics.H3
