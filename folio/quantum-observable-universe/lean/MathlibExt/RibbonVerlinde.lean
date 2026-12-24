/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonModular
import Mathlib.LinearAlgebra.FreeModule.StrongRankCondition
import Mathlib.LinearAlgebra.Dimension.Free
import Mathlib.RingTheory.LocalRing.Module

set_option autoImplicit false

/-!
# The Verlinde formula in a modular category

Let `V` be a modular family in a ribbon category over a commutative ring `R`, with Hopf-link matrix
`S`, and let `V i ⊗ V j` be the direct sum of `N l` copies of each `V l`. Circles around a strand
`V k` multiply over tensor products and add over direct sums, so

`S k i * S k j = d k * ∑ l, N l * S k l`,

where `d k` is the dimension of `V k` (`IsModularFamily.verlinde`). The dimensions are units and `S`
is invertible, so the multiplicities are determined by `S`:

`N m = ∑ k, S k i * S k j * (d k)⁻¹ * W k m`, where `W` is the inverse of `S`
(`IsModularFamily.verlinde_formula`).

Direct sums of this kind are all there is: over a local ring every object of `C` is one
(`IsModularFamily.exists_isSumOf`), so the category is semisimple. For an arbitrary commutative ring
the same holds for each object `X` whose modules `V l ⟶ X` are free.

The formula holds in `R`; in characteristic zero it computes the natural number `N m`.

-- Ref: [verlinde1988] E. Verlinde, Nucl. Phys. B 300 (1988) 360–376
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, II.4.5
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory RibbonTrace

/-- `X` is the direct sum of `n l` copies of `V l` for each `l`. -/
def IsSumOf {C : Type*} [Category C] [Preadditive C] {I : Type*} [Fintype I] (V : I → C) (X : C)
    (n : I → ℕ) : Prop :=
  ∃ (i : ∀ l, Fin (n l) → (V l ⟶ X)) (r : ∀ l, Fin (n l) → (X ⟶ V l)),
    (∀ l a b, i l a ≫ r l b = if a = b then 𝟙 (V l) else 0) ∧ ∑ l, ∑ a, r l a ≫ i l a = 𝟙 X

/-! ## Families that dominate an object -/

section Dominates

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [Preadditive C] {I : Type*} [Fintype I]
  [DecidableEq I] {V : I → C}

/-- A combination of morphisms through members is a finite sum, member by member. -/
theorem exists_sum_of_mem_factoring {X : C} {x : X ⟶ X}
    (hx : x ∈ factoring V X) : ∃ (J : Type) (_ : Fintype J) (u : ∀ l, J → (X ⟶ V l))
      (w : ∀ l, J → (V l ⟶ X)), x = ∑ l, ∑ t, u l t ≫ w l t := by
  induction hx using AddSubgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, f, g, rfl⟩ := hx
    refine ⟨Unit, inferInstance, fun l _ => Pi.single (M := fun l => (X ⟶ V l)) i f l,
      fun l _ => Pi.single (M := fun l => (V l ⟶ X)) i g l, ?_⟩
    rw [Finset.sum_eq_single i (fun l _ hl => by simp [Pi.single_eq_of_ne hl]) (by simp)]
    simp
  | zero => exact ⟨Empty, inferInstance, fun _ => Empty.elim, fun _ => Empty.elim, by simp⟩
  | add x y _ _ hx hy =>
    obtain ⟨J, _, u, w, rfl⟩ := hx
    obtain ⟨J', _, u', w', rfl⟩ := hy
    exact ⟨J ⊕ J', inferInstance, fun l => Sum.elim (u l) (u' l), fun l => Sum.elim (w l) (w' l),
      by simp [Finset.sum_add_distrib]⟩
  | neg x _ hx =>
    obtain ⟨J, _, u, w, rfl⟩ := hx
    exact ⟨J, inferInstance, fun l t => -u l t, w, by simp⟩

/-- Let the endomorphisms of each `V l` be the scalars, and let there be no morphisms between
different members. If the family dominates `X`, every morphism from a member to `X` is a combination
of finitely many, with coefficients that are linear in the morphism. -/
theorem exists_dual_basis_of_dominates [Linear R C]
    (hV : ∀ l, Function.Bijective fun r : R => r • 𝟙 (V l))
    (h0 : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0) {X : C} (hX : 𝟙 X ∈ factoring V X) (l : I) :
    ∃ (J : Type) (_ : Fintype J) (β : (V l ⟶ X) →ₗ[R] J → R) (w : J → (V l ⟶ X)),
      ∀ f, f = ∑ t, β f t • w t := by
  obtain ⟨J, _, u, w, huw⟩ := exists_sum_of_mem_factoring hX
  choose β hβ using fun (f : V l ⟶ X) (t : J) => (hV l).2 (f ≫ u l t)
  have hβ : ∀ f t, f ≫ u l t = β f t • 𝟙 (V l) := fun f t => (hβ f t).symm
  refine ⟨J, inferInstance,
    { toFun := β
      map_add' := fun f g => funext fun t => (hV l).1 (by
        show β (f + g) t • 𝟙 (V l) = (β f t + β g t) • 𝟙 (V l)
        rw [← hβ, add_smul, ← hβ, ← hβ, Preadditive.add_comp])
      map_smul' := fun c f => funext fun t => (hV l).1 (by
        show β (c • f) t • 𝟙 (V l) = (c * β f t) • 𝟙 (V l)
        rw [← hβ, mul_smul, ← hβ, Linear.smul_comp]) }, w l, fun f => ?_⟩
  show f = ∑ t, β f t • w l t
  conv_lhs => rw [← Category.comp_id f, huw, Preadditive.comp_sum]
  rw [Finset.sum_eq_single l]
  · rw [Preadditive.comp_sum]
    exact Finset.sum_congr rfl fun t _ => by
      rw [← Category.assoc, hβ, Linear.smul_comp, Category.id_comp]
  · intro m _ hm
    rw [Preadditive.comp_sum]
    exact Finset.sum_eq_zero fun t _ => by
      rw [← Category.assoc, h0 l m (Ne.symm hm) (f ≫ u m t), Limits.zero_comp]
  · simp

/-- Over a local ring the modules `V l ⟶ X` are then free of finite rank. -/
theorem free_hom_of_dominates [Linear R C] [IsLocalRing R]
    (hV : ∀ l, Function.Bijective fun r : R => r • 𝟙 (V l))
    (h0 : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0) {X : C} (hX : 𝟙 X ∈ factoring V X) (l : I) :
    Module.Finite R (V l ⟶ X) ∧ Module.Free R (V l ⟶ X) := by
  obtain ⟨J, _, β, w, hβ⟩ := exists_dual_basis_of_dominates hV h0 hX l
  haveI : Module.Finite R (V l ⟶ X) :=
    Module.Finite.of_surjective (Fintype.linearCombination R w) fun f =>
      ⟨β f, by rw [Fintype.linearCombination_apply]; exact (hβ f).symm⟩
  haveI : Module.Projective R (V l ⟶ X) :=
    Module.Projective.of_split β (Fintype.linearCombination R w) (LinearMap.ext fun f => by
      show Fintype.linearCombination R w (β f) = f
      rw [Fintype.linearCombination_apply]; exact (hβ f).symm)
  exact ⟨inferInstance, Module.free_of_flat_of_isLocalRing⟩

/-- **Semisimplicity.** Let the endomorphisms of each `V l` be the scalars, and let there be no
morphisms between different members. If the family dominates `X` and the modules `V l ⟶ X` are free,
`X` is a direct sum of members, and `V l` occurs as often as the rank of `V l ⟶ X`. -/
theorem isSumOf_finrank_of_dominates [Linear R C] [Nontrivial R]
    (hV : ∀ l, Function.Bijective fun r : R => r • 𝟙 (V l))
    (h0 : ∀ l m, l ≠ m → ∀ f : V l ⟶ V m, f = 0) {X : C} (hX : 𝟙 X ∈ factoring V X)
    [∀ l, Module.Free R (V l ⟶ X)] :
    IsSumOf V X (fun l => Module.finrank R (V l ⟶ X)) ∧ ∀ l, Module.Finite R (V l ⟶ X) := by
  obtain ⟨J, _, u, w, huw⟩ := exists_sum_of_mem_factoring hX
  choose β hβ using fun (l : I) (f : V l ⟶ X) (t : J) => (hV l).2 (f ≫ u l t)
  have hβ : ∀ l f t, f ≫ u l t = β l f t • 𝟙 (V l) := fun l f t => (hβ l f t).symm
  -- every morphism from a member is a combination of the `w l t`
  have hexp : ∀ l (f : V l ⟶ X), f = ∑ t, β l f t • w l t := fun l f => by
    conv_lhs => rw [← Category.comp_id f, huw, Preadditive.comp_sum]
    rw [Finset.sum_eq_single l]
    · rw [Preadditive.comp_sum]
      exact Finset.sum_congr rfl fun t _ => by
        rw [← Category.assoc, hβ, Linear.smul_comp, Category.id_comp]
    · intro m _ hm
      rw [Preadditive.comp_sum]
      exact Finset.sum_eq_zero fun t _ => by
        rw [← Category.assoc, h0 l m (Ne.symm hm) (f ≫ u m t), Limits.zero_comp]
    · simp
  have hfin : ∀ l, Module.Finite R (V l ⟶ X) := fun l =>
    Module.Finite.of_surjective (Fintype.linearCombination R (w l)) fun f =>
      ⟨β l f, by rw [Fintype.linearCombination_apply]; exact (hexp l f).symm⟩
  refine ⟨?_, hfin⟩
  let e : ∀ l, Module.Basis (Fin (Module.finrank R (V l ⟶ X))) R (V l ⟶ X) := fun l =>
    Module.finBasis R (V l ⟶ X)
  refine ⟨fun l a => e l a, fun l a => ∑ t, (e l).repr (w l t) a • u l t, fun l a b => ?_, ?_⟩
  · have h1 : (e l).repr (e l a) b = ∑ t, β l (e l a) t * (e l).repr (w l t) b := by
      conv_lhs => rw [hexp l (e l a)]
      simp
    rw [Preadditive.comp_sum]
    simp_rw [Linear.comp_smul, hβ, smul_smul]
    rw [← Finset.sum_smul, Finset.sum_congr rfl fun t _ => mul_comm _ _, ← h1,
      Module.Basis.repr_self, Finsupp.single_apply, ite_smul, one_smul, zero_smul]
  · rw [huw]
    refine Finset.sum_congr rfl fun l _ => ?_
    simp_rw [Preadditive.sum_comp, Linear.smul_comp]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun t _ => ?_
    conv_rhs => rw [← (e l).sum_repr (w l t), Preadditive.comp_sum]
    exact Finset.sum_congr rfl fun a _ => by rw [Linear.comp_smul]

end Dominates

variable {R : Type*} [CommRing R]
variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C] [MonoidalLinear R C]

namespace RibbonTrace

omit [Linear R C] [MonoidalLinear R C] in
theorem ptrR_sum {X Y : C} {J : Type*} (s : Finset J) (f : J → (X ⊗ Y ⟶ X ⊗ Y)) :
    ptrR (∑ a ∈ s, f a) = ∑ a ∈ s, ptrR (f a) := by
  induction s using Finset.cons_induction with
  | empty =>
    have := ptrR_add (0 : X ⊗ Y ⟶ X ⊗ Y) 0
    rw [add_zero] at this
    simpa using left_eq_add.1 this
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, ptrR_add, ih]

omit [MonoidalLinear R C] in
/-- Circles add over finite direct sums of colours. -/
theorem openHopf_sum {I : Type*} [Fintype I] {V : I → C} {X W : C} {n : I → ℕ}
    (h : IsSumOf V W n) {s : I → R} (hs : ∀ l, openHopf X (V l) = s l • 𝟙 X) :
    openHopf X W = (∑ l, (n l : R) * s l) • 𝟙 X := by
  obtain ⟨i, r, hir, hsum⟩ := h
  have h1 : openHopf X W = ∑ l, ∑ _a : Fin (n l), openHopf X (V l) := by
    have : ((β_ X W).hom ≫ (β_ W X).hom) =
        ∑ l, ∑ a, ((β_ X W).hom ≫ (β_ W X).hom) ≫ X ◁ (r l a ≫ i l a) := by
      simp_rw [← Preadditive.comp_sum, ← whiskerLeft_sum, hsum, whiskerLeft_id, Category.comp_id]
    rw [openHopf, this, ptrR_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [ptrR_sum]
    exact Finset.sum_congr rfl fun a _ =>
      (openHopf_retract (i l a) (r l a) (by rw [hir, if_pos rfl])).symm
  rw [h1, Finset.sum_smul]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, hs, mul_smul, Nat.cast_smul_eq_nsmul]

end RibbonTrace

namespace IsModularFamily

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} (h : IsModularFamily R V)
include h

/-- **The Verlinde relation**: the rows of `S`, divided by the dimensions, are characters of the
fusion rules. -/
theorem verlinde {S : I → I → R} (hS : ∀ i j, sR (V i) (V j) = S i j • 𝟙 (𝟙_ C)) {d : I → R}
    (hd : ∀ i, dimR (V i) = d i • 𝟙 (𝟙_ C)) {i j : I} {n : I → ℕ} (hn : IsSumOf V (V i ⊗ V j) n)
    (k : I) : S k i * S k j = d k * ∑ l, (n l : R) * S k l := by
  choose s hs using fun l => (h.simple k).2 (openHopf (V k) (V l))
  have hs : ∀ l, openHopf (V k) (V l) = s l • 𝟙 (V k) := fun l => (hs l).symm
  have hSd : ∀ l, S k l = s l * d k := fun l => by
    apply h.unit_injective
    show S k l • 𝟙 (𝟙_ C) = (s l * d k) • 𝟙 (𝟙_ C)
    rw [← hS, sR_eq_smul_dimR (hs l), hd, smul_smul]
  have h1 := openHopf_tensor_scalar (hs i) (hs j)
  rw [openHopf_sum hn hs] at h1
  have h2 : ∑ l, (n l : R) * s l = s i * s j := (h.simple k).1 h1
  simp_rw [hSd, ← mul_assoc]
  rw [← Finset.sum_mul, h2]
  ring

/-- **The Verlinde formula**: the matrix `S` determines the fusion multiplicities. -/
theorem verlinde_formula {S W : I → I → R} (hS : ∀ i j, sR (V i) (V j) = S i j • 𝟙 (𝟙_ C))
    (hW : ∀ i k, ∑ j, W i j * S j k = if i = k then 1 else 0) {d : I → R}
    (hd : ∀ i, dimR (V i) = d i • 𝟙 (𝟙_ C)) {i j : I} {n : I → ℕ} (hn : IsSumOf V (V i ⊗ V j) n)
    (m : I) : (n m : R) = ∑ k, S k i * S k j * Ring.inverse (d k) * W m k := by
  have hsym : ∀ i j, S i j = S j i := fun i j => by
    apply h.unit_injective
    show S i j • 𝟙 (𝟙_ C) = S j i • 𝟙 (𝟙_ C)
    rw [← hS, ← hS, sR_comm]
  have h1 : ∀ k, S k i * S k j * Ring.inverse (d k) = ∑ l, (n l : R) * S k l := fun k => by
    rw [h.verlinde hS hd hn k, mul_comm (d k), mul_assoc,
      Ring.mul_inverse_cancel _ (h.isUnit_dim (hd k)), mul_one]
  simp_rw [h1, Finset.sum_mul]
  rw [Finset.sum_comm]
  have h2 : ∀ l, ∑ k, (n l : R) * S k l * W m k = if m = l then (n l : R) else 0 := fun l => by
    rw [Finset.sum_congr rfl fun k _ => show (n l : R) * S k l * W m k = n l * (W m k * S k l) by ring,
      ← Finset.mul_sum, hW, mul_ite, mul_one, mul_zero]
  simp_rw [h2]
  simp

/-! ## Semisimplicity -/

/-- A combination of morphisms through members is a finite sum, member by member. -/
alias exists_sum_of_mem_factoring := MathlibExt.exists_sum_of_mem_factoring

/-- Every morphism from a member to `X` is a combination of finitely many, with coefficients that
are linear in the morphism. -/
theorem exists_dual_basis (X : C) (l : I) : ∃ (J : Type) (_ : Fintype J)
    (β : (V l ⟶ X) →ₗ[R] J → R) (w : J → (V l ⟶ X)), ∀ f, f = ∑ t, β f t • w t :=
  exists_dual_basis_of_dominates h.simple (fun _ _ hlm f => h.hom_eq_zero hlm f) (h.dominates X) l

/-- **Semisimplicity.** If the modules `V l ⟶ X` are free, `X` is a direct sum of members of the
family, and `V l` occurs as often as the rank of `V l ⟶ X`. -/
theorem isSumOf_finrank [Nontrivial R] (X : C) [∀ l, Module.Free R (V l ⟶ X)] :
    IsSumOf V X (fun l => Module.finrank R (V l ⟶ X)) ∧ ∀ l, Module.Finite R (V l ⟶ X) :=
  isSumOf_finrank_of_dominates h.simple (fun _ _ hlm f => h.hom_eq_zero hlm f) (h.dominates X)

end IsModularFamily

end MathlibExt
