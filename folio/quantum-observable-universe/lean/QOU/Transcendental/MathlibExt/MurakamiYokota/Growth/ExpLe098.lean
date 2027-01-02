import QOU.Transcendental.MathlibExt.MurakamiYokota.Growth.ProdNearExpGe

/-!
# Exponential growth of the sum: `exp_le_098`

A step of `Growth`.

Archimedean step: T3 exp_le_098
-/

set_option autoImplicit false

open Filter Topology MathlibExt.OddProducts

namespace MathlibExt.MurakamiYokota

theorem exp_le_098 : Real.exp (-0.021) ≤ 0.98 := by
  rw [Real.exp_neg, inv_le_comm₀ (Real.exp_pos _) (by norm_num)]
  have := Real.add_one_le_exp (0.021 : ℝ)
  norm_num at this ⊢; linarith

end MathlibExt.MurakamiYokota
