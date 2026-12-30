import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.ContinuousCoord
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `continuous_dhy'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `continuous_dhy'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

section fields

variable {U W : H3 → T3} (hU : Continuous U) (hW : Continuous W)

include hU

include hW

lemma continuous_dhy' (a : Fin 3) : Continuous fun x => dhy' a x (U x) (W x) := by
  have h1 := continuous_hy_apply 0; have h2 := continuous_hy_apply 1; have h3 := continuous_hy_apply 2; have h4 := continuous_t
  have u0 := continuous_coord hU 0; have u1 := continuous_coord hU 1; have u2 := continuous_coord hU 2
  have w0 := continuous_coord hW 0; have w1 := continuous_coord hW 1; have w2 := continuous_coord hW 2
  have k0 := continuous_coord (continuous_hy' a) 0; have k1 := continuous_coord (continuous_hy' a) 1
  have k2 := continuous_coord (continuous_hy' a) 2
  have t' : Continuous fun x : H3 => if a = 2 then x.t else 0 := by split_ifs <;> continuity
  exact (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => by fin_cases i <;> simp <;> (try split_ifs) <;> continuity)

end fields

end QOU.FluidDynamics.H3
