/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.CategoryTheory.Quotient.Preadditive
import MathlibExt.PivotalTrace

/-!
# MathlibExt.NegligibleMorphisms — the ideal of negligible morphisms

A morphism `f : X ⟶ Y` of a preadditive pivotal category is **(right-)negligible** when
`tr_R(f ≫ g) = 0` for every `g : Y ⟶ X` (Barrett–Westbury, *Spherical categories*, §2–3;
EGNO §8.18; Etingof–Ostrik, *On semisimplification of tensor categories*, §2).  The quotient by
the negligible morphisms is the *semisimplification*; for Temperley–Lieb / Hecke categories at a
root of unity it is the modular quotient.  This file proves the categorical part of that story
over an arbitrary pivotal category, with `End (𝟙_ C)` as the scalar ring.

## Main statements

* `IsRightNegligible`, `IsLeftNegligible` — the definitions, through `qTrRight` / `qTrLeft`.
* `IsRightNegligible.zero/add/neg/sub`, `IsRightNegligible.comp_left/comp_right` (and the left
  versions) — **a two-sided ideal**: an additive subgroup of every hom-group, closed under
  composition with arbitrary morphisms on either side (cyclicity of the trace).
* `negligibleRel`, `negligibleRel_congruence`, `NegligibleQuotient` — the relation
  `f ~ g ↔ f - g negligible` is a Mathlib `Congruence`, compatible with addition, so
  `CategoryTheory.Quotient` gives a **preadditive quotient category** with an additive quotient
  functor; `negligibleQuotient_map_eq_zero_iff` — a morphism dies in the quotient iff it is
  negligible.
* `IsRightNegligible.qTrRight_eq_zero`, `IsRightNegligible.qTrRight_id_eq_zero` — a negligible
  endomorphism has trace `0`; an object whose identity is negligible has dimension `0`.
* `isRightNegligible_iso_comp_iff` — negligibility is invariant under composing with isomorphisms.
* `isRightNegligible_unit_iff` — a scalar `c : 𝟙 ⟶ 𝟙` is negligible iff `c = 0`; in particular
  (`not_isRightNegligible_id_unit`) `𝟙 (𝟙_ C)` is not negligible when `𝟙 ≠ 0` in `End (𝟙_ C)`:
  the ideal is proper.
* `IsTraceSpherical`, `isLeftNegligible_iff_isRightNegligible` — under the trace-level spherical
  condition `tr_L = tr_R` (an explicit `Prop`, *not* the dimension-level `SphericalCategory`),
  left- and right-negligible coincide.
* `rightPartialTrace`, `qTrRight_rightPartialTrace` — the partial trace over the right tensor
  factor and `tr_R = tr_R ∘ ptr_R`, hypothesis-free.
* `IsRightNegligible.whiskerRight` — **tensor ideal on the right**: `f` negligible ⇒ `f ▷ Z`
  negligible, in any pivotal category (no braiding, no sphericality).
* `IsRightNegligible.whiskerLeft_of_braided`, `IsRightNegligible.tensorHom_left/right_of_braided`
  — in a braided pivotal category `Z ◁ f` and `f ⊗ g` (either factor negligible) are negligible:
  the negligible morphisms form a **tensor ideal**.

## What Mathlib v4.24 lacks

Mathlib has no pivotal structure, no quantum trace and no negligible morphisms; it has
`CategoryTheory.Quotient` with `Congruence` and `Quotient.preadditive`, which are used here.  It has
no monoidal structure on a quotient by a tensor-ideal congruence, so the monoidal (and pivotal)
structure on `NegligibleQuotient C` is not constructed here; `IsRightNegligible.whiskerRight`
and `whiskerLeft_of_braided` are the inputs it needs.  Without a braiding, `Z ◁ f` would need the
partial trace over the *left* factor, which with `tr_R` sits in the outer loop; that requires a
left partial trace and the trace-level spherical identity, which are not formalised.

## References

* [barrett-westbury1999] J. W. Barrett, B. W. Westbury, *Spherical categories*, Adv. Math. 143
  (1999), §2–3.
* [egno2015] P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, AMS 2015, §4.7,
  §8.18.
* [etingof-ostrik2018] P. Etingof, V. Ostrik, *On semisimplification of tensor categories*
  (2018), §2.
* [turaev1994] V. G. Turaev, *Quantum invariants of knots and 3-manifolds*, de Gruyter 1994, Ch. I.
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory

universe v u

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
  [PivotalCategory C]

open PivotalCategory

/-! ### The partial trace over the right tensor factor -/

/-- **The right partial trace** over `Z` of `h : X ⊗ Z ⟶ Y ⊗ Z`: close the `Z` strand on the
right with the coevaluation and the transported evaluation `pivEv Z`. -/
noncomputable def rightPartialTrace {X Y : C} (Z : C) (h : X ⊗ Z ⟶ Y ⊗ Z) : X ⟶ Y :=
  (ρ_ X).inv ≫ X ◁ η_ Z (HasRightDual.rightDual Z) ≫ (α_ X Z (HasRightDual.rightDual Z)).inv
    ≫ h ▷ (HasRightDual.rightDual Z) ≫ (α_ Y Z (HasRightDual.rightDual Z)).hom
    ≫ Y ◁ pivEv Z ≫ (ρ_ Y).hom

/-- A morphism of the left tensor factor leaves the partial trace on the input side. -/
theorem rightPartialTrace_whiskerRight_comp {W X Y : C} (Z : C) (f : W ⟶ X)
    (h : X ⊗ Z ⟶ Y ⊗ Z) :
    rightPartialTrace Z ((f ▷ Z) ≫ h) = f ≫ rightPartialTrace Z h := by
  unfold rightPartialTrace
  rw [comp_whiskerRight]
  calc _ = (ρ_ W).inv ≫ (W ◁ η_ Z (HasRightDual.rightDual Z) ≫ f ▷ _) ≫
        (α_ X Z (HasRightDual.rightDual Z)).inv ≫ h ▷ (HasRightDual.rightDual Z)
        ≫ (α_ Y Z (HasRightDual.rightDual Z)).hom ≫ Y ◁ pivEv Z ≫ (ρ_ Y).hom := by monoidal
    _ = _ := by rw [whisker_exchange]; monoidal

/-- **The trace factors through the partial trace**: `tr_R(h) = tr_R(ptr_R^Z h)` for
`h : X ⊗ Z ⟶ X ⊗ Z`.  Hypothesis-free: the `Z` loop is the inner loop of the right trace on
`X ⊗ Z` (`pivEv_tensor`). -/
theorem qTrRight_rightPartialTrace {X Z : C} (h : X ⊗ Z ⟶ X ⊗ Z) :
    qTrRight h = qTrRight (rightPartialTrace Z h) := by
  have hco := coev_comp_rightDualIso (HasRightDual.exact (X := X ⊗ Z))
    (tensorExactPairing X (HasRightDual.rightDual X) Z (HasRightDual.rightDual Z))
  have hc : @ExactPairing.coevaluation C _ _ _ _
      (tensorExactPairing X (HasRightDual.rightDual X) Z (HasRightDual.rightDual Z))
      = η_ X (HasRightDual.rightDual X) ⊗≫ X ◁ η_ Z (HasRightDual.rightDual Z)
          ▷ (HasRightDual.rightDual X) ⊗≫ 𝟙 _ := rfl
  rw [hc] at hco
  rw [qTrRight_eq_pivEv, pivEv_tensor, ← whisker_exchange_assoc]
  simp only [tensorRightDualIso]
  rw [reassoc_of% hco, qTrRight_eq_pivEv]
  unfold rightPartialTrace
  monoidal

/-! ### Negligible morphisms -/

/-- `f : X ⟶ Y` is **right-negligible** when `tr_R(f ≫ g) = 0` for every `g : Y ⟶ X`. -/
def IsRightNegligible [Preadditive C] {X Y : C} (f : X ⟶ Y) : Prop :=
  ∀ g : Y ⟶ X, qTrRight (f ≫ g) = 0

/-- `f : X ⟶ Y` is **left-negligible** when `tr_L(f ≫ g) = 0` for every `g : Y ⟶ X`. -/
def IsLeftNegligible [Preadditive C] {X Y : C} (f : X ⟶ Y) : Prop :=
  ∀ g : Y ⟶ X, qTrLeft (f ≫ g) = 0

/-- **The trace-level spherical condition** `tr_L f = tr_R f` for every endomorphism.  An explicit
`Prop`, stronger than the dimension-level `SphericalCategory` (which compares `tr(𝟙)` only). -/
def IsTraceSpherical (C : Type u) [Category.{v} C] [MonoidalCategory C] [RightRigidCategory C]
    [PivotalCategory C] : Prop :=
  ∀ {X : C} (f : X ⟶ X), qTrLeft f = qTrRight f

section Preadditive

variable [Preadditive C] [MonoidalPreadditive C]

omit [MonoidalPreadditive C] in
/-- Negligibility can be tested with the test morphism on either side (cyclicity). -/
theorem isRightNegligible_iff_comp_left {X Y : C} (f : X ⟶ Y) :
    IsRightNegligible f ↔ ∀ g : Y ⟶ X, qTrRight (g ≫ f) = 0 := by
  simp only [IsRightNegligible, qTrRight_comp_comm f]

omit [MonoidalPreadditive C] in
/-- Negligibility can be tested with the test morphism on either side (cyclicity). -/
theorem isLeftNegligible_iff_comp_left {X Y : C} (f : X ⟶ Y) :
    IsLeftNegligible f ↔ ∀ g : Y ⟶ X, qTrLeft (g ≫ f) = 0 := by
  simp only [IsLeftNegligible, qTrLeft_comp_comm f]

namespace IsRightNegligible

theorem zero (X Y : C) : IsRightNegligible (0 : X ⟶ Y) := fun g => by
  rw [Limits.zero_comp, qTrRight_zero]

theorem add {X Y : C} {f f' : X ⟶ Y} (hf : IsRightNegligible f) (hf' : IsRightNegligible f') :
    IsRightNegligible (f + f') := fun g => by
  rw [Preadditive.add_comp, qTrRight_add, hf g, hf' g, add_zero]

theorem neg {X Y : C} {f : X ⟶ Y} (hf : IsRightNegligible f) : IsRightNegligible (-f) :=
  fun g => by rw [Preadditive.neg_comp, qTrRight_neg, hf g, neg_zero]

theorem sub {X Y : C} {f f' : X ⟶ Y} (hf : IsRightNegligible f) (hf' : IsRightNegligible f') :
    IsRightNegligible (f - f') := by
  rw [sub_eq_add_neg]; exact hf.add hf'.neg

omit [MonoidalPreadditive C] in
/-- **Ideal, precomposition**: `f` negligible ⇒ `h ≫ f` negligible. -/
theorem comp_left {W X Y : C} (h : W ⟶ X) {f : X ⟶ Y} (hf : IsRightNegligible f) :
    IsRightNegligible (h ≫ f) := fun g => by
  rw [Category.assoc, qTrRight_comp_comm, Category.assoc]; exact hf _

omit [MonoidalPreadditive C] in
/-- **Ideal, postcomposition**: `f` negligible ⇒ `f ≫ k` negligible. -/
theorem comp_right {X Y Z : C} {f : X ⟶ Y} (hf : IsRightNegligible f) (k : Y ⟶ Z) :
    IsRightNegligible (f ≫ k) := fun g => by
  rw [Category.assoc]; exact hf _

omit [MonoidalPreadditive C] in
/-- A negligible endomorphism has trace zero. -/
theorem qTrRight_eq_zero {X : C} {f : X ⟶ X} (hf : IsRightNegligible f) : qTrRight f = 0 := by
  simpa using hf (𝟙 X)

omit [MonoidalPreadditive C] in
/-- An object whose identity is negligible has right dimension zero. -/
theorem qTrRight_id_eq_zero {X : C} (hX : IsRightNegligible (𝟙 X)) : qTrRight (𝟙 X) = 0 :=
  hX.qTrRight_eq_zero

end IsRightNegligible

namespace IsLeftNegligible

theorem zero (X Y : C) : IsLeftNegligible (0 : X ⟶ Y) := fun g => by
  rw [Limits.zero_comp, qTrLeft_zero]

theorem add {X Y : C} {f f' : X ⟶ Y} (hf : IsLeftNegligible f) (hf' : IsLeftNegligible f') :
    IsLeftNegligible (f + f') := fun g => by
  rw [Preadditive.add_comp, qTrLeft_add, hf g, hf' g, add_zero]

theorem neg {X Y : C} {f : X ⟶ Y} (hf : IsLeftNegligible f) : IsLeftNegligible (-f) :=
  fun g => by rw [Preadditive.neg_comp, qTrLeft_neg, hf g, neg_zero]

theorem sub {X Y : C} {f f' : X ⟶ Y} (hf : IsLeftNegligible f) (hf' : IsLeftNegligible f') :
    IsLeftNegligible (f - f') := by
  rw [sub_eq_add_neg]; exact hf.add hf'.neg

omit [MonoidalPreadditive C] in
theorem comp_left {W X Y : C} (h : W ⟶ X) {f : X ⟶ Y} (hf : IsLeftNegligible f) :
    IsLeftNegligible (h ≫ f) := fun g => by
  rw [Category.assoc, qTrLeft_comp_comm, Category.assoc]; exact hf _

omit [MonoidalPreadditive C] in
theorem comp_right {X Y Z : C} {f : X ⟶ Y} (hf : IsLeftNegligible f) (k : Y ⟶ Z) :
    IsLeftNegligible (f ≫ k) := fun g => by
  rw [Category.assoc]; exact hf _

omit [MonoidalPreadditive C] in
theorem qTrLeft_eq_zero {X : C} {f : X ⟶ X} (hf : IsLeftNegligible f) : qTrLeft f = 0 := by
  simpa using hf (𝟙 X)

end IsLeftNegligible

omit [MonoidalPreadditive C] in
/-- **Invariance under isomorphisms**: `f` is negligible iff `e.hom ≫ f ≫ e'.hom` is. -/
theorem isRightNegligible_iso_comp_iff {X X' Y Y' : C} (e : X' ≅ X) (e' : Y ≅ Y') (f : X ⟶ Y) :
    IsRightNegligible (e.hom ≫ f ≫ e'.hom) ↔ IsRightNegligible f := by
  refine ⟨fun h => ?_, fun h => (h.comp_right _).comp_left _⟩
  have := (h.comp_right e'.inv).comp_left e.inv
  simpa using this

/-- **A scalar is negligible iff it is zero.** -/
theorem isRightNegligible_unit_iff (c : 𝟙_ C ⟶ 𝟙_ C) : IsRightNegligible c ↔ c = 0 := by
  refine ⟨fun h => ?_, fun h => h ▸ IsRightNegligible.zero _ _⟩
  have := h.qTrRight_eq_zero
  rwa [qTrRight_unit] at this

/-- **The ideal is proper**: when `𝟙 ≠ 0` in `End (𝟙_ C)`, the identity of the unit object is not
negligible. -/
theorem not_isRightNegligible_id_unit (h : (𝟙 (𝟙_ C)) ≠ 0) : ¬ IsRightNegligible (𝟙 (𝟙_ C)) :=
  fun hn => h ((isRightNegligible_unit_iff _).1 hn)

omit [MonoidalPreadditive C] in
/-- **Left and right negligibility coincide** under the trace-level spherical condition. -/
theorem isLeftNegligible_iff_isRightNegligible (hs : IsTraceSpherical C) {X Y : C} (f : X ⟶ Y) :
    IsLeftNegligible f ↔ IsRightNegligible f :=
  forall_congr' fun g => by rw [hs]

/-! ### The tensor ideal -/

omit [MonoidalPreadditive C] in
/-- **Tensor ideal, right whiskering**: `f` negligible ⇒ `f ▷ Z` negligible.  No braiding and no
sphericality: the partial trace over `Z` pulls `f` out (`rightPartialTrace_whiskerRight_comp`). -/
theorem IsRightNegligible.whiskerRight {X Y : C} {f : X ⟶ Y} (hf : IsRightNegligible f) (Z : C) :
    IsRightNegligible (f ▷ Z) := fun g => by
  rw [qTrRight_rightPartialTrace, rightPartialTrace_whiskerRight_comp]; exact hf _

omit [MonoidalPreadditive C] in
/-- **Tensor ideal, left whiskering, in a braided category**: `Z ◁ f` is the conjugate of `f ▷ Z`
by braidings.  No compatibility of the braiding with the pivotal structure is needed. -/
theorem IsRightNegligible.whiskerLeft_of_braided [BraidedCategory C] {X Y : C} {f : X ⟶ Y}
    (hf : IsRightNegligible f) (Z : C) : IsRightNegligible (Z ◁ f) := by
  have h : Z ◁ f = (β_ Z X).hom ≫ (f ▷ Z) ≫ (β_ Z Y).inv := by
    rw [← BraidedCategory.braiding_naturality_right_assoc, Iso.hom_inv_id, Category.comp_id]
  rw [h]; exact ((hf.whiskerRight Z).comp_right _).comp_left _

omit [MonoidalPreadditive C] in
/-- **Tensor ideal**: `f ⊗ g` is negligible when `f` is (braided). -/
theorem IsRightNegligible.tensorHom_left_of_braided [BraidedCategory C] {X Y X' Y' : C}
    {f : X ⟶ Y} (hf : IsRightNegligible f) (g : X' ⟶ Y') : IsRightNegligible (f ⊗ₘ g) := by
  rw [tensorHom_def]; exact (hf.whiskerRight _).comp_right _

omit [MonoidalPreadditive C] in
/-- **Tensor ideal**: `f ⊗ g` is negligible when `g` is (braided). -/
theorem IsRightNegligible.tensorHom_right_of_braided [BraidedCategory C] {X Y X' Y' : C}
    (f : X ⟶ Y) {g : X' ⟶ Y'} (hg : IsRightNegligible g) : IsRightNegligible (f ⊗ₘ g) := by
  rw [tensorHom_def]; exact (hg.whiskerLeft_of_braided _).comp_left _

/-! ### The quotient category -/

variable (C) in
/-- **The negligible congruence**: `f ~ g` iff `f - g` is right-negligible. -/
def negligibleRel : HomRel C := fun _ _ f g => IsRightNegligible (f - g)

instance negligibleRel_congruence : Congruence (negligibleRel C) where
  equivalence :=
    { refl := fun f => by simpa [negligibleRel] using IsRightNegligible.zero _ _
      symm := fun {f g} h => by
        have := h.neg
        rwa [neg_sub] at this
      trans := fun {f g k} h h' => by
        have := h.add h'
        rwa [sub_add_sub_cancel] at this }
  comp_left := by
    intro _ _ _ f _ _ h
    show IsRightNegligible (f ≫ _ - f ≫ _)
    rw [← Preadditive.comp_sub]; exact h.comp_left f
  comp_right := by
    intro _ _ _ _ _ g h
    show IsRightNegligible (_ ≫ g - _ ≫ g)
    rw [← Preadditive.sub_comp]; exact h.comp_right g

/-- The negligible congruence is compatible with addition. -/
theorem negligibleRel_add ⦃X Y : C⦄ (f₁ f₂ g₁ g₂ : X ⟶ Y) (hf : negligibleRel C f₁ f₂)
    (hg : negligibleRel C g₁ g₂) : negligibleRel C (f₁ + g₁) (f₂ + g₂) := by
  show IsRightNegligible _
  rw [add_sub_add_comm]; exact IsRightNegligible.add hf hg

variable (C) in
/-- **The quotient by the negligible morphisms** (the semisimplification, before idempotent
completion / when the category is already Karoubian). -/
abbrev NegligibleQuotient := CategoryTheory.Quotient (negligibleRel C)

/-- The quotient by the negligible morphisms is preadditive. -/
noncomputable instance negligibleQuotientPreadditive : Preadditive (NegligibleQuotient C) :=
  Quotient.preadditive _ negligibleRel_add

/-- The quotient functor is additive. -/
instance negligibleQuotient_functor_additive :
    (Quotient.functor (negligibleRel C)).Additive :=
  Quotient.functor_additive _ negligibleRel_add

/-- **A morphism dies in the quotient iff it is negligible.** -/
theorem negligibleQuotient_map_eq_zero_iff {X Y : C} (f : X ⟶ Y) :
    (Quotient.functor (negligibleRel C)).map f = 0 ↔ IsRightNegligible f := by
  rw [← (Quotient.functor (negligibleRel C)).map_zero, Quotient.functor_map_eq_iff]
  show IsRightNegligible (f - 0) ↔ _
  rw [sub_zero]

end Preadditive

end MathlibExt
