import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau.SummableMajorant

/-!
# A double series over a quadrant: `norm_term_le`

A step of `Tau`.

Archimedean step: T2 norm_term_le
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.EisensteinHalf

theorem norm_term_le {c : ℂ} {d : ℝ} (hd : 0 < d)
    (h : ∀ s x : ℝ, 0 ≤ s → 0 ≤ x → d * (s + x) ≤ ‖c * s + I * x‖) (q : ℕ × ℕ) :
    ‖tau (c * (q.1 + 1) + I * q.2)‖ ≤
      (2 / d ^ 3 + 8 * (1 + 2 / d + Real.pi) / d ^ 3) * (1 / ((q.1 : ℝ) + 1 + q.2) ^ 3) := by
  have h1 := h (q.1 + 1) q.2 (by positivity) (by positivity)
  have h2 := h (q.1 + 1) (q.2 + 1) (by positivity) (by positivity)
  push_cast at h1 h2
  set b : ℂ := c * (q.1 + 1) + I * q.2 with hb
  set s : ℝ := (q.1 : ℝ) + 1 + q.2 with hs
  have hs1 : 1 ≤ s := by
    have := q.1.cast_nonneg (α := ℝ)
    have := q.2.cast_nonneg (α := ℝ)
    rw [hs]; linarith
  have hpi := Real.pi_pos
  have hC : 0 < 1 + 2 / d + Real.pi := by positivity
  rcases le_total 2 (d * s) with h3 | h3
  · have h4 := norm_tau_le (h3.trans h1)
    refine h4.trans ?_
    calc 2 / ‖b‖ ^ 3 ≤ 2 / (d * s) ^ 3 := by gcongr
      _ = 2 / d ^ 3 * (1 / s ^ 3) := by rw [mul_pow]; field_simp
      _ ≤ _ := by gcongr; exact le_add_of_nonneg_right (by positivity)
  · have h4 := norm_tau_le_const hd (b := b) ((le_mul_of_one_le_right hd.le hs1).trans h1) (by
      have : b + I = c * (q.1 + 1) + I * (q.2 + 1) := by rw [hb]; ring
      rw [this]; refine le_trans ?_ h2
      exact le_mul_of_one_le_right hd.le (by linarith))
    refine h4.trans ?_
    have h5 : (d * s) ^ 3 ≤ 8 := by
      calc (d * s) ^ 3 ≤ 2 ^ 3 := by gcongr
        _ = 8 := by norm_num
    have h6 : 1 ≤ 8 / d ^ 3 * (1 / s ^ 3) := by
      rw [div_mul_div_comm, mul_one, ← mul_pow, one_le_div (by positivity)]; exact h5
    calc 1 + 2 / d + Real.pi ≤ (1 + 2 / d + Real.pi) * (8 / d ^ 3 * (1 / s ^ 3)) :=
          le_mul_of_one_le_right hC.le h6
      _ = 8 * (1 + 2 / d + Real.pi) / d ^ 3 * (1 / s ^ 3) := by ring
      _ ≤ _ := by gcongr; exact le_add_of_nonneg_left (by positivity)

end MathlibExt.EisensteinHalf
