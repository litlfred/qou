import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.HyDhy

/-!
# A Biot–Savart field of infinite energy: `norm_main_sq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `norm_main_sq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- `|O × ∂ₑO|² = c² - 1 - (∂ₑc)²`. -/
lemma norm_main_sq (g : H3) (v : T3) (hv : ‖v‖ = 1) : ‖cross (hy g) (dhy g v)‖ ^ 2 = ch g ^ 2 - 1 - (inner ℝ (gch g) v : ℝ) ^ 2 := by
  rw [norm_cross_sq, norm_hy_sq, dhy_sq, hy_dhy, hv]; ring

end QOU.FluidDynamics.H3
