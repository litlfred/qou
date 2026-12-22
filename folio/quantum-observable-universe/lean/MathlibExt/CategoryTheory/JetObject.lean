/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Abelian.Basic
import Mathlib.CategoryTheory.Monoidal.Mon_
import Mathlib.CategoryTheory.Monoidal.Preadditive
import Mathlib.CategoryTheory.Limits.Constructions.EpiMono
import Mathlib.CategoryTheory.Limits.Preserves.Finite
import Mathlib.CategoryTheory.Limits.Preserves.Shapes.Kernels

/-!
# The jet object of a commutative monoid in an abelian braided category

Let `C` be an abelian braided category whose tensor product is additive and right exact in each
variable, and `A` a commutative monoid object in `C`. Write `I = ker (μ : A ⊗ A ⟶ A)`. The square
`I²` is the image of `I ⊗ I ⟶ (A ⊗ A) ⊗ (A ⊗ A) ⟶ A ⊗ A`, and `J¹(A) = (A ⊗ A)/I²` is the
cokernel of that map.

* `MonObj.quotient`: the cokernel of `s : N ⟶ B` is a monoid object when `s` is stable under
  multiplication by `B` on both sides. Right exactness of `⊗` is what lets the multiplication of
  `B` descend to `B/N` in both variables.
* `jetObj A` is `J¹(A)`, with its monoid structure; `jetπ : A ⊗ A ⟶ jetObj A` is a monoid map.
* `jetSection : A ⟶ jetObj A`, `a ↦ [a ⊗ 1]`, and `jetEval : jetObj A ⟶ A`, induced by `μ`, are
  monoid maps with `jetSection ≫ jetEval = 𝟙 A` (`jetSection_jetEval`). So `A` is a direct summand
  of `J¹(A)` (`jetRetract`).

The version for algebras over a commutative ring is
`JetModuleSplitting.jetRetract_comp_jetSection`.

## References

* [EGA IV₄][grothendieck1967], 16.3 and 16.7
-/

universe v u

namespace CategoryTheory

open Category Limits MonoidalCategory MonObj

variable {C : Type u} [Category.{v} C] [Abelian C] [MonoidalCategory C] [MonoidalPreadditive C]
  [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)]

section Descent

variable {N B : C} (s : N ⟶ B) (X : C)

instance epi_cokernelπ_whiskerRight : Epi (cokernel.π s ▷ X) :=
  inferInstanceAs (Epi ((tensorRight X).map (cokernel.π s)))

instance epi_whiskerLeft_cokernelπ : Epi (X ◁ cokernel.π s) :=
  inferInstanceAs (Epi ((tensorLeft X).map (cokernel.π s)))

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)] in
/-- `(B/N) ⊗ X` is the cokernel of `N ⊗ X ⟶ B ⊗ X`. -/
theorem exists_desc_whiskerRight {Y : C} (f : B ⊗ X ⟶ Y) (h : s ▷ X ≫ f = 0) :
    ∃ g : cokernel s ⊗ X ⟶ Y, cokernel.π s ▷ X ≫ g = f := by
  have hc := isColimitOfHasCokernelOfPreservesColimit (tensorRight X) s
  exact ⟨hc.desc (CokernelCofork.ofπ f h), hc.fac (CokernelCofork.ofπ f h) WalkingParallelPair.one⟩

omit [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
/-- `X ⊗ (B/N)` is the cokernel of `X ⊗ N ⟶ X ⊗ B`. -/
theorem exists_desc_whiskerLeft {Y : C} (f : X ⊗ B ⟶ Y) (h : X ◁ s ≫ f = 0) :
    ∃ g : X ⊗ cokernel s ⟶ Y, X ◁ cokernel.π s ≫ g = f := by
  have hc := isColimitOfHasCokernelOfPreservesColimit (tensorLeft X) s
  exact ⟨hc.desc (CokernelCofork.ofπ f h), hc.fac (CokernelCofork.ofπ f h) WalkingParallelPair.one⟩

end Descent

section Quotient

variable {N B : C} [MonObj B] (s : N ⟶ B)

/-- The multiplication of `B` descends to `B/N` when `N` is a two-sided ideal. -/
theorem exists_quotient_mul (hl : B ◁ s ≫ μ ≫ cokernel.π s = 0)
    (hr : s ▷ B ≫ μ ≫ cokernel.π s = 0) :
    ∃ m : cokernel s ⊗ cokernel s ⟶ cokernel s,
      (cokernel.π s ⊗ₘ cokernel.π s) ≫ m = μ ≫ cokernel.π s := by
  obtain ⟨g, hg⟩ := exists_desc_whiskerRight s B (μ ≫ cokernel.π s) hr
  have h0 : cokernel s ◁ s ≫ g = 0 := by
    rw [← cancel_epi (cokernel.π s ▷ N), ← whisker_exchange_assoc, hg, hl, comp_zero]
  obtain ⟨m, hm⟩ := exists_desc_whiskerLeft s (cokernel s) g h0
  exact ⟨m, by rw [tensorHom_def, assoc, hm, hg]⟩

/-- **The quotient of a monoid object by a two-sided ideal is a monoid object.** -/
noncomputable abbrev MonObj.quotient (hl : B ◁ s ≫ μ ≫ cokernel.π s = 0)
    (hr : s ▷ B ≫ μ ≫ cokernel.π s = 0) : MonObj (cokernel s) where
  one := η ≫ cokernel.π s
  mul := (exists_quotient_mul s hl hr).choose
  one_mul := by
    have h := (exists_quotient_mul s hl hr).choose_spec
    rw [← cancel_epi (𝟙_ C ◁ cokernel.π s), comp_whiskerRight, assoc,
      whisker_exchange_assoc, ← tensorHom_def'_assoc, h, one_mul_assoc, leftUnitor_naturality]
  mul_one := by
    have h := (exists_quotient_mul s hl hr).choose_spec
    rw [← cancel_epi (cokernel.π s ▷ 𝟙_ C), whiskerLeft_comp, assoc,
      ← whisker_exchange_assoc, ← tensorHom_def_assoc, h, mul_one_assoc, rightUnitor_naturality]
  mul_assoc := by
    have h := (exists_quotient_mul s hl hr).choose_spec
    set m := (exists_quotient_mul s hl hr).choose
    have e : Epi ((cokernel.π s ⊗ₘ cokernel.π s) ⊗ₘ cokernel.π s) := by
      rw [tensorHom_def, tensorHom_def, comp_whiskerRight]
      have : Epi ((cokernel s ◁ cokernel.π s) ▷ B) :=
        (tensorRight B).map_epi (cokernel s ◁ cokernel.π s)
      have : Epi ((cokernel.π s ▷ B) ▷ B) := (tensorRight B).map_epi (cokernel.π s ▷ B)
      infer_instance
    rw [← cancel_epi ((cokernel.π s ⊗ₘ cokernel.π s) ⊗ₘ cokernel.π s)]
    have h₁ : ((cokernel.π s ⊗ₘ cokernel.π s) ⊗ₘ cokernel.π s) ≫ m ▷ cokernel s ≫ m =
        μ ▷ B ≫ μ ≫ cokernel.π s := by
      calc _ = (μ ≫ cokernel.π s ⊗ₘ cokernel.π s) ≫ m := by
            rw [← tensorHom_id, tensorHom_comp_tensorHom_assoc, h, comp_id]
        _ = μ ▷ B ≫ (cokernel.π s ⊗ₘ cokernel.π s) ≫ m := by
            rw [← tensorHom_id, tensorHom_comp_tensorHom_assoc, id_comp]
        _ = _ := by rw [h]
    have h₂ : (cokernel.π s ⊗ₘ (cokernel.π s ⊗ₘ cokernel.π s)) ≫ cokernel s ◁ m ≫ m =
        B ◁ μ ≫ μ ≫ cokernel.π s := by
      calc _ = (cokernel.π s ⊗ₘ μ ≫ cokernel.π s) ≫ m := by
            rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, h, comp_id]
        _ = B ◁ μ ≫ (cokernel.π s ⊗ₘ cokernel.π s) ≫ m := by
            rw [← id_tensorHom, tensorHom_comp_tensorHom_assoc, id_comp]
        _ = _ := by rw [h]
    rw [h₁, associator_naturality_assoc, h₂, mul_assoc_assoc]

theorem isMonHom_cokernelπ (hl : B ◁ s ≫ μ ≫ cokernel.π s = 0)
    (hr : s ▷ B ≫ μ ≫ cokernel.π s = 0) :
    letI := MonObj.quotient s hl hr
    IsMonHom (cokernel.π s) :=
  letI := MonObj.quotient s hl hr
  { one_hom := rfl
    mul_hom := (exists_quotient_mul s hl hr).choose_spec.symm }

/-- A monoid map that kills `N` induces a monoid map on `B/N`. -/
theorem isMonHom_cokernelDesc (hl : B ◁ s ≫ μ ≫ cokernel.π s = 0)
    (hr : s ▷ B ≫ μ ≫ cokernel.π s = 0) {M : C} [MonObj M] (f : B ⟶ M) [IsMonHom f]
    (hf : s ≫ f = 0) :
    letI := MonObj.quotient s hl hr
    IsMonHom (cokernel.desc s f hf) :=
  letI := MonObj.quotient s hl hr
  haveI := isMonHom_cokernelπ s hl hr
  { one_hom := by
      change (η ≫ cokernel.π s) ≫ _ = _
      rw [assoc, cokernel.π_desc, IsMonHom.one_hom]
    mul_hom := by
      have : Epi (cokernel.π s ⊗ₘ cokernel.π s) := by rw [tensorHom_def]; infer_instance
      rw [← cancel_epi (cokernel.π s ⊗ₘ cokernel.π s), ← IsMonHom.mul_hom_assoc,
        cokernel.π_desc, tensorHom_comp_tensorHom_assoc, cokernel.π_desc, IsMonHom.mul_hom] }

end Quotient

section Square

variable {B M : C} [MonObj B] [MonObj M] (f : B ⟶ M) [IsMonHom f]

/-- `I ⊗ I ⟶ B`, `x ⊗ y ↦ x y`, for `I = ker f`. Its image is `I²`. -/
noncomputable def kerSq : kernel f ⊗ kernel f ⟶ B := (kernel.ι f ⊗ₘ kernel.ι f) ≫ μ

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
theorem kerSq_comp : kerSq f ≫ f = 0 := by
  rw [kerSq, assoc, IsMonHom.mul_hom, tensorHom_comp_tensorHom_assoc, kernel.condition,
    tensorHom_def, MonoidalPreadditive.zero_whiskerRight, zero_comp, zero_comp]

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
theorem kerSq_left : B ◁ kerSq f ≫ μ ≫ cokernel.π (kerSq f) = 0 := by
  let l : B ⊗ kernel f ⟶ kernel f := kernel.lift f (B ◁ kernel.ι f ≫ μ) (by
    rw [assoc, IsMonHom.mul_hom, ← id_tensorHom, tensorHom_comp_tensorHom_assoc,
      kernel.condition, tensorHom_def, MonoidalPreadditive.whiskerLeft_zero, comp_zero, zero_comp])
  have hl : l ≫ kernel.ι f = B ◁ kernel.ι f ≫ μ := kernel.lift_ι _ _ _
  have h : B ◁ kerSq f ≫ μ = (α_ _ _ _).inv ≫ l ▷ kernel f ≫ kerSq f := by
    rw [kerSq, ← tensorHom_id, tensorHom_comp_tensorHom_assoc, hl, id_comp,
      whiskerLeft_comp, assoc, ← cancel_epi (α_ B (kernel f) (kernel f)).hom,
      Iso.hom_inv_id_assoc, ← id_tensorHom, ← associator_naturality_assoc, ← mul_assoc,
      ← tensorHom_id, tensorHom_comp_tensorHom_assoc, id_tensorHom, comp_id]
  rw [← assoc, h, assoc, assoc, cokernel.condition, comp_zero, comp_zero]

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
theorem kerSq_right : kerSq f ▷ B ≫ μ ≫ cokernel.π (kerSq f) = 0 := by
  let r : kernel f ⊗ B ⟶ kernel f := kernel.lift f (kernel.ι f ▷ B ≫ μ) (by
    rw [assoc, IsMonHom.mul_hom, ← tensorHom_id, tensorHom_comp_tensorHom_assoc,
      kernel.condition, tensorHom_def, MonoidalPreadditive.zero_whiskerRight, zero_comp, zero_comp])
  have hr : r ≫ kernel.ι f = kernel.ι f ▷ B ≫ μ := kernel.lift_ι _ _ _
  have h : kerSq f ▷ B ≫ μ = (α_ _ _ _).hom ≫ kernel f ◁ r ≫ kerSq f := by
    rw [kerSq, ← id_tensorHom, tensorHom_comp_tensorHom_assoc, hr, id_comp,
      comp_whiskerRight, assoc, mul_assoc, ← tensorHom_id, associator_naturality_assoc,
      ← id_tensorHom, tensorHom_comp_tensorHom_assoc, tensorHom_id, comp_id]
  rw [← assoc, h, assoc, assoc, cokernel.condition, comp_zero, comp_zero]

end Square

section Jet

variable [BraidedCategory C] (A : C) [MonObj A] [IsCommMonObj A]

omit [Abelian C] [MonoidalPreadditive C] [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
/-- The multiplication of a commutative monoid object is a monoid map. -/
theorem isMonHom_mul : IsMonHom (μ[A]) where
  one_hom := by
    rw [tensorObj.one_def, assoc, tensorHom_def', assoc, one_mul, leftUnitor_naturality,
      Iso.inv_hom_id_assoc]
  mul_hom := by
    rw [tensorObj.mul_def, assoc, MonObj.mul_mul_mul_comm]

omit [Abelian C] [MonoidalPreadditive C] [IsCommMonObj A]
  [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
/-- `a ↦ a ⊗ 1` is a monoid map. -/
theorem isMonHom_inl : IsMonHom ((ρ_ A).inv ≫ A ◁ η[A]) where
  one_hom := by
    rw [tensorObj.one_def, tensorHom_def, unitors_inv_equal, rightUnitor_inv_naturality_assoc]
  mul_hom := by
    haveI : IsMonHom (ρ_ A).inv := inferInstance
    haveI : IsMonHom (η[A]) := ⟨by simp [MonObj.one], by simp [MonObj.mul, unitors_equal]⟩
    haveI : IsMonHom ((ρ_ A).inv ≫ A ◁ η[A]) := inferInstance
    exact IsMonHom.mul_hom _

/-- **The jet object** `J¹(A) = (A ⊗ A)/I²`, `I = ker μ`. -/
noncomputable def jetObj : C :=
  haveI := isMonHom_mul A
  cokernel (kerSq μ[A])

/-- The quotient map `A ⊗ A ⟶ J¹(A)`. -/
noncomputable def jetπ : A ⊗ A ⟶ jetObj A :=
  haveI := isMonHom_mul A
  cokernel.π (kerSq μ[A])

/-- `J¹(A)` is a monoid object. -/
noncomputable instance : MonObj (jetObj A) :=
  haveI := isMonHom_mul A
  MonObj.quotient (kerSq μ[A]) (kerSq_left _) (kerSq_right _)

instance : IsMonHom (jetπ A) :=
  haveI := isMonHom_mul A
  isMonHom_cokernelπ (kerSq μ[A]) (kerSq_left _) (kerSq_right _)

/-- The jet section `ℓ : A ⟶ J¹(A)`, `a ↦ [a ⊗ 1]`. -/
noncomputable def jetSection : A ⟶ jetObj A := ((ρ_ A).inv ≫ A ◁ η[A]) ≫ jetπ A

/-- The jet evaluation `j¹ : J¹(A) ⟶ A`, induced by `μ`. -/
noncomputable def jetEval : jetObj A ⟶ A :=
  haveI := isMonHom_mul A
  cokernel.desc (kerSq μ[A]) μ[A] (kerSq_comp _)

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
theorem jetπ_jetEval : jetπ A ≫ jetEval A = μ[A] := cokernel.π_desc _ _ _

instance : IsMonHom (jetSection A) :=
  haveI := isMonHom_inl A
  inferInstanceAs (IsMonHom (((ρ_ A).inv ≫ A ◁ η[A]) ≫ jetπ A))

instance : IsMonHom (jetEval A) :=
  haveI := isMonHom_mul A
  isMonHom_cokernelDesc (kerSq μ[A]) (kerSq_left _) (kerSq_right _) μ[A] (kerSq_comp _)

omit [∀ X : C, PreservesFiniteColimits (tensorLeft X)]
  [∀ X : C, PreservesFiniteColimits (tensorRight X)] in
/-- **`j¹ ∘ ℓ = id`.** -/
@[reassoc (attr := simp)]
theorem jetSection_jetEval : jetSection A ≫ jetEval A = 𝟙 A := by
  rw [jetSection, assoc, jetπ_jetEval, assoc, mul_one, Iso.inv_hom_id]

/-- **`A` is a direct summand of `J¹(A)`.** -/
noncomputable def jetRetract : Retract A (jetObj A) where
  i := jetSection A
  r := jetEval A

end Jet

end CategoryTheory
