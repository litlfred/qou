import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs

/-!
# The Biot–Savart field of a field without divergence has finite energy: `ch_mul`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `ch_mul`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

/-- The law of cosines. -/
lemma ch_mul (y x : H3) : ch (y * x) = ch y⁻¹ * ch x - inner ℝ (hy y⁻¹) (hy x) := by
  have h1 := y.pos.ne'
  have h2 := x.pos.ne'
  rw [inner3]
  simp [ch_eq, hy, mul_z, mul_t, inv_z, inv_t]
  field_simp
  ring

end QOU.FluidDynamics.H3
