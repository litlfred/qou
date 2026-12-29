import MathlibExt.StandardModelStrands
import QOU.StandardModel.StandardModelCharges

/-!
# The Standard Model from three independent strands

`Axioms a b L V W x y`: the strands `L`, `V`, `W` of `SplitStrands`, and charges `x` of a strand of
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
structure Axioms (a b : R) (L L' V V' W W' : C) [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (x y : ℤ) : Prop where
  strands : SplitStrands a b L L' V V' W W'
  charged : x ≠ 0 ∨ y ≠ 0
  antimatter : ∀ p, Matter p → ∃ p', ¬ Matter p' ∧ kind x y p' = dualKind x y p

/-- With charges `-2 k` and `3 k` a position has charge `k` times six times its hypercharge. -/
theorem charge_eq (k : ℤ) (p : Position) : charge (-2 * k) (3 * k) p = k * y6 p := by
  simp only [charge, y6]; ring

/-- **What follows from the axioms.** Every object built from the strands is spread over the three sectors. The
weak and the strong force are not zero and stay in their sectors, and no power of `L` is the vacuum. No
exterior state lies above level two of `V` or level three of `W`. The charges are those of the
Standard Model up to one non-zero whole number `k`. Matter is the six positions with sixteen states, the
antimatter is the other half, and the mass pairs are the four listed, with charge `3 k` or `-3 k`. -/
theorem Axioms.complete {a b : R} {L L' V V' W W' : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] {x y : ℤ} (h : Axioms a b L L' V V' W W' x y)
    (cV : Carrier V V') (cW : Carrier W W') :
    (∀ {X : C}, Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X →
      Spread (InSector L L') (InSector V V') (InSector W W') X ∧
      ∀ {Z : C}, Transparent Z L → Transparent Z V → Transparent Z W → Transparent Z X) ∧
    (force cV V ≠ 0 ∧ force cW W ≠ 0) ∧
    (∀ {X : C}, (InSector W W' X → force cV X = 0) ∧ (InSector V V' X → force cW X = 0) ∧
      (InSector L L' X → force cV X = 0 ∧ force cW X = 0)) ∧
    (∀ {n : ℕ}, 0 < n → IsEmpty (copies L n ≅ 𝟙_ C)) ∧
    ((∀ {m : ℕ}, 2 < m → ∀ {Z : C} (f : copies V m ⟶ Z), Antisymm a f → f = 0) ∧
      ∀ {m : ℕ}, 3 < m → ∀ {Z : C} (f : copies W m ⟶ Z), Antisymm b f → f = 0) ∧
    ((∀ p : Position, Matter p ↔ p = (0, 0) ∨ p = (0, 2) ∨ p = (1, 1) ∨ p = (2, 0) ∨ p = (2, 2)
        ∨ p = (3, 1)) ∧ (∑ p : Position, if Matter p then size p else 0) = 16 ∧
      ∀ p p' : Position, Matter p → Matter p' → charge x y p = charge x y p' → p = p') ∧
    (∀ p : Position, (Matter p ↔ ¬ Matter (p.1.rev, p.2.rev)) ∧
      charge x y (p.1.rev, p.2.rev) = - charge x y p) ∧
    (∀ p p' : Position, Matter p → Matter p' → p.2 = 1 → p'.2 ≠ 1 →
      (ColourFree p p' ↔ (p = (1, 1) ∧ (p' = (2, 0) ∨ p' = (2, 2))) ∨
        (p = (3, 1) ∧ (p' = (0, 0) ∨ p' = (0, 2))))) ∧
    ∃ k : ℤ, k ≠ 0 ∧ x = -2 * k ∧ y = 3 * k ∧
      ∀ p p' : Position, Matter p → Matter p' → ColourFree p p' → Doublet p p' →
        charge x y p + charge x y p' = 3 * k ∨ charge x y p + charge x y p' = -(3 * k) := by
  obtain ⟨k, rfl, rfl⟩ := charges_of_neutral ((antiparticles_iff x y).1 h.antimatter)
  have hk : k ≠ 0 := by
    rintro rfl
    simpa using h.charged
  refine ⟨fun h => ⟨generated_spread h, fun x y z => generated_transparent x y z h⟩,
    h.strands.self_force cV cW, h.strands.no_force_between cV cW,
    fun hn => h.strands.line_powers hn,
    ⟨fun hm _ f hf => antisymm_zero_of_lt (D := V') h.strands.two.degree hm f hf,
      fun hm _ f hf => antisymm_zero_of_lt (D := W') h.strands.three.degree hm f hf⟩,
    ⟨matter_complete.1, matter_complete.2.1, fun p p' m m' e => ?_⟩,
    fun p => ⟨(StrandGrid.antimatter p).1, ?_⟩, mass_pairs.1, k, hk, rfl, rfl, fun p p' m m' c d => ?_⟩
  · rw [charge_eq, charge_eq] at e
    exact matter_complete.2.2.1 p p' m m' (mul_left_cancel₀ hk e)
  · rw [charge_eq, charge_eq, (StrandGrid.antimatter p).2.1, mul_neg]
  · rw [charge_eq, charge_eq, ← mul_add]
    rcases mass_pairs.2 p p' m m' c d with e | e <;> rw [e] <;> [left; right] <;> ring

end QOU.StandardModel
