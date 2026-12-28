import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.GeomSum
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.GroupWithZero.NonZeroDivisors
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith

/-!
# Quantum integers vanish only at roots of unity

`(n)_q = ∑_{k < n} q^{2k}`. It vanishes at `n = N` when `q^{2N} = 1` and `q² - 1` is not a zero divisor, and it is at least `n` when
`q > 1` in an ordered commutative ring.
-/

set_option autoImplicit false

namespace QCalculus.QuantumIntegerZeros

open Finset
open scoped nonZeroDivisors

/-- **Every item of `prop:quantum-integers-vanish-only-at-roots-of-unity`**, with `(n)_q = ∑_{k < n} q^{2k}`.
(0) If `q q' = 1`, then `(n)_q = q^{n-1} [n]_q` with `[n]_q = ∑_{k < n} q^{n-1-k} q'^k`. (1) If `ζ^{2N} = 1` and
`ζ² - 1` is not a zero divisor, `(N)_ζ = 0`. (2) If `q > 1` in an ordered commutative ring, `n ≤ (n)_q` for all `n`, and
`0 < (n)_q < (n + 1)_q` for `n ≥ 1`, so `(n)_q ≠ 0`. (3) `∏_{c < r} (q^{2N} - q^{2c}) = 0` for `r > N`. (4) If `q > 1` and
`q q' = 1`, the powers of `q'` are positive and strictly decreasing, and `(1 - q') ∑_{k < M} q'^{S + k} = q'^S (1 - q'^M) < q'^S`. -/
theorem quantum_integers_every_item :
    (∀ {R : Type*} [CommRing R] (q q' : R) (n : ℕ), q * q' = 1 →
      ∑ k ∈ range n, q ^ (2 * k) = q ^ (n - 1) * ∑ k ∈ range n, q ^ (n - 1 - k) * q' ^ k) ∧
    (∀ {R : Type*} [CommRing R] (ζ : R) (N : ℕ), ζ ^ (2 * N) = 1 → ζ ^ 2 - 1 ∈ nonZeroDivisors R →
      ∑ k ∈ range N, ζ ^ (2 * k) = 0) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R), 1 < q →
      (∀ n : ℕ, (n : R) ≤ ∑ k ∈ range n, q ^ (2 * k)) ∧
      ∀ n : ℕ, 1 ≤ n → 0 < ∑ k ∈ range n, q ^ (2 * k) ∧ ∑ k ∈ range n, q ^ (2 * k) < ∑ k ∈ range (n + 1), q ^ (2 * k) ∧
        ∑ k ∈ range n, q ^ (2 * k) ≠ 0) ∧
    (∀ {R : Type*} [CommRing R] (q : R) (N r : ℕ), N < r → ∏ c ∈ range r, (q ^ (2 * N) - q ^ (2 * c)) = 0) ∧
    ∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q q' : R), 1 < q → q * q' = 1 →
      (∀ S : ℕ, 0 < q' ^ S) ∧ (∀ S₁ S₂ : ℕ, S₁ < S₂ → q' ^ S₂ < q' ^ S₁) ∧
      ∀ S M : ℕ, (1 - q') * ∑ k ∈ range M, q' ^ (S + k) = q' ^ S * (1 - q' ^ M) ∧ q' ^ S * (1 - q' ^ M) < q' ^ S := by
  refine ⟨fun {R} _ q q' n h => ?_, fun {R} _ ζ N h hz => ?_, fun {R} _ _ _ q hq => ?_, fun {R} _ q N r h => ?_,
    fun {R} _ _ _ q q' hq hqq => ?_⟩
  · rw [mul_sum, ← sum_range_reflect]
    refine sum_congr rfl fun k hk => ?_
    have hk := mem_range.1 hk
    have e : q ^ (n - 1) * q' ^ k = q ^ (n - 1 - k) := by
      rw [show n - 1 = (n - 1 - k) + k by omega, pow_add, mul_assoc, ← mul_pow, h, one_pow, mul_one, Nat.add_sub_cancel]
    rw [mul_left_comm, e, ← pow_add, two_mul]
  · refine (mul_right_mem_nonZeroDivisors_eq_zero_iff hz).1 ?_
    simp only [pow_mul]
    rw [geom_sum_mul, ← pow_mul, h, sub_self]
  · have h1 : ∀ n : ℕ, (n : R) ≤ ∑ k ∈ range n, q ^ (2 * k) := fun n => by
      have := card_nsmul_le_sum (range n) (fun k => q ^ (2 * k)) 1 fun k _ => one_le_pow₀ hq.le
      rwa [card_range, nsmul_eq_mul, mul_one] at this
    refine ⟨h1, fun n hn => ?_⟩
    have h2 : (0 : R) < ∑ k ∈ range n, q ^ (2 * k) := lt_of_lt_of_le (Nat.cast_pos.2 hn) (h1 n)
    exact ⟨h2, by rw [sum_range_succ]; exact lt_add_of_pos_right _ (pow_pos (zero_lt_one.trans hq) _), h2.ne'⟩
  · exact prod_eq_zero (mem_range.2 h) (sub_self _)
  · have h0 : 0 < q' := pos_of_mul_pos_right (hqq ▸ zero_lt_one) (zero_lt_one.trans hq).le
    have h1 : q' < 1 := by
      by_contra h
      have := mul_lt_mul_of_pos_right hq h0
      rw [hqq, one_mul] at this
      exact h this
    refine ⟨fun S => pow_pos h0 S, fun _ _ h => pow_lt_pow_right_of_lt_one₀ h0 h1 h, fun S M => ⟨?_, ?_⟩⟩
    · simp only [pow_add]
      rw [← mul_sum]
      linear_combination (-(q' ^ S)) * geom_sum_mul q' M
    · have := mul_pos (pow_pos h0 S) (pow_pos h0 M)
      linear_combination this

end QCalculus.QuantumIntegerZeros
