import MathlibExt.ForceSector

/-!
# What three strands generate

`Generated S X`: `X` is built from `𝟙` and the objects in `S` by tensor products, finite sums and
summands. `Spread A B E X`: `X` is a summand of a finite sum of products `a ⊗ (b ⊗ e)` with `a`, `b`, `e`
in the classes `A`, `B`, `E`.

* `generated_spread`: what three sectors generate together is spread over them. So every object
  built from three strands and their duals is made of products of one object from each sector.
* `generated_transparent`: what is transparent to the three strands is transparent to all they build.

The braiding is used only to reorder factors. The sectors need not be independent.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MathlibExt.MugerCentre

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]

/-- `X` is built from `𝟙` and the objects in `S`. -/
inductive Generated (S : C → Prop) : C → Prop
  | vacuum : Generated S (𝟙_ C)
  | gen {A : C} (h : S A) : Generated S A
  | tensor {A B : C} (hA : Generated S A) (hB : Generated S B) : Generated S (A ⊗ B)
  | summand {A B X : C} (hA : Generated S A) (hB : Generated S B)
      (i : X ⟶ A) (p : A ⟶ X) (j : X ⟶ B) (r : B ⟶ X) (h : i ≫ p + j ≫ r = 𝟙 X) : Generated S X

/-- `X` is a summand of a finite sum of products of one object from each class. -/
inductive Spread (A B E : C → Prop) : C → Prop
  | prod {a b e : C} (ha : A a) (hb : B b) (he : E e) : Spread A B E (a ⊗ (b ⊗ e))
  | summand {Y Z X : C} (hY : Spread A B E Y) (hZ : Spread A B E Z)
      (i : X ⟶ Y) (p : Y ⟶ X) (j : X ⟶ Z) (r : Z ⟶ X) (h : i ≫ p + j ≫ r = 𝟙 X) : Spread A B E X

omit [BraidedCategory C] [MonoidalPreadditive C] in
theorem Spread.of_iso {A B E : C → Prop} {X Y : C} (h : Spread A B E Y) (i : X ≅ Y) :
    Spread A B E X :=
  .summand h h i.hom i.inv 0 0 (by simp)

/-- Exchange the middle factors. -/
def middle (a b c d : C) : (a ⊗ b) ⊗ (c ⊗ d) ≅ (a ⊗ c) ⊗ (b ⊗ d) :=
  α_ a b (c ⊗ d) ≪≫ whiskerLeftIso a ((α_ b c d).symm ≪≫ whiskerRightIso (β_ b c) d ≪≫ α_ c b d)
    ≪≫ (α_ a c (b ⊗ d)).symm

theorem Spread.tensor {A B E : C → Prop} (tA : ∀ {a a' : C}, A a → A a' → A (a ⊗ a'))
    (tB : ∀ {a a' : C}, B a → B a' → B (a ⊗ a')) (tE : ∀ {a a' : C}, E a → E a' → E (a ⊗ a'))
    {X X' : C} (h : Spread A B E X) (h' : Spread A B E X') : Spread A B E (X ⊗ X') := by
  induction h with
  | prod ha hb he =>
    induction h' with
    | prod ha' hb' he' =>
      exact (Spread.prod (tA ha ha') (tB hb hb') (tE he he')).of_iso
        (middle _ _ _ _ ≪≫ whiskerLeftIso _ (middle _ _ _ _))
    | summand _ _ i p j r e hY hZ =>
      exact .summand hY hZ (_ ◁ i) (_ ◁ p) (_ ◁ j) (_ ◁ r) (by
        rw [← MonoidalCategory.whiskerLeft_comp, ← MonoidalCategory.whiskerLeft_comp,
          ← MonoidalPreadditive.whiskerLeft_add, e, MonoidalCategory.whiskerLeft_id])
  | summand _ _ i p j r e hY hZ =>
    exact .summand hY hZ (i ▷ _) (p ▷ _) (j ▷ _) (r ▷ _) (by
      rw [← comp_whiskerRight, ← comp_whiskerRight, ← MonoidalPreadditive.add_whiskerRight, e,
        id_whiskerRight])

/-- **Every object built from three strands is spread over their sectors.** -/
theorem generated_spread {L L' V V' W W' X : C}
    (h : Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X) :
    Spread (InSector L L') (InSector V V') (InSector W W') X := by
  have u : InSector L L' (𝟙_ C) ∧ InSector V V' (𝟙_ C) ∧ InSector W W' (𝟙_ C) :=
    ⟨InSector.vacuum, InSector.vacuum, InSector.vacuum⟩
  induction h with
  | vacuum =>
    exact (Spread.prod u.1 u.2.1 u.2.2).of_iso
      ((λ_ (𝟙_ C)).symm ≪≫ whiskerLeftIso _ (λ_ (𝟙_ C)).symm)
  | gen h =>
    rcases h with h | h | h
    · exact (Spread.prod h u.2.1 u.2.2).of_iso ((ρ_ _).symm ≪≫ whiskerLeftIso _ (λ_ _).symm)
    · exact (Spread.prod u.1 h u.2.2).of_iso ((ρ_ _).symm ≪≫ (λ_ _).symm)
    · exact (Spread.prod u.1 u.2.1 h).of_iso ((λ_ _).symm ≪≫ (λ_ _).symm)
  | tensor _ _ a b =>
    exact a.tensor (fun x y => x.tensor y) (fun x y => x.tensor y) (fun x y => x.tensor y) b
  | summand _ _ i p j r e a b => exact .summand a b i p j r e

/-- **Nothing further acts.** An object `Z` that is transparent to the three strands is transparent to
every object built from them. -/
theorem generated_transparent {Z L L' V V' W W' X : C} [ExactPairing L L'] [ExactPairing V V']
    [ExactPairing W W'] (hL : Transparent Z L) (hV : Transparent Z V) (hW : Transparent Z W)
    (h : Generated (fun A => InSector L L' A ∨ InSector V V' A ∨ InSector W W' A) X) :
    Transparent Z X := by
  induction h with
  | vacuum => exact transparent_symm (transparent_unit_left Z)
  | gen h =>
    rcases h with h | h | h
    exacts [transparent_sector hL h, transparent_sector hV h, transparent_sector hW h]
  | tensor _ _ a b => exact transparent_tensor_right a b
  | summand _ _ i p j r e a b => exact transparent_summand a b i p j r e

end MathlibExt.ForceOfAStrand
