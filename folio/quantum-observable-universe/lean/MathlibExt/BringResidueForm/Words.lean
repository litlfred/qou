/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Data.Fin.VecNotation
import Mathlib.Data.Fintype.Perm
import Mathlib.GroupTheory.Perm.Sign

/-!
# Permutations of five symbols and pairs

Each permutation of `0, …, 4` is a product of a permutation that keeps the pair `0, 1`, one of three fixed permutations, and
again a permutation that keeps the pair. The three cases are those of two pairs with two, one or no entries in common.
-/

set_option autoImplicit false

namespace MathlibExt.BringResidueForm

open Equiv

/-- Twelve permutations that keep the pair `0, 1`. -/
def keep (a : Fin 2) (b : Fin 3) (c : Fin 2) : Perm (Fin 5) :=
  swap 0 1 ^ (a : ℕ) * (swap 2 3 * swap 3 4) ^ (b : ℕ) * swap 3 4 ^ (c : ℕ)

/-- Permutations that take the pair `0, 1` to a pair with two, one or no entries in common. -/
def move : Fin 3 → Perm (Fin 5) := ![1, swap 1 2, swap 0 2 * swap 1 3]

theorem exists_word : ∀ ρ : Perm (Fin 5), ∃ i a b c a' b' c', ρ = keep a b c * move i * keep a' b' c' := by
  decide +kernel

end MathlibExt.BringResidueForm
