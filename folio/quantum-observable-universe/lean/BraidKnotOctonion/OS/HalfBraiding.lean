/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.OS.Rotate

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Half braidings on the skein category from their values on letters

An object `X` that crosses `E` and `F` crosses every word, one letter at a time (`hbw`). If this is
natural for the four generators `S, T, C, D`, it is natural for every tangle (`natAt_of_gen`), and
`X` has a half braiding (`halfBraiding`).

-- Ref: [morton-2001-skein-murphy] Morton, Skein theory and the Murphy operators
-/

namespace QOU.OrientedSkein.OS

open CategoryTheory MonoidalCategory

noncomputable section

variable {R : Type*} [CommRing R] {q qi t δ : R}

section Beside

universe v u
variable {C : Type u} [Category.{v} C] [MonoidalCategory C] {X A B D : C}

/-- `X` crosses `A` and then `B`. -/
def beside (a : X ⊗ A ≅ A ⊗ X) (b : X ⊗ B ≅ B ⊗ X) : X ⊗ (A ⊗ B) ≅ (A ⊗ B) ⊗ X :=
  (α_ X A B).symm ≪≫ whiskerRightIso a B ≪≫ α_ A X B ≪≫ whiskerLeftIso A b ≪≫ (α_ A B X).symm

theorem beside_hom (a : X ⊗ A ≅ A ⊗ X) (b : X ⊗ B ≅ B ⊗ X) : (beside a b).hom =
    (α_ X A B).inv ≫ a.hom ▷ B ≫ (α_ A X B).hom ≫ A ◁ b.hom ≫ (α_ A B X).inv := rfl

theorem beside_unit_right (a : X ⊗ A ≅ A ⊗ X) (b : X ⊗ 𝟙_ C ≅ 𝟙_ C ⊗ X)
    (h : b.hom = (ρ_ X).hom ≫ (λ_ X).inv) :
    (beside a b).hom = X ◁ (ρ_ A).hom ≫ a.hom ≫ (ρ_ A).inv ▷ X := by
  rw [beside_hom, h]; monoidal

theorem beside_unit_left (a : X ⊗ 𝟙_ C ≅ 𝟙_ C ⊗ X) (b : X ⊗ A ≅ A ⊗ X)
    (h : a.hom = (ρ_ X).hom ≫ (λ_ X).inv) :
    (beside a b).hom = X ◁ (λ_ A).hom ≫ b.hom ≫ (λ_ A).inv ▷ X := by
  rw [beside_hom, h]; monoidal

theorem beside_assoc (a : X ⊗ A ≅ A ⊗ X) (b : X ⊗ B ≅ B ⊗ X) (d : X ⊗ D ≅ D ⊗ X) :
    (beside a (beside b d)).hom =
      X ◁ (α_ A B D).inv ≫ (beside (beside a b) d).hom ≫ (α_ A B D).hom ▷ X := by
  simp only [beside_hom]; monoidal

theorem beside_natural {A' : C} (γ : A ⟶ A') {bA : X ⊗ A ≅ A ⊗ X} {bA' : X ⊗ A' ≅ A' ⊗ X}
    (bl : X ⊗ B ≅ B ⊗ X) (br : X ⊗ D ≅ D ⊗ X) (hg : X ◁ γ ≫ bA'.hom = bA.hom ≫ γ ▷ X) :
    X ◁ (B ◁ (γ ▷ D)) ≫ (beside bl (beside bA' br)).hom =
      (beside bl (beside bA br)).hom ≫ (B ◁ (γ ▷ D)) ▷ X := by
  simp only [beside_hom]
  calc _ = 𝟙 _ ⊗≫ ((X ⊗ B) ◁ (γ ▷ D) ≫ bl.hom ▷ (A' ⊗ D)) ⊗≫ B ◁ bA'.hom ▷ D ⊗≫
          (B ⊗ A') ◁ br.hom ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ bl.hom ▷ (A ⊗ D) ⊗≫ B ◁ (X ◁ γ ≫ bA'.hom) ▷ D ⊗≫ (B ⊗ A') ◁ br.hom ⊗≫ 𝟙 _ := by
          rw [whisker_exchange]; monoidal
    _ = 𝟙 _ ⊗≫ bl.hom ▷ (A ⊗ D) ⊗≫ B ◁ bA.hom ▷ D ⊗≫ B ◁ (γ ▷ (X ⊗ D) ≫ A' ◁ br.hom) ⊗≫
          𝟙 _ := by rw [hg]; monoidal
    _ = _ := by rw [← whisker_exchange]; monoidal

end Beside

/-! ### half braidings from their values on the two letters -/

section Words

variable {X : OSCat q qi t δ}
  (c : ∀ b : Bool, X ⊗ (⟨[b]⟩ : OSCat q qi t δ) ≅ (⟨[b]⟩ : OSCat q qi t δ) ⊗ X)

def hbw : ∀ w : Word, X ⊗ (⟨w⟩ : OSCat q qi t δ) ≅ (⟨w⟩ : OSCat q qi t δ) ⊗ X
  | [] => ρ_ X ≪≫ (λ_ X).symm
  | b :: w => beside (c b) (hbw w)

theorem hbw_nil : (hbw c []).hom = (ρ_ X).hom ≫ (λ_ X).inv := rfl

theorem hbw_cons (b : Bool) (w : Word) : hbw c (b :: w) = beside (c b) (hbw c w) := rfl

theorem strip_assoc (b : Bool) (w w' : Word)
    (f : X ⊗ (((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩) ⟶
      (((⟨[b]⟩ : OSCat q qi t δ) ⊗ ⟨w⟩) ⊗ ⟨w'⟩) ⊗ X) :
    X ◁ (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).inv ≫ f ≫
      (α_ (⟨[b]⟩ : OSCat q qi t δ) ⟨w⟩ ⟨w'⟩).hom ▷ X = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem strip_right (b : Bool) (f : X ⊗ (⟨[b]⟩ : OSCat q qi t δ) ⟶ (⟨[b]⟩ : OSCat q qi t δ) ⊗ X) :
    X ◁ (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).hom ≫ f ≫ (ρ_ (⟨[b]⟩ : OSCat q qi t δ)).inv ▷ X = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem strip_left (w : Word) (f : X ⊗ (⟨w⟩ : OSCat q qi t δ) ⟶ (⟨w⟩ : OSCat q qi t δ) ⊗ X) :
    X ◁ (λ_ (⟨w⟩ : OSCat q qi t δ)).hom ≫ f ≫ (λ_ (⟨w⟩ : OSCat q qi t δ)).inv ▷ X = f := by
  obtain ⟨f, hf, rfl⟩ := homMk_surjective f
  exact homMk_congr (by pa_simp) _ _

theorem hbw_single (b : Bool) : (hbw c [b]).hom = (c b).hom := by
  rw [hbw_cons]
  exact (beside_unit_right (c b) (hbw c []) (hbw_nil c)).trans (strip_right b _)

theorem hbw_append (w w' : Word) :
    (hbw c (w ++ w')).hom = (beside (hbw c w) (hbw c w')).hom := by
  induction w with
  | nil => exact ((beside_unit_left (hbw c []) (hbw c w') (hbw_nil c)).trans (strip_left w' _)).symm
  | cons b w ih =>
    have e : hbw c (w ++ w') = beside (hbw c w) (hbw c w') := Iso.ext ih
    have h : hbw c (b :: (w ++ w')) = beside (c b) (hbw c (w ++ w')) := rfl
    rw [e] at h
    exact (congrArg Iso.hom h).trans ((beside_assoc _ _ _).trans (strip_assoc b w w' _))

/-- naturality with respect to `f` -/
def NatAt {Y Z : OSCat q qi t δ} (f : Y ⟶ Z) : Prop :=
  X ◁ f ≫ (hbw c Z.w).hom = (hbw c Y.w).hom ≫ f ▷ X

/-- Naturality has only to be checked on the four generators. -/
theorem natAt_of_gen (h : ∀ g : Gen, NatAt c (OSCat.gen g)) {Y Z : OSCat q qi t δ} (f : Y ⟶ Z) :
    NatAt c f := by
  refine hom_induction (P := fun {Y Z} f => NatAt c f) ?_ ?_ ?_ ?_ ?_ ?_ f
  · intro Y Z; simp [NatAt]
  · intro Y Z f g hf hg
    simp only [NatAt] at *
    rw [MonoidalPreadditive.whiskerLeft_add, MonoidalPreadditive.add_whiskerRight,
      Preadditive.add_comp, Preadditive.comp_add, hf, hg]
  · intro Y Z r f hf
    simp only [NatAt] at *
    rw [MonoidalLinear.whiskerLeft_smul, MonoidalLinear.smul_whiskerRight, Linear.smul_comp,
      Linear.comp_smul, hf]
  · intro Y Z W f g hf hg
    simp only [NatAt] at *
    rw [MonoidalCategory.whiskerLeft_comp, comp_whiskerRight, Category.assoc, hg, reassoc_of% hf]
  · intro Y Z h; subst h; simp [NatAt]
  · intro ⟨l, g, r⟩
    rw [layer_eq]
    have hg := h g
    simp only [NatAt] at *
    have e : ∀ m : Word, (hbw c (l ++ (m ++ r))).hom =
        (beside (hbw c l) (beside (hbw c m) (hbw c r))).hom := fun m =>
      (hbw_append c l (m ++ r)).trans (by rw [show hbw c (m ++ r) = _ from Iso.ext (hbw_append c m r)])
    exact (congrArg (_ ≫ ·) (e g.tgt)).trans
      ((beside_natural (OSCat.gen g) (hbw c l) (hbw c r) hg).trans
        (congrArg (· ≫ _) (e g.src)).symm)

/-- The half braiding. -/
def halfBraiding (h : ∀ g : Gen, NatAt c (OSCat.gen g)) : HalfBraiding X where
  β U := hbw c U.w
  monoidal U V := hbw_append c U.w V.w
  naturality f := natAt_of_gen c h f

end Words

end

end QOU.OrientedSkein.OS
