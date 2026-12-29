import MathlibExt.CategoryTheory.Monoidal.SeparableAlgebra
import MathlibExt.Ribbon
import MathlibExt.RibbonVerlinde
import Mathlib.CategoryTheory.Monoidal.Mon_

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Connected commutative separable algebras see only trivial twists

Let `C` be a balanced category, linear over a commutative ring `K`. In a commutative algebra the product of two
elements does not change when one is moved once around the other. So a functional of the product sees a pair of
summands `X`, `Y` only when the product of their twists is `1` (`pairing_eq_zero_of_twist`).

`isIso_one`: let `A` be a commutative separable algebra on `1 ⊕ X_1 ⊕ ⋯ ⊕ X_n`, where `X_a` has the twist `t_a` and
`t_a t_b - 1` is invertible for all `a`, `b`. Then the unit `1 ⟶ A` is an isomorphism: no summand `X_a` is there.
For the projection `A ⟶ 1` is a morphism of algebras, and separability splits it as a morphism of modules.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §1 and §3
-/

set_option autoImplicit false

namespace MathlibExt.TwistedCommAlgebra

open CategoryTheory MonoidalCategory MonObj SeparableAlgebra

variable {C : Type*} [Category C] [MonoidalCategory C]

/-- Endomorphisms of the unit object commute. -/
theorem unit_comm (c d : 𝟙_ C ⟶ 𝟙_ C) : c ≫ d = d ≫ c := by
  have h := whisker_exchange d c
  have h1 : 𝟙_ C ◁ c = (λ_ _).hom ≫ c ≫ (λ_ _).inv := by rw [← leftUnitor_naturality_assoc]; simp
  have h2 : d ▷ 𝟙_ C = (λ_ _).hom ≫ d ≫ (λ_ _).inv := by
    rw [unitors_equal, unitors_inv_equal, ← rightUnitor_naturality_assoc, Iso.hom_inv_id, Category.comp_id]
  rw [h1, h2] at h
  simpa using h

section Augmentation

/-- Both ways to write `e ⊗ e`. -/
theorem whisker_unitor {A : C} (e : A ⟶ 𝟙_ C) : e ▷ A ≫ (λ_ A).hom ≫ e = A ◁ e ≫ (ρ_ A).hom ≫ e := by
  rw [← leftUnitor_naturality, ← rightUnitor_naturality, ← whisker_exchange_assoc, unitors_equal]

variable {A : C} [MonObj A] {e : A ⟶ 𝟙_ C} (he : η[A] ≫ e = 𝟙 _) (hm : μ[A] ≫ e = e ▷ A ≫ (λ_ A).hom ≫ e)

/-- The unit object as a module, through a morphism of algebras `A ⟶ 1`. -/
def trivialModule : Mod_ C A := ofAct (𝟙_ C) ((ρ_ A).hom ≫ e)
  (by rw [rightUnitor_naturality_assoc, he, Category.comp_id, unitors_equal])
  (by
    rw [rightUnitor_naturality_assoc, hm, whisker_unitor, MonoidalCategory.whiskerLeft_comp, Category.assoc,
      rightUnitor_tensor_hom_assoc])

include he hm in
/-- **An augmented separable algebra whose only elements are multiples of the unit is the unit object.** -/
theorem isIso_one_of_augmentation (hA : Separable A) (h1 : ∀ x : 𝟙_ C ⟶ A, x = (x ≫ e) ≫ η[A]) : IsIso η[A] := by
  obtain ⟨σ, s1, s2, s3⟩ := hA
  let N := trivialModule he hm
  let R := Mod_.regular A
  have a1 : act N = (ρ_ A).hom ≫ e := rfl
  have a2 : act R = μ[A] := rfl
  let z : 𝟙_ C ⟶ A := avg (M := N) (N := R) σ η[A]
  have h2 : act N ≫ z = A ◁ z ≫ μ[A] := avg_linear (M := N) (N := R) s2 s3 η[A]
  have h3 : z ≫ e = 𝟙 _ := by
    have h5 : z = (λ_ (𝟙_ C)).inv ≫ (η[A] ≫ σ) ▷ 𝟙_ C ≫ (α_ A A (𝟙_ C)).hom ≫
        A ◁ (((ρ_ A).hom ≫ e) ≫ η[A]) ≫ μ[A] := rfl
    have h6 : z = η[A] ≫ σ ≫ A ◁ e ≫ (ρ_ A).hom := by
      rw [h5, MonoidalCategory.whiskerLeft_comp, Category.assoc, MonObj.mul_one, MonoidalCategory.whiskerLeft_comp,
        Category.assoc, ← rightUnitor_tensor_hom_assoc, rightUnitor_naturality_assoc, ← unitors_equal]
      simp
    rw [h6]
    simp only [Category.assoc]
    rw [← whisker_unitor, ← hm, reassoc_of% s1, he]
  have h4 : z = η[A] := by rw [h1 z, h3, Category.id_comp]
  refine ⟨e, he, ?_⟩
  rw [h4, a1, MonObj.mul_one, Category.assoc] at h2
  rw [← cancel_epi (ρ_ A).hom, h2, Category.comp_id]

end Augmentation

section Twist

variable [BraidedCategory C] [BalancedCategory C] {K : Type*} [CommRing K] [Preadditive C] [Linear K C]
  [MonoidalPreadditive C] [MonoidalLinear K C]

/-- A functional of the product in a commutative algebra vanishes on `X ⊗ Y`, unless the twists of `X` and `Y`
cancel. -/
theorem pairing_eq_zero_of_twist {A X Y : C} [MonObj A] [IsCommMonObj A] (e : A ⟶ 𝟙_ C) {t s : K}
    (hX : BalancedCategory.twist X = t • 𝟙 X) (hY : BalancedCategory.twist Y = s • 𝟙 Y) (h : IsUnit (t * s - 1))
    (u : X ⟶ A) (v : Y ⟶ A) : (u ⊗ₘ v) ≫ μ[A] ≫ e = 0 := by
  have h1 : (β_ X Y).hom ≫ (v ⊗ₘ u) ≫ μ[A] ≫ e = (u ⊗ₘ v) ≫ μ[A] ≫ e := by
    rw [← BraidedCategory.braiding_naturality_assoc, IsCommMonObj.mul_comm_assoc]
  have h2 : (β_ Y X).hom ≫ (u ⊗ₘ v) ≫ μ[A] ≫ e = (v ⊗ₘ u) ≫ μ[A] ≫ e := by
    rw [← BraidedCategory.braiding_naturality_assoc, IsCommMonObj.mul_comm_assoc]
  have h3 := BalancedCategory.twist_naturality ((u ⊗ₘ v) ≫ μ[A] ≫ e)
  rw [BalancedCategory.twist_unit, Category.comp_id, BalancedCategory.twist_tensor, hX, hY] at h3
  have h4 : ((t • 𝟙 X) ⊗ₘ (s • 𝟙 Y) : X ⊗ Y ⟶ X ⊗ Y) = (t * s) • 𝟙 _ := by
    simp [tensorHom_def, smul_smul, mul_comm]
  rw [h4] at h3
  simp only [Linear.comp_smul, Linear.smul_comp, Category.comp_id, Category.assoc, h2, h1] at h3
  refine (h.smul_eq_zero).1 ?_
  rw [sub_smul, h3, one_smul, sub_self]

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
/-- There are no morphisms between the unit object and an object whose twist is a scalar `t` with `t - 1`
invertible. -/
theorem hom_unit_eq_zero {X : C} {t : K} (hX : BalancedCategory.twist X = t • 𝟙 X) (h : IsUnit (t - 1)) :
    (∀ f : 𝟙_ C ⟶ X, f = 0) ∧ ∀ f : X ⟶ 𝟙_ C, f = 0 := by
  constructor <;> intro f <;> refine (h.smul_eq_zero).1 ?_ <;>
    have h1 := BalancedCategory.twist_naturality f <;>
    rw [BalancedCategory.twist_unit, hX] at h1 <;>
    simp only [Category.id_comp, Category.comp_id, Linear.comp_smul, Linear.smul_comp] at h1
  · rw [sub_smul, ← h1, one_smul, sub_self]
  · rw [sub_smul, h1, one_smul, sub_self]

/-- **A commutative separable algebra has no summands with nontrivial twist.** Let `A` be a commutative separable
algebra whose identity is the sum of a morphism through the unit `1 ⟶ A` and of morphisms through objects `X a`.
Let the twist of `X a` be the scalar `t a`, where `t a * t b - 1` is invertible for all `a`, `b`. If no nonzero scalar
kills the unit of `A`, then the unit is an isomorphism. -/
theorem isIso_one {ι : Type*} [Fintype ι] {A : C} [MonObj A] [IsCommMonObj A] (hA : Separable A) {X : ι → C}
    {t : ι → K} (ht : ∀ a, BalancedCategory.twist (X a) = t a • 𝟙 (X a)) (hu : ∀ a b, IsUnit (t a * t b - 1))
    (hc : ∀ c d : 𝟙_ C ⟶ 𝟙_ C, c ≫ η[A] = d ≫ η[A] → c = d) (e : A ⟶ 𝟙_ C) (i : ∀ a, X a ⟶ A) (r : ∀ a, A ⟶ X a)
    (hid : e ≫ η[A] + ∑ a, r a ≫ i a = 𝟙 A) : IsIso η[A] := by
  have hz : ∀ a, (∀ f : 𝟙_ C ⟶ X a, f = 0) ∧ ∀ f : X a ⟶ 𝟙_ C, f = 0 := fun a =>
    hom_unit_eq_zero (ht a) (isUnit_of_mul_isUnit_left (y := t a + 1) (by
      rw [show (t a - 1) * (t a + 1) = t a * t a - 1 by ring]; exact hu a a))
  -- every element of `A` is a multiple of the unit
  have h1 : ∀ x : 𝟙_ C ⟶ A, x = (x ≫ e) ≫ η[A] := fun x => by
    conv_lhs => rw [← Category.comp_id x, ← hid, Preadditive.comp_add, Preadditive.comp_sum]
    rw [Finset.sum_eq_zero fun a _ => by rw [← Category.assoc, (hz a).1 (x ≫ r a), Limits.zero_comp], add_zero,
      Category.assoc]
  have he : η[A] ≫ e = 𝟙 _ := hc _ _ (by rw [← h1, Category.id_comp])
  have hie : ∀ a, i a ≫ e = 0 := fun a => (hz a).2 _
  -- two morphisms out of `A` agree when they agree on `1` and on every `X a`
  have hext : ∀ {Y : C} {f f' : A ⟶ Y}, η[A] ≫ f = η[A] ≫ f' → (∀ a, i a ≫ f = i a ≫ f') → f = f' :=
    fun {Y f f'} g1 g2 => by
      rw [← Category.id_comp f, ← Category.id_comp f', ← hid]
      simp only [Preadditive.add_comp, Preadditive.sum_comp, Category.assoc, g1, g2]
  have hextL : ∀ {Z Y : C} {f f' : A ⊗ Z ⟶ Y}, η[A] ▷ Z ≫ f = η[A] ▷ Z ≫ f' →
      (∀ a, i a ▷ Z ≫ f = i a ▷ Z ≫ f') → f = f' := fun {Z Y f f'} g1 g2 => by
    have h2 : 𝟙 (A ⊗ Z) = e ▷ Z ≫ η[A] ▷ Z + ∑ a, r a ▷ Z ≫ i a ▷ Z := by
      rw [← id_whiskerRight, ← hid]
      simp [sum_whiskerRight]
    rw [← Category.id_comp f, ← Category.id_comp f', h2]
    simp only [Preadditive.add_comp, Preadditive.sum_comp, Category.assoc, g1, g2]
  have hextR : ∀ {Z Y : C} {f f' : Z ⊗ A ⟶ Y}, Z ◁ η[A] ≫ f = Z ◁ η[A] ≫ f' →
      (∀ a, Z ◁ i a ≫ f = Z ◁ i a ≫ f') → f = f' := fun {Z Y f f'} g1 g2 => by
    have h2 : 𝟙 (Z ⊗ A) = Z ◁ e ≫ Z ◁ η[A] + ∑ a, Z ◁ r a ≫ Z ◁ i a := by
      rw [← MonoidalCategory.whiskerLeft_id, ← hid]
      simp [whiskerLeft_sum]
    rw [← Category.id_comp f, ← Category.id_comp f', h2]
    simp only [Preadditive.add_comp, Preadditive.sum_comp, Category.assoc, g1, g2]
  -- `e` is a morphism of algebras
  have hm : μ[A] ≫ e = e ▷ A ≫ (λ_ A).hom ≫ e := by
    refine hextL ?_ fun a => ?_
    · rw [MonObj.one_mul_assoc, ← comp_whiskerRight_assoc, he, id_whiskerRight, Category.id_comp]
    · rw [← comp_whiskerRight_assoc, hie, MonoidalPreadditive.zero_whiskerRight, Limits.zero_comp]
      refine hextR ?_ fun b => ?_
      · rw [whisker_exchange_assoc, MonObj.mul_one_assoc, rightUnitor_naturality_assoc, hie]
        simp
      · rw [← tensorHom_def'_assoc, pairing_eq_zero_of_twist e (ht a) (ht b) (hu a b)]
        simp
  exact isIso_one_of_augmentation he hm hA h1

/-- The same, when the unit object is a summand and the unit of `A` is not known: it is then a unit multiple of the
inclusion. -/
theorem isIso_one_of_summand {ι : Type*} [Fintype ι] {A : C} [MonObj A] [IsCommMonObj A] (hA : Separable A)
    {X : ι → C} {t : ι → K} (ht : ∀ a, BalancedCategory.twist (X a) = t a • 𝟙 (X a))
    (hu : ∀ a b, IsUnit (t a * t b - 1)) (i0 : 𝟙_ C ⟶ A) (r0 : A ⟶ 𝟙_ C) (i : ∀ a, X a ⟶ A) (r : ∀ a, A ⟶ X a)
    (h0 : i0 ≫ r0 = 𝟙 _) (hs : r0 ≫ i0 + ∑ a, r a ≫ i a = 𝟙 A) : IsIso η[A] := by
  have hz : ∀ a, (∀ f : 𝟙_ C ⟶ X a, f = 0) ∧ ∀ f : X a ⟶ 𝟙_ C, f = 0 := fun a =>
    hom_unit_eq_zero (ht a) (isUnit_of_mul_isUnit_left (y := t a + 1) (by
      rw [show (t a - 1) * (t a + 1) = t a * t a - 1 by ring]; exact hu a a))
  -- every element of `A` is a multiple of `i0`
  have h1 : ∀ x : 𝟙_ C ⟶ A, x = (x ≫ r0) ≫ i0 := fun x => by
    conv_lhs => rw [← Category.comp_id x, ← hs, Preadditive.comp_add, Preadditive.comp_sum]
    rw [Finset.sum_eq_zero fun a _ => by rw [← Category.assoc, (hz a).1 (x ≫ r a), Limits.zero_comp], add_zero,
      Category.assoc]
  let c := η[A] ≫ r0
  let d := (ρ_ (𝟙_ C)).inv ≫ (i0 ⊗ₘ i0) ≫ μ[A] ≫ r0
  have hc : η[A] = c ≫ i0 := h1 _
  have hcd : c ≫ d = 𝟙 _ := by
    have h2 : (λ_ (𝟙_ C)).inv ≫ (η[A] ⊗ₘ i0) ≫ μ[A] ≫ r0 = 𝟙 _ := by
      rw [tensorHom_def', Category.assoc, MonObj.one_mul_assoc, leftUnitor_naturality_assoc, Iso.inv_hom_id_assoc, h0]
    rw [← h2]
    conv_rhs => rw [hc]
    have h3 : (c ≫ i0) ⊗ₘ i0 = c ▷ 𝟙_ C ≫ (i0 ⊗ₘ i0) := by simp [tensorHom_def]
    rw [h3, unitors_inv_equal]
    simp only [Category.assoc, d]
    exact rightUnitor_inv_naturality_assoc c _
  refine isIso_one hA ht hu (fun x y h => ?_) (r0 ≫ d) i r ?_
  · have h2 := congrArg (· ≫ r0 ≫ d) h
    simp only [hc, Category.assoc, reassoc_of% h0, hcd, Category.comp_id] at h2
    exact h2
  · rw [← hs]
    congr 1
    rw [hc]
    simp only [Category.assoc]
    rw [← Category.assoc d, unit_comm d c, hcd, Category.id_comp]

/-- **The same, for a family of objects that dominates `A`**, of any size. Every morphism from a member outside `S`
goes through the unit of `A`; the members in `S` have twists as before. -/
theorem isIso_one_of_dominates {I : Type*} {V : I → C} {A : C} [MonObj A] [IsCommMonObj A] (hA : Separable A)
    (hX : 𝟙 A ∈ factoring V A) {S : Set I} {t : I → K}
    (hV : ∀ a ∉ S, ∀ g : V a ⟶ A, ∃ c : V a ⟶ 𝟙_ C, g = c ≫ η[A])
    (ht : ∀ a ∈ S, BalancedCategory.twist (V a) = t a • 𝟙 (V a)) (hu : ∀ a ∈ S, ∀ b ∈ S, IsUnit (t a * t b - 1))
    (hc : ∀ c d : 𝟙_ C ⟶ 𝟙_ C, c ≫ η[A] = d ≫ η[A] → c = d) : IsIso η[A] := by
  have key : ∀ x ∈ factoring V A, ∃ (J : Type) (_ : Fintype J) (a : J → S) (e : A ⟶ 𝟙_ C) (i : ∀ j, V (a j) ⟶ A)
      (r : ∀ j, A ⟶ V (a j)), e ≫ η[A] + ∑ j, r j ≫ i j = x := by
    intro x hx
    induction hx using AddSubgroup.closure_induction with
    | mem x hx =>
      obtain ⟨a, f, g, rfl⟩ := hx
      by_cases ha : a ∈ S
      · exact ⟨Unit, inferInstance, fun _ => ⟨a, ha⟩, 0, fun _ => g, fun _ => f, by simp⟩
      · obtain ⟨c, rfl⟩ := hV a ha g
        exact ⟨Empty, inferInstance, nofun, f ≫ c, nofun, nofun, by simp⟩
    | zero => exact ⟨Empty, inferInstance, nofun, 0, nofun, nofun, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨J, _, a, e, i, r, rfl⟩ := hx
      obtain ⟨J', _, a', e', i', r', rfl⟩ := hy
      refine ⟨J ⊕ J', inferInstance, Sum.elim a a', e + e', Sum.rec i i', Sum.rec r r', ?_⟩
      rw [Fintype.sum_sum_type, Preadditive.add_comp]
      exact add_add_add_comm _ _ _ _
    | neg x _ hx =>
      obtain ⟨J, _, a, e, i, r, rfl⟩ := hx
      exact ⟨J, inferInstance, a, -e, i, fun j => -r j, by simp [add_comm]⟩
  obtain ⟨J, _, a, e, i, r, h⟩ := key _ hX
  exact isIso_one hA (fun j => ht _ (a j).2) (fun j l => hu _ (a j).2 _ (a l).2) hc e i r h

end Twist

end MathlibExt.TwistedCommAlgebra
