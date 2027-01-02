import MathlibExt.ExteriorStates
import MathlibExt.GeneratedByStrands
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Tactic.DeriveFintype

/-!
# The grid of one generation

A state of one generation is a pair of levels: `i ≤ 3` on the strand of degree three and `j ≤ 2` on the
strand of degree two. Matter is `i + j` even. Hypercharge is counted in sixths, `3 j - 2 i`.

Every statement is a finite check over the twelve positions, or over pairs of them.
-/

set_option autoImplicit false

namespace QOU.StandardModel.StrandGrid

/-- A position: the level on `W` and the level on `V`. -/
abbrev Position := Fin 4 × Fin 3

/-- Matter: the sum of the levels is even. -/
def Matter (p : Position) : Prop := (p.1.val + p.2.val) % 2 = 0

instance : DecidablePred Matter := fun _ => inferInstanceAs (Decidable (_ = _))

/-- The number of states at a position. -/
def size (p : Position) : ℕ := Nat.choose 3 p.1.val * Nat.choose 2 p.2.val

/-- Six times the hypercharge. -/
def y6 (p : Position) : ℤ := 3 * p.2.val - 2 * p.1.val

/-- Two positions together contain a colour singlet: the levels on `W` add to a multiple of three. -/
def ColourFree (p p' : Position) : Prop := (p.1.val + p'.1.val) % 3 = 0

instance (p p' : Position) : Decidable (ColourFree p p') := inferInstanceAs (Decidable (_ = _))

/-- Two positions together are a weak doublet: exactly one of them is a doublet. -/
def Doublet (p p' : Position) : Prop := (p.2.val + p'.2.val) % 2 = 1

instance (p p' : Position) : Decidable (Doublet p p') := inferInstanceAs (Decidable (_ = _))

/-- **The matter of one generation is exactly six positions with sixteen states.** The hypercharge
tells the six apart, and it sums to zero together with its cube. -/
theorem matter_complete :
    (∀ p : Position, Matter p ↔ p = (0, 0) ∨ p = (0, 2) ∨ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2)
      ∨ p = (3, 1)) ∧
    (∑ p : Position, if Matter p then size p else 0) = 16 ∧
    (∀ p p' : Position, Matter p → Matter p' → y6 p = y6 p' → p = p') ∧
    (∑ p : Position, if Matter p then (size p : ℤ) * y6 p else 0) = 0 ∧
    (∑ p : Position, if Matter p then (size p : ℤ) * y6 p ^ 3 else 0) = 0 := by
  refine ⟨by decide, by decide, by decide, by decide, by decide⟩

/-- **The antimatter is the other half**: `(i, j) ↦ (3 - i, 2 - j)` exchanges the two halves and
reverses the hypercharge. -/
theorem antimatter (p : Position) :
    (Matter p ↔ ¬ Matter (p.1.rev, p.2.rev)) ∧ y6 (p.1.rev, p.2.rev) = - y6 p ∧
      size (p.1.rev, p.2.rev) = size p := by
  revert p; decide

/-- **One doublet gives every mass.** The pairs of matter positions, one of them a doublet, that are
free of colour are exactly four, and their hypercharge is `1/2` or `-1/2`. -/
theorem mass_pairs :
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      (ColourFree p p' ↔ (p = (1, 1) ∧ (p' = (2, 0) ∨ p' = (2, 2))) ∨
        (p = (3, 1) ∧ (p' = (0, 0) ∨ p' = (0, 2))))) ∧
    (∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
      y6 p + y6 p' = 3 ∨ y6 p + y6 p' = -3) := by
  constructor <;> decide

section Complete

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **Completeness of the constituents, given three strands.** Every object built from the strands is
spread over the three sectors, and what the three strands do not act on, no such object acts on.
The forces of `V` and of `W` are not zero, and neither acts in another
sector. There are no exterior states above level two of `V` and level three of `W`. The even part of the
grid of levels, its antimatter and its mass pairs are the ones listed, and each mass pair has hypercharge
`1/2` or `-1/2`. -/
theorem constituents_complete {a b : R} {L L' V V' W W' : C} [ExactPairing L L']
    [ExactPairing V V'] [ExactPairing W W'] (h : ThreeStrands a b L L' V V' W W')
    (cV : Carrier V V') (cW : Carrier W W') :
    (∀ {X : C}, Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X →
      Spread (InSector L L') (InSector V V') (InSector W W') X ∧
      ∀ {Z : C}, Transparent Z L → Transparent Z V → Transparent Z W → Transparent Z X) ∧
    (force cV V ≠ 0 ∧ force cW W ≠ 0 ∧ (∀ {X : C}, InSector W W' X → force cV X = 0) ∧
      (∀ {X : C}, InSector V V' X → force cW X = 0) ∧
      (∀ {X : C}, InSector L L' X → force cV X = 0 ∧ force cW X = 0)) ∧
    ((∀ {m : ℕ}, 2 < m → ∀ {Z : C} (f : copies V m ⟶ Z), Antisymm a f → f = 0) ∧
      ∀ {m : ℕ}, 3 < m → ∀ {Z : C} (f : copies W m ⟶ Z), Antisymm b f → f = 0) ∧
    ((∀ p : Position, Matter p ↔ p = (0, 0) ∨ p = (0, 2) ∨ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2)
        ∨ p = (3, 1)) ∧ (∑ p : Position, if Matter p then size p else 0) = 16 ∧
      ∀ p p' : Position, Matter p → Matter p' → y6 p = y6 p' → p = p') ∧
    (∀ p : Position, (Matter p ↔ ¬ Matter (p.1.rev, p.2.rev)) ∧ y6 (p.1.rev, p.2.rev) = - y6 p) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      (ColourFree p p' ↔ (p = (1, 1) ∧ (p' = (2, 0) ∨ p' = (2, 2))) ∨
        (p = (3, 1) ∧ (p' = (0, 0) ∨ p' = (0, 2))))) ∧
    (∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
      y6 p + y6 p' = 3 ∨ y6 p + y6 p' = -3) := by
  have no : ∀ {Y Z Y' Z' : C} [ExactPairing Y Y'] [ExactPairing Z Z'], Independent Y Y' Z Z' →
      ∀ (c : Carrier Z Z') {X : C}, InSector Y Y' X → force c X = 0 := fun h c X hX =>
    Independent.force_eq_zero ⟨fun hA hB => MathlibExt.MugerCentre.transparent_symm
      (h.transparent hB hA), fun hA hB => h.vacuum_only hB hA⟩ c hX
  refine ⟨fun h => ⟨generated_spread h, fun x y z => generated_transparent x y z h⟩,
    ⟨fun e => h.two_acts ((force_eq_zero_iff cV V).1 e),
      fun e => h.three_acts ((force_eq_zero_iff cW W).1 e), h.two_three.force_eq_zero cV,
      no h.two_three cW, fun hX => ⟨no h.line_two cV hX, no h.line_three cW hX⟩⟩,
    ⟨fun hm _ f hf => antisymm_zero_of_lt (D := V') h.two.degree hm f hf,
      fun hm _ f hf => antisymm_zero_of_lt (D := W') h.three.degree hm f hf⟩,
    ⟨matter_complete.1, matter_complete.2.1, matter_complete.2.2.1⟩,
    fun p => ⟨(antimatter p).1, (antimatter p).2.1⟩, mass_pairs.1, mass_pairs.2⟩

end Complete

end QOU.StandardModel.StrandGrid
