import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DchLe
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.Defs
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy.DhySq

/-!
# The Biot–Savart field of a field without divergence has finite energy: `dkl_le`

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Hyp.Energy`.

Archimedean step: T3 `dkl_le`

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

lemma dkl_le : ‖dkl x v‖ ≤ 3 * ‖v‖ := by
  have h1 := dch_le x v
  have h2 := one_le_ch x
  have h0 := ch_pos x
  have h3 : ‖dhy x v‖ ≤ 2 * ch x * ‖v‖ := by
    refine abs_le_of_sq_le_sq' ?_ (by positivity) |>.2
    have h3 : (inner ℝ (gch x) v : ℝ) ^ 2 ≤ (ch x * ‖v‖) ^ 2 := by rw [← sq_abs]; gcongr
    have h4 : ‖v‖ ^ 2 ≤ (ch x * ‖v‖) ^ 2 := pow_le_pow_left₀ (norm_nonneg _) (le_mul_of_one_le_left (norm_nonneg _) h2) 2
    rw [dhy_sq]; nlinarith
  have h4 : ‖hy x‖ ≤ ch x := by
    refine abs_le_of_sq_le_sq' ?_ h0.le |>.2
    rw [norm_hy_sq]; linarith
  refine (norm_sub_le _ _).trans ?_
  rw [norm_smul, norm_smul, norm_inv, norm_div, norm_pow, Real.norm_of_nonneg h0.le, Real.norm_eq_abs]
  calc _ ≤ (ch x)⁻¹ * (2 * ch x * ‖v‖) + ch x * ‖v‖ / ch x ^ 2 * ch x := by gcongr
    _ = _ := by field_simp; norm_num

end bounds

end QOU.FluidDynamics.H3
