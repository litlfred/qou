import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DchLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.RelDsq

/-!
# The Biot–Savart field of a field without divergence has finite energy: `rel_dle`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `rel_dle`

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

lemma rel_dle : ‖dhy x v - (inner ℝ (gch x) v / ch y⁻¹) • hy y⁻¹‖ ≤ 2 * ch (y * x) * ‖v‖ := by
  refine abs_le_of_sq_le_sq' ?_ (by have := ch_pos (y * x); positivity) |>.2
  have h1 := dch_le (y * x) v
  have h2 := one_le_ch (y * x)
  have h3 : (inner ℝ (gch (y * x)) v : ℝ) ^ 2 ≤ (ch (y * x) * ‖v‖) ^ 2 := by rw [← sq_abs]; gcongr
  have h4 : ‖v‖ ^ 2 ≤ (ch (y * x) * ‖v‖) ^ 2 := by
    refine pow_le_pow_left₀ (norm_nonneg _) (le_mul_of_one_le_left (norm_nonneg _) h2) 2
  rw [rel_dsq]
  nlinarith [sq_nonneg ((inner ℝ (gch x) v / ch y⁻¹) - inner ℝ (gch (y * x)) v)]

end bounds

end QOU.FluidDynamics.H3
