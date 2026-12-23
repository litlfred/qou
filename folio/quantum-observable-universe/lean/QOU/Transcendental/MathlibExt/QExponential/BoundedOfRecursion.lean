/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.QExponential.RadiusOfLtOne

/-!
# The `q`-exponential, step 7 of 29: `bounded_of_recursion`

Each module carries one archimedean step (issue #12834). The overview is in
`QOU/Transcendental/MathlibExt/QExponential.lean`; the formal identities are in
`MathlibExt/QExponentialFormal.lean`, over a commutative ring.

Archimedean step: T1 bounded_of_recursion
-/

set_option autoImplicit false

open Filter Topology Finset

open scoped ENNReal NNReal

namespace MathlibExt.QExponential

/-- A sequence with `n aₙ ≤ ∑_{k + j = n} b_k a_j`, `b_0 = 0` and `∑ b_k` finite is bounded. -/
theorem bounded_of_recursion {a b : ℕ → ℝ} (ha : ∀ n, 0 ≤ a n) (hb : ∀ n, 0 ≤ b n) (hb0 : b 0 = 0)
    (hs : Summable b) (h : ∀ n : ℕ, (n : ℝ) * a n ≤ ∑ p ∈ antidiagonal n, b p.1 * a p.2) :
    ∃ C, ∀ n, a n ≤ C := by
  obtain ⟨N, hN⟩ := exists_nat_ge (∑' k, b k)
  set C := ∑ k ∈ range (N + 1), a k with hC
  have hC0 : 0 ≤ C := sum_nonneg fun k _ => ha k
  refine ⟨C, fun n => ?_⟩
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rcases Nat.lt_or_ge n (N + 1) with hn | hn
    · exact single_le_sum (fun k _ => ha k) (mem_range.mpr hn)
    · have hn0 : (0 : ℝ) < n := by exact_mod_cast (Nat.succ_pos N).trans_le hn
      have h1 : ∑ p ∈ antidiagonal n, b p.1 * a p.2 ≤ ∑ p ∈ antidiagonal n, b p.1 * C := by
        refine sum_le_sum fun p hp => ?_
        rcases Nat.eq_zero_or_pos p.1 with h0 | h0
        · rw [h0, hb0, zero_mul, zero_mul]
        · have := mem_antidiagonal.mp hp
          exact mul_le_mul_of_nonneg_left (ih p.2 (by omega)) (hb _)
      have h2 : ∑ p ∈ antidiagonal n, b p.1 * C ≤ n * C := by
        rw [← sum_mul, Nat.sum_antidiagonal_eq_sum_range_succ_mk]
        refine mul_le_mul_of_nonneg_right ?_ hC0
        exact ((hs.sum_le_tsum _ fun k _ => hb k).trans hN).trans (by exact_mod_cast (by omega : N ≤ n))
      exact le_of_mul_le_mul_left ((h n).trans (h1.trans h2)) hn0

end MathlibExt.QExponential
