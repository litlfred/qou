/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealGluingCombinatorics
import Mathlib.GroupTheory.Perm.Sign

/-!
# QOU.Core.GluingPermSign — the parity of a face-pairing relabelling is its sign

`QOU.Core.IdealGluingCombinatorics.WellFormed` asks that each vertex relabelling `perm i k`
have an odd number of inversions. This file turns that into the group-theoretic statement
used by the face step: `perm i k` is a permutation of `Fin 4` (it has the partner's relabelling
as a left inverse) whose sign is `−1`.

-- Ref: [thurston1978] Ch. 4 (orientation-reversing face pairings of an oriented gluing)
-/

namespace QOU.Core.GluingPermSign

open QOU.Core.IdealGluingCombinatorics

/-- **An odd number of inversions means sign `−1`**, for permutations of `Fin 4` (checked over
all 24 of them). -/
theorem sign_eq_neg_one_of_inversions :
    ∀ σ : Equiv.Perm (Fin 4), inversions σ % 2 = 1 → Equiv.Perm.sign σ = -1 := by
  decide

/-- **The twelve even permutations of `Fin 4`**, listed as the Klein orbits of
`(0 1 2 3)`, `(0 2 3 1)`, `(0 3 1 2)` (checked over all 24). -/
theorem even_perm_cases :
    ∀ τ : Equiv.Perm (Fin 4), Equiv.Perm.sign τ = 1 →
      (τ 0 = 0 ∧ τ 1 = 1 ∧ τ 2 = 2 ∧ τ 3 = 3) ∨
      (τ 0 = 1 ∧ τ 1 = 0 ∧ τ 2 = 3 ∧ τ 3 = 2) ∨
      (τ 0 = 2 ∧ τ 1 = 3 ∧ τ 2 = 0 ∧ τ 3 = 1) ∨
      (τ 0 = 3 ∧ τ 1 = 2 ∧ τ 2 = 1 ∧ τ 3 = 0) ∨
      (τ 0 = 0 ∧ τ 1 = 2 ∧ τ 2 = 3 ∧ τ 3 = 1) ∨
      (τ 0 = 2 ∧ τ 1 = 0 ∧ τ 2 = 1 ∧ τ 3 = 3) ∨
      (τ 0 = 3 ∧ τ 1 = 1 ∧ τ 2 = 0 ∧ τ 3 = 2) ∨
      (τ 0 = 1 ∧ τ 1 = 3 ∧ τ 2 = 2 ∧ τ 3 = 0) ∨
      (τ 0 = 0 ∧ τ 1 = 3 ∧ τ 2 = 1 ∧ τ 3 = 2) ∨
      (τ 0 = 3 ∧ τ 1 = 0 ∧ τ 2 = 2 ∧ τ 3 = 1) ∨
      (τ 0 = 1 ∧ τ 1 = 2 ∧ τ 2 = 0 ∧ τ 3 = 3) ∨
      (τ 0 = 2 ∧ τ 1 = 1 ∧ τ 2 = 3 ∧ τ 3 = 0) := by
  decide

/-- Any two distinct labels are the last two values of an even permutation. -/
theorem exists_even_perm : ∀ k l : Fin 4, k ≠ l →
    ∃ τ : Equiv.Perm (Fin 4), Equiv.Perm.sign τ = 1 ∧ τ 2 = k ∧ τ 3 = l := by
  decide

end QOU.Core.GluingPermSign
