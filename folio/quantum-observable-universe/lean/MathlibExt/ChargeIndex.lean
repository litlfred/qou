import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
# The index of a charge, and two counts for a pair of degrees

* `index_ne_mul`: a sum of integer squares times quantum integers is unchanged by `q ↦ q⁻¹`, so it is never `q * Q` for a
  nonzero `Q` that is unchanged too, such as a product of quantum integers.
* `agree_iff`: for `n, k, l ≥ 2` the numbers `k * C(n + l - 1, n)` and `(n - 1 + k) * (n - 1 + l)` are equal only for
  `k = 2`, `l = 3`. The first is the dimension of `V ⊗ Sⁿ W` for degrees `k`, `l`.
-/

namespace MathlibExt.ChargeIndex

section Index

variable {R : Type*} [CommRing R]

/-- The quantum integer `q ^ (n - 1) + q ^ (n - 3) + ⋯ + q ^ (1 - n)`, with `p` in the place of `q⁻¹`. -/
def qInt (q p : R) (n : ℕ) : R := ∑ i ∈ Finset.range n, q ^ (n - 1 - i) * p ^ i

theorem qInt_symm (q p : R) (n : ℕ) : qInt q p n = qInt p q n := by
  unfold qInt
  rw [← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  have h : n - 1 - (n - 1 - i) = i := by have := Finset.mem_range.1 hi; omega
  rw [h, mul_comm]

/-- The index of a charge: the sum of the squared charges times the quantum integers of the parts. -/
def index {ι : Type*} (s : Finset ι) (c : ι → ℤ) (n : ι → ℕ) (q p : R) : R :=
  ∑ i ∈ s, ((c i ^ 2 : ℤ) : R) * qInt q p (n i)

variable (bar : R →+* R) {q p : R} (hq : bar q = p) (hp : bar p = q)

include hq hp

theorem bar_qInt (n : ℕ) : bar (qInt q p n) = qInt q p n := by
  rw [qInt_symm q p n]
  simp only [qInt, map_sum, map_mul, map_pow, hq, hp]
  exact qInt_symm q p n

theorem bar_index {ι : Type*} (s : Finset ι) (c : ι → ℤ) (n : ι → ℕ) :
    bar (index s c n q p) = index s c n q p := by
  simp only [index, map_sum, map_mul, map_intCast, bar_qInt bar hq hp]

/-- **An index is never `q` times a nonzero symmetric quantity.** -/
theorem index_ne_mul {ι : Type*} (s : Finset ι) (c : ι → ℤ) (n : ι → ℕ)
    (reg : ∀ x : R, (q - p) * x = 0 → x = 0) {Q : R} (hQ : bar Q = Q) (h0 : Q ≠ 0) :
    index s c n q p ≠ q * Q := by
  intro h
  have h1 := bar_index bar hq hp s c n
  rw [h, map_mul, hq, hQ] at h1
  exact h0 (reg Q (by linear_combination -h1))

end Index

/-! ### The two counts -/

theorem two_mul_choose (m : ℕ) : 2 * (m + 4).choose (m + 2) = (m + 3) * (m + 4) := by
  have h1 : (m + 4).choose (m + 2) = (m + 4).choose 2 := Nat.choose_symm_of_eq_add (by omega)
  have h2 := Nat.div_mul_cancel (Nat.even_mul_pred_self (m + 4)).two_dvd
  rw [h1, Nat.choose_two_right, mul_comm 2, h2, show m + 4 - 1 = m + 3 by omega, mul_comm]

theorem bound_succ (m b : ℕ) (h0 : (m + 3) * (m + b + 4) ≤ 2 * (m + b + 4).choose (m + 2)) :
    (m + 3) * (m + b + 5) < 2 * (m + b + 5).choose (m + 2) := by
  have h := Nat.choose_mul_succ_eq (m + b + 4) (m + 2)
  rw [show m + b + 4 + 1 - (m + 2) = b + 3 by omega, show m + b + 4 + 1 = m + b + 5 by omega] at h
  refine lt_of_mul_lt_mul_right (a := b + 3) ?_ (Nat.zero_le _)
  have a2 := Nat.mul_le_mul_right (m + b + 5) h0
  have a4 : (m + 3) * (m + b + 5) * (b + 3) < (m + 3) * (m + b + 5) * (m + b + 4) :=
    Nat.mul_lt_mul_of_pos_left (by omega) (by positivity)
  calc _ < _ := a4
    _ = (m + 3) * (m + b + 4) * (m + b + 5) := by ring
    _ ≤ _ := a2
    _ = 2 * ((m + b + 4).choose (m + 2) * (m + b + 5)) := by ring
    _ = _ := by rw [h]; ring

theorem bound (m b : ℕ) : (m + 3) * (m + b + 4) ≤ 2 * (m + b + 4).choose (m + 2) := by
  induction b with
  | zero => exact (two_mul_choose m).ge
  | succ b ih => exact (bound_succ m b ih).le

/-- **The two counts agree only for the degrees two and three.** -/
theorem agree_iff {n k l : ℕ} (hn : 2 ≤ n) (hk : 2 ≤ k) (hl : 2 ≤ l) :
    k * (n + l - 1).choose n = (n - 1 + k) * (n - 1 + l) ↔ k = 2 ∧ l = 3 := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le' hk
  rw [show m + 2 - 1 = m + 1 by omega]
  rcases Nat.eq_or_lt_of_le hl with rfl | hl
  · rw [show m + 2 + 2 - 1 = m + 2 + 1 by omega, Nat.choose_succ_self_right]
    refine ⟨fun h => ?_, fun h => absurd h.2 (by omega)⟩
    have := Nat.eq_of_mul_eq_mul_right (by omega : 0 < m + 1 + 2) h
    omega
  · obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le' (show 3 ≤ l from hl)
    rw [show m + 2 + (b + 3) - 1 = m + b + 4 by omega, show m + 1 + (b + 3) = m + b + 4 by omega]
    constructor
    · intro h
      have h1 := Nat.mul_le_mul_left (a + 2) (bound m b)
      have h2 : (a + 2) * (m + 3) * (m + b + 4) ≤ 2 * (m + 1 + (a + 2)) * (m + b + 4) := by
        calc _ = (a + 2) * ((m + 3) * (m + b + 4)) := by ring
          _ ≤ _ := h1
          _ = 2 * ((a + 2) * (m + b + 4).choose (m + 2)) := by ring
          _ = _ := by rw [h]; ring
      have h3 := Nat.le_of_mul_le_mul_right h2 (by omega)
      have h4 : a * m + a ≤ 0 := by
        have e : (a + 2) * (m + 3) = a * m + 3 * a + 2 * m + 6 := by ring
        omega
      obtain rfl : a = 0 := by omega
      refine ⟨rfl, ?_⟩
      rcases b with _ | b
      · rfl
      · have h5 := bound_succ m b (bound m b)
        rw [show m + (b + 1) + 4 = m + b + 5 by omega, show m + 1 + (0 + 2) = m + 3 by omega, zero_add] at h
        omega
    · rintro ⟨h1, h2⟩
      obtain rfl : a = 0 := by omega
      obtain rfl : b = 0 := by omega
      have := two_mul_choose m
      simpa [add_assoc] using this

end MathlibExt.ChargeIndex
