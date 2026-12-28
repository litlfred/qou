import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The logarithmic derivative of `∏_k (1 - y pᵏ) = 1 - y^N`, without division

Let `p ^ N = 1` in a commutative ring, with `1 - pᵐ` regular for `0 < m < N`. The sum of `y pᵏ/(1 - y pᵏ)` over `k < N` is
`N y^N/(1 - y^N)`. Multiplied by `1 - y^N` it is a sum of powers (`cyclic_geom_sum`), because `Σ_k p^{km} = 0` for `0 < m < N`.
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Finset

variable {R : Type*} [CommRing R]

/-- `Σ_{k<N} Σ_{m<N} (y pᵏ)^{m+1} = N y^N`. -/
theorem cyclic_geom_sum {p : R} {N : ℕ} (hN : N ≠ 0) (hp : p ^ N = 1) (hr : ∀ m, 0 < m → m < N → IsLeftRegular (1 - p ^ m)) (y : R) :
    ∑ k ∈ range N, ∑ m ∈ range N, (y * p ^ k) ^ (m + 1) = N * y ^ N := by
  rw [sum_comm, sum_eq_single (N - 1)]
  · rw [Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.2 hN)]
    have : ∀ k ∈ range N, (y * p ^ k) ^ N = y ^ N := fun k _ => by rw [mul_pow, ← pow_mul, mul_comm k, pow_mul, hp, one_pow, mul_one]
    rw [sum_congr rfl this, sum_const, card_range, nsmul_eq_mul]
  · intro m hm hm1
    have hm := mem_range.1 hm
    have h6 := mul_neg_geom_sum (p ^ (m + 1)) N
    rw [← pow_mul, mul_comm (m + 1) N, pow_mul, hp, one_pow, sub_self] at h6
    have h7 := hr (m + 1) (by omega) (by omega) (h6.trans (mul_zero _).symm)
    simp only [mul_pow]
    rw [← mul_sum, sum_congr rfl fun k _ => show (p ^ k) ^ (m + 1) = (p ^ (m + 1)) ^ k by rw [← pow_mul, ← pow_mul, mul_comm], h7, mul_zero]
  · intro h; exact absurd (mem_range.2 (by omega)) h

end QOU.MathlibExt
