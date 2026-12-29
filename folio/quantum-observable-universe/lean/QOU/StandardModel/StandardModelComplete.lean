import MathlibExt.StandardModelStrands
import QOU.StandardModel.StandardModelCharges

/-!
# The Standard Model from three independent strands

`StandardModel a b L V W x y`: the strands `L`, `V`, `W` of `SplitStrands`, and charges `x` of a strand of
`W` and `y` of a strand of `V`, not both zero, for which the odd half of the grid holds the antiparticles of
the even half. `complete` collects what follows. The number of generations does not enter.
-/

set_option autoImplicit false

namespace QOU.StandardModel

open CategoryTheory MonoidalCategory MathlibExt.ForceOfAStrand MathlibExt.MugerCentre
open MathlibExt.StrandsSplit StrandGrid

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- **The axioms**, for one generation. -/
structure StandardModel (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (x y : ℤ) : Prop where
  strands : SplitStrands a b L L' V V' W W'
  charged : x ≠ 0 ∨ y ≠ 0
  antimatter : ∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind x y p' = dualKind x y p

/-- **What follows.** Forces, whole-number charge, no higher level, spreading over the sectors, and the
hypercharges up to one non-zero whole number. -/
theorem StandardModel.complete {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] {x y : ℤ} (h : StandardModel a b L L' V V' W W' x y)
    (cV : Carrier V V') (cW : Carrier W W') :
    (∀ {X : C}, Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X →
      Spread (InSector L L') (InSector V V') (InSector W W') X) ∧
    (force cV V ≠ 0 ∧ force cW W ≠ 0) ∧
    (∀ {X : C}, (InSector W W' X → force cV X = 0) ∧ (InSector V V' X → force cW X = 0) ∧
      (InSector L L' X → force cV X = 0 ∧ force cW X = 0)) ∧
    (∀ {n : ℕ}, 0 < n → IsEmpty (copies L n ≅ 𝟙_ C)) ∧
    ((∀ {m : ℕ}, 2 < m → ∀ {Z : C} (f : copies V m ⟶ Z), Antisymm a f → f = 0) ∧
      ∀ {m : ℕ}, 3 < m → ∀ {Z : C} (f : copies W m ⟶ Z), Antisymm b f → f = 0) ∧
    ∃ k : ℤ, k ≠ 0 ∧ x = -2 * k ∧ y = 3 * k := by
  refine ⟨fun h => generated_spread h, h.strands.self_force cV cW,
    h.strands.no_force_between cV cW, fun hn => h.strands.line_powers hn,
    ⟨fun hm _ f hf => antisymm_zero_of_lt (D := V') h.strands.two.degree hm f hf,
      fun hm _ f hf => antisymm_zero_of_lt (D := W') h.strands.three.degree hm f hf⟩, ?_⟩
  obtain ⟨k, rfl, rfl⟩ := charges_of_neutral ((antiparticles_iff x y).1 h.antimatter)
  refine ⟨k, ?_, rfl, rfl⟩
  rintro rfl
  simpa using h.charged

end QOU.StandardModel
