/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import BraidKnotOctonion.AnnulusRow

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Closing one strand of a picture in the annulus

`ptrL` and `ptrR` close the first strand of an endomorphism in the disc, with the returning strand on the left
or behind the others.

* `closeL_cls`, `closeR_cls`: closing the strand between the two boundary points of the annulus gives the closure
  of `ptrL x` or `ptrR x`.
* `absorb`: an element that absorbs every crossing with the factor `c` absorbs the pass of a strand over `n` others
  with the factor `cⁿ`.

-- Ref: [arxiv-math-0408078v2] Hadji, Morton, A basis for the full Homfly skein of the annulus, §1
-/

namespace QOU.OrientedSkein.AnnulusRow

open CategoryTheory MonoidalCategory BraidedCategory _root_.MathlibExt _root_.MathlibExt.HTr
  _root_.MathlibExt.Meridian _root_.MathlibExt.MurphySeries QOU.SchurWeyl QOU.OrientedSkein.Morton

universe r v w

variable {R : Type r} [CommRing R] {s u : R}
variable {C : Type w} [Category.{v} C] [Preadditive C] [Linear R C]
  [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear R C] [BraidedCategory C]

set_option allowUnsafeReducibility true in
attribute [local reducible] tpow

variable {A B : C}

/-! ### Closing the first strand in the disc -/

/-- close the strand `B` of `x`, with the strand `A` next to it -/
def ptrL (cup : 𝟙_ C ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ C) {W : C} (x : B ⊗ W ⟶ B ⊗ W) : W ⟶ W :=
  (λ_ W).inv ≫ cup ▷ W ≫ (α_ A B W).hom ≫ A ◁ x ≫ (α_ A B W).inv ≫ cap ▷ W ≫ (λ_ W).hom

/-- close the strand `A` of `x`, with the strand `B` behind `W` -/
def ptrR (cup : 𝟙_ C ⟶ A ⊗ B) (cap : A ⊗ B ⟶ 𝟙_ C) {W : C} (x : A ⊗ W ⟶ A ⊗ W) : W ⟶ W :=
  (λ_ W).inv ≫ cup ▷ W ≫ (α_ A B W).hom ≫ A ◁ (β_ B W).hom ≫ (α_ A W B).inv ≫ x ▷ B ≫
    (α_ A W B).hom ≫ A ◁ (β_ B W).inv ≫ (α_ A B W).inv ≫ cap ▷ W ≫ (λ_ W).hom

variable {cup : 𝟙_ C ⟶ A ⊗ B} {cap : A ⊗ B ⟶ 𝟙_ C}

theorem ptrL_smul {W : C} (c : R) (x : B ⊗ W ⟶ B ⊗ W) :
    ptrL cup cap (c • x) = c • ptrL cup cap x := by simp [ptrL]

theorem ptrL_add {W : C} (x y : B ⊗ W ⟶ B ⊗ W) :
    ptrL cup cap (x + y) = ptrL cup cap x + ptrL cup cap y := by simp [ptrL]

theorem ptrR_smul {W : C} (c : R) (x : A ⊗ W ⟶ A ⊗ W) :
    ptrR cup cap (c • x) = c • ptrR cup cap x := by simp [ptrR]

theorem ptrR_add {W : C} (x y : A ⊗ W ⟶ A ⊗ W) :
    ptrR cup cap (x + y) = ptrR cup cap x + ptrR cup cap y := by simp [ptrR]

theorem ptrL_bimod {W : C} (y z : W ⟶ W) (x : B ⊗ W ⟶ B ⊗ W) :
    ptrL cup cap (B ◁ y ≫ x ≫ B ◁ z) = y ≫ ptrL cup cap x ≫ z := by
  simp only [ptrL, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality,
    ← associator_naturality_right_assoc, ← whisker_exchange_assoc, ← leftUnitor_inv_naturality_assoc]

theorem ptrR_bimod {W : C} (y z : W ⟶ W) (x : A ⊗ W ⟶ A ⊗ W) :
    ptrR cup cap (A ◁ y ≫ x ≫ A ◁ z) = y ≫ ptrR cup cap x ≫ z := by
  simp only [ptrR, comp_whiskerRight, Category.assoc]
  rw [associator_naturality_middle_assoc, ← associator_inv_naturality_middle_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, ← braiding_naturality_right,
    ← MonoidalCategory.whiskerLeft_comp_assoc A (z ▷ B), braiding_inv_naturality_left,
    MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp, Category.assoc,
    Category.assoc,
    associator_inv_naturality_right_assoc, whisker_exchange_assoc, leftUnitor_naturality,
    ← associator_naturality_right_assoc, ← whisker_exchange_assoc, ← leftUnitor_inv_naturality_assoc]

variable {δ : R}

theorem ptrL_id (h : cup ≫ cap = δ • 𝟙 _) (W : C) : ptrL cup cap (𝟙 (B ⊗ W)) = δ • 𝟙 W := by
  rw [ptrL, MonoidalCategory.whiskerLeft_id, Category.id_comp, Iso.hom_inv_id_assoc,
    ← comp_whiskerRight_assoc, h]
  simp

theorem ptrR_id (h : cup ≫ cap = δ • 𝟙 _) (W : C) : ptrR cup cap (𝟙 (A ⊗ W)) = δ • 𝟙 W := by
  rw [ptrR, id_whiskerRight, Category.id_comp, Iso.inv_hom_id_assoc,
    ← MonoidalCategory.whiskerLeft_comp_assoc, Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id,
    Category.id_comp, Iso.hom_inv_id_assoc, ← comp_whiskerRight_assoc, h]
  simp

theorem ptrL_hd (b : B ⊗ B ⟶ B ⊗ B) (P : C) : ptrL cup cap (hd b P) = ptrL cup cap b ▷ P := by
  simp only [ptrL, hd]; monoidal

theorem ptrR_hd (b : A ⊗ A ⟶ A ⊗ A) (P : C) : ptrR cup cap (hd b P) = ptrR cup cap b ▷ P := by
  simp only [ptrR, hd, braiding_tensor_right_hom, braiding_tensor_right_inv]
  calc _ = 𝟙 _ ⊗≫ cup ▷ (A ⊗ P) ⊗≫ A ◁ (β_ B A).hom ▷ P ⊗≫
        ((A ⊗ A) ◁ (β_ B P).hom ≫ b ▷ (P ⊗ B)) ⊗≫ (A ⊗ A) ◁ (β_ B P).inv ⊗≫
        A ◁ (β_ B A).inv ▷ P ⊗≫ cap ▷ (A ⊗ P) ⊗≫ 𝟙 _ := by monoidal
    _ = 𝟙 _ ⊗≫ cup ▷ (A ⊗ P) ⊗≫ A ◁ (β_ B A).hom ▷ P ⊗≫
        b ▷ (B ⊗ P) ⊗≫ (A ⊗ A) ◁ ((β_ B P).hom ≫ (β_ B P).inv) ⊗≫
        A ◁ (β_ B A).inv ▷ P ⊗≫ cap ▷ (A ⊗ P) ⊗≫ 𝟙 _ := by rw [whisker_exchange]; monoidal
    _ = _ := by rw [Iso.hom_inv_id]; monoidal

/-! ### Closing the first strand in the annulus -/

theorem closeL_cls {W : C} (x : B ⊗ W ⟶ B ⊗ W) :
    closeL (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap)
      (cls R W (x ≫ (β_ W B).inv)) = clos (R := R) (ptrL cup cap x) := by
  change comp (ofHom R _) (comp (HTr.wl A (cls R W _)) (ofHom R _)) = _
  rw [HTr.wl_cls, comp_ofHom, ofHom_comp, clos]
  congr 1
  have h := braiding_inv_naturality_left cap W
  rw [braiding_tensor_right_inv, braiding_inv_tensorUnit_right] at h
  simp only [Category.assoc] at h
  simp only [wlP, ptrL, MonoidalCategory.whiskerLeft_comp, Category.assoc]
  rw [Iso.hom_inv_id_assoc, h, Iso.inv_hom_id_assoc]

theorem closeR_cls {W : C} (x : A ⊗ W ⟶ A ⊗ W) :
    closeR (D := HTr R C) (A := ⟨A⟩) (B := ⟨B⟩) (incl.map cup) (incl.map cap)
      (cls R W (x ≫ (β_ A W).hom)) = clos (R := R) (ptrR cup cap x) := by
  change comp (ofHom R _) (comp (HTr.wr B (cls R W _)) (ofHom R _)) = _
  rw [HTr.wr_cls, comp_ofHom, ofHom_comp, clos]
  congr 1
  have h := braiding_naturality_left cap W
  rw [braiding_tensor_left_hom, braiding_tensorUnit_left] at h
  simp only [Category.assoc] at h
  simp only [wrP, ptrR, comp_whiskerRight, Category.assoc]
  rw [Iso.hom_inv_id_assoc]
  rw [h, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, Iso.inv_hom_id,
    MonoidalCategory.whiskerLeft_id, Category.id_comp, Iso.hom_inv_id_assoc]

/-! ### A row absorbs its crossings -/

theorem pass_absorb {E : C} {b : E ⊗ E ⟶ E ⊗ E} {g : ∀ n, ℕ → End (tpow E (n + 1))}
    (hg : Cross (R := R) b g) {c : R} (n : ℕ) : ∀ {Z P : C} (x : Z ⟶ P ⊗ (E ⊗ tpow E n)),
      (∀ i < n, x ≫ P ◁ ((g n i).asHom : tpow E (n + 1) ⟶ tpow E (n + 1)) = c • x) →
      x ≫ P ◁ pass b n = c ^ n • (x ≫ P ◁ (kap E n).hom) := by
  induction n with
  | zero => intro Z P x _; rw [pow_zero, one_smul]; rfl
  | succ n ih =>
    intro Z P x hx
    have h0 : x ≫ P ◁ hd b (tpow E n) = c • x := by
      have := hx 0 (Nat.succ_pos n)
      rwa [hg.zero] at this
    have h1 := ih (P := P ⊗ E) (x ≫ (α_ P E (E ⊗ tpow E n)).inv) fun i hi => by
      have := hx (i + 1) (Nat.succ_lt_succ hi)
      rw [hg.succ] at this
      change x ≫ P ◁ E ◁ ((g n i).asHom : tpow E (n + 1) ⟶ tpow E (n + 1)) = c • x at this
      rw [Category.assoc, ← associator_inv_naturality_right, reassoc_of% this, Linear.smul_comp]
    have e : pass b (n + 1) = hd b (tpow E n) ≫ E ◁ pass b n ≫ (α_ E (tpow E n) E).inv := by
      simp [pass, hd]
    have k : (kap E (n + 1)).hom = E ◁ (kap E n).hom ≫ (α_ E (tpow E n) E).inv := rfl
    have a : ∀ f : E ⊗ tpow E n ⟶ tpow E n ⊗ E,
        P ◁ E ◁ f = (α_ P E _).inv ≫ (P ⊗ E) ◁ f ≫ (α_ P E _).hom := fun f => by simp
    rw [e, k, MonoidalCategory.whiskerLeft_comp, MonoidalCategory.whiskerLeft_comp,
      MonoidalCategory.whiskerLeft_comp, reassoc_of% h0, a, a]
    simp only [Category.assoc] at h1
    simp only [Category.assoc, Linear.smul_comp]
    rw [reassoc_of% h1, Linear.smul_comp, smul_smul, pow_succ', Category.assoc, Category.assoc]

theorem absorb {E : C} {b : E ⊗ E ⟶ E ⊗ E} {g : ∀ n, ℕ → End (tpow E (n + 1))}
    (hg : Cross (R := R) b g) {c : R} (n : ℕ) (x : E ⊗ tpow E n ⟶ E ⊗ tpow E n)
    (hx : ∀ i < n, x ≫ ((g n i).asHom : tpow E (n + 1) ⟶ tpow E (n + 1)) = c • x) :
    x ≫ pass b n = c ^ n • (x ≫ (kap E n).hom) := by
  have h := pass_absorb hg n (P := 𝟙_ C) (x ≫ (λ_ _).inv) fun i hi => by
    rw [Category.assoc, ← leftUnitor_inv_naturality]
    exact (Category.assoc _ _ _).symm.trans
      ((congrArg (· ≫ _) (hx i hi)).trans (Linear.smul_comp _ _ _ _ _ _))
  rw [Category.assoc, Category.assoc, ← leftUnitor_inv_naturality, ← leftUnitor_inv_naturality,
    ← Category.assoc, ← Category.assoc, ← Linear.smul_comp] at h
  exact (cancel_mono _).1 h

end QOU.OrientedSkein.AnnulusRow
