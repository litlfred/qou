import QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.BExpPrime

/-!
# TimeSlots, step 5 of 10: `σ_eq`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.TimeSlots.HasDerivAtF`.

Archimedean step: T3 σ_eq
-/

set_option autoImplicit false

open Set MeasureTheory Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.TimeSlots

theorem σ_eq {n j : ℕ} (hj : j < n) {θ : ℝ} (h0 : 0 ≤ θ) (h1 : θ ≤ Real.pi) :
    σ n j θ = F n j (-Real.cos θ) := by
  have hF : ∀ x, HasDerivAt (fun x => F n j (-Real.cos x)) (f n j (-Real.cos x) * Real.sin x) x :=
    fun x => by simpa [Function.comp_def] using (hasDerivAt_F n j (-Real.cos x)).comp x (Real.hasDerivAt_cos x).neg
  have hc : Continuous fun x : ℝ => f n j (-Real.cos x) * Real.sin x :=
    ((contDiff_f n j).continuous.comp Real.continuous_cos.neg).mul Real.continuous_sin
  have := intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => hF x)
    (hc.intervalIntegrable 0 θ)
  rw [σ, intervalIntegral.integral_congr (g := fun x => f n j (-Real.cos x) * Real.sin x), this,
    Real.cos_zero, F_eq_zero (n := n) (j := j) (c := -1) (by linarith [left_gt n j]), sub_zero]
  intro x hx
  rw [uIcc_of_le h0] at hx
  exact b_exp hj hx.1 (hx.2.trans h1)

end MathlibExt.TimeSlots

end
