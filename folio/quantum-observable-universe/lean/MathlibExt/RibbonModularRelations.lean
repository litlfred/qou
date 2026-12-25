/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonHomRank
import Mathlib.CategoryTheory.Monoidal.Rigid.Braided

set_option autoImplicit false

/-!
# The relations of `SL₂(ℤ)` in a modular category

Let `V` be a modular family over a commutative ring, with fusion multiplicities `N i j l`, duals
`V (σ i) ≅ (V i)ᘁ`, dimensions `d i`, twists `θ i` and Hopf links `S i j` (`IsModularData`). Put
`D² = Σ_l d_l²` and `p = Σ_l θ_l d_l²`. Then:

* `N_symm`: `N l j m = N m (σ j) l`; `sum_dim_mul_N`: `Σ_l d_l N l j m = d_j d_m`;
* `balancing`: `θ_i θ_j S_{ij} = Σ_l N_{ij}^l θ_l d_l`;
* `sum_S_mul_S`: `Σ_l S_{il} S_{lj} = D²` if `i = σ j`, and `0` otherwise, so `S²` is `D²` times the
  permutation `σ`;
* `sum_S_twist_S`: `θ_i θ_j Σ_l S_{il} θ_l S_{l, σ j} = p S_{ij}`, the relation of `S T S`;
* `gauss_mul_gauss`: `p · Σ_l θ_l⁻¹ d_l² = D²`;
* `isUnit_dimSq`, `isUnit_gauss`: `D²` and `p` are units.

So `S` and the diagonal of `θ` satisfy the relations of `SL₂(ℤ)` up to the units `D²` and `p`.

The proof is algebra after three facts about the category: circles are characters of the fusion
rules, a twist on `V i ⊗ V j` is a monodromy, and a dual has the same dimension (`dimR_dual`). The
element `Σ_l θ_l d_l [l]` of the fusion ring has the value `p θ_i⁻¹` at the character of `V i`;
multiplying it by `[j]` and using `balancing` once more gives `sum_S_twist_S`.

Such data exist for every modular family over a local ring, in particular over a field
(`IsModularFamily.exists_isModularData`).

-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, II.3
-- Ref: [bakalov-kirillov2001] Bakalov–Kirillov, Lectures on Tensor Categories and Modular
--   Functors, AMS 2001, §3.1
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory RibbonTrace

namespace RibbonTrace

section Dual

variable {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C] [RightRigidCategory C]
  [RibbonCategory C]

/-- **A dual has the same dimension.** -/
theorem dimR_dual (X : C) : dimR (Xᘁ) = dimR X := by
  letI := exactPairing_swap X Xᘁ
  rw [dimR, trR_eq_pairing X, Category.id_comp, RibbonCategory.twist_dual]
  show (η_ X Xᘁ ≫ (β_ (Xᘁ) X).inv) ≫ (twist X)ᘁ ▷ X ≫ (β_ (Xᘁ) X).hom ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ = _
  rw [braiding_naturality_left_assoc, Category.assoc, Iso.inv_hom_id_assoc]
  have := whiskerRight_rcap (twist X)
  rw [rcap] at this
  rw [← this, dimR_eq]

end Dual

section Sum

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C]

theorem trR_sum {X : C} {J : Type*} (s : Finset J) (f : J → (X ⟶ X)) :
    trR (∑ a ∈ s, f a) = ∑ a ∈ s, trR (f a) := by
  induction s using Finset.cons_induction with
  | empty => simp [trR_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, trR_add, ih]

variable {I : Type*} [Fintype I] {V : I → C} {W : C} {n : I → ℕ}

/-- The trace of the twist on a direct sum of objects with scalar twists. -/
theorem trR_twist_sum (h : IsSumOf V W n) {θ : I → R} (hθ : ∀ l, twist (V l) = θ l • 𝟙 (V l)) :
    trR (twist W) = ∑ l, (n l : R) • θ l • dimR (V l) := by
  obtain ⟨i, r, hir, hsum⟩ := h
  calc trR (twist W) = trR (∑ l, ∑ a, twist W ≫ r l a ≫ i l a) := by
        simp_rw [← Preadditive.comp_sum, hsum, Category.comp_id]
    _ = ∑ l, ∑ _a : Fin (n l), θ l • dimR (V l) := by
        rw [trR_sum]
        refine Finset.sum_congr rfl fun l _ => ?_
        rw [trR_sum]
        exact Finset.sum_congr rfl fun a _ =>
          trR_twist_retract (i l a) (r l a) (by rw [hir, if_pos rfl]) (hθ l)
    _ = _ := Finset.sum_congr rfl fun l _ => by
        rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, Nat.cast_smul_eq_nsmul]

end Sum

end RibbonTrace

variable {R : Type*} [CommRing R] {C : Type*} [Category C] [MonoidalCategory C] [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C]

namespace IsModularFamily

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} (h : IsModularFamily R V)
include h

/-- Morphisms from a member to a direct sum: one coordinate for each copy. -/
theorem nonempty_hom_equiv {X : C} {n : I → ℕ}
    (hX : IsSumOf V X n) (l : I) :
    Nonempty ((V l ⟶ X) ≃ₗ[R] (Fin (n l) → R)) ∧ Nonempty ((X ⟶ V l) ≃ₗ[R] (Fin (n l) → R)) := by
  obtain ⟨i, r, hir, hsum⟩ := hX
  have h1 : ∀ f : V l ⟶ X, f = ∑ a, (f ≫ r l a) ≫ i l a := fun f => by
    conv_lhs => rw [← Category.comp_id f, ← hsum, Preadditive.comp_sum]
    rw [Finset.sum_eq_single l]
    · rw [Preadditive.comp_sum]; exact Finset.sum_congr rfl fun a _ => (Category.assoc _ _ _).symm
    · intro m _ hm
      rw [Preadditive.comp_sum]
      exact Finset.sum_eq_zero fun a _ => by
        rw [← Category.assoc, h.hom_eq_zero (Ne.symm hm) (f ≫ r m a), Limits.zero_comp]
    · simp
  have h2 : ∀ f : X ⟶ V l, f = ∑ a, r l a ≫ i l a ≫ f := fun f => by
    conv_lhs => rw [← Category.id_comp f, ← hsum, Preadditive.sum_comp]
    rw [Finset.sum_eq_single l]
    · rw [Preadditive.sum_comp]; exact Finset.sum_congr rfl fun a _ => Category.assoc _ _ _
    · intro m _ hm
      rw [Preadditive.sum_comp]
      exact Finset.sum_eq_zero fun a _ => by
        rw [Category.assoc, h.hom_eq_zero hm (i m a ≫ f), Limits.comp_zero]
    · simp
  constructor
  · refine ⟨(LinearEquiv.ofBijective (Fintype.linearCombination R (i l)) ⟨?_, fun f => ?_⟩).symm⟩
    · intro x y hxy
      simp only [Fintype.linearCombination_apply] at hxy
      funext b
      have := congrArg (fun f => f ≫ r l b) hxy
      simp only [Preadditive.sum_comp, Linear.smul_comp, hir, smul_ite, smul_zero,
        Finset.sum_ite_eq', Finset.mem_univ, if_true] at this
      exact (h.simple l).1 this
    · choose c hc using fun a => (h.simple l).2 (f ≫ r l a)
      refine ⟨c, ?_⟩
      rw [Fintype.linearCombination_apply]
      conv_rhs => rw [h1 f]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← hc a, Linear.smul_comp, Category.id_comp]
  · refine ⟨(LinearEquiv.ofBijective (Fintype.linearCombination R (r l)) ⟨?_, fun f => ?_⟩).symm⟩
    · intro x y hxy
      simp only [Fintype.linearCombination_apply] at hxy
      funext b
      have := congrArg (fun f => i l b ≫ f) hxy
      simp only [Preadditive.comp_sum, Linear.comp_smul, hir, smul_ite, smul_zero,
        Finset.sum_ite_eq, Finset.mem_univ, if_true] at this
      exact (h.simple l).1 this
    · choose c hc using fun a => (h.simple l).2 (i l a ≫ f)
      refine ⟨c, ?_⟩
      rw [Fintype.linearCombination_apply]
      conv_rhs => rw [h2 f]
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← hc a, Linear.comp_smul, Category.comp_id]

/-- The multiplicities of an object are determined by it. -/
theorem isSumOf_unique [Nontrivial R] {X : C} {n n' : I → ℕ} (hX : IsSumOf V X n)
    (hX' : IsSumOf V X n') : n = n' := by
  funext l
  obtain ⟨e⟩ := (h.nonempty_hom_equiv hX l).1
  obtain ⟨e'⟩ := (h.nonempty_hom_equiv hX' l).1
  simpa using (e.symm ≪≫ₗ e').finrank_eq

end IsModularFamily

variable (R) in
/-- The numerical data of a modular family: fusion multiplicities, duals, dimensions, twists and
Hopf links. -/
structure IsModularData {I : Type*} [Fintype I] [DecidableEq I] (V : I → C) (N : I → I → I → ℕ)
    (σ : I → I) (d θ : I → R) (S : I → I → R) : Prop where
  family : IsModularFamily R V
  fusion : ∀ i j, IsSumOf V (V i ⊗ V j) (N i j)
  dual : ∀ i, Nonempty (V (σ i) ≅ (V i)ᘁ)
  dim : ∀ i, dimR (V i) = d i • 𝟙 (𝟙_ C)
  twist : ∀ i, twist (V i) = θ i • 𝟙 (V i)
  hopf : ∀ i j, sR (V i) (V j) = S i j • 𝟙 (𝟙_ C)

/-- **Over a local ring every modular family has numerical data**, so the relations below hold for
it. -/
theorem IsModularFamily.exists_isModularData [IsLocalRing R] {I : Type*} [Fintype I]
    [DecidableEq I] {V : I → C} (h : IsModularFamily R V) :
    ∃ N σ d θ S, IsModularData R V N σ d θ S := by
  choose σ hσ using h.dual_mem
  choose d hd using h.exists_dim
  choose θ hθ using fun i => (h.simple i).2 (BalancedCategory.twist (V i))
  obtain ⟨S, _, hS, _⟩ := h.nondegenerate
  exact ⟨_, σ, d, θ, S, h, fun i j => h.exists_isSumOf (V i ⊗ V j), hσ, hd, fun i => (hθ i).symm, hS⟩

namespace IsModularData

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} {N : I → I → I → ℕ} {σ : I → I}
  {d θ : I → R} {S : I → I → R} (h : IsModularData R V N σ d θ S)
include h

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem S_symm (i j : I) : S i j = S j i := by
  apply h.family.unit_injective
  show S i j • 𝟙 (𝟙_ C) = S j i • 𝟙 (𝟙_ C)
  rw [← h.hopf, ← h.hopf, sR_comm]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem dim_dual (i : I) : d (σ i) = d i := by
  obtain ⟨e⟩ := h.dual i
  apply h.family.unit_injective
  show d (σ i) • 𝟙 (𝟙_ C) = d i • 𝟙 (𝟙_ C)
  rw [← h.dim, ← h.dim, dimR_iso e, dimR_dual]

/-- A dual has the same twist. -/
theorem twist_dual (i : I) : θ (σ i) = θ i := by
  obtain ⟨e⟩ := h.dual i
  apply (h.family.simple (σ i)).1
  show θ (σ i) • 𝟙 (V (σ i)) = θ i • 𝟙 (V (σ i))
  rw [← h.twist]
  refine twist_eq_smul_of_iso e ?_
  rw [RibbonCategory.twist_dual, h.twist, rightAdjointMate, MonoidalLinear.smul_whiskerRight,
    MonoidalLinear.whiskerLeft_smul]
  simp only [Linear.smul_comp, Linear.comp_smul]
  rw [← rightAdjointMate, rightAdjointMate_id]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
/-- The twists are units. -/
theorem isUnit_twist (i : I) : IsUnit (θ i) := by
  obtain ⟨c, hc⟩ := (h.family.simple i).2 (inv (BalancedCategory.twist (V i)))
  have hc : c • 𝟙 (V i) = inv (BalancedCategory.twist (V i)) := hc
  refine IsUnit.of_mul_eq_one (a := _) c ((h.family.simple i).1 ?_)
  show (θ i * c) • 𝟙 (V i) = (1 : R) • 𝟙 (V i)
  calc _ = (θ i • 𝟙 (V i)) ≫ (c • 𝟙 (V i)) := by
        rw [Linear.smul_comp, Category.id_comp, smul_smul]
    _ = _ := by rw [hc, ← h.twist, IsIso.hom_inv_id, one_smul]

/-- **Balancing**: the twist on `V i ⊗ V j` computes the Hopf link. -/
theorem balancing (i j : I) : θ i * θ j * S i j = ∑ l, (N i j l : R) * (θ l * d l) := by
  apply h.family.unit_injective
  show (θ i * θ j * S i j) • 𝟙 (𝟙_ C) = (∑ l, (N i j l : R) * (θ l * d l)) • 𝟙 (𝟙_ C)
  rw [mul_smul, ← h.hopf, smul_sR_eq_trR_twist (h.twist i) (h.twist j),
    trR_twist_sum (h.fusion i j) h.twist, Finset.sum_smul]
  exact Finset.sum_congr rfl fun l _ => by rw [h.dim, smul_smul, smul_smul, mul_assoc]

theorem verlinde (k i j : I) : S k i * S k j = d k * ∑ l, (N i j l : R) * S k l :=
  h.family.verlinde h.hopf h.dim (h.fusion i j) k

/-- **Frobenius reciprocity for the multiplicities.** -/
theorem N_symm [Nontrivial R] (l j m : I) : N l j m = N m (σ j) l := by
  letI : ExactPairing ((V j)ᘁ) (V j) := exactPairing_swap (V j) (V j)ᘁ
  obtain ⟨e₁⟩ := (h.family.nonempty_hom_equiv (h.fusion l j) m).1
  obtain ⟨e₂⟩ := (h.family.nonempty_hom_equiv (h.fusion m (σ j)) l).2
  obtain ⟨e⟩ := h.dual j
  simpa using (e₁.symm ≪≫ₗ (tensorRightHomLinearEquiv R (V m) ((V j)ᘁ) (V j) (V l)).symm ≪≫ₗ
    homCongrLinear (whiskerLeftIso (V m) e.symm) (Iso.refl _) ≪≫ₗ e₂).finrank_eq

section Unit

variable {o : I} (ho : Nonempty (V o ≅ 𝟙_ C))
include ho

theorem S_unit (j : I) : S o j = d j := by
  obtain ⟨e⟩ := ho
  apply h.family.unit_injective
  show S o j • 𝟙 (𝟙_ C) = d j • 𝟙 (𝟙_ C)
  rw [h.S_symm, ← h.hopf, ← h.dim, sR_eq_smul_dimR (R := R) (s := 1)
    (by rw [openHopf_iso _ e, openHopf_unit, one_smul]), one_smul]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem dim_unit : d o = 1 := by
  obtain ⟨e⟩ := ho
  apply h.family.unit_injective
  show d o • 𝟙 (𝟙_ C) = (1 : R) • 𝟙 (𝟙_ C)
  rw [← h.dim, dimR_iso e, dimR_tensorUnit, one_smul]

omit [MonoidalPreadditive C] [MonoidalLinear R C] in
theorem twist_unit : θ o = 1 := by
  obtain ⟨e⟩ := ho
  apply (h.family.simple o).1
  show θ o • 𝟙 (V o) = (1 : R) • 𝟙 (V o)
  rw [← h.twist]
  exact twist_eq_smul_of_iso e (by rw [BalancedCategory.twist_unit, one_smul])

theorem N_unit [Nontrivial R] (j l : I) : N o j l = if j = l then 1 else 0 := by
  obtain ⟨e⟩ := ho
  have hj : IsSumOf V (V o ⊗ V j) fun l => if j = l then 1 else 0 := by
    let t : V o ⊗ V j ≅ V j := whiskerRightIso e (V j) ≪≫ λ_ (V j)
    refine ⟨fun l a => if hl : j = l then eqToHom (by rw [hl]) ≫ t.inv else 0,
      fun l a => if hl : j = l then t.hom ≫ eqToHom (by rw [hl]) else 0, fun l a b => ?_, ?_⟩
    · by_cases hl : j = l
      · subst hl
        have hab : a = b := by
          have h1 := a.2; have h2 := b.2
          simp only [if_true] at h1 h2
          exact Fin.ext (by omega)
        simp [hab]
      · exact absurd a.2 (by simp [hl])
    · rw [Finset.sum_eq_single j]
      · simp
      · intro l _ hl
        exact Finset.sum_eq_zero fun a _ => by simp [Ne.symm hl]
      · simp
  exact congrFun (h.family.isSumOf_unique (h.fusion o j) hj) l

end Unit

/-- The dimensions are an eigenvector of fusion. -/
theorem sum_dim_mul_N [Nontrivial R] (j m : I) : ∑ l, d l * (N l j m : R) = d j * d m := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  have := h.verlinde o m (σ j)
  simp_rw [h.S_unit ho, h.dim_unit ho, one_mul, h.dim_dual] at this
  rw [mul_comm (d j), this]
  exact Finset.sum_congr rfl fun l _ => by rw [h.N_symm l j m, mul_comm]

/-- The element `Σ_l d_l [l]` vanishes at every character except the one of the unit. -/
theorem sum_dim_mul_S [Nontrivial R] {o : I} (ho : Nonempty (V o ≅ 𝟙_ C)) (m : I) :
    ∑ l, d l * S l m = if m = o then ∑ l, d l ^ 2 else 0 := by
  obtain ⟨S', W, hS', hW⟩ := h.family.nondegenerate
  have hSS : S' = S := by
    funext i j
    apply h.family.unit_injective
    show S' i j • 𝟙 (𝟙_ C) = S i j • 𝟙 (𝟙_ C)
    rw [← hS', ← h.hopf]
  subst hSS
  split_ifs with hm
  · subst hm
    exact Finset.sum_congr rfl fun l _ => by rw [h.S_symm, h.S_unit ho, sq]
  · -- multiplying by `[j]` scales by `d j`
    have h1 : ∀ j, (∑ l, d l * S' l m) * S' m j = (∑ l, d l * S' l m) * (d m * d j) := fun j => by
      calc _ = ∑ l, d l * (S' m l * S' m j) := by
            rw [Finset.sum_mul]
            exact Finset.sum_congr rfl fun l _ => by rw [h.S_symm l m]; ring
        _ = d m * ∑ n, (∑ l, d l * (N l j n : R)) * S' m n := by
            simp_rw [h.verlinde, Finset.sum_mul, Finset.mul_sum]
            rw [Finset.sum_comm]
            exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun n _ => by ring
        _ = _ := by
            simp_rw [h.sum_dim_mul_N, Finset.mul_sum, Finset.sum_mul]
            exact Finset.sum_congr rfl fun l _ => by rw [h.S_symm m l]; ring
    have h2 := hW m m
    have h3 := hW o m
    rw [if_pos rfl] at h2
    rw [if_neg (Ne.symm hm)] at h3
    simp_rw [h.S_unit ho] at h3
    calc _ = (∑ l, d l * S' l m) * ∑ j, S' m j * W j m := by rw [h2, mul_one]
      _ = ∑ j, ((∑ l, d l * S' l m) * S' m j) * W j m := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
      _ = (∑ l, d l * S' l m) * d m * ∑ j, d j * W j m := by
          simp_rw [h1]; rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun j _ => by ring
      _ = 0 := by rw [h3, mul_zero]

/-- **`S²` is `D²` times the duality permutation.** -/
theorem sum_S_mul_S [Nontrivial R] (i j : I) :
    ∑ l, S i l * S l j = if σ j = i then ∑ l, d l ^ 2 else 0 := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  calc _ = ∑ l, d l * ∑ m, (N i j m : R) * S l m :=
        Finset.sum_congr rfl fun l _ => by rw [h.S_symm i l, h.verlinde]
    _ = ∑ m, (N i j m : R) * ∑ l, d l * S l m := by
        simp_rw [Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun n _ => by ring
    _ = (N i j o : R) * ∑ l, d l ^ 2 := by
        simp_rw [h.sum_dim_mul_S ho]; simp
    _ = _ := by
        rw [h.N_symm, h.N_unit ho]; split_ifs <;> simp

/-- `D² = Σ_l d_l²` is a unit. -/
theorem isUnit_dimSq [Nontrivial R] : IsUnit (∑ l, d l ^ 2) := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  obtain ⟨S', W, hS', hW⟩ := h.family.nondegenerate
  have hSS : S' = S := by
    funext i j
    apply h.family.unit_injective
    show S' i j • 𝟙 (𝟙_ C) = S i j • 𝟙 (𝟙_ C)
    rw [← hS', ← h.hopf]
  subst hSS
  have h1 : S' o o = 1 := by rw [h.S_unit ho, h.dim_unit ho]
  refine IsUnit.of_mul_eq_one (a := _) (∑ j, if σ j = o then W j o else 0) ?_
  calc _ = ∑ j, (∑ l, S' o l * S' l j) * W j o := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by rw [h.sum_S_mul_S]; split_ifs <;> simp
    _ = ∑ l, S' o l * ∑ j, S' l j * W j o := by
        simp_rw [Finset.sum_mul, Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun n _ => by ring
    _ = 1 := by simp_rw [hW]; simp [h1]

/-- **The Gauss sum relation**: `θ_j Σ_l θ_l d_l S_{lj} = p d_j`. -/
theorem sum_twist_dim_S [Nontrivial R] (j : I) :
    θ j * ∑ l, θ l * d l * S l j = (∑ l, θ l * d l ^ 2) * d j := by
  calc _ = ∑ l, d l * (θ l * θ j * S l j) := by
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun l _ => by ring
    _ = ∑ m, θ m * d m * ∑ l, d l * (N l j m : R) := by
        simp_rw [h.balancing, Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun n _ => by ring
    _ = _ := by
        simp_rw [h.sum_dim_mul_N, Finset.sum_mul]
        exact Finset.sum_congr rfl fun l _ => by ring

/-- **The relation of `S T S`**: `θ_i θ_j Σ_l S_{il} θ_l S_{l, σ j} = p S_{ij}`. -/
theorem sum_S_twist_S [Nontrivial R] (i j : I) :
    θ i * θ j * ∑ l, S i l * θ l * S l (σ j) = (∑ l, θ l * d l ^ 2) * S i j := by
  obtain ⟨s, hs⟩ := h.family.isUnit_dim (h.dim i)
  apply s.isUnit.mul_left_cancel
  rw [hs]
  calc _ = θ i * ∑ m, d i * S i m * (θ m * θ j * S m (σ j)) := by
        simp_rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun l _ => by ring
    _ = θ i * ∑ l, θ l * d l * (d i * ∑ m, (N l j m : R) * S i m) := by
        congr 1
        simp_rw [← h.twist_dual j, h.balancing, Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun m _ => by
          rw [h.N_symm l j m]; ring
    _ = (θ i * ∑ l, θ l * d l * S l i) * S i j := by
        simp_rw [← h.verlinde, Finset.mul_sum, Finset.sum_mul]
        exact Finset.sum_congr rfl fun l _ => by rw [h.S_symm l i]; ring
    _ = _ := by rw [h.sum_twist_dim_S]; ring

/-- **The two Gauss sums**: `p · Σ_l θ_l⁻¹ d_l² = D²`. -/
theorem gauss_mul_gauss [Nontrivial R] :
    (∑ l, θ l * d l ^ 2) * ∑ l, Ring.inverse (θ l) * d l ^ 2 = ∑ l, d l ^ 2 := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  calc _ = ∑ l, d l * (Ring.inverse (θ l) * (θ l * ∑ m, θ m * d m * S m l)) := by
        simp_rw [h.sum_twist_dim_S]
        rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun l _ => by ring
    _ = ∑ m, θ m * d m * ∑ l, d l * S l m := by
        simp_rw [← mul_assoc (Ring.inverse _), Ring.inverse_mul_cancel _ (h.isUnit_twist _), one_mul,
          Finset.mul_sum]
        rw [Finset.sum_comm]
        exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun m _ => by
          rw [h.S_symm l m]; ring
    _ = _ := by
        simp_rw [h.sum_dim_mul_S ho]
        simp [h.twist_unit ho, h.dim_unit ho]

/-- `p = Σ_l θ_l d_l²` is a unit. -/
theorem isUnit_gauss [Nontrivial R] : IsUnit (∑ l, θ l * d l ^ 2) :=
  isUnit_of_mul_isUnit_left (h.gauss_mul_gauss ▸ h.isUnit_dimSq)

end IsModularData

end MathlibExt
