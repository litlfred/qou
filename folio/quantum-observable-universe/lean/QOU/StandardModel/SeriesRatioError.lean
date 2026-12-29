import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Field.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# The error of a ratio of two series, cut after `n` orders

The response of a charged vacuum is a ratio `K / Z` of two sums over currents. Its own series has the
coefficients `p` with `p * z = k` order by order. `ratio_error` writes the error of that series, cut after
`n` orders, exactly in terms of the errors of `K` and of `Z`. Nothing about convergence is used.
-/

set_option autoImplicit false

namespace QOU.StandardModel.SeriesRatioError

open Finset

section Ring

variable {R : Type*} [CommRing R]

/-- The product of the cut series: the part of `p * z` below order `n` is the part of `k` below `n`. -/
theorem cut_product (k z p : ℕ → R) (t : R) (n : ℕ)
    (hp : ∀ m < n, ∑ i ∈ range (m + 1), p i * z (m - i) = k m) :
    ∑ m ∈ range n, p m * t ^ m * ∑ i ∈ range (n - m), z i * t ^ i = ∑ m ∈ range n, k m * t ^ m := by
  induction n with
  | zero => simp
  | succ n ih =>
    have h1 : ∀ m ∈ range (n + 1), p m * t ^ m * ∑ i ∈ range (n + 1 - m), z i * t ^ i
        = p m * t ^ m * (∑ i ∈ range (n - m), z i * t ^ i) + p m * z (n - m) * t ^ n := by
      intro m hm
      have hm' : m ≤ n := Nat.lt_succ_iff.1 (mem_range.1 hm)
      rw [Nat.succ_sub hm', sum_range_succ, mul_add]
      congr 1
      have : t ^ n = t ^ m * t ^ (n - m) := by rw [← pow_add, Nat.add_sub_cancel' hm']
      rw [this]; ring
    rw [sum_congr rfl h1, sum_add_distrib, ← Finset.sum_mul, hp n (Nat.lt_succ_self n), sum_range_succ,
      sum_range_succ (fun m => k m * t ^ m), ih fun m hm => hp m (hm.trans (Nat.lt_succ_self n))]
    simp

/-- The exact error, with the denominator multiplied out. -/
theorem ratio_error_mul (K Z : R) (k z p : ℕ → R) (t : R) (n : ℕ)
    (hp : ∀ m < n, ∑ i ∈ range (m + 1), p i * z (m - i) = k m) :
    K - (∑ m ∈ range n, p m * t ^ m) * Z
      = (K - ∑ m ∈ range n, k m * t ^ m)
        - ∑ m ∈ range n, p m * t ^ m * (Z - ∑ i ∈ range (n - m), z i * t ^ i) := by
  simp only [mul_sub, sum_sub_distrib]
  rw [cut_product k z p t n hp, Finset.sum_mul]
  ring

end Ring

/-- **The exact error of a ratio after `n` orders.** `K` and `Z` are any two numbers, `k` and `z` the
coefficients one cuts, and `p` the coefficients of the ratio, fixed by `p * z = k` below order `n`. -/
theorem ratio_error {F : Type*} [Field F] (K Z : F) (hZ : Z ≠ 0) (k z p : ℕ → F) (t : F) (n : ℕ)
    (hp : ∀ m < n, ∑ i ∈ range (m + 1), p i * z (m - i) = k m) :
    K / Z - ∑ m ∈ range n, p m * t ^ m
      = ((K - ∑ m ∈ range n, k m * t ^ m)
        - ∑ m ∈ range n, p m * t ^ m * (Z - ∑ i ∈ range (n - m), z i * t ^ i)) / Z := by
  rw [← ratio_error_mul K Z k z p t n hp, sub_div, mul_div_cancel_right₀ _ hZ]

end QOU.StandardModel.SeriesRatioError
