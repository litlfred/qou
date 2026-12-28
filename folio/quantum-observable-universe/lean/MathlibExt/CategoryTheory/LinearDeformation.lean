/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.CategoryTheory.Linear.LinearFunctor
import Mathlib.RingTheory.AdicCompletion.Basic

/-!
# A linear functor that is an equivalence modulo `t` is an equivalence

`R` is a commutative ring and `t` is an element of `R`, for example `t = q - 1`. Let `F` be a linear
functor between `R`-linear categories whose modules of morphisms are complete and separated for the
powers of `t`, and without `t`-torsion in the target. If `F` is an equivalence modulo `t`, then it
is an equivalence (`isEquivalence_of_equivMod`). So a formal family of functors is an equivalence as
soon as its value at `t = 0` is one.

`EquivMod t F` says, without quotient categories, that `F` is an equivalence modulo `t`.
-/

set_option autoImplicit false

universe v₁ v₂ u₁ u₂ w

open CategoryTheory

namespace MathlibExt.LinearDeformation

section Modules

variable {R : Type w} [CommRing R] {t : R} {M N : Type*} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N]

theorem mem_iff (n : ℕ) (x : M) :
    x ∈ (Ideal.span {t} ^ n • ⊤ : Submodule R M) ↔ ∃ z, x = t ^ n • z := by
  rw [Ideal.span_singleton_pow, Submodule.ideal_span_singleton_smul,
    Submodule.mem_smul_pointwise_iff_exists]
  exact ⟨fun ⟨z, _, h⟩ => ⟨z, h.symm⟩, fun ⟨z, h⟩ => ⟨z, trivial, h.symm⟩⟩

/-- An element that is divisible by every power of `t` is zero. -/
theorem eq_zero_of_forall_dvd [IsHausdorff (Ideal.span {t}) M] {x : M}
    (h : ∀ n : ℕ, ∃ z, x = t ^ n • z) : x = 0 :=
  IsHausdorff.haus (I := Ideal.span {t}) ‹_› x fun n => by
    rw [SModEq.sub_mem, sub_zero]; exact (mem_iff n x).2 (h n)

/-- A map from a complete module to a separated one that is surjective modulo `t` is surjective. -/
theorem surjective_of_mod [IsPrecomplete (Ideal.span {t}) M] [IsHausdorff (Ideal.span {t}) N]
    (φ : M →ₗ[R] N) (h : ∀ n : N, ∃ (m : M) (n' : N), n = φ m + t • n') (n : N) :
    ∃ m, φ m = n := by
  choose μ ν hμ using h
  let r : ℕ → N := fun k => ν^[k] n
  have hr : ∀ k, r (k + 1) = ν (r k) := fun k => Function.iterate_succ_apply' ν k n
  let s : ℕ → M := fun k => ∑ i ∈ Finset.range k, t ^ i • μ (r i)
  have hs : ∀ k, n = φ (s k) + t ^ k • r k := by
    intro k
    induction k with
    | zero => simp [s, r]
    | succ k ih =>
      have h1 : s (k + 1) = s k + t ^ k • μ (r k) := Finset.sum_range_succ _ _
      rw [h1, map_add, map_smul, hr, pow_succ, mul_smul, add_assoc, ← smul_add, ← hμ]
      exact ih
  have hc : ∀ k l, ∃ z, s (k + l) = s k + t ^ k • z := by
    intro k l
    induction l with
    | zero => exact ⟨0, by simp⟩
    | succ l ih =>
      obtain ⟨z, hz⟩ := ih
      refine ⟨z + t ^ l • μ (r (k + l)), ?_⟩
      have h1 : s (k + l + 1) = s (k + l) + t ^ (k + l) • μ (r (k + l)) :=
        Finset.sum_range_succ _ _
      rw [← add_assoc, h1, hz, smul_add, smul_smul, ← pow_add, add_assoc]
  obtain ⟨L, hL⟩ := IsPrecomplete.prec (I := Ideal.span {t}) ‹_› (f := s) (by
    intro k l hkl
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkl
    obtain ⟨z, hz⟩ := hc k d
    rw [SModEq.sub_mem, mem_iff]
    exact ⟨-z, by rw [hz, smul_neg]; abel⟩)
  refine ⟨L, (sub_eq_zero.1 (eq_zero_of_forall_dvd (t := t) fun k => ?_)).symm⟩
  obtain ⟨z, hz⟩ := (mem_iff k _).1 ((SModEq.sub_mem).1 (hL k))
  refine ⟨φ z + r k, ?_⟩
  rw [smul_add, ← map_smul, ← hz, map_sub]
  conv_lhs => rw [hs k]
  abel

/-- A map from a separated module to one without `t`-torsion that is injective modulo `t` is
injective. -/
theorem injective_of_mod [IsHausdorff (Ideal.span {t}) M] (φ : M →ₗ[R] N)
    (ht : ∀ n : N, t • n = 0 → n = 0) (h : ∀ (m : M) (n : N), φ m = t • n → ∃ m', m = t • m')
    {m : M} (hm : φ m = 0) : m = 0 := by
  refine eq_zero_of_forall_dvd (t := t) fun n => ?_
  have key : ∃ z, m = t ^ n • z ∧ φ z = 0 := by
    induction n with
    | zero => exact ⟨m, by simp, hm⟩
    | succ n ih =>
      obtain ⟨z, hz, h0⟩ := ih
      obtain ⟨z', rfl⟩ := h z 0 (by rw [h0, smul_zero])
      exact ⟨z', by rw [hz, smul_smul, pow_succ], ht _ (by rw [← map_smul, h0])⟩
  obtain ⟨z, hz, -⟩ := key
  exact ⟨z, hz⟩

end Modules

variable {R : Type w} [CommRing R] (t : R) {C : Type u₁} [Category.{v₁} C] [Preadditive C]
  [Linear R C] {D : Type u₂} [Category.{v₂} D] [Preadditive D] [Linear R D]

/-- The functor `F` is an equivalence modulo `t`: on morphisms it is bijective modulo `t`, and every
object `d` is isomorphic modulo `t` to an object `F c`. -/
structure EquivMod (F : C ⥤ D) : Prop where
  /-- Surjective on morphisms modulo `t`. -/
  full : ∀ {X Y : C} (g : F.obj X ⟶ F.obj Y), ∃ (f : X ⟶ Y) (g' : F.obj X ⟶ F.obj Y),
    g = F.map f + t • g'
  /-- Injective on morphisms modulo `t`. -/
  faithful : ∀ {X Y : C} (f : X ⟶ Y) (g : F.obj X ⟶ F.obj Y), F.map f = t • g → ∃ f', f = t • f'
  /-- Essentially surjective modulo `t`. -/
  essSurj : ∀ d : D, ∃ (c : C) (u : F.obj c ⟶ d) (v : d ⟶ F.obj c)
    (a : F.obj c ⟶ F.obj c) (b : d ⟶ d), u ≫ v = 𝟙 _ + t • a ∧ v ≫ u = 𝟙 _ + t • b

/-- An equivalence is an equivalence modulo `t`. -/
theorem equivMod_of_isEquivalence (F : C ⥤ D) [F.Additive] [F.Linear R] [F.IsEquivalence] :
    EquivMod t F where
  full g := ⟨F.preimage g, 0, by simp⟩
  faithful f g h := ⟨F.preimage g, F.map_injective (by simp [h, F.map_smul])⟩
  essSurj d := ⟨F.objPreimage d, (F.objObjPreimageIso d).hom, (F.objObjPreimageIso d).inv, 0, 0,
    by simp, by simp⟩

/-- An endomorphism `1 + t b` is invertible if the module of endomorphisms is complete. -/
theorem isIso_one_add {X : D} [IsAdicComplete (Ideal.span {t}) (X ⟶ X)] (b : X ⟶ X) :
    IsIso (𝟙 X + t • b) := by
  obtain ⟨r, hr⟩ := surjective_of_mod (t := t) (Linear.leftComp R X (𝟙 X + t • b))
    (fun n => ⟨n, -(b ≫ n), by simp⟩) (𝟙 X)
  obtain ⟨l, hl⟩ := surjective_of_mod (t := t) (Linear.rightComp R X (𝟙 X + t • b))
    (fun n => ⟨n, -(n ≫ b), by simp⟩) (𝟙 X)
  have hr' : (𝟙 X + t • b) ≫ r = 𝟙 X := hr
  have hl' : l ≫ (𝟙 X + t • b) = 𝟙 X := hl
  have h : l = r := by rw [← Category.comp_id l, ← hr', ← Category.assoc, hl', Category.id_comp]
  exact ⟨r, hr', h ▸ hl'⟩

/-- **An equivalence modulo `t` is an equivalence**, if the modules of morphisms are complete and
separated for the powers of `t` and those of the target have no `t`-torsion. -/
-- Ref: [leitner2026]
theorem isEquivalence_of_equivMod (F : C ⥤ D) [F.Additive] [F.Linear R]
    [∀ X Y : C, IsAdicComplete (Ideal.span {t}) (X ⟶ Y)]
    [∀ X Y : D, IsAdicComplete (Ideal.span {t}) (X ⟶ Y)]
    (ht : ∀ (X Y : D) (g : X ⟶ Y), t • g = 0 → g = 0) (h : EquivMod t F) : F.IsEquivalence where
  faithful := ⟨fun {X Y f g} e => sub_eq_zero.1 <|
    injective_of_mod (t := t) (F.mapLinearMap R (X := X) (Y := Y)) (ht _ _) h.faithful (by
      rw [map_sub, sub_eq_zero]; exact e)⟩
  full := ⟨fun {X Y} g => surjective_of_mod (t := t) (F.mapLinearMap R (X := X) (Y := Y)) h.full g⟩
  essSurj := ⟨fun d => by
    obtain ⟨c, u, v, a, b, huv, hvu⟩ := h.essSurj d
    have h1 : IsIso (u ≫ v) := huv ▸ isIso_one_add t a
    have h2 : IsIso (v ≫ u) := hvu ▸ isIso_one_add t b
    have e1 : u ≫ v ≫ inv (u ≫ v) = 𝟙 _ := by rw [← Category.assoc, IsIso.hom_inv_id]
    have e2 : (inv (v ≫ u) ≫ v) ≫ u = 𝟙 _ := by rw [Category.assoc, IsIso.inv_hom_id]
    have e3 : v ≫ inv (u ≫ v) = inv (v ≫ u) ≫ v := by
      rw [← Category.id_comp (v ≫ inv (u ≫ v)), ← e2, Category.assoc, e1, Category.comp_id]
    exact ⟨c, ⟨⟨u, v ≫ inv (u ≫ v), e1, e3 ▸ e2⟩⟩⟩⟩

/-- Under the same conditions `F` is an equivalence if and only if it is one modulo `t`. -/
theorem isEquivalence_iff_equivMod (F : C ⥤ D) [F.Additive] [F.Linear R]
    [∀ X Y : C, IsAdicComplete (Ideal.span {t}) (X ⟶ Y)]
    [∀ X Y : D, IsAdicComplete (Ideal.span {t}) (X ⟶ Y)]
    (ht : ∀ (X Y : D) (g : X ⟶ Y), t • g = 0 → g = 0) : F.IsEquivalence ↔ EquivMod t F :=
  ⟨fun _ => equivMod_of_isEquivalence t F, isEquivalence_of_equivMod t F ht⟩

end MathlibExt.LinearDeformation
