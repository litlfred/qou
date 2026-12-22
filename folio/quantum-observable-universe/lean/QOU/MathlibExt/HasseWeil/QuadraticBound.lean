import Mathlib.Tactic
import Mathlib.Algebra.IsPrimePow

/-!
# Integer quadratics that are nonnegative on the integers

`quadratic_of_recurrence`: an integer sequence with second difference `2` is a monic quadratic.
`trace_bound`: if `n ^ 2 + a n + q ≥ 0` for all integers `n`, with `a = N - q - 1`, `q` a prime power
and `1 ≤ N ≤ 2 q + 1`, then `a ^ 2 ≤ 4 q`. The only case that needs the prime power is
`a ^ 2 = 4 q + 1`, where `q` would be a product of two consecutive integers.
-/

set_option autoImplicit false

namespace WeierstrassCurve.Manin

/-- An integer sequence with second difference `2` is a monic quadratic. -/
theorem quadratic_of_recurrence (d : ℤ → ℤ) (h : ∀ n, d (n + 1) + d (n - 1) = 2 * d n + 2) (n : ℤ) :
    d n = n ^ 2 + (d 1 - d 0 - 1) * n + d 0 := by
  have key : ∀ n : ℕ, d n = (n : ℤ) ^ 2 + (d 1 - d 0 - 1) * n + d 0 ∧
      d (n + 1) = ((n : ℤ) + 1) ^ 2 + (d 1 - d 0 - 1) * (n + 1) + d 0 := by
    intro n
    induction n with
    | zero => constructor <;> simp
    | succ k ih =>
      obtain ⟨h1, h2⟩ := ih
      refine ⟨by push_cast; exact h2, ?_⟩
      have := h (k + 1)
      rw [add_sub_cancel_right, h1, h2] at this
      push_cast
      linear_combination this
  have key' : ∀ n : ℕ, d (-n) = (-n : ℤ) ^ 2 + (d 1 - d 0 - 1) * (-n) + d 0 ∧
      d (-n - 1) = (-n - 1 : ℤ) ^ 2 + (d 1 - d 0 - 1) * (-n - 1) + d 0 := by
    intro n
    induction n with
    | zero =>
      have := h 0
      simp only [zero_add, zero_sub] at this
      constructor
      · simp
      · simp only [Nat.cast_zero, neg_zero, zero_sub]; linear_combination this
    | succ k ih =>
      obtain ⟨h1, h2⟩ := ih
      have e : (-((k + 1 : ℕ) : ℤ)) = -k - 1 := by push_cast; ring
      rw [e]
      refine ⟨h2, ?_⟩
      have := h (-k - 1)
      rw [sub_add_cancel, h1, h2] at this
      linear_combination this
  rcases Int.eq_nat_or_neg n with ⟨k, rfl | rfl⟩
  · exact (key k).1
  · exact (key' k).1

theorem primePow_consecutive {k : ℕ} (hk : 0 < k) (h : IsPrimePow (k * (k + 1))) : k = 1 := by
  have hc : Nat.Coprime k (k + 1) := by simp
  obtain ⟨p, m, hp, hm, e⟩ := h
  have hp' := hp.nat_prime
  have h1 : k ∣ p ^ m := e ▸ dvd_mul_right _ _
  have h2 : k + 1 ∣ p ^ m := e ▸ dvd_mul_left _ _
  obtain ⟨i, -, hi⟩ := (Nat.dvd_prime_pow hp').1 h1
  obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow hp').1 h2
  rcases Nat.eq_zero_or_pos i with rfl | hi0
  · simpa using hi
  · rcases Nat.eq_zero_or_pos j with rfl | hj0
    · simp at hj; omega
    · have a1 : p ∣ k := hi ▸ dvd_pow_self p hi0.ne'
      have a2 : p ∣ k + 1 := hj ▸ dvd_pow_self p hj0.ne'
      exact absurd (Nat.dvd_gcd a1 a2) (by rw [hc]; exact fun h => hp'.one_lt.ne' (Nat.dvd_one.1 h))

theorem trace_bound {q N : ℕ} (hq : IsPrimePow q) (hN : 1 ≤ N) (hN' : N ≤ 2 * q + 1)
    (h : ∀ n : ℤ, 0 ≤ n ^ 2 + ((N : ℤ) - q - 1) * n + q) :
    ((N : ℤ) - q - 1) ^ 2 ≤ 4 * q := by
  set a : ℤ := (N : ℤ) - q - 1 with ha
  by_contra hcon
  push_neg at hcon
  rcases Int.even_or_odd a with ⟨m, hm⟩ | ⟨m, hm⟩
  · have := h (-m)
    rw [hm] at this hcon
    nlinarith
  · have h1 := h (-m)
    rw [hm] at h1 hcon
    -- `q = m (m + 1)`
    have e : (q : ℤ) = m * (m + 1) := by nlinarith
    have hq1 := hq.one_lt
    have key : ∀ k : ℕ, 0 < k → (q : ℤ) = k * (k + 1) → q = 2 := by
      intro k hk e
      have e' : q = k * (k + 1) := by exact_mod_cast e
      rw [e'] at hq
      rw [e', primePow_consecutive hk hq]
    have hq2 : q = 2 := by
      rcases lt_or_ge 0 m with hm0 | hm0
      · exact key m.toNat (by omega) (by rw [Int.toNat_of_nonneg hm0.le]; exact e)
      · rcases lt_or_ge m (-1) with hm1 | hm1
        · exact key (-m - 1).toNat (by omega)
            (by rw [Int.toNat_of_nonneg (by omega)]; rw [e]; ring)
        · have : m = 0 ∨ m = -1 := by omega
          rcases this with rfl | rfl <;> simp at e <;> omega
    subst hq2
    have : m ≤ 0 := by push_cast at ha; omega
    have : -2 < m := by push_cast at ha; omega
    have : m = 0 ∨ m = -1 := by omega
    rcases this with rfl | rfl <;> simp at e

end WeierstrassCurve.Manin
