import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousCh
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.ContinuousHyApply
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs


/-!
# The coordinates of the hyperboloid along the flows: `continuous_hy'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord`.

Archimedean step: T2 `continuous_hy'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics

namespace H3

lemma continuous_hy' (a : Fin 3) : Continuous (hy' a) := by
  have h1 := continuous_ch; have h2 := continuous_hy_apply 0; have h3 := continuous_hy_apply 1; have h4 := continuous_hy_apply 2
  have h : hy' a = fun x => !₂[hy' a x 0, hy' a x 1, hy' a x 2] := funext fun x => by ext i; fin_cases i <;> rfl
  rw [h]
  refine (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)
  fin_cases a <;> fin_cases i <;> simp [hy'] <;>
    first | exact continuous_const | exact h1 | exact h2 | exact h3 | exact h4 | exact h1.sub h4

end H3

end QOU.FluidDynamics
