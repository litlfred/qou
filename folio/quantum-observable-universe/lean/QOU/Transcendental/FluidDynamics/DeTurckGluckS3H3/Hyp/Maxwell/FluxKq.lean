import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell.Defs

/-!
# Properties of the Biot–Savart integral in hyperbolic space: `flux_kq`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Maxwell`.

Archimedean step: T3 `flux_kq`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, §7.
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

lemma flux_kq {x : H3} (hx : x ≠ 1) : (flux x)⁻¹ * (kq (ch x) * (ch x ^ 2 - 1)) = 4 * π := by
  have h1 := (kq_pos hx).ne'
  have h2 := one_lt_ch hx
  have h3 : ch x ^ 2 - 1 ≠ 0 := by nlinarith
  have := pi_ne_zero
  rw [flux]; field_simp

end QOU.FluidDynamics.H3
