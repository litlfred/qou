import Mathlib.Algebra.Order.BigOperators.Ring.Finset

/-!
# A bound for weighted products

* `GeneralLinear.prod_pow_le_mul`: if `xᵢ ≤ b yᵢ` for each `i`, then
  `∏ xᵢ ^ eᵢ ≤ b ^ (∑ eᵢ) ∏ yᵢ ^ eᵢ`.
-/

namespace MathlibExt.GeneralLinear

variable {ι R : Type*} [CommSemiring R] [PartialOrder R] [IsOrderedRing R]

/-- Bounds for the factors give a bound for the weighted product. -/
theorem prod_pow_le_mul (s : Finset ι) (e : ι → ℕ) {x y : ι → R} {b : R}
    (hx : ∀ i ∈ s, 0 ≤ x i) (h : ∀ i ∈ s, x i ≤ b * y i) :
    ∏ i ∈ s, x i ^ e i ≤ b ^ (∑ i ∈ s, e i) * ∏ i ∈ s, y i ^ e i := by
  rw [← Finset.prod_pow_eq_pow_sum, ← Finset.prod_mul_distrib]
  refine Finset.prod_le_prod₀ (fun i hi => pow_nonneg (hx i hi) _) fun i hi => ?_
  rw [← mul_pow]
  exact pow_le_pow_left₀ (hx i hi) (h i hi) _

end MathlibExt.GeneralLinear
