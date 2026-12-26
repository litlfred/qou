import MathlibExt.CrossingMoments
import QOU.Transcendental.BraidKnotOctonion.QGaussianObstruction.TendstoPowChoose

/-!
# The even crossing moments outgrow every geometric sequence

Archimedean step: T2 eventually_pow_lt_crossingMoment
-/

namespace BraidKnotOctonion.QGaussian

open MathlibExt.CrossingMoments Filter

/-- The even moments outgrow every geometric sequence. -/
theorem eventually_pow_lt_crossingMoment {q : ℝ} (hq : 1 < q) (c : ℝ) :
    ∀ᶠ n : ℕ in atTop, c ^ n < crossingMoment q (n + n) := by
  have hc : 0 < |c| + 1 := by positivity
  filter_upwards [(tendsto_pow_choose_div_factorial hq (inv_pos.2 hc)).eventually_gt_atTop 1]
    with n hn
  have h1 : (1 : ℝ) ≤ (n + n).factorial := by exact_mod_cast Nat.factorial_pos _
  rw [lt_div_iff₀ (by linarith), one_mul] at hn
  have h2 : 1 < q ^ n.choose 2 * (|c| + 1)⁻¹ ^ n := lt_of_le_of_lt h1 hn
  rw [inv_pow, ← div_eq_mul_inv, lt_div_iff₀ (by positivity), one_mul] at h2
  calc c ^ n ≤ |c ^ n| := le_abs_self _
    _ = |c| ^ n := abs_pow _ _
    _ ≤ (|c| + 1) ^ n := pow_le_pow_left₀ (abs_nonneg _) (by linarith) _
    _ < q ^ n.choose 2 := h2
    _ ≤ _ := pow_le_crossingMoment hq.le n

end BraidKnotOctonion.QGaussian
