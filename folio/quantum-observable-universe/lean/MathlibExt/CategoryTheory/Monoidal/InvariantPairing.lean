import MathlibExt.CategoryTheory.Monoidal.SeparableAlgebra
import Mathlib.CategoryTheory.Monoidal.Braided.Basic
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.CategoryTheory.Monoidal.Rigid.Basic

/-!
# Invariant pairings of modules over an algebra in a braided category

Let `A` be an algebra in a braided category and let `M`, `N` be `A`-modules. A pairing `p : M ⊗ N ⟶ 1` is
*invariant* when `p (a m, n) = p (m, a n)`, where `a` is moved past `m` by the braiding. A module `M` is self-dual
exactly when it has an invariant pairing with itself that identifies it with its dual.

Let `A = 1 ⊕ J` and let `M`, `N` be two modules on the same simple object `W`, with no morphisms between them.
Suppose `J ⊗ W ≅ W`, that the double braiding of `J` with `W` is trivial, and that the braiding of `W` with itself
acts on the channels `1` and `J` of `W ⊗ W` by `r` and `s r`, with `s = ±1`.

* `slide`: moving `J` from the first factor of the pairing to the second costs the sign `s`;
* `opposite`: `J` acts on `M` and on `N` by opposite multiples of one isomorphism;
* `invariant_same`, `invariant_other`: when `s = 1` every pairing of `M` with itself is invariant and no nonzero
  pairing of `M` with `N` is; when `s = -1` it is the other way round.

-- Ref: [kirillov-ostrik2002] https://arxiv.org/abs/math/0101219, §1
-/

set_option autoImplicit false

namespace MathlibExt.InvariantPairing

open CategoryTheory MonoidalCategory SeparableAlgebra MonObj

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]

/-- `p (a m, n) = p (m, a n)`, with `a` moved past `m` by the braiding. -/
def Invariant {A : C} [MonObj A] (M N : Mod_ C A) (p : M.X ⊗ N.X ⟶ 𝟙_ C) : Prop :=
  act M ▷ N.X ≫ p = (β_ A M.X).hom ▷ N.X ≫ (α_ M.X A N.X).hom ≫ M.X ◁ act N ≫ p

/-- `N` is dual to `M`: there is an invariant pairing of `M` with `N` that is perfect. -/
def IsDual {A : C} [MonObj A] (M N : Mod_ C A) : Prop :=
  ∃ E : ExactPairing N.X M.X, Invariant M N E.evaluation'

variable {K : Type*} [CommRing K] [Preadditive C] [Linear K C] [MonoidalPreadditive C] [MonoidalLinear K C]

omit [MonoidalPreadditive C] [MonoidalLinear K C] in
/-- **Moving `J` to the other factor.** -/
theorem slide {J W : C} (g : J ⊗ W ⟶ W) (ev : W ⊗ W ⟶ 𝟙_ C) {r t : K} {r' : K} (hr : r' * r = 1)
    (h0 : (β_ W W).hom ≫ ev = r • ev)
    (h1 : J ◁ (β_ W W).hom ≫ (α_ J W W).inv ≫ g ▷ W ≫ ev = t • (α_ J W W).inv ≫ g ▷ W ≫ ev)
    (hm : (β_ J W).hom ≫ (β_ W J).hom = 𝟙 _) :
    (β_ J W).hom ▷ W ≫ (α_ W J W).hom ≫ W ◁ g ≫ ev = (r' * t) • g ▷ W ≫ ev := by
  have e : ev = r' • (β_ W W).hom ≫ ev := by rw [h0, smul_smul, hr, one_smul]
  have h2 : W ◁ g ≫ (β_ W W).hom ≫ ev = (β_ W (J ⊗ W)).hom ≫ g ▷ W ≫ ev := by
    rw [← Category.assoc, BraidedCategory.braiding_naturality_right, Category.assoc]
  have h3 : (β_ W (J ⊗ W)).hom = (α_ W J W).inv ≫ (β_ W J).hom ▷ W ≫ (α_ J W W).hom ≫
      J ◁ (β_ W W).hom ≫ (α_ J W W).inv := BraidedCategory.braiding_tensor_right_hom W J W
  conv_lhs => rw [e]
  simp only [Linear.comp_smul]
  rw [h2, h3]
  simp only [Category.assoc]
  rw [Iso.hom_inv_id_assoc, ← comp_whiskerRight_assoc, hm, id_whiskerRight, Category.id_comp, h1]
  simp only [Linear.comp_smul]
  rw [Iso.hom_inv_id_assoc, smul_smul]

variable {A J W : C} [MonObj A] {u : J ⟶ A}

/-- `J` acts on `M`, transported to `W` by `e`, as `a` times the isomorphism `g`. -/
def Acts (u : J ⟶ A) (g : J ⊗ W ≅ W) (M : Mod_ C A) (e : M.X ≅ W) (a : K) : Prop :=
  u ▷ M.X ≫ act M = a • J ◁ e.hom ≫ g.hom ≫ e.inv

omit [BraidedCategory C] [MonoidalPreadditive C] [MonoidalLinear K C] in
theorem exists_acts (hW : Function.Bijective fun x : K => x • 𝟙 W) (g : J ⊗ W ≅ W) (M : Mod_ C A)
    (e : M.X ≅ W) : ∃ a : K, Acts u g M e a := by
  obtain ⟨a, ha⟩ := hW.2 (g.inv ≫ J ◁ e.inv ≫ u ▷ M.X ≫ act M ≫ e.hom)
  refine ⟨a, ?_⟩
  have h : u ▷ M.X ≫ act M = J ◁ e.hom ≫ g.hom ≫ (a • 𝟙 W) ≫ e.inv := by
    rw [show a • 𝟙 W = _ from ha]
    simp only [Category.assoc, Iso.hom_inv_id, Category.comp_id, Iso.hom_inv_id_assoc]
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, Iso.hom_inv_id, MonoidalCategory.whiskerLeft_id, Category.id_comp]
  rw [Acts, h, Linear.smul_comp, Category.id_comp, Linear.comp_smul, Linear.comp_smul]

section Sum

variable (hA : ∃ (s : A ⟶ 𝟙_ C) (q : A ⟶ J), s ≫ η[A] + q ≫ u = 𝟙 A)

include hA in
omit [BraidedCategory C] in
/-- Two morphisms out of `A ⊗ X` agree when they agree on `1` and on `J`. -/
theorem ext_sum {X Y : C} {f f' : A ⊗ X ⟶ Y} (h1 : η[A] ▷ X ≫ f = η[A] ▷ X ≫ f')
    (h2 : u ▷ X ≫ f = u ▷ X ≫ f') : f = f' := by
  obtain ⟨s, q, h⟩ := hA
  have key : ∀ f : A ⊗ X ⟶ Y, f = s ▷ X ≫ η[A] ▷ X ≫ f + q ▷ X ≫ u ▷ X ≫ f := fun f => by
    rw [← comp_whiskerRight_assoc, ← comp_whiskerRight_assoc, ← Preadditive.add_comp,
      ← MonoidalPreadditive.add_whiskerRight, h, id_whiskerRight, Category.id_comp]
  rw [key f, key f', h1, h2]

variable {g : J ⊗ W ≅ W} {M N : Mod_ C A} {e : M.X ≅ W} {e' : N.X ≅ W} {a a' : K}

include hA in
omit [BraidedCategory C] in
/-- The square of the scalar is fixed by the multiplication of `A`. -/
theorem acts_sq (hJ : ∀ f : J ⊗ J ⟶ J, f = 0) : ∃ t : J ⊗ J ⟶ 𝟙_ C, ∀ (M : Mod_ C A) (e : M.X ≅ W) (a : K),
    Acts u g M e a → (a * a) • J ◁ g.hom ≫ g.hom = (α_ J J W).inv ≫ t ▷ W ≫ (λ_ W).hom := by
  obtain ⟨s, q, h⟩ := hA
  refine ⟨(u ⊗ₘ u) ≫ μ[A] ≫ s, fun M e a hM => ?_⟩
  have h1 : (u ⊗ₘ u) ≫ μ[A] = ((u ⊗ₘ u) ≫ μ[A] ≫ s) ≫ η[A] := by
    conv_lhs => rw [← Category.comp_id μ[A], ← h, Preadditive.comp_add, Preadditive.comp_add]
    have := hJ ((u ⊗ₘ u) ≫ μ[A] ≫ q)
    simp only [Category.assoc] at this ⊢
    rw [show (u ⊗ₘ u) ≫ μ[A] ≫ q ≫ u = ((u ⊗ₘ u) ≫ μ[A] ≫ q) ≫ u by simp only [Category.assoc], this,
      Limits.zero_comp, add_zero]
  have h2 := congrArg (fun x => (u ⊗ₘ u) ▷ M.X ≫ x) (mul_act M)
  try dsimp only at h2
  rw [← comp_whiskerRight_assoc, h1, comp_whiskerRight_assoc, one_act] at h2
  have h3 : (u ⊗ₘ u) ▷ M.X ≫ (α_ A A M.X).hom ≫ A ◁ act M ≫ act M =
      (α_ J J M.X).hom ≫ J ◁ (u ▷ M.X ≫ act M) ≫ u ▷ M.X ≫ act M := by
    rw [← tensorHom_id, associator_naturality_assoc, tensorHom_id, tensorHom_def', Category.assoc,
      ← whisker_exchange_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc]
  rw [h3, hM] at h2
  have h4 := congrArg (fun x => (J ⊗ J) ◁ e.inv ≫ x ≫ e.hom) h2
  dsimp only at h4
  have h5 : (J ⊗ J) ◁ e.inv ≫ (((u ⊗ₘ u) ≫ μ[A] ≫ s) ▷ M.X ≫ (λ_ M.X).hom) ≫ e.hom =
      ((u ⊗ₘ u) ≫ μ[A] ≫ s) ▷ W ≫ (λ_ W).hom := by
    rw [Category.assoc, ← leftUnitor_naturality, whisker_exchange_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc,
      Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id, Category.id_comp]
  rw [h5] at h4
  rw [h4]
  simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, smul_smul,
    MonoidalCategory.whiskerLeft_comp, Category.assoc, Iso.inv_hom_id, Category.comp_id]
  congr 1
  rw [associator_naturality_right_assoc, Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc,
    ← MonoidalCategory.whiskerLeft_comp, Iso.inv_hom_id]
  simp

omit [BraidedCategory C] in
include hA in
theorem zero_of_acts (hW : Function.Bijective fun x : K => x • 𝟙 W) (hM : Acts u g M e a)
    (hN : Acts u g N e' a') (h0 : ∀ f : M ⟶ N, f = 0) {y : K} (hy : y * a = y * a') : y = 0 := by
  have h1 : act M ≫ (y • e.hom ≫ e'.inv) = A ◁ (y • e.hom ≫ e'.inv) ≫ act N := by
    refine ext_sum hA ?_ ?_
    · rw [← whisker_exchange_assoc, one_act, one_act_assoc, leftUnitor_naturality]
    · have h2 : u ▷ M.X ≫ A ◁ (y • e.hom ≫ e'.inv) ≫ act N = J ◁ (y • e.hom ≫ e'.inv) ≫ u ▷ N.X ≫ act N := by
        rw [← whisker_exchange_assoc]
      have h3 : u ▷ M.X ≫ act M ≫ (y • e.hom ≫ e'.inv) = (u ▷ M.X ≫ act M) ≫ (y • e.hom ≫ e'.inv) := by
        rw [Category.assoc]
      rw [h2, h3, hM, hN]
      simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, smul_smul,
        MonoidalCategory.whiskerLeft_comp, Category.assoc, Iso.inv_hom_id_assoc]
      rw [← MonoidalCategory.whiskerLeft_comp_assoc J e'.inv, Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id,
        Category.id_comp, hy, mul_comm y a']
  have h2 := congrArg (fun f => e.inv ≫ Mod_.Hom.hom f ≫ e'.hom) (h0 (homMk _ h1))
  simp only [homMk_hom, Linear.smul_comp, Linear.comp_smul, Category.assoc, Iso.inv_hom_id, Category.comp_id] at h2
  refine hW.1 ?_
  show y • 𝟙 W = (0 : K) • 𝟙 W
  rw [h2, zero_smul]
  show e.inv ≫ (0 : M.X ⟶ N.X) ≫ e'.hom = 0
  simp

omit [BraidedCategory C] in
include hA in
/-- **`J` acts on two different modules on `W` by opposite scalars.** -/
theorem opposite (hW : Function.Bijective fun x : K => x • 𝟙 W) (hJ : ∀ f : J ⊗ J ⟶ J, f = 0)
    (hM : Acts u g M e a) (hN : Acts u g N e' a') (h0 : ∀ f : M ⟶ N, f = 0) : a' = -a := by
  obtain ⟨t, ht⟩ := acts_sq (K := K) (g := g) hA hJ
  have h1 : (a * a) • 𝟙 W = (a' * a') • 𝟙 W := by
    have h2 := (ht M e a hM).trans (ht N e' a' hN).symm
    have h3 := congrArg (fun x => g.inv ≫ J ◁ g.inv ≫ x) h2
    simp only [Linear.comp_smul] at h3
    rwa [← MonoidalCategory.whiskerLeft_comp_assoc, Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id,
      Category.id_comp, Iso.inv_hom_id] at h3
  have h2 : a * a = a' * a' := hW.1 h1
  have := zero_of_acts hA hW hM hN h0 (y := a + a') (by linear_combination h2)
  linear_combination this

/-! ### Pairings -/

variable {ev : W ⊗ W ⟶ 𝟙_ C} {s : K}

include hA in
/-- The condition on a pairing, in scalars. -/
theorem invariant_iff (hs : (β_ J W).hom ▷ W ≫ (α_ W J W).hom ≫ W ◁ g.hom ≫ ev = s • g.hom ▷ W ≫ ev)
    (hev : ∀ y : K, y • ev = 0 → y = 0) (hM : Acts u g M e a) (hN : Acts u g N e' a') (y : K) :
    Invariant M N (y • (e.hom ⊗ₘ e'.hom) ≫ ev) ↔ y * a = y * a' * s := by
  have key : ∀ {f f' : (A ⊗ M.X) ⊗ N.X ⟶ 𝟙_ C}, η[A] ▷ M.X ▷ N.X ≫ f = η[A] ▷ M.X ▷ N.X ≫ f' →
      u ▷ M.X ▷ N.X ≫ f = u ▷ M.X ▷ N.X ≫ f' → f = f' := fun {f f'} h1 h2 => by
    rw [← cancel_epi (α_ A M.X N.X).inv]
    refine ext_sum hA ?_ ?_
    · rw [associator_inv_naturality_left_assoc, associator_inv_naturality_left_assoc, h1]
    · rw [associator_inv_naturality_left_assoc, associator_inv_naturality_left_assoc, h2]
  set p : M.X ⊗ N.X ⟶ 𝟙_ C := y • (e.hom ⊗ₘ e'.hom) ≫ ev with hp
  have hη : η[A] ▷ M.X ▷ N.X ≫ act M ▷ N.X ≫ p =
      η[A] ▷ M.X ▷ N.X ≫ (β_ A M.X).hom ▷ N.X ≫ (α_ M.X A N.X).hom ≫ M.X ◁ act N ≫ p := by
    rw [← comp_whiskerRight_assoc, one_act, ← comp_whiskerRight_assoc, BraidedCategory.braiding_naturality_left,
      comp_whiskerRight_assoc, associator_naturality_middle_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc,
      one_act]
    simp
  have hl : u ▷ M.X ▷ N.X ≫ act M ▷ N.X ≫ p =
      (y * a) • (J ◁ e.hom ⊗ₘ e'.hom) ≫ g.hom ▷ W ≫ ev := by
    rw [← comp_whiskerRight_assoc, hM, hp]
    simp only [MonoidalLinear.smul_whiskerRight, Linear.smul_comp, Linear.comp_smul, smul_smul, mul_comm]
    congr 1
    simp only [tensorHom_def, comp_whiskerRight, Category.assoc]
    rw [← comp_whiskerRight_assoc e.inv, Iso.inv_hom_id, id_whiskerRight, Category.id_comp, whisker_exchange_assoc]
  have hr : u ▷ M.X ▷ N.X ≫ (β_ A M.X).hom ▷ N.X ≫ (α_ M.X A N.X).hom ≫ M.X ◁ act N ≫ p =
      (y * a' * s) • (J ◁ e.hom ⊗ₘ e'.hom) ≫ g.hom ▷ W ≫ ev := by
    rw [← comp_whiskerRight_assoc, BraidedCategory.braiding_naturality_left, comp_whiskerRight_assoc,
      associator_naturality_middle_assoc, ← MonoidalCategory.whiskerLeft_comp_assoc, hN, hp, mul_smul (y * a') s,
      
      ← Linear.comp_smul _ _ _ (J ◁ e.hom ⊗ₘ e'.hom) s (g.hom ▷ W ≫ ev), ← hs]
    simp only [MonoidalLinear.whiskerLeft_smul, Linear.smul_comp, Linear.comp_smul, smul_smul, mul_comm]
    congr 1
    simp only [tensorHom_def', MonoidalCategory.whiskerLeft_comp, Category.assoc]
    rw [← MonoidalCategory.whiskerLeft_comp_assoc _ e'.inv e'.hom, Iso.inv_hom_id, MonoidalCategory.whiskerLeft_id,
      Category.id_comp, ← comp_whiskerRight_assoc (J ◁ e.hom), BraidedCategory.braiding_naturality_right,
      comp_whiskerRight_assoc, associator_naturality_left_assoc, ← whisker_exchange_assoc,
      whisker_exchange_assoc (β_ J M.X).hom e'.hom, associator_naturality_right_assoc]
  have hiff : Invariant M N p ↔ (y * a) • (J ◁ e.hom ⊗ₘ e'.hom) ≫ g.hom ▷ W ≫ ev =
      (y * a' * s) • (J ◁ e.hom ⊗ₘ e'.hom) ≫ g.hom ▷ W ≫ ev := by
    rw [← hl, ← hr]
    exact ⟨fun h => congrArg _ h, fun h => key hη h⟩
  rw [hiff]
  refine ⟨fun h => ?_, fun h => by rw [h]⟩
  rw [← sub_eq_zero, ← sub_smul, ← Linear.comp_smul, ← Linear.comp_smul] at h
  haveI : IsIso (J ◁ e.hom ⊗ₘ e'.hom) := inferInstance
  have h1 := (cancel_epi (J ◁ e.hom ⊗ₘ e'.hom)).1 (h.trans (Limits.comp_zero).symm)
  have h2 := (cancel_epi (g.hom ▷ W)).1 (h1.trans (Limits.comp_zero).symm)
  exact sub_eq_zero.1 (hev _ h2)

include hA in
/-- **Two modules on `W` with no morphisms between them, `s = 1`.** Every pairing of `M` with itself is invariant,
and no nonzero pairing of `M` with `N` is. -/
theorem self_dual (hW : Function.Bijective fun x : K => x • 𝟙 W) (hJ : ∀ f : J ⊗ J ⟶ J, f = 0)
    (hs : (β_ J W).hom ▷ W ≫ (α_ W J W).hom ≫ W ◁ g.hom ≫ ev = g.hom ▷ W ≫ ev)
    (hev : ∀ y : K, y • ev = 0 → y = 0) (hall : ∀ f : W ⊗ W ⟶ 𝟙_ C, ∃ y : K, f = y • ev)
    (hM : Acts u g M e a) (hN : Acts u g N e' a') (h0 : ∀ f : M ⟶ N, f = 0) :
    (∀ p, Invariant M M p) ∧ ∀ p, Invariant M N p → p = 0 := by
  have hs' := hs.trans (one_smul K _).symm
  have ha := opposite hA hW hJ hM hN h0
  refine ⟨fun p => ?_, fun p hp => ?_⟩
  · obtain ⟨y, hy⟩ := hall ((e.inv ⊗ₘ e.inv) ≫ p)
    rw [show p = y • (e.hom ⊗ₘ e.hom) ≫ ev by rw [← Linear.comp_smul, ← hy]; simp]
    exact (invariant_iff hA hs' hev hM hM y).2 (_root_.mul_one _).symm
  · obtain ⟨y, hy⟩ := hall ((e.inv ⊗ₘ e'.inv) ≫ p)
    have h : p = y • (e.hom ⊗ₘ e'.hom) ≫ ev := by rw [← Linear.comp_smul, ← hy]; simp
    rw [h] at hp ⊢
    have h1 := (invariant_iff hA hs' hev hM hN y).1 hp
    rw [zero_of_acts hA hW hM hN h0 (y := y) (by rw [h1, _root_.mul_one]), zero_smul]

include hA in
/-- **Two modules on `W` with no morphisms between them, `s = -1`.** Every pairing of `M` with `N` is invariant,
and no nonzero pairing of `M` with itself is. -/
theorem dual_pair (hW : Function.Bijective fun x : K => x • 𝟙 W) (hJ : ∀ f : J ⊗ J ⟶ J, f = 0)
    (hs : (β_ J W).hom ▷ W ≫ (α_ W J W).hom ≫ W ◁ g.hom ≫ ev = (-1 : K) • g.hom ▷ W ≫ ev)
    (hev : ∀ y : K, y • ev = 0 → y = 0) (hall : ∀ f : W ⊗ W ⟶ 𝟙_ C, ∃ y : K, f = y • ev)
    (hM : Acts u g M e a) (hN : Acts u g N e' a') (h0 : ∀ f : M ⟶ N, f = 0) :
    (∀ p, Invariant M N p) ∧ ∀ p, Invariant M M p → p = 0 := by
  have ha := opposite hA hW hJ hM hN h0
  refine ⟨fun p => ?_, fun p hp => ?_⟩
  · obtain ⟨y, hy⟩ := hall ((e.inv ⊗ₘ e'.inv) ≫ p)
    rw [show p = y • (e.hom ⊗ₘ e'.hom) ≫ ev by rw [← Linear.comp_smul, ← hy]; simp]
    exact (invariant_iff hA hs hev hM hN y).2 (by rw [ha]; ring)
  · obtain ⟨y, hy⟩ := hall ((e.inv ⊗ₘ e.inv) ≫ p)
    have h : p = y • (e.hom ⊗ₘ e.hom) ≫ ev := by rw [← Linear.comp_smul, ← hy]; simp
    rw [h] at hp ⊢
    have h1 := (invariant_iff hA hs hev hM hM y).1 hp
    rw [zero_of_acts hA hW hM hN h0 (y := y) (by rw [h1, ha]; ring), zero_smul]

end Sum

omit [Linear K C] [BraidedCategory C] [MonoidalLinear K C] in
/-- A perfect pairing is not zero, unless the object is. -/
theorem id_eq_zero {X Y : C} (E : ExactPairing X Y) (h : E.evaluation' = 0) : 𝟙 X = 0 := by
  have h1 := E.evaluation_coevaluation'
  rw [h, MonoidalPreadditive.whiskerLeft_zero, Limits.comp_zero, Limits.comp_zero] at h1
  rw [← cancel_epi (λ_ X).hom, ← cancel_mono (ρ_ X).inv]
  simpa using h1.symm

end MathlibExt.InvariantPairing
