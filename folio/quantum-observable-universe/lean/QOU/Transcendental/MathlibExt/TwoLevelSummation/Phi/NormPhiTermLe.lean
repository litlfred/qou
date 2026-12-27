import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.TsumBorelCoeffIterate

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `norm_phiTerm_le`

A step of `Phi`.

Archimedean step: T2 norm_phiTerm_le
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem norm_phiTerm_le {q ξ : ℂ} (hq : 1 < ‖q‖) {ρ : ℝ} (hρ : 0 < ρ) (n : ℕ)
    (h : ρ * ‖ξ‖ ≤ ‖q ^ n - ξ‖) (h0 : q ^ n ≠ ξ) :
    ‖phiTerm q ξ n‖ ≤ (1 + 2 / ρ) * ((‖q‖ ^ n ^ 2)⁻¹ * ‖ξ‖ ^ (2 * n)) := by
  have h1 : 0 < ‖q ^ n - ξ‖ := norm_pos_iff.2 (sub_ne_zero.2 h0)
  have h2 : ‖(q ^ n + ξ) / (q ^ n - ξ)‖ ≤ 1 + 2 / ρ := by
    rw [norm_div, div_le_iff₀ h1]
    have h3 : ‖q ^ n + ξ‖ ≤ ‖q ^ n - ξ‖ + 2 * ‖ξ‖ := by
      rw [show q ^ n + ξ = (q ^ n - ξ) + 2 * ξ by ring]
      refine (norm_add_le _ _).trans (by rw [norm_mul]; norm_num)
    have h4 : 2 * ‖ξ‖ ≤ 2 / ρ * ‖q ^ n - ξ‖ := by
      rw [div_mul_eq_mul_div, le_div_iff₀ hρ]; linarith
    linarith
  rw [phiTerm, norm_mul, norm_mul, norm_inv, norm_pow, norm_pow, mul_comm]
  exact mul_le_mul_of_nonneg_right h2 (by positivity)

end MathlibExt.TwoLevel
