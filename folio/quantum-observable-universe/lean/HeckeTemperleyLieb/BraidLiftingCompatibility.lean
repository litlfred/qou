import HeckeTemperleyLieb.BraidedTensorPowerAction
import Mathlib.CategoryTheory.Filtered.Basic
import Mathlib.CategoryTheory.Limits.Preserves.Basic
import Mathlib.Algebra.Category.ModuleCat.Monoidal.Closed
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The braid action along a tower of objects, and in the limit

In a braided monoidal category `C` the braid group on `n + 1` strands acts on `X^{⊗(n+1)}`
(`braidAut`). A morphism `f : X ⟶ Y` has tensor powers `f^{⊗n}` (`strandMap`).

* `braidAut_natural`: `f^{⊗(n+1)}` intertwines the actions of every braid. It is enough to check the
  generators, and there it is the naturality of the braiding.
* `braidAut_retract`: if `ℓ ≫ r = 𝟙`, the action on the powers of `X` is recovered from the action
  on the powers of `Y`.
* `hom_ext_colimit`: let `A` be a filtered colimit of objects `X_j`, and let the tensor product
  preserve such colimits in each variable. A morphism out of `A^{⊗n}` is determined by its
  composites with the maps `X_j^{⊗n} ⟶ A^{⊗n}`. So the action on `A^{⊗(n+1)}` is the only one that
  the maps from all `X_j^{⊗(n+1)}` intertwine (`braid_lifting_every_item`).
-/

set_option autoImplicit false

namespace QOU.HeckeTemperleyLieb.BraidLifting

open CategoryTheory MonoidalCategory Limits QOU.MathlibExt.Braid
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- The tensor power `f^{⊗n}` of a morphism. -/
def strandMap {X Y : C} (f : X ⟶ Y) : ∀ n : ℕ, strandPow X n ⟶ strandPow Y n
  | 0 => 𝟙 (𝟙_ C)
  | n + 1 => f ⊗ₘ strandMap f n

theorem strandMap_succ {X Y : C} (f : X ⟶ Y) (n : ℕ) :
    strandMap f (n + 1) = f ⊗ₘ strandMap f n := rfl

theorem strandMap_id (X : C) : ∀ n : ℕ, strandMap (𝟙 X) n = 𝟙 _
  | 0 => rfl
  | n + 1 => by rw [strandMap_succ, strandMap_id X n, id_tensorHom_id]; rfl

theorem strandMap_comp {X Y Z : C} (f : X ⟶ Y) (g : Y ⟶ Z) :
    ∀ n : ℕ, strandMap (f ≫ g) n = strandMap f n ≫ strandMap g n
  | 0 => (Category.comp_id _).symm
  | n + 1 => by
      rw [strandMap_succ, strandMap_succ, strandMap_succ, strandMap_comp f g n]
      exact (tensorHom_comp_tensorHom _ _ _ _).symm

section Braided

variable [BraidedCategory C]

/-- The first crossing is natural in the object. -/
theorem headCross_strandMap {X Y : C} (f : X ⟶ Y) {P Q : C} (g : P ⟶ Q) :
    (headCross X P).hom ≫ (f ⊗ₘ (f ⊗ₘ g)) = (f ⊗ₘ (f ⊗ₘ g)) ≫ (headCross Y Q).hom := by
  have h : (β_ X X).hom ≫ (f ⊗ₘ f) = (f ⊗ₘ f) ≫ (β_ Y Y).hom :=
    (BraidedCategory.braiding_naturality f f).symm
  rw [headCross_hom, headCross_hom, Category.assoc, Category.assoc, ← associator_naturality,
    associator_inv_naturality_assoc, ← tensorHom_id, ← tensorHom_id,
    tensorHom_comp_tensorHom_assoc, tensorHom_comp_tensorHom_assoc, h, Category.id_comp,
    Category.comp_id]

theorem cross_natural {X Y : C} (f : X ⟶ Y) : ∀ (n : ℕ) (i : Fin n),
    (cross X n i).hom ≫ strandMap f (n + 1) = strandMap f (n + 1) ≫ (cross Y n i).hom
  | 0, i => i.elim0
  | n + 1, i => by
      refine Fin.cases ?_ (fun j => ?_) i
      · exact headCross_strandMap f (strandMap f n)
      · change X ◁ (cross X n j).hom ≫ (f ⊗ₘ strandMap f (n + 1)) =
          (f ⊗ₘ strandMap f (n + 1)) ≫ Y ◁ (cross Y n j).hom
        rw [← id_tensorHom, ← id_tensorHom, tensorHom_comp_tensorHom, tensorHom_comp_tensorHom,
          cross_natural f n j, Category.id_comp, Category.comp_id]

/-- **`f^{⊗(n+1)}` intertwines the actions of every braid.** -/
theorem braidAut_natural {X Y : C} (f : X ⟶ Y) (n : ℕ) (b : BraidGroup n) :
    (braidAut X n b).asIso.hom ≫ strandMap f (n + 1) = strandMap f (n + 1) ≫ (braidAut Y n b).asIso.hom := by
  have hb : b ∈ Subgroup.closure (Set.range (σ : Fin n → BraidGroup n)) := by
    have := PresentedGroup.closure_range_of (braidRelators n)
    exact this ▸ Subgroup.mem_top b
  induction hb using Subgroup.closure_induction with
  | mem b hb =>
    obtain ⟨i, rfl⟩ := hb
    rw [braidAut_σ, braidAut_σ]
    exact cross_natural f n i
  | one =>
    rw [map_one, map_one]
    exact (Category.id_comp _).trans (Category.comp_id _).symm
  | mul a b _ _ ha hb =>
    rw [map_mul, map_mul]
    change ((braidAut X n b).asIso.hom ≫ (braidAut X n a).asIso.hom) ≫ _ =
      _ ≫ (braidAut Y n b).asIso.hom ≫ (braidAut Y n a).asIso.hom
    rw [Category.assoc, ha, ← Category.assoc, hb, Category.assoc]
  | inv a _ ha =>
    rw [map_inv, map_inv]
    change (braidAut X n a).asIso.inv ≫ _ = _ ≫ (braidAut Y n a).asIso.inv
    rw [Iso.inv_comp_eq, ← Category.assoc, ha, Category.assoc, Iso.hom_inv_id, Category.comp_id]

theorem braidAut_retract {X Y : C} (l : X ⟶ Y) (r : Y ⟶ X) (h : l ≫ r = 𝟙 X) (n : ℕ)
    (b : BraidGroup n) :
    strandMap l (n + 1) ≫ strandMap r (n + 1) = 𝟙 _ ∧
      (braidAut X n b).asIso.hom = strandMap l (n + 1) ≫ (braidAut Y n b).asIso.hom ≫ strandMap r (n + 1) := by
  have h1 : strandMap l (n + 1) ≫ strandMap r (n + 1) = 𝟙 _ := by
    rw [← strandMap_comp, h, strandMap_id]
  refine ⟨h1, ?_⟩
  rw [braidAut_natural, ← Category.assoc, h1, Category.id_comp]

end Braided

section Colimit

variable {J : Type*} [Category J] [IsFiltered J] {F : J ⥤ C} {c : Cocone F}

/-- The map from `X_j` to the vertex of the cocone. -/
def leg (c : Cocone F) (j : J) : F.obj j ⟶ c.pt := c.ι.app j

omit [IsFiltered J] [MonoidalCategory C] in
theorem map_leg (c : Cocone F) {i j : J} (u : i ⟶ j) : F.map u ≫ leg c j = leg c i := c.w u

/-- The maps `W ⊗ X_j^{⊗n} ⟶ W ⊗ A^{⊗n}` are jointly epimorphic. -/
theorem jointly_epi [∀ W : C, PreservesColimit F (tensorLeft W)]
    [∀ (W : C) (P : C), PreservesColimit (F ⋙ tensorLeft W) (tensorRight P)] (hc : IsColimit c) :
    ∀ (n : ℕ) (W : C) {Z : C} (g h : W ⊗ strandPow c.pt n ⟶ Z),
      (∀ j, W ◁ strandMap (leg c j) n ≫ g = W ◁ strandMap (leg c j) n ≫ h) → g = h
  | 0, W, Z, g, h, H => by
      have j : J := IsFiltered.nonempty.some
      have := H j
      change W ◁ 𝟙 (𝟙_ C) ≫ g = W ◁ 𝟙 (𝟙_ C) ≫ h at this
      rw [whiskerLeft_id] at this
      exact (Category.id_comp g).symm.trans (this.trans (Category.id_comp h))
  | n + 1, W, Z, g, h, H => by
      refine (cancel_epi (α_ W c.pt (strandPow c.pt n)).hom).1 ?_
      have hc' := isColimitOfPreserves (tensorRight (strandPow c.pt n))
        (isColimitOfPreserves (tensorLeft W) hc)
      refine hc'.hom_ext fun i => ?_
      change (W ◁ leg c i) ▷ strandPow c.pt n ≫ _ = (W ◁ leg c i) ▷ strandPow c.pt n ≫ _
      refine jointly_epi hc n (W ⊗ F.obj i) _ _ fun j => ?_
      have key : ∀ g : W ⊗ strandPow c.pt (n + 1) ⟶ Z,
          (W ⊗ F.obj i) ◁ strandMap (leg c j) n ≫ (W ◁ leg c i) ▷ strandPow c.pt n ≫
            (α_ W c.pt (strandPow c.pt n)).hom ≫ g =
          (α_ W (F.obj i) (strandPow (F.obj j) n)).hom ≫
            W ◁ (F.map (IsFiltered.leftToMax i j) ⊗ₘ strandMap (F.map (IsFiltered.rightToMax i j)) n) ≫
              W ◁ strandMap (leg c (IsFiltered.max i j)) (n + 1) ≫ g := by
        intro g
        have e : W ◁ (F.map (IsFiltered.leftToMax i j) ⊗ₘ
              strandMap (F.map (IsFiltered.rightToMax i j)) n) ≫
            W ◁ strandMap (leg c (IsFiltered.max i j)) (n + 1) =
            W ◁ (leg c i ⊗ₘ strandMap (leg c j) n) := by
          erw [← whiskerLeft_comp, strandMap_succ, tensorHom_comp_tensorHom, ← strandMap_comp,
            map_leg, map_leg]; rfl
        have e2 : (W ⊗ F.obj i) ◁ strandMap (leg c j) n ≫ (W ◁ leg c i) ▷ strandPow c.pt n ≫
            (α_ W c.pt (strandPow c.pt n)).hom =
            (α_ W (F.obj i) (strandPow (F.obj j) n)).hom ≫
              W ◁ (leg c i ⊗ₘ strandMap (leg c j) n) := by
          rw [tensorHom_def', whiskerLeft_comp, associator_naturality_middle,
            ← Category.assoc, associator_naturality_right, Category.assoc]
        erw [reassoc_of% e]
        exact (reassoc_of% e2) g
      rw [key g, key h]
      exact congrArg _ (congrArg _ (H _))

/-- A morphism out of `A^{⊗n}` is determined by its composites with the maps from the
`X_j^{⊗n}`. -/
theorem hom_ext_colimit [∀ W : C, PreservesColimit F (tensorLeft W)]
    [∀ (W : C) (P : C), PreservesColimit (F ⋙ tensorLeft W) (tensorRight P)] (hc : IsColimit c)
    (n : ℕ) {Z : C} (g h : strandPow c.pt n ⟶ Z)
    (H : ∀ j, strandMap (leg c j) n ≫ g = strandMap (leg c j) n ≫ h) : g = h := by
  rw [← cancel_epi (λ_ (strandPow c.pt n)).hom]
  refine jointly_epi hc n (𝟙_ C) _ _ fun j => ?_
  rw [leftUnitor_naturality_assoc, leftUnitor_naturality_assoc, H]

end Colimit

/-- The tensor product of modules over a commutative ring preserves all colimits in each variable. -/
theorem module_tensor_preserves {R : Type*} [CommRing R] (J : Type) [SmallCategory J]
    (W : ModuleCat R) :
    PreservesColimitsOfShape J (tensorLeft W) ∧ PreservesColimitsOfShape J (tensorRight W) := by
  haveI h := (ihom.adjunction W).leftAdjoint_preservesColimits
  haveI : PreservesColimitsOfShape J (tensorLeft W) := inferInstance
  exact ⟨this, preservesColimitsOfShape_of_natIso (BraidedCategory.tensorLeftIsoTensorRight W)⟩

/-- **Every statement of the remark on the braid action and lifting.** Let `C` be a braided monoidal
category.

1. The braiding is natural: `(f ⊗ f) ∘ c = c ∘ (f ⊗ f)` for every `f : X ⟶ Y`.
2. `f^{⊗(n+1)}` intertwines the actions of every braid on `n + 1` strands.
3. If `r ∘ ℓ = 1`, then `r^{⊗(n+1)} ∘ ℓ^{⊗(n+1)} = 1`, and the action on the powers of `X` is
   `r^{⊗(n+1)} ∘ ρ ∘ ℓ^{⊗(n+1)}`.
4. Let `A` be the colimit of a diagram of objects `X_j`. The maps `X_j^{⊗(n+1)} ⟶ A^{⊗(n+1)}`
   intertwine the actions.
5. If the diagram is filtered and the tensor product preserves such colimits in each variable, the
   action on `A^{⊗(n+1)}` is the only one with this property.
6. The tensor product of modules over a commutative ring preserves colimits in each variable. -/
theorem braid_lifting_every_item [BraidedCategory C] {R : Type*} [CommRing R] :
    (∀ {X Y : C} (f : X ⟶ Y), (β_ X X).hom ≫ (f ⊗ₘ f) = (f ⊗ₘ f) ≫ (β_ Y Y).hom) ∧
    (∀ {X Y : C} (f : X ⟶ Y) (n : ℕ) (b : BraidGroup n),
      (braidAut X n b).asIso.hom ≫ strandMap f (n + 1) = strandMap f (n + 1) ≫ (braidAut Y n b).asIso.hom) ∧
    (∀ {X Y : C} (l : X ⟶ Y) (r : Y ⟶ X), l ≫ r = 𝟙 X → ∀ (n : ℕ) (b : BraidGroup n),
      strandMap l (n + 1) ≫ strandMap r (n + 1) = 𝟙 _ ∧
        (braidAut X n b).asIso.hom =
          strandMap l (n + 1) ≫ (braidAut Y n b).asIso.hom ≫ strandMap r (n + 1)) ∧
    (∀ {J : Type} [SmallCategory J] {F : J ⥤ C} (c : Cocone F), IsColimit c →
      (∀ (j : J) (n : ℕ) (b : BraidGroup n),
        (braidAut (F.obj j) n b).asIso.hom ≫ strandMap (leg c j) (n + 1) =
          strandMap (leg c j) (n + 1) ≫ (braidAut c.pt n b).asIso.hom) ∧
      (IsFiltered J → (∀ W : C, PreservesColimitsOfShape J (tensorLeft W)) →
        (∀ W : C, PreservesColimitsOfShape J (tensorRight W)) →
        ∀ (n : ℕ) (b : BraidGroup n) (φ : strandPow c.pt (n + 1) ⟶ strandPow c.pt (n + 1)),
          (∀ j, (braidAut (F.obj j) n b).asIso.hom ≫ strandMap (leg c j) (n + 1) =
            strandMap (leg c j) (n + 1) ≫ φ) → φ = (braidAut c.pt n b).asIso.hom)) ∧
    ∀ (J : Type) [SmallCategory J] (W : ModuleCat R),
      PreservesColimitsOfShape J (tensorLeft W) ∧ PreservesColimitsOfShape J (tensorRight W) :=
  ⟨fun f => (BraidedCategory.braiding_naturality f f).symm, braidAut_natural, braidAut_retract,
    fun c hc => ⟨fun j => braidAut_natural (leg c j), fun _ _ _ n b φ h =>
      hom_ext_colimit hc (n + 1) _ _ fun j => by rw [← h, braidAut_natural]⟩,
    module_tensor_preserves⟩

end QOU.HeckeTemperleyLieb.BraidLifting
