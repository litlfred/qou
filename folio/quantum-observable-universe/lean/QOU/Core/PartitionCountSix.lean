/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.Combinatorics.Enumerative.Partition.Basic
import Mathlib.Data.Fin.VecNotation

/-!
# There are more than six partitions of every `n ≥ 5`

Used in `prop:sw-period-residue-sum`: six branch points cannot be matched with the partitions of `n`.
-/

set_option autoImplicit false

namespace QOU.Core.PartitionCountSix

/-- Adding a part equal to `1`. -/
def addOne {n : ℕ} (p : Nat.Partition n) : Nat.Partition (n + 1) where
  parts := 1 ::ₘ p.parts
  parts_pos := fun h => by
    rcases Multiset.mem_cons.mp h with rfl | h
    exacts [Nat.one_pos, p.parts_pos h]
  parts_sum := by rw [Multiset.sum_cons, p.parts_sum, add_comm]

/-- The parts of the seven partitions of `5`. -/
def fiveParts : Fin 7 → Multiset ℕ :=
  ![{5}, {4, 1}, {3, 2}, {3, 1, 1}, {2, 2, 1}, {2, 1, 1, 1}, {1, 1, 1, 1, 1}]

/-- There are more than six partitions of every `n ≥ 5`. -/
theorem six_lt_card_partition {n : ℕ} (hn : 5 ≤ n) : 6 < Fintype.card (Nat.Partition n) := by
  induction n, hn using Nat.le_induction with
  | base =>
    have hpos : ∀ k, ∀ i ∈ fiveParts k, 0 < i := by decide
    have hsum : ∀ k, (fiveParts k).sum = 5 := by decide
    have hinj : Function.Injective fiveParts := by decide
    have := Fintype.card_le_of_injective
      (fun k => (⟨fiveParts k, fun h => hpos k _ h, hsum k⟩ : Nat.Partition 5))
      fun k l h => hinj (congrArg Nat.Partition.parts h)
    simp only [Fintype.card_fin] at this
    exact this
  | succ n _ ih =>
    refine ih.trans_le (Fintype.card_le_of_injective addOne fun p q h => ?_)
    exact Nat.Partition.ext ((Multiset.cons_inj_right 1).mp (congrArg Nat.Partition.parts h))

end QOU.Core.PartitionCountSix
