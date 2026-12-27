import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.SummableGauss

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `hasSum_phi`

A step of `Phi`.

Archimedean step: T2 hasSum_phi
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

/-- **The `q`-Borel transform of `ŷ²`** is `φ` near the origin. -/
theorem hasSum_phi {q ξ : ℂ} (hq : 1 < ‖q‖) (hξ : ‖ξ‖ < 1) :
    HasSum (fun m => borelCoeff q m * ξ ^ m) (phi q ξ) := by
  have hs := (summable_borelCoeff hq hξ).of_norm
  have hd : ∀ n : ℕ, 1 - ‖ξ‖ ≤ ‖q ^ n - ξ‖ := fun n => by
    have h1 : 1 ≤ ‖q ^ n‖ := by rw [norm_pow]; exact one_le_pow₀ hq.le
    linarith [norm_sub_norm_le (q ^ n) ξ]
  have hsum : Summable (phiTerm q ξ) := by
    refine Summable.of_norm_bounded ((summable_gauss hq (norm_nonneg ξ)).mul_left
        (1 + 2 / (1 - ‖ξ‖)))
      fun n => norm_phiTerm_le hq (by linarith) n ?_ ?_
    · exact (mul_le_of_le_one_right (by linarith) hξ.le).trans (hd n)
    · intro h; have := hd n; rw [h, sub_self, norm_zero] at this; linarith
  have hlim : Tendsto (fun N : ℕ => (q ^ N ^ 2)⁻¹ * ξ ^ (2 * N) * ∑' m, borelCoeff q m *
      (ξ / q ^ N) ^ m)
      atTop (𝓝 0) := by
    have h0 := (summable_gauss hq (norm_nonneg ξ)).tendsto_atTop_zero.mul_const
      (∑' m, ‖borelCoeff q m * ξ ^ m‖)
    rw [zero_mul] at h0
    refine squeeze_zero_norm (fun N => ?_) h0
    have h1 : ‖ξ / q ^ N‖ ≤ ‖ξ‖ := by
      rw [norm_div, norm_pow]; exact div_le_self (norm_nonneg _) (one_le_pow₀ hq.le)
    have h2 := summable_borelCoeff hq (h1.trans_lt hξ)
    rw [norm_mul, norm_mul, norm_inv, norm_pow, norm_pow]
    refine mul_le_mul_of_nonneg_left ((norm_tsum_le_tsum_norm h2).trans
      (h2.tsum_le_tsum (fun m => ?_) (summable_borelCoeff hq hξ))) (by positivity)
    rw [norm_mul, norm_mul, norm_pow, norm_pow]
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) h1 m) (norm_nonneg _)
  have h1 : Tendsto (fun N => ∑ n ∈ range N, phiTerm q ξ n) atTop
      (𝓝 (∑' m, borelCoeff q m * ξ ^ m)) := by
    have := (tendsto_const_nhds (x := ∑' m, borelCoeff q m * ξ ^ m)).sub hlim
    rw [sub_zero] at this
    refine this.congr fun N => ?_
    rw [tsum_borelCoeff_iterate hq hξ N]; ring
  rw [phi, tendsto_nhds_unique hsum.hasSum.tendsto_sum_nat h1]
  exact hs.hasSum

end MathlibExt.TwoLevel
