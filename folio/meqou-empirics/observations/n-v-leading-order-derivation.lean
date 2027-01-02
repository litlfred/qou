/-
  # The closed form N_v = 120 q^90 and what its two integers carry

  N_v := 3 v / m_e is the electroweak scale in units of a third of the electron mass. The closed form
  has two selected integers: the prefactor 120 and the depth 90 (`def:n-v-tower-depth-ninety`).

  * `n_v_leading_order`: a ratio v/m = 40 q^90 (1 + e) gives N_v = 120 q^90 (1 + e), for every e.
  * `depth_exists_unique`: for every prefactor c there is exactly one depth n that brings c q^n within
    one factor q below N. So a depth that fits exists for every prefactor, and the fit of one pair
    does not support it.

  No measured value enters.

  Ref: [leitner2026] `rem:n-v-leading-order-derivation`,
       [leitner2026] `def:n-v-tower-depth-ninety`.
-/

import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

namespace QOU.Observations

/-- **The arithmetic of the closed form.** `N` is the count with `N m = 3 v`. If
`v = 40 q^90 (1 + e) m` and `m` can be cancelled, then `N = 120 q^90 (1 + e)`. -/
theorem n_v_leading_order {R : Type*} [CommRing R] {q v m N e : R} (hm : IsRegular m)
    (hN : N * m = 3 * v) (h : v = 40 * q ^ 90 * (1 + e) * m) : N = 120 * q ^ 90 * (1 + e) :=
  hm.right (by show N * m = _ * m; linear_combination hN + 3 * h)

/-- **Every prefactor has a depth.** For `q > 1`, a prefactor `c > 0` and a count `N ≥ c` there is
exactly one depth `n` with `c q^n ≤ N < c q^(n+1)`. -/
theorem depth_exists_unique {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    [Archimedean K] {q c N : K} (hq : 1 < q) (hc : 0 < c) (hN : c ≤ N) :
    ∃! n : ℕ, c * q ^ n ≤ N ∧ N < c * q ^ (n + 1) := by
  have hex : ∃ n : ℕ, N < c * q ^ n := by
    obtain ⟨k, hk⟩ := Archimedean.arch N hc
    obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (k : K) hq
    refine ⟨n, lt_of_le_of_lt hk ?_⟩
    rw [nsmul_eq_mul, mul_comm]
    exact mul_lt_mul_of_pos_left hn hc
  have h0 : Nat.find hex ≠ 0 := fun h => by
    have := Nat.find_spec hex
    rw [h, pow_zero, mul_one] at this
    exact absurd hN (not_le.mpr this)
  obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero h0
  have mono : ∀ {i j : ℕ}, i ≤ j → c * q ^ i ≤ c * q ^ j := fun h =>
    mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hq.le h) hc.le
  refine ⟨n, ⟨not_lt.mp (Nat.find_min hex (by omega)), by rw [← Nat.succ_eq_add_one, ← hn]; exact Nat.find_spec hex⟩, ?_⟩
  rintro m ⟨h1, h2⟩
  have hle : n < m + 1 := by
    have := Nat.find_min' hex h2
    omega
  have hge : m < n + 1 := by
    by_contra hlt
    have hs := Nat.find_spec hex
    rw [hn] at hs
    exact absurd (lt_of_le_of_lt ((mono (not_lt.mp hlt)).trans h1) hs) (lt_irrefl _)
  omega

end QOU.Observations
