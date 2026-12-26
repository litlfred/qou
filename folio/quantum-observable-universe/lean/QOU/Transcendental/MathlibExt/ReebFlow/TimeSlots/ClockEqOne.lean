import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.ClockEq

/-!
# TimeSlots, step 6 of 10: `σ_eq_one`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_eq_one
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem σ_eq_one {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : Real.pi ≤ θ) (h1 : θ ≤ 2 * Real.pi) :
    σ n j θ = 1 := by
  have h : Continuous fun x : ℝ => b n j (cexp (x * I)) :=
    (contDiff_b n j).continuous.comp (by fun_prop)
  have h2 : σ n j Real.pi = 1 := by
    rw [σ_eq hj Real.pi_pos.le le_rfl, Real.cos_pi, neg_neg]
    exact F_eq_one (by linarith [right_lt hj])
  unfold σ at h2 ⊢
  rw [← intervalIntegral.integral_add_adjacent_intervals (h.intervalIntegrable 0 Real.pi)
    (h.intervalIntegrable _ θ), h2, intervalIntegral.integral_congr (g := fun _ => 0) fun x hx => ?_]
  · simp
  · rw [uIcc_of_le h0] at hx
    exact b_exp' n j hx.1 (hx.2.trans h1)

end MathlibExt.TimeSlots

end
