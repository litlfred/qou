import QOU.Electromagnetism.ZigzagLetters
import Mathlib.GroupTheory.Perm.Fin
import Mathlib.Data.Fintype.Perm

set_option autoImplicit false

/-!
# Chains of arrows between five letters: the statement of the page

The page `arrow-chains-five-letters` states these facts about the twenty arrows between five letters.
No surface occurs here. That the arrows are the shortest closed curves of Bring's surface is an exact
computation outside Lean.

* `meets_six`: each arrow meets exactly six others.
* `meets_mod_two`: modulo 2 the meeting rule is the sum of `end = start` and `start = end`; the reverse
  arrow drops out. The proof on the page uses this form.
* `arrow_chains_statement`: the whole statement of the page.
* `mixed_chain_unique`: with the letters split into two and three, and arrows between the two parts only,
  every chain of eight is the standard one after a permutation inside the parts, read in one of the
  two directions.
-/

namespace QOU.BringsSurface.ArrowChains

open QOU.Electromagnetism.ZigzagLetters

theorem meets_six : ∀ x ∈ allArrows, (allArrows.filter fun y => meets x y).length = 6 := by
  decide +kernel

theorem meets_mod_two : ∀ x y : Arrow, x.1 ≠ x.2 → y.1 ≠ y.2 →
    (meets x y = true ↔ ((if x.2 = y.1 then 1 else 0) + (if x.1 = y.2 then 1 else 0)) % 2 = 1) := by
  decide +kernel

/-- `1→3, 3→2, 2→4, 5→2, 1→5, 3→1, 1→4, 4→2`, with the letters counted from zero. -/
def standard : List Arrow := [(0, 2), (2, 1), (1, 3), (4, 1), (0, 4), (2, 0), (0, 3), (3, 1)]

def relabel (s : Equiv.Perm (Fin 5)) (L : List Arrow) : List Arrow := L.map fun x => (s x.1, s x.2)

/-- The permutation keeps the part of two letters, and so the part of three. -/
def keepsParts (s : Equiv.Perm (Fin 5)) : Bool := (List.finRange 5).all fun i => decide (s i < 2) == decide (i < 2)

theorem standard_mem : standard ∈ layer (allArrows.filter mixed) 8 := by decide +kernel

theorem standard_is_chain : IsChain (allArrows.filter mixed) standard := ((mem_layer _ 8 _).mp standard_mem).2

theorem mixed_chain_unique : ∀ L, L.length = 8 → IsChain (allArrows.filter mixed) L →
    ∃ s : Equiv.Perm (Fin 5), keepsParts s = true ∧
      (L = relabel s standard ∨ L = (relabel s standard).reverse) := by
  intro L h1 h2
  have h : ∀ M ∈ layer (allArrows.filter mixed) 8, ∃ s : Equiv.Perm (Fin 5), keepsParts s = true ∧
      (M = relabel s standard ∨ M = (relabel s standard).reverse) := by decide +kernel
  exact h L ((mem_layer _ 8 L).mpr ⟨h1, h2⟩)

theorem isChain_mono {A B : List Arrow} (h : ∀ x ∈ A, x ∈ B) : ∀ L, IsChain A L → IsChain B L
  | [], _ => trivial
  | _ :: c, hL => ⟨h _ hL.1, hL.2.1, isChain_mono h c hL.2.2⟩

theorem standard_is_chain_all : IsChain allArrows standard := by
  exact isChain_mono (fun _ hx => (List.mem_filter.mp hx).1) standard standard_is_chain

/-- Twenty arrows; each meets six; the longest chain has eight; with arrows between the two parts only
there are chains of eight, and they are all the same up to the order of the letters inside the parts. -/
theorem arrow_chains_statement :
    allArrows.length = 20 ∧
    (∀ x ∈ allArrows, (allArrows.filter fun y => meets x y).length = 6) ∧
    ((∃ L, IsChain allArrows L ∧ L.length = 8) ∧ ∀ L, IsChain allArrows L → L.length ≤ 8) ∧
    (IsChain (allArrows.filter mixed) standard ∧
      ∀ L, L.length = 8 → IsChain (allArrows.filter mixed) L →
        ∃ s : Equiv.Perm (Fin 5), keepsParts s = true ∧
          (L = relabel s standard ∨ L = (relabel s standard).reverse)) :=
  ⟨twenty_arrows, meets_six, ⟨⟨standard, standard_is_chain_all, rfl⟩, chain_le_eight⟩,
    standard_is_chain, mixed_chain_unique⟩

end QOU.BringsSurface.ArrowChains
