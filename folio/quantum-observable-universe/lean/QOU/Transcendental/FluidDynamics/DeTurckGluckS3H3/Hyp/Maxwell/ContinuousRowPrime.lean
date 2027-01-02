import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousCoord
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `continuous_row'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `continuous_row'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma continuous_row' (a b : Fin 3) : Continuous (row' a b) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h4 := continuous_t
  have k0 := continuous_coord (continuous_hy' b) 0; have k1 := continuous_coord (continuous_hy' b) 1
  have t' : Continuous fun x : H3 => if b = 2 then x.t else 0 := by split_ifs <;> continuity
  have h : row' a b = fun x => !₂[row' a b x 0, row' a b x 1, row' a b x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [row'] <;> (try split_ifs) <;> continuity

end QOU.FluidDynamics.H3
