import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `dhy_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `dhy_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma dhy_mul (g p : H3) (v : T3) : dhy (g * p) v = (inner ℝ (gch p) v : ℝ) • hy g + dhy g (dhy p v) := by
  have h1 := g.pos.ne'
  have h2 := p.pos.ne'
  refine PiLp.ext fun i => ?_
  simp only [inner3, ch_eq, gch, hy, dhy, mul_z, mul_t, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
  fin_cases i <;> simp <;> field_simp <;> ring

end QOU.FluidDynamics.H3
