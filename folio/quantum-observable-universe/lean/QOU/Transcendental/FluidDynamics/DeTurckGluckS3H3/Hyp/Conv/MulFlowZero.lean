import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `mul_flow_zero`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `mul_flow_zero`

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

lemma mul_flow_zero (a : Fin 3) (y : H3) : y * flow a 0 = y := by rw [flows.zero, mul_one]

end QOU.FluidDynamics.H3
