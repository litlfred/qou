import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `hy_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `hy_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

/-- Left translations act linearly on the hyperboloid. -/
lemma hy_mul (g p : H3) : hy (g * p) = ch p • hy g + dhy g (hy p) := by
  have hg := mul_inv_cancel₀ g.pos.ne'
  have hh : 2 * (1 / 2 : ℝ) = 1 := by norm_num
  refine PiLp.ext fun i => ?_
  fin_cases i
  · have h := Y₀_mul (a := g.z.re) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) hh hg
    rw [← ch_core, ← hy_core] at h
    simpa [dhy, hy, mul_comm] using h
  · have h := Y₀_mul (a := g.z.im) (x := p.z.im) (y := p.z.re) (s := p.t) (v := p.t⁻¹) hh hg
    rw [C_comm, Y_comm, ← ch_core, ← hy_core] at h
    simpa [dhy, hy, mul_comm] using h
  · have h := Y_mul (a := g.z.re) (b := g.z.im) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) hh hg
    rw [← ch_core, ← hy_core, ← hy_core] at h
    change hy (g * p) 2 = ch p * hy g 2 + (g.t * (hy g 0 * hy p 0 + hy g 1 * hy p 1 + hy p 2) - hy g 2 * hy p 2)
    rw [hy_core (g * p)]
    refine Eq.trans ?_ h
    simp [mul_comm]

end QOU.FluidDynamics.H3
