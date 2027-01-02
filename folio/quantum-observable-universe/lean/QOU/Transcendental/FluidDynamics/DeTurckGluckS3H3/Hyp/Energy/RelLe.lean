import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.RelSq

/-!
# The Biot–Savart field of a field without divergence has finite energy: `rel_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `rel_le`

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

lemma rel_le : ‖hy x - (ch x / ch y⁻¹) • hy y⁻¹‖ ≤ ch (y * x) := by
  refine abs_le_of_sq_le_sq' ?_ (ch_pos _).le |>.2
  rw [rel_sq]; nlinarith [sq_nonneg (ch (y * x) - ch x / ch y⁻¹)]

end bounds

end QOU.FluidDynamics.H3
