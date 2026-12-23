/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.LeNormOneSubEe

/-!
# The `q`-exponential, step 23 of 28: `radius_of_diophantine_angle`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_of_diophantine_angle
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

/-- **Diophantine angles.** If `|n θ - m| ≥ c n^{-τ}` for all integers `n ≥ 1` and `m`, the
`q`-exponential at `q = e^{2 π i θ}` has radius `‖1 - q‖⁻¹`. -/
theorem radius_of_diophantine_angle {θ c τ : ℝ} (hc : 0 < c)
    (h : ∀ n : ℕ, 1 ≤ n → ∀ m : ℤ, c * (n : ℝ) ^ (-τ) ≤ |n * θ - m|) :
    (FormalMultilinearSeries.ofScalars ℂ (coeff (ee θ))).radius = (‖1 - ee θ‖₊ : ℝ≥0∞)⁻¹ := by
  refine radius_of_diophantine (norm_ee θ) (c := 4 * c) (τ := τ) (by positivity) fun n hn => ?_
  rw [ee_pow, mul_assoc]
  exact (mul_le_mul_of_nonneg_left (h n hn _) (by norm_num)).trans (le_norm_one_sub_ee _)

end MathlibExt.QExponential
