/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.NormOneSubPowLe

/-!
# The `q`-exponential, step 16 of 28: `radius_of_diophantine`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 radius_of_diophantine
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

variable {𝕜 : Type*} [RCLike 𝕜] {q : 𝕜}

/-- **Diophantine case.** If `‖1 - qⁿ‖ ≥ c n^{-τ}` for all `n ≥ 1`, the radius is `‖1 - q‖⁻¹`. -/
theorem radius_of_diophantine (hq1 : ‖q‖ = 1) {c τ : ℝ} (hc : 0 < c)
    (h : ∀ n : ℕ, 1 ≤ n → c * (n : ℝ) ^ (-τ) ≤ ‖1 - q ^ n‖) :
    (FormalMultilinearSeries.ofScalars 𝕜 (coeff q)).radius = (‖1 - q‖₊ : ℝ≥0∞)⁻¹ := by
  have hq : ∀ n, q ^ (n + 1) ≠ 1 := fun n hn => by
    have h1 := h (n + 1) (by omega)
    rw [hn, sub_self, norm_zero] at h1
    exact absurd h1 (not_le.mpr (by positivity))
  have h1 : Tendsto (fun n : ℕ => ‖1 - q ^ n‖ ^ (1 / (n : ℝ))) atTop (𝓝 1) := by
    have h2 : Tendsto (fun n : ℕ => c ^ (1 / (n : ℝ)) * (n : ℝ) ^ ((-τ) / (1 * n + 0))) atTop (𝓝 (1 * 1)) :=
      (tendsto_const_root hc).mul
        ((tendsto_rpow_div_mul_add (-τ) 1 0 zero_ne_one).comp tendsto_natCast_atTop_atTop)
    rw [one_mul] at h2
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' h2 (tendsto_const_root two_pos) ?_ ?_
    · filter_upwards [eventually_ge_atTop 1] with n hn
      have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
      refine le_trans (le_of_eq ?_) (Real.rpow_le_rpow (by positivity) (h n hn) (by positivity))
      rw [Real.mul_rpow hc.le (by positivity), ← Real.rpow_mul hn0.le]
      congr 2
      rw [one_mul, add_zero, mul_one_div]
    · exact Eventually.of_forall fun n =>
        Real.rpow_le_rpow (norm_nonneg _) (norm_one_sub_pow_le hq1 n) (by positivity)
  have h3 : Tendsto (fun n : ℕ => ((‖1 - q ^ n‖₊ ^ (1 / (n : ℝ)) : ℝ≥0) : ℝ≥0∞)) atTop (𝓝 ((1 : ℝ≥0) : ℝ≥0∞)) := by
    refine ENNReal.tendsto_coe.mpr (NNReal.tendsto_coe.mp ?_)
    simpa only [NNReal.coe_rpow, coe_nnnorm, NNReal.coe_one] using h1
  rw [radius_of_norm_eq_one hq1 hq, h3.liminf_eq, ENNReal.coe_one, one_div]

end MathlibExt.QExponential
