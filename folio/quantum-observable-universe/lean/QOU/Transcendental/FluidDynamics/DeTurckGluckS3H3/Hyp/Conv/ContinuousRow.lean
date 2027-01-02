import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `continuous_row`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `continuous_row`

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

lemma continuous_row (a : Fin 3) : Continuous (row a) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have h : row a = fun x => !₂[row a x 0, row a x 1, row a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [row] <;>
    first | exact continuous_const | exact h4 | exact (h4.mul h1).neg | exact (h4.mul h2).neg

end QOU.FluidDynamics.H3
