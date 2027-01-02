import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Coord.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.RelSq

/-!
# The Biot–Savart field of a field without divergence has finite energy: `ch_inv_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `ch_inv_le`

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 2 (1).
-/

set_option autoImplicit false

open MeasureTheory Set Real Topology Filter
open QOU.FluidDynamics.SingularGroup
open QOU.FluidDynamics.DeTurckGluck (cross)

namespace QOU.FluidDynamics.H3

variable {V : H3 → T3}

section bounds

variable (y x : H3) (v : T3)

lemma ch_inv_le : ch y⁻¹ ≤ 2 * ch (y * x) * ch x := by
  have h1 := ch_pos y⁻¹
  have h2 := ch_pos x
  have h3 := rel_sq y x
  have h4 : 1 ≤ 2 * (ch x / ch y⁻¹) * ch (y * x) := by nlinarith [sq_nonneg ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖, sq_nonneg (ch x / ch y⁻¹)]
  have h5 : 2 * (ch x / ch y⁻¹) * ch (y * x) = 2 * ch (y * x) * ch x / ch y⁻¹ := by ring
  rwa [h5, le_div_iff₀ h1, one_mul] at h4

end bounds

end QOU.FluidDynamics.H3
