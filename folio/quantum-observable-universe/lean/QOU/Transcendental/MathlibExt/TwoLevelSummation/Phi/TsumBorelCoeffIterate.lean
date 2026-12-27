import QOU.Transcendental.MathlibExt.TwoLevelSummation.Phi.TsumBorelCoeffStep

/-!
# The `q`-Borel transform of the square of the `q`-Euler series: `tsum_borelCoeff_iterate`

A step of `Phi`.

Archimedean step: T2 tsum_borelCoeff_iterate
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel

open Finset Filter Topology LaplaceKernel

theorem tsum_borelCoeff_iterate {q ξ : ℂ} (hq : 1 < ‖q‖) (hξ : ‖ξ‖ < 1) (N : ℕ) :
    ∑' m, borelCoeff q m * ξ ^ m = ∑ n ∈ range N, phiTerm q ξ n +
      (q ^ N ^ 2)⁻¹ * ξ ^ (2 * N) * ∑' m, borelCoeff q m * (ξ / q ^ N) ^ m := by
  have hq0 : q ≠ 0 := norm_pos_iff.1 (by linarith)
  induction N with
  | zero => simp
  | succ N ih =>
    have hξ' : ‖ξ / q ^ N‖ < 1 := by
      rw [norm_div, norm_pow]
      exact (div_le_self (norm_nonneg _) (one_le_pow₀ hq.le)).trans_lt hξ
    have e : phiTerm q ξ N = (q ^ N ^ 2)⁻¹ * ξ ^ (2 * N) * ((1 + ξ / q ^ N) / (1 - ξ / q ^ N)) := by
      have h := pow_ne_zero N hq0
      rw [phiTerm, ← mul_div_mul_left (1 + ξ / q ^ N) (1 - ξ / q ^ N) h, mul_add, mul_sub, mul_one,
        mul_div_cancel₀ _ h]
    rw [ih, tsum_borelCoeff_step hq hξ', sum_range_succ, e, div_div, ← pow_succ,
      show (N + 1) ^ 2 = N ^ 2 + (2 * N + 1) by ring, pow_add]
    have h := pow_ne_zero N hq0
    field_simp
    ring

end MathlibExt.TwoLevel
