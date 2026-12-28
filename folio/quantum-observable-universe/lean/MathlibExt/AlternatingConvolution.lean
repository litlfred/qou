import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.LinearCombination

/-!
# Convolution with inverses of factorials

All statements are over a commutative ring. A sequence `e` with `k! · e k = 1` stands for the coefficients of the exponential series.

* `sum_alternating_mul`: the sequences `(-1)ᵏ e k` and `e k` are inverse to each other for the convolution product.
* `eq_sum_even_of_convolution`: if `e'` is the convolution inverse of `e` and the odd terms of `c * e` vanish below `n`, then `c` is the convolution of the even
  terms of `c * e` with `e'` below `n`.
* `coeff_sum_monomial`, `eval_neg_of_odd_coeff`: polynomials given by their coefficients, and polynomials without odd coefficients.
-/

set_option autoImplicit false

namespace MathlibExt

/-- The sequences `(-1)ᵏ e k` and `e k` with `k! · e k = 1` are inverse to each other for the convolution product. -/
theorem sum_alternating_mul {K : Type*} [CommRing K] {e : ℕ → K} (he : ∀ k, (k.factorial : K) * e k = 1) (k : ℕ) :
    ∑ r ∈ Finset.range (k + 1), ((-1) ^ r * e r) * e (k - r) = if k = 0 then 1 else 0 := by
  have h1 : (k.factorial : K) * ∑ r ∈ Finset.range (k + 1), ((-1) ^ r * e r) * e (k - r) = if k = 0 then 1 else 0 := by
    have h2 := congrArg (Int.cast : ℤ → K) (Int.alternating_sum_range_choose (n := k))
    push_cast at h2
    rw [← h2, Finset.mul_sum]
    refine Finset.sum_congr rfl fun r hr => ?_
    have h3 := congrArg (Nat.cast : ℕ → K) (Nat.choose_mul_factorial_mul_factorial (Nat.lt_succ_iff.1 (Finset.mem_range.1 hr)))
    push_cast at h3
    rw [← h3]
    linear_combination ((-1) ^ r * (k.choose r : K) * ((k - r).factorial * e (k - r))) * he r + ((-1) ^ r * (k.choose r : K)) * he (k - r)
  calc _ = e k * ((k.factorial : K) * ∑ r ∈ Finset.range (k + 1), ((-1) ^ r * e r) * e (k - r)) := by
        rw [← mul_assoc, mul_comm (e k), he, one_mul]
    _ = _ := by
        rw [h1]
        split_ifs with h
        · have := he 0
          rw [Nat.factorial_zero, Nat.cast_one, one_mul] at this
          rw [h, this, one_mul]
        · rw [mul_zero]

/-- The same sum without its last term. -/
theorem sum_alternating_mul_lt {K : Type*} [CommRing K] {e : ℕ → K} (he : ∀ k, (k.factorial : K) * e k = 1) {k : ℕ} (hk : 0 < k) :
    ∑ r ∈ Finset.range k, ((-1) ^ r * e r) * e (k - r) = -((-1) ^ k * e k) := by
  have h := sum_alternating_mul he k
  have h0 := he 0
  rw [Nat.factorial_zero, Nat.cast_one, one_mul] at h0
  rw [Finset.sum_range_succ, Nat.sub_self, h0, mul_one, if_neg hk.ne'] at h
  exact eq_neg_of_add_eq_zero_left h

/-- **Even terms of a convolution.** Let `e'` be the convolution inverse of `e`. If the odd terms of `c * e` vanish below `n`, then `c` is the convolution
of the even terms of `c * e` with `e'`, below `n`. -/
theorem eq_sum_even_of_convolution {K : Type*} [CommRing K] {c e e' : ℕ → K} {n : ℕ}
    (he : ∀ k, ∑ r ∈ Finset.range (k + 1), e' r * e (k - r) = if k = 0 then 1 else 0)
    (h : ∀ k < n, Odd k → ∑ r ∈ Finset.range (k + 1), c r * e (k - r) = 0) :
    ∀ r < n, c r = ∑ i ∈ (Finset.range (r + 1)).filter Even, (∑ s ∈ Finset.range (i + 1), c s * e (i - s)) * e' (r - i) := by
  intro r hr
  have h0 : PowerSeries.mk e * PowerSeries.mk e' = 1 := by
    ext k
    rw [mul_comm, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk, PowerSeries.coeff_one]
    simpa using he k
  have h1 : PowerSeries.mk c = PowerSeries.mk c * PowerSeries.mk e * PowerSeries.mk e' := by
    rw [mul_assoc, h0, mul_one]
  have h2 := congrArg (PowerSeries.coeff r) h1
  rw [PowerSeries.coeff_mk, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk] at h2
  rw [h2, Finset.sum_filter]
  refine Finset.sum_congr rfl fun i hi => ?_
  have h3 : PowerSeries.coeff i (PowerSeries.mk c * PowerSeries.mk e) = ∑ s ∈ Finset.range (i + 1), c s * e (i - s) := by
    rw [PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ_mk]
    simp
  dsimp only
  rw [h3, PowerSeries.coeff_mk]
  split_ifs with hev
  · rfl
  · rw [h i (by have := Finset.mem_range.1 hi; omega) (Nat.not_even_iff_odd.1 hev), zero_mul]

/-- The coefficients of a polynomial that is given as a sum of monomials. -/
theorem coeff_sum_monomial {K : Type*} [CommRing K] (n : ℕ) (a : ℕ → K) (k : ℕ) :
    (∑ i ∈ Finset.range (n + 1), Polynomial.monomial i (a i)).coeff k = if k ≤ n then a k else 0 := by
  simp only [Polynomial.finset_sum_coeff, Polynomial.coeff_monomial, Finset.sum_ite_eq', Finset.mem_range, Nat.lt_succ_iff]

/-- A polynomial without odd coefficients takes the same value at `t` and `-t`. -/
theorem eval_neg_of_odd_coeff {K : Type*} [CommRing K] {P : Polynomial K} (h : ∀ k, Odd k → P.coeff k = 0) (t : K) : P.eval (-t) = P.eval t := by
  rw [Polynomial.eval_eq_sum_range, Polynomial.eval_eq_sum_range]
  refine Finset.sum_congr rfl fun k _ => ?_
  rcases Nat.even_or_odd k with hk | hk
  · rw [hk.neg_pow]
  · rw [h k hk, zero_mul, zero_mul]

/-- Below `n` the condition `r < n` follows from `r ≤ k`. -/
theorem sum_filter_le {M : Type*} [AddCommMonoid M] {n k : ℕ} (hk : k < n) (f : ℕ → M) :
    ∑ r ∈ (Finset.range n).filter (· ≤ k), f r = ∑ r ∈ Finset.range (k + 1), f r :=
  Finset.sum_congr (by ext; simp; omega) fun _ _ => rfl

/-- At `n` the condition `r ≤ n` follows from `r < n`. -/
theorem sum_filter_le_self {M : Type*} [AddCommMonoid M] (n : ℕ) (f : ℕ → M) :
    ∑ r ∈ (Finset.range n).filter (· ≤ n), f r = ∑ r ∈ Finset.range n, f r :=
  Finset.sum_congr (by ext; simp; omega) fun _ _ => rfl

end MathlibExt
