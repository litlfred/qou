import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Tactic.Ring
import QOU.Nuclear.PauliLadderSymmetry

/-!
# The Pauli ladder is the fixed-`N` ground state, with no Fermi level (issue #18419)

Place `n` fermions on distinct slots of a spin-paired equidistant ladder, slot `i` on level
`i / 2`. `ladder n = ∑_{i<n} i / 2` is the level count when the slots are filled from the
bottom.

* `ladder_le`: every placement of `n` fermions on distinct slots uses at least `ladder n`
  level steps, so filling from the bottom is the minimum (`sum_range_le_sum_of_monotone`).
* `ladder_even`, `ladder_odd`: closed forms `m(m-1)` and `m²`.
* `ladderEven_eq`, `ladderOdd_eq`: the Pauli-ladder energy `E_d(n)` of
  `QOU.Nuclear.PauliLadderSymmetry` is `d` times that least level count. It is the lowest
  `t`-degree of the fixed-`N` partition function with weights `t^level`. So the ladder needs the
  spacing `d` and nothing else: no Fermi energy and no chemical potential. The Fermi energy enters
  only through the separate spacing law `3·A·d_A = 8·ε_F`, which this file does not use.

Context: Pain, Gilleron and Porcherot, *Generating functions for canonical systems of fermions*
(arXiv:1106.0734, library key `pain2011`). No `sorry`, no custom axiom, no measured value.
-/

open Finset

namespace QOU.Nuclear.PauliLadderGroundState

variable {R : Type*} [CommRing R]

/-- Monotone cost: any `n`-element set of level indices costs at least the first `n`. -/
theorem sum_range_le_sum_of_monotone {f : ℕ → ℕ} (hf : Monotone f) :
    ∀ (n : ℕ) (S : Finset ℕ), S.card = n → ∑ i ∈ range n, f i ≤ ∑ i ∈ S, f i := by
  intro n
  induction n with
  | zero => intro S _; simp
  | succ n ih =>
    intro S hS
    have hne : S.Nonempty := by rw [← Finset.card_pos]; omega
    set m := S.max' hne with hm
    have hmS : m ∈ S := S.max'_mem hne
    have hcard : (S.erase m).card = n := by rw [Finset.card_erase_of_mem hmS]; omega
    have hnm : n ≤ m := by
      by_contra h
      push_neg at h
      have hsub : S ⊆ range m.succ := fun x hx => Finset.mem_range.2 (Nat.lt_succ_of_le (S.le_max' x hx))
      have := card_le_card hsub
      simp at this
      omega
    rw [sum_range_succ, ← add_sum_erase S f hmS, add_comm (f m)]
    exact Nat.add_le_add (ih _ hcard) (hf hnm)

/-- Level count of `n` fermions filling spin-paired equidistant levels from the bottom: the
`i`-th fermion sits on level `i / 2`. -/
def ladder (n : ℕ) : ℕ := ∑ i ∈ range n, i / 2

theorem ladder_even (m : ℕ) : ladder (2 * m) = m * (m - 1) := by
  induction m with
  | zero => simp [ladder]
  | succ m ih =>
    have : 2 * (m + 1) = 2 * m + 1 + 1 := by ring
    rw [ladder, this, sum_range_succ, sum_range_succ, ← ladder, ih]
    have h1 : (2 * m) / 2 = m := by omega
    have h2 : (2 * m + 1) / 2 = m := by omega
    rw [h1, h2]
    cases m with
    | zero => simp
    | succ k => simp only [Nat.add_sub_cancel]; ring

theorem ladder_odd (m : ℕ) : ladder (2 * m + 1) = m ^ 2 := by
  rw [ladder, sum_range_succ, ← ladder, ladder_even]
  have : (2 * m) / 2 = m := by omega
  rw [this]
  cases m with
  | zero => simp
  | succ k => simp only [Nat.add_sub_cancel]; ring

/-- **Ground state with no Fermi level.** Every way of placing `n` fermions on distinct
slots of the spin-paired ladder (slot `i` on level `i / 2`) uses at least `ladder n` level
steps. So the minimum is reached by filling from the bottom, and no Fermi energy enters. -/
theorem ladder_le (n : ℕ) (S : Finset ℕ) (hS : S.card = n) : ladder n ≤ ∑ i ∈ S, i / 2 :=
  sum_range_le_sum_of_monotone (fun _ _ h => Nat.div_le_div_right h) n S hS


/-- The corpus ladder energy `E_d(n)` (`QOU.Nuclear.PauliLadderSymmetry.ladderEven`, `ladderOdd`) is the spacing `d`
times the fixed-`N` ground-state level count. -/
theorem ladderEven_eq (d : R) (m : ℕ) :
    QOU.Nuclear.PauliLadderSymmetry.ladderEven d (m : R) = d * ((ladder (2 * m) : ℕ) : R) := by
  rw [ladder_even, QOU.Nuclear.PauliLadderSymmetry.ladderEven]
  cases m with
  | zero => simp
  | succ k => simp only [Nat.add_sub_cancel]; push_cast; ring

theorem ladderOdd_eq (d : R) (m : ℕ) :
    QOU.Nuclear.PauliLadderSymmetry.ladderOdd d (m : R) = d * ((ladder (2 * m + 1) : ℕ) : R) := by
  rw [ladder_odd, QOU.Nuclear.PauliLadderSymmetry.ladderOdd]; push_cast; ring

end QOU.Nuclear.PauliLadderGroundState
