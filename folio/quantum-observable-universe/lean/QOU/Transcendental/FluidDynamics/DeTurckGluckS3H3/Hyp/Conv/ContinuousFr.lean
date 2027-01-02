import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv.Defs

/-!
# Convolutions in hyperbolic space: `continuous_fr`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Conv`.

Archimedean step: T2 `continuous_fr`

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

lemma continuous_fr (a : Fin 3) : Continuous (fr a) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_ch
  have h : fr a = fun x => !₂[fr a x 0, fr a x 1, fr a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [fr] <;>
    first | exact continuous_const | exact h4.sub h3 | exact h1 | exact h2

end QOU.FluidDynamics.H3
