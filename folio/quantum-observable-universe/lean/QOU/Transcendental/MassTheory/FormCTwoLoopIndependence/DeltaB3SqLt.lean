import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable

/-!
# `FormCTwoLoopIndependence`: `deltaB3_sq_lt`

One step of the chain whose overview is in `FormCTwoLoopIndependence.lean`. The defect grows by a factor less than two when `log q` doubles.

Archimedean step: T3 deltaB3_sq_lt
-/

set_option autoImplicit false

namespace QOU.Archimedean.FormCTwoLoopIndependence

open QOU.Archimedean.AlphaEmFormCConditionalContent

/-- `Δ(q²) < 2 Δ(q)`: termwise, `1 − u² = (1 − u)(1 + u)` with `u < 1`. -/
theorem deltaB3_sq_lt {q : ℝ} (hq : 1 < q) : deltaB3 (q ^ 2) < 2 * deltaB3 q := by
  have hq2 : 1 < q ^ 2 := one_lt_pow₀ hq (by norm_num)
  have hu0 : 0 < (q ^ 2)⁻¹ := by positivity
  have hu1 : (q ^ 2)⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq2
  have hterm : ∀ n : ℕ, (1 - ((q ^ 2) ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 <
      2 * ((1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3) := fun n => by
    have h1 : (q ^ 2)⁻¹ ^ (n + 1) < 1 := pow_lt_one₀ hu0.le hu1 (Nat.succ_ne_zero n)
    have h2 : ((q ^ 2) ^ 2)⁻¹ ^ (n + 1) = ((q ^ 2)⁻¹ ^ (n + 1)) ^ 2 := by
      rw [← inv_pow, ← pow_mul, ← pow_mul, mul_comm]
    rw [h2, ← mul_div_assoc]
    apply div_lt_div_of_pos_right _ (by positivity)
    nlinarith [mul_pos (sub_pos.2 h1) (sub_pos.2 h1)]
  unfold deltaB3
  rw [← tsum_mul_left]
  exact (deltaB3_summable hq2.le).tsum_lt_tsum (i := 0) (fun n => (hterm n).le) (hterm 0)
    ((deltaB3_summable hq.le).mul_left 2)

end QOU.Archimedean.FormCTwoLoopIndependence
