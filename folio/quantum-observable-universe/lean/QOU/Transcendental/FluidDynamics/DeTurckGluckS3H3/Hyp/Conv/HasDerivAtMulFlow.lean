import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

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

lemma hasDerivAt_mul_flow (a : Fin 3) (y : H3) : HasDerivAt (fun s => pos' (y * flow a s)) (y.t • bas a) 0 := by
  have hid := hasDerivAt_id (0 : ℝ)
  have he := Real.hasDerivAt_exp 0
  rw [Real.exp_zero] at he
  refine hasDerivAt_coords fun i => ?_
  fin_cases a <;> fin_cases i <;> simp [pos', mul_z, mul_t, flow, bas_apply] <;>
    first
    | exact hasDerivAt_const _ _
    | simpa using (hid.const_mul y.t).const_add _
    | simpa using he.const_mul y.t
    | exact (hid.const_mul y.t).congr_deriv (mul_one _)

end QOU.FluidDynamics.H3
