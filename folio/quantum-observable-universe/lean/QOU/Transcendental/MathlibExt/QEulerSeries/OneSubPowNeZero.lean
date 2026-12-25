import QOU.Transcendental.MathlibExt.QEulerSeries.Defs

/-!
# `QEulerSeries`, step 1 of 21: `one_sub_pow_ne_zero`

One archimedean step per module; the overview is in `QEulerSeries.lean`.

Archimedean step: T2 one_sub_pow_ne_zero
-/

set_option autoImplicit false

namespace MathlibExt.QEulerSeries

open Filter Topology Finset QOU.Core.QGammaTower QOU.Core.QRothe

variable {𝕜 : Type*} [NormedField 𝕜]

theorem one_sub_pow_ne_zero {q : 𝕜} (hq : ‖q‖ < 1) (n : ℕ) : 1 - q ^ (n + 1) ≠ 0 := by
  intro h
  have h1 : ‖q ^ (n + 1)‖ = 1 := by rw [← sub_eq_zero.mp h, norm_one]
  rw [norm_pow] at h1
  exact absurd h1 (pow_lt_one₀ (norm_nonneg q) hq (Nat.succ_ne_zero n)).ne

end MathlibExt.QEulerSeries
