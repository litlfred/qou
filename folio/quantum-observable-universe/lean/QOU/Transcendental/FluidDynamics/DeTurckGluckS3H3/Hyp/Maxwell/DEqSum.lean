import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `D_eq_sum`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `D_eq_sum`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma D_eq_sum {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (V : H3 → E) (y : H3) (b : T3) :
    D V y b = b 0 • D V y (bas 0) + b 1 • D V y (bas 1) + b 2 • D V y (bas 2) := by
  rw [← D_smul, ← D_smul, ← D_smul, ← D_add, ← D_add]
  congr 1
  refine PiLp.ext fun i => ?_
  fin_cases i <;> simp [bas_apply]

end QOU.FluidDynamics.H3
