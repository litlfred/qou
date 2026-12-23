import QOU.Transcendental.MathlibExt.QEulerSeries.TendstoNormOneSub

/-!
# `QEulerSeries`, step 4 of 21: `summable_of_step`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 summable_of_step
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

/-- A sequence with `a (n+1) (1 − q^{n+1}) = u n · a n` and `u n → 0` in norm below 1 is summable. -/
theorem summable_of_step [CompleteSpace 𝕜] {q : 𝕜} (hq : ‖q‖ < 1) {a u : ℕ → 𝕜} {l : ℝ} (hl : l < 1)
    (hu : Tendsto (fun n => ‖u n‖) atTop (𝓝 l))
    (h : ∀ n, a (n + 1) * (1 - q ^ (n + 1)) = u n * a n) : Summable fun n => ‖a n‖ := by
  obtain ⟨r, hlr, hr1⟩ := exists_between hl
  have hlim : Tendsto (fun n => r * ‖1 - q ^ (n + 1)‖) atTop (𝓝 r) := by
    simpa using (tendsto_norm_one_sub hq).const_mul r
  refine summable_of_ratio_norm_eventually_le (r := r) hr1 ?_
  filter_upwards [hu.eventually_lt hlim hlr] with n hn
  have hpos : 0 < ‖1 - q ^ (n + 1)‖ := norm_pos_iff.mpr (one_sub_pow_ne_zero hq n)
  have h1 : ‖a (n + 1)‖ * ‖1 - q ^ (n + 1)‖ = ‖u n‖ * ‖a n‖ := by
    rw [← norm_mul, h, norm_mul]
  rw [norm_norm, norm_norm]
  refine le_of_mul_le_mul_right ?_ hpos
  rw [h1]
  nlinarith [mul_le_mul_of_nonneg_right hn.le (norm_nonneg (a n))]

end MathlibExt.QEulerSeries
