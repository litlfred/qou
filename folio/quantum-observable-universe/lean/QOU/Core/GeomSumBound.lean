import Mathlib.Algebra.Order.Field.GeomSum
import Mathlib.Tactic

/-!
# Partial geometric sums are bounded by `(1 − ρ)⁻¹`

For `0 ≤ ρ < 1` in a linearly ordered field, `(1 − ρ) ∑_{j<k} ρ^j = 1 − ρ^k ≤ 1`. The infinite
series is not needed, and neither is its convergence.
-/

namespace QOU.GeomSumBound

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- `∑_{j<k} ρ^j ≤ (1 − ρ)⁻¹` for `0 ≤ ρ < 1`. -/
theorem geom_sum_le_inv {ρ : K} (h0 : 0 ≤ ρ) (h1 : ρ < 1) (k : ℕ) :
    ∑ j ∈ range k, ρ ^ j ≤ (1 - ρ)⁻¹ := by
  rw [← one_div, le_div_iff₀ (sub_pos.mpr h1), geom_sum_mul_neg]
  linarith [pow_nonneg h0 k]

/-- `∑_{j<k} θ^{k−j} ≤ θ/(1−θ)` for `0 ≤ θ < 1`: the sum is `θ ∑_{i<k} θ^i`, read backwards. -/
theorem sum_pow_sub_le {θ : K} (h0 : 0 ≤ θ) (h1 : θ < 1) (k : ℕ) :
    ∑ j ∈ range k, θ ^ (k - j) ≤ θ / (1 - θ) := by
  have e : ∑ j ∈ range k, θ ^ (k - j) = θ * ∑ i ∈ range k, θ ^ i := by
    rw [mul_sum, ← sum_range_reflect]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.1 hj
    rw [← pow_succ']; congr 1; omega
  rw [e, div_eq_mul_inv]
  exact mul_le_mul_of_nonneg_left (geom_sum_le_inv h0 h1 k) h0

end QOU.GeomSumBound
