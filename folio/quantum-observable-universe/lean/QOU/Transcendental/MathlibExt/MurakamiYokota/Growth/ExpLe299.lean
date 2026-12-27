import QOU.Transcendental.MathlibExt.MurakamiYokota.Growth.ExpLe098

/-!
# Exponential growth of the sum: `exp_le_299`

A step of `Growth`.

Archimedean step: T3 exp_le_299
-/

set_option autoImplicit false

open Filter Topology MathlibExt.OddProducts

namespace MathlibExt.MurakamiYokota

theorem exp_le_299 : Real.exp 1.09 ≤ 2.99 := by
  have h1 : Real.exp 0.09 ≤ 1 / 0.91 := by
    have h2 := Real.add_one_le_exp (-0.09 : ℝ)
    rw [Real.exp_neg] at h2
    rw [le_div_iff₀ (by norm_num)]
    have h3 := Real.exp_pos (0.09 : ℝ)
    calc Real.exp 0.09 * 0.91 ≤ Real.exp 0.09 * (Real.exp 0.09)⁻¹ := by
          gcongr; norm_num at h2 ⊢; linarith
      _ = 1 := mul_inv_cancel₀ h3.ne'
  have h4 := Real.exp_one_lt_d9
  rw [show (1.09 : ℝ) = 1 + 0.09 by norm_num, Real.exp_add]
  calc Real.exp 1 * Real.exp 0.09 ≤ 2.7182818286 * (1 / 0.91) := by gcongr
    _ ≤ 2.99 := by norm_num

end MathlibExt.MurakamiYokota
