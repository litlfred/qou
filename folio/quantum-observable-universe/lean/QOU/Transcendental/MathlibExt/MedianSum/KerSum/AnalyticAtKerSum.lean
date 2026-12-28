import QOU.Transcendental.MathlibExt.MedianSum.KerSum.SummableKerSum

/-!
# Sums of one kernel at the points of a tower: `analyticAt_kerSum`

A step of `KerSum`.

Archimedean step: T2 analyticAt_kerSum
-/

set_option autoImplicit false

open Complex Set Filter Topology

namespace MathlibExt.MedianSum

/-- The sum is analytic where all the terms are. -/
theorem analyticAt_kerSum {b : ℕ → ℂ} (hb0 : b 0 = 0) {α : ℂ} (hα : α ≠ 0) {R : ℂ → ℂ} {ℓ : ℕ}
    {C : ℝ} (hR : ∀ x : ℂ, ‖x‖ ≤ 1 / 2 → ‖R x‖ ≤ C * ‖x‖ ^ ℓ)
    (hd : ∀ x : ℂ, ‖x‖ < 1 → AnalyticAt ℂ R x)
    (hb : Summable fun m : ℕ => ‖b m‖ / (m : ℝ) ^ (ℓ + 1)) {u : ℂ}
    (hu : ∀ m : ℕ, 0 < m → b m ≠ 0 → AnalyticAt ℂ R (u / (α * m))) :
    AnalyticAt ℂ (kerSum b α R) u := by
  obtain ⟨N, hN⟩ := eventually_large hα (‖u‖ + 1)
  have hsplit : kerSum b α R = fun v => (∑ m ∈ Finset.range N, b m / (α * m) * R (v / (α * m))) +
      ∑' m : ℕ, b (m + N) / (α * (m + N : ℕ)) * R (v / (α * (m + N : ℕ))) := by
    funext v
    exact ((summable_kerSum hb0 hα hR hb v).sum_add_tsum_nat_add N).symm
  have hball : ∀ v ∈ Metric.ball u 1, ‖v‖ ≤ ‖u‖ + 1 := fun v hv => by
    have := norm_le_norm_add_norm_sub' v u
    have h2 := mem_ball_iff_norm.1 hv
    linarith
  rw [hsplit]
  refine AnalyticAt.add ?_ ?_
  · refine Finset.analyticAt_fun_sum _ fun m _ => ?_
    rcases Nat.eq_zero_or_pos m with rfl | h0
    · simp only [hb0, zero_div, zero_mul]; exact analyticAt_const
    by_cases hbm : b m = 0
    · simp only [hbm, zero_div, zero_mul]; exact analyticAt_const
    · exact analyticAt_const.mul ((hu m h0 hbm).comp_of_eq
        (by
          have h3 : α * (m : ℂ) ≠ 0 := mul_ne_zero hα (Nat.cast_ne_zero.2 h0.ne')
          fun_prop (disch := exact h3)) rfl)
  · have hdiff := differentiableOn_tsum_of_summable_norm (U := Metric.ball u 1)
      (F := fun (m : ℕ) v => b (m + N) / (α * (m + N : ℕ)) * R (v / (α * (m + N : ℕ))))
      (u := fun m : ℕ => |C| * (‖u‖ + 1) ^ ℓ / ‖α‖ ^ (ℓ + 1) *
        (‖b (m + N)‖ / ((m + N : ℕ) : ℝ) ^ (ℓ + 1)))
      (((summable_nat_add_iff N).2 hb).mul_left _) (fun m v hv => ?_) Metric.isOpen_ball
      fun m v hv => kerSum_term_le hb0 hα hR (hball v hv) (hN _ (Nat.le_add_left N m))
    · exact hdiff.analyticAt (Metric.isOpen_ball.mem_nhds (Metric.mem_ball_self one_pos))
    · rcases Nat.eq_zero_or_pos (m + N) with h | h0
      · simp only [h, hb0, zero_div, zero_mul]; exact differentiableWithinAt_const _
      have h1 := hN _ (Nat.le_add_left N m)
      have h3 : 0 < ‖α‖ * (m + N : ℕ) := by
        have : 0 < ‖α‖ := norm_pos_iff.2 hα
        positivity
      have h2 : ‖v / (α * (m + N : ℕ))‖ < 1 := by
        rw [norm_div, norm_mul, Complex.norm_natCast, div_lt_one h3]
        linarith [hball v hv, norm_nonneg u]
      have h4 := (hd _ h2).differentiableAt
      exact ((h4.comp v (differentiableAt_id.div_const (α * (m + N : ℕ)))).const_mul
        _).differentiableWithinAt

end MathlibExt.MedianSum
