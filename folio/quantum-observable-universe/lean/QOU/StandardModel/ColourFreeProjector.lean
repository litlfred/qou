import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Perm
import Mathlib.Tactic.Ring

/-!
# The projector onto colour-free strand sets, and what preserves it

A state is a subset `s` of five strands; the strands `0, 1, 2` carry colour. A root of `SO(10)`
changes two strands `i ≠ j` from the values `(a, b)` to the opposite values. The function `free` is
`1` on the subsets with no colour strand or all three.
-/

set_option autoImplicit false

namespace QOU.StandardModel.ColourFreeProjector

open Finset

/-- `1` if the strand is present and `-1` if not. -/
def sg (b : Bool) : ℤ := if b then 1 else -1

/-- The subset has no colour strand or all three. -/
def cfree (s : Fin 5 → Bool) : Bool := s 0 == s 1 && s 1 == s 2

/-- The eigenvalue of the projector `P`. -/
def free (s : Fin 5 → Bool) : ℤ := if cfree s then 1 else 0

/-- The number of strands is odd. -/
def odd (s : Fin 5 → Bool) : Bool := s 0 ^^ s 1 ^^ s 2 ^^ s 3 ^^ s 4

/-- The state the root sends `s` to: strands `i` and `j` are changed. -/
def move (i j : Fin 5) (s : Fin 5 → Bool) : Fin 5 → Bool :=
  fun k => if k = i ∨ k = j then !s k else s k

/-- Change the strands `0, 1, 2, 4`: the conjugate exchange. -/
def exch (s : Fin 5 → Bool) : Fin 5 → Bool := fun k => if k = 3 then s k else !s k

/-- `4P` is a constant plus three products of two signs. -/
theorem four_free : ∀ s : Fin 5 → Bool,
    4 * free s = 1 + sg (s 0) * sg (s 1) + sg (s 0) * sg (s 2) + sg (s 1) * sg (s 2) := by
  decide

/-- `P` has no component along the five diagonal charges: on either half its sum against each
`sᵢ` is zero, and its trace is `4`. -/
theorem no_linear_part : ∀ p : Bool,
    (∑ s : Fin 5 → Bool, if odd s = p then free s else 0) = 4 ∧
    ∀ i : Fin 5, (∑ s : Fin 5 → Bool, if odd s = p then free s * sg (s i) else 0) = 0 := by
  decide

/-- The colour-free sets with an odd number of strands are `{3}`, `{4}` and the complements of the
empty set and of `{3, 4}`. -/
theorem odd_free : ∀ s : Fin 5 → Bool, (odd s = true ∧ free s = 1) ↔
    s = ![false, false, false, true, false] ∨ s = ![false, false, false, false, true] ∨
    s = ![true, true, true, true, true] ∨ s = ![true, true, true, false, false] := by
  decide

/-- **What preserves `P`.** The root that changes strands `i ≠ j` from `(a, b)` to `(!a, !b)`
preserves `P` on a half exactly when both strands are isospin strands, or both are colour strands
and exactly one of them is present. -/
theorem roots : ∀ (p : Bool) (i j : Fin 5) (a b : Bool), i ≠ j →
    ((∀ s : Fin 5 → Bool, odd s = p → s i = a → s j = b → free (move i j s) = free s) ↔
      (3 ≤ i ∧ 3 ≤ j) ∨ (i < 3 ∧ j < 3 ∧ a ≠ b)) := by
  decide

/-- The conjugate exchange preserves `P` and the parity of the number of strands. -/
theorem exchange : ∀ s : Fin 5 → Bool, free (exch s) = free s ∧ odd (exch s) = odd s := by
  decide

/-- The number of colour strands, measured from its middle, changes sign under the exchange, so a
condensate that measures it is not preserved. -/
theorem linear_reversed : ∀ s : Fin 5 → Bool,
    sg (exch s 0) + sg (exch s 1) + sg (exch s 2) = -(sg (s 0) + sg (s 1) + sg (s 2)) ∧
    sg (s 0) + sg (s 1) + sg (s 2) ≠ 0 := by
  decide

/-- All items of the proposition. -/
theorem colour_free_projector :
    (∀ s : Fin 5 → Bool,
      4 * free s = 1 + sg (s 0) * sg (s 1) + sg (s 0) * sg (s 2) + sg (s 1) * sg (s 2)) ∧
    (∀ p : Bool, (∑ s : Fin 5 → Bool, if odd s = p then free s else 0) = 4 ∧
      ∀ i : Fin 5, (∑ s : Fin 5 → Bool, if odd s = p then free s * sg (s i) else 0) = 0) ∧
    (∀ s : Fin 5 → Bool, (odd s = true ∧ free s = 1) ↔
      s = ![false, false, false, true, false] ∨ s = ![false, false, false, false, true] ∨
      s = ![true, true, true, true, true] ∨ s = ![true, true, true, false, false]) ∧
    (∀ (p : Bool) (i j : Fin 5) (a b : Bool), i ≠ j →
      ((∀ s : Fin 5 → Bool, odd s = p → s i = a → s j = b → free (move i j s) = free s) ↔
        (3 ≤ i ∧ 3 ≤ j) ∨ (i < 3 ∧ j < 3 ∧ a ≠ b))) ∧
    (∀ s : Fin 5 → Bool, free (exch s) = free s ∧ odd (exch s) = odd s) ∧
    (∀ s : Fin 5 → Bool,
      sg (exch s 0) + sg (exch s 1) + sg (exch s 2) = -(sg (s 0) + sg (s 1) + sg (s 2)) ∧
      sg (s 0) + sg (s 1) + sg (s 2) ≠ 0) :=
  ⟨four_free, no_linear_part, odd_free, roots, exchange, linear_reversed⟩

end QOU.StandardModel.ColourFreeProjector
