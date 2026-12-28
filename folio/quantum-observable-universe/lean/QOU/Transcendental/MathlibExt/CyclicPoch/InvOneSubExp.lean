import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Analysis.Complex.Exponential

/-!
# The first two terms of `1/(1 - e^{-w})` at `w = 0`

Archimedean step: T3 norm_inv_one_sub_exp_le
-/

set_option autoImplicit false

namespace QOU.MathlibExt.CyclicPoch

open Complex

/-- `|1/(1 - e^{-w}) - 1/w - 1/2| ≤ 3 |w|` for `0 < |w| ≤ 1`. -/
theorem norm_inv_one_sub_exp_le {w : ℂ} (h0 : w ≠ 0) (h1 : ‖w‖ ≤ 1) : ‖(1 - cexp (-w))⁻¹ - w⁻¹ - 1 / 2‖ ≤ 3 * ‖w‖ := by
  have hb := exp_bound (x := -w) (by rwa [norm_neg]) (n := 3) (by norm_num)
  norm_num [Finset.sum_range_succ, Nat.factorial] at hb
  set ρ := cexp (-w) - (1 + -w + w ^ 2 / 2)
  have hp : 0 < ‖w‖ := norm_pos_iff.2 h0
  have eD : 1 - cexp (-w) = w - w ^ 2 / 2 - ρ := by simp only [ρ]; ring
  have hD : ‖w‖ / 4 ≤ ‖1 - cexp (-w)‖ := by
    rw [eD]
    have a := norm_sub_norm_le w (w ^ 2 / 2 + ρ)
    have b := norm_add_le (w ^ 2 / 2) ρ
    rw [norm_div, norm_pow, RCLike.norm_ofNat] at b
    rw [sub_sub]
    nlinarith [mul_nonneg hp.le (sub_nonneg.2 h1), mul_nonneg (mul_nonneg hp.le hp.le) (sub_nonneg.2 h1)]
  have hD0 : 1 - cexp (-w) ≠ 0 := norm_pos_iff.1 (by linarith)
  have e : (1 - cexp (-w))⁻¹ - w⁻¹ - 1 / 2 = (ρ + w ^ 3 / 4 + w * ρ / 2) / (w * (1 - cexp (-w))) := by
    rw [eq_div_iff (mul_ne_zero h0 hD0)]
    have : (1 - cexp (-w))⁻¹ * (1 - cexp (-w)) = 1 := inv_mul_cancel₀ hD0
    have h2 : w⁻¹ * w = 1 := inv_mul_cancel₀ h0
    linear_combination w * this - (1 - cexp (-w)) * h2 - (1 + w / 2) * eD
  rw [e, norm_div, norm_mul, div_le_iff₀ (mul_pos hp (by linarith))]
  have c1 := norm_add_le (ρ + w ^ 3 / 4) (w * ρ / 2)
  have c2 := norm_add_le ρ (w ^ 3 / 4)
  rw [norm_div, norm_mul, RCLike.norm_ofNat] at c1
  rw [norm_div, norm_pow, RCLike.norm_ofNat] at c2
  have c3 : ‖w‖ * ‖ρ‖ ≤ ‖ρ‖ := mul_le_of_le_one_left (norm_nonneg _) h1
  have c4 : 3 * ‖w‖ * (‖w‖ * (‖w‖ / 4)) ≤ 3 * ‖w‖ * (‖w‖ * ‖1 - cexp (-w)‖) := by gcongr
  nlinarith [pow_pos hp 3]

end QOU.MathlibExt.CyclicPoch
