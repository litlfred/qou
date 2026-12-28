import QOU.Nuclear.SpectralDualityTransfer
import Mathlib.Data.Nat.Choose.Sum

/-! # Weights of a trace on the tower are quantum dimensions: the whole statement -/

set_option autoImplicit false

namespace QOU.Nuclear.SpectralDualityTransfer

open Finset QOU.Nuclear.TwoRowSpinDuality

variable {R : Type*} [CommRing R] (q : Rˣ)

/-- The number `C(n, k) - C(n, k - 1)`, with `C(n, -1) = 0`. -/
def ballot (n : ℕ) : ℕ → ℤ
  | 0 => 1
  | k + 1 => (n.choose (k + 1) : ℤ) - n.choose k

theorem ballot_succ (n k : ℕ) : ballot (n + 1) (k + 1) = ballot n (k + 1) + ballot n k := by
  cases k with
  | zero => simp [ballot]
  | succ k =>
    simp only [ballot, Nat.choose_succ_succ' n, Nat.cast_add]
    ring

theorem ballot_middle {n k : ℕ} (h : 2 * (k + 1) = n + 1) : ballot n (k + 1) = 0 := by
  have : n.choose (k + 1) = n.choose k := by
    rw [← Nat.choose_symm (by omega : k ≤ n)]
    congr 1
    omega
  simp [ballot, this]

/-- One step of the sum, at one shape. -/
theorem ballot_mul_qnum (n k : ℕ) :
    ((ballot n k : ℤ) : R) * (qnum q 2 * qnum q (n + 1 - 2 * k))
      = (ballot n k : R) * qnum q (n + 2 - 2 * k) + (ballot n k : R) * qnum q (n - 2 * k) := by
  rcases Nat.lt_or_ge n (2 * k) with h | h
  · rcases Nat.lt_or_ge (n + 1) (2 * k) with h' | h'
    · rw [show n + 1 - 2 * k = 0 by omega, show n + 2 - 2 * k = 0 by omega,
        show n - 2 * k = 0 by omega]
      simp
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
      rw [ballot_middle (by omega)]
      simp
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le h
    rw [show 2 * k + m + 1 - 2 * k = m + 1 by omega, show 2 * k + m + 2 - 2 * k = m + 2 by omega,
      show 2 * k + m - 2 * k = m by omega, ← mul_add]
    congr 1
    cases m with
    | zero => simp [qnum]
    | succ m => exact qnum_clebschGordan q m

/-- `Σ_k (C(n,k) - C(n,k-1)) [n+1-2k] = [2]ⁿ`; the terms with `2 k > n` are zero. -/
theorem sum_ballot_qnum : ∀ n : ℕ,
    ∑ k ∈ range (n + 1), (ballot n k : R) * qnum q (n + 1 - 2 * k) = qnum q 2 ^ n
  | 0 => by simp [ballot, qnum]
  | n + 1 => by
    have ih := sum_ballot_qnum n
    have h1 : ∑ k ∈ range (n + 2), (ballot n k : R) * qnum q (n + 1 - 2 * k) = qnum q 2 ^ n := by
      rw [sum_range_succ, ih, show n + 1 - 2 * (n + 1) = 0 by omega]; simp
    have h2 : ∑ k ∈ range (n + 2), (ballot n k : R) * qnum q (n - 2 * k)
        = ∑ k ∈ range (n + 1), (ballot n k : R) * qnum q (n + 2 - 2 * (k + 1)) := by
      rw [sum_range_succ, show n - 2 * (n + 1) = 0 by omega]
      simp only [qnum_zero, mul_zero, add_zero]
      exact sum_congr rfl fun k _ => by rw [show n + 2 - 2 * (k + 1) = n - 2 * k by omega]
    rw [pow_succ, ← h1, sum_mul]
    calc ∑ k ∈ range (n + 1 + 1), (ballot (n + 1) k : R) * qnum q (n + 1 + 1 - 2 * k)
        = ∑ k ∈ range (n + 2), (ballot n k : R) * qnum q (n + 2 - 2 * k)
          + ∑ k ∈ range (n + 1), (ballot n k : R) * qnum q (n + 2 - 2 * (k + 1)) := by
          rw [sum_range_succ', sum_range_succ' (n := n + 1)]
          have e : ∀ k, (ballot (n + 1) (k + 1) : R) * qnum q (n + 1 + 1 - 2 * (k + 1))
              = (ballot n (k + 1) : R) * qnum q (n + 2 - 2 * (k + 1))
                + (ballot n k : R) * qnum q (n + 2 - 2 * (k + 1)) := fun k => by
            rw [ballot_succ, Int.cast_add, add_mul]
          simp only [e, sum_add_distrib]
          simp only [ballot]
          ring
      _ = _ := by
          rw [← h2, ← sum_add_distrib]
          exact sum_congr rfl fun k _ => by rw [← ballot_mul_qnum]; ring

/-- **Weights of a trace on the tower, every item.** Let `q` be a unit of a commutative ring and
`s [2] = 1`. (a) If the numbers `y(n, m) = sⁿ w m` satisfy the two equations of the branching rule,
then `w m = w 0 [m + 1]`; conversely `w m = [m + 1]` satisfies them. (b) For every `n` the sum of
`(C(n,k) - C(n,k-1)) [n - 2k + 1] sⁿ` over `0 ≤ k ≤ n / 2` is `1`. -/
theorem tower_trace_weights_every_item {s : R} (hs : s * qnum q 2 = 1) :
    ((∀ w : ℕ → R, (∀ n, s ^ n * w 0 = s ^ (n + 1) * w 1) →
        (∀ n m, s ^ n * w (m + 1) = s ^ (n + 1) * w (m + 2) + s ^ (n + 1) * w m) →
        ∀ m, w m = w 0 * qnum q (m + 1)) ∧
      (∀ n, s ^ n * qnum q (0 + 1) = s ^ (n + 1) * qnum q (1 + 1)) ∧
      ∀ n m, s ^ n * qnum q (m + 1 + 1)
        = s ^ (n + 1) * qnum q (m + 2 + 1) + s ^ (n + 1) * qnum q (m + 1)) ∧
    ∀ n : ℕ, ∑ k ∈ range (n / 2 + 1),
      ((((n.choose k : ℤ) - if k = 0 then 0 else (n.choose (k - 1) : ℤ)) : ℤ) : R)
        * (qnum q (n - 2 * k + 1) * s ^ n) = 1 := by
  refine ⟨⟨fun w h0 h m => markov_weights_eq_qdim q hs (t := fun n m => s ^ n * w m)
    (fun _ _ => rfl) h0 h m, fun n => ?_, fun n m => ?_⟩, fun n => ?_⟩
  · rw [show qnum q (0 + 1) = (1 : R) by simp [qnum], pow_succ, mul_assoc, hs]
  · linear_combination (-s ^ n * qnum q (m + 2)) * hs + s ^ (n + 1) * qnum_clebschGordan q m
  · have e : ∀ k, (((n.choose k : ℤ) - if k = 0 then 0 else (n.choose (k - 1) : ℤ)) : ℤ)
        = ballot n k := fun k => by cases k <;> simp [ballot]
    simp only [e]
    have hsub : range (n / 2 + 1) ⊆ range (n + 1) := fun k hk => by
      simp only [mem_range] at hk ⊢; omega
    have h1 : ∑ k ∈ range (n / 2 + 1), (ballot n k : R) * qnum q (n + 1 - 2 * k)
        = qnum q 2 ^ n := by
      rw [← sum_ballot_qnum q n]
      refine sum_subset hsub fun k _ hk => ?_
      rw [show n + 1 - 2 * k = 0 by simp only [mem_range] at hk; omega]; simp
    calc _ = (∑ k ∈ range (n / 2 + 1), (ballot n k : R) * qnum q (n + 1 - 2 * k)) * s ^ n := by
          rw [sum_mul]
          refine sum_congr rfl fun k hk => ?_
          rw [show n + 1 - 2 * k = n - 2 * k + 1 by simp only [mem_range] at hk; omega]; ring
      _ = 1 := by rw [h1, ← mul_pow, mul_comm, hs, one_pow]

end QOU.Nuclear.SpectralDualityTransfer
