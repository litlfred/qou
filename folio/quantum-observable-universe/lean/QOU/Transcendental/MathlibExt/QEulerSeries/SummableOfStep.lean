import Mathlib.Analysis.SpecificLimits.Normed
import QOU.Transcendental.MathlibExt.QEulerSeries.IsUnitQPoch

/-!
# `QEulerSeries`, step 4 of 21: `summable_of_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 summable_of_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {A : Type*} [NormedCommRing A]

/-- A sequence with `a (n+1) (1 − q^{n+1}) = u n · a n` and `u n → 0` in norm below 1 is summable. -/
theorem summable_of_step [CompleteSpace A] {q : A} (hq : ‖q‖ < 1) {a u : ℕ → A} {l : ℝ} (hl : l < 1)
    (hu : Tendsto (fun n => ‖u n‖) atTop (𝓝 l))
    (h : ∀ n, a (n + 1) * (1 - q ^ (n + 1)) = u n * a n) : Summable fun n => ‖a n‖ := by
  obtain ⟨r, hlr, hr1⟩ := exists_between hl
  have h0 : Tendsto (fun n : ℕ => 1 - ‖q ^ (n + 1)‖) atTop (𝓝 1) := by
    have h1 := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).comp (tendsto_add_atTop_nat 1)
    simpa using h1.norm.const_sub 1
  have hlim : Tendsto (fun n => r * (1 - ‖q ^ (n + 1)‖)) atTop (𝓝 r) := by
    simpa using h0.const_mul r
  refine summable_of_ratio_norm_eventually_le (r := r) hr1 ?_
  filter_upwards [hu.eventually_lt hlim hlr, h0.eventually (lt_mem_nhds one_pos)] with n hn hpos
  have h1 : ‖a (n + 1)‖ ≤ ‖u n‖ * ‖a n‖ + ‖a (n + 1)‖ * ‖q ^ (n + 1)‖ := by
    have e : a (n + 1) = u n * a n + a (n + 1) * q ^ (n + 1) := by rw [← h]; ring
    calc ‖a (n + 1)‖ = ‖u n * a n + a (n + 1) * q ^ (n + 1)‖ := by rw [← e]
      _ ≤ _ := (norm_add_le _ _).trans (add_le_add (norm_mul_le _ _) (norm_mul_le _ _))
  rw [norm_norm, norm_norm]
  refine le_of_mul_le_mul_right ?_ hpos
  nlinarith [mul_le_mul_of_nonneg_right hn.le (norm_nonneg (a n))]

end MathlibExt.QEulerSeries
