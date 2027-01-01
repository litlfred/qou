import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Identities.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite.Defs

/-!
# A Biot–Savart field of infinite energy: `ch_mul'`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Infinite`.

Archimedean step: T3 `ch_mul'`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)
open QOU.Core.HalfSpaceGroup

namespace QOU.FluidDynamics.H3

lemma ch_mul' (g p : H3) : ch (g * p) = ch g * ch p + inner ℝ (gch g) (hy p) := by
  have h := C_mul (h := 1 / 2) (a := g.z.re) (b := g.z.im) (x := p.z.re) (y := p.z.im) (s := p.t) (v := p.t⁻¹) (by norm_num)
    (mul_inv_cancel₀ g.pos.ne')
  rw [← hy_core, ← ch_core, ← ch_core] at h
  rw [inner3, ch_core (g * p)]
  simpa [gch, show hy p 0 = p.z.re * p.t⁻¹ from rfl, show hy p 1 = p.z.im * p.t⁻¹ from rfl, show hy g 0 = g.z.re * g.t⁻¹ from rfl,
    show hy g 1 = g.z.im * g.t⁻¹ from rfl, mul_comm] using h

end QOU.FluidDynamics.H3
