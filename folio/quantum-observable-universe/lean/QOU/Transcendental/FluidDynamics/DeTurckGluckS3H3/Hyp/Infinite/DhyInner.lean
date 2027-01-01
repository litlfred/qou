import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `dhy_inner`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `dhy_inner`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma dhy_inner (x : H3) (v w : T3) : (inner ℝ (dhy x v) (dhy x w) : ℝ) = inner ℝ v w + inner ℝ (gch x) v * inner ℝ (gch x) w := by
  have h2 := t_mul x
  have h3 := ch_sq x
  rw [inner3, inner3, inner3, inner3]
  simp only [dhy, gch]
  generalize ch x = c at *
  generalize hy x = Y at *
  generalize x.t = t at *
  simp
  grind

end QOU.FluidDynamics.H3
