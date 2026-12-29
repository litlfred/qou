/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.RibbonModularRelations
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# The Verlinde dimension formula in genus `g`

Turaev's space of states of a closed surface of genus `g` for a modular category is
`⨁_{i : Fin g → I} Hom (𝟙, ⨂_t (V (i t) ⊗ V (σ (i t))))`. For a modular family over a commutative
ring, with the data of `IsModularData`:

* `IsModularData.free_genusObj`: each summand is free of finite rank;
* `IsModularData.dimSq_mul_N`: `D² N_{ij}^m = Σ_l S_{li} S_{lj} S_{l, σ m} / d_l`;
* `IsModularData.genus_formula`: the ranks add up to `N_g` with
  `D² N_g = Σ_l d_l² (D² / d_l²)^g`, that is `N_g = Σ_l (D² / d_l²)^(g - 1)`.

A circle around `V l` sees the object `⨂ (V i ⊗ (V i)ᘁ)` as a number, summing it over `i` gives
`D² / d_l²` for each handle (`sum_S_mul_S_dual`), and the multiplicity of the unit is the average of
these numbers with the weights `d_l²` (`dimSq_mul_unit`).

-- Ref: [verlinde1988] Verlinde, Nucl. Phys. B 300 (1988)
-- Ref: [turaev1994] Turaev, Quantum Invariants of Knots and 3-Manifolds, de Gruyter 1994, IV.12
-/

namespace MathlibExt

open CategoryTheory MonoidalCategory BraidedCategory BalancedCategory RibbonTrace

variable {R : Type*} [CommRing R] {C : Type*} [Category C]

theorem IsSumOf.congr [Preadditive C] {I : Type*} [Fintype I] {V : I → C} {X Y : C} {n : I → ℕ}
    (h : IsSumOf V X n) (e : X ≅ Y) : IsSumOf V Y n := by
  obtain ⟨i, r, hir, hsum⟩ := h
  refine ⟨fun l a => i l a ≫ e.hom, fun l a => e.inv ≫ r l a, fun l a b => by simp [hir], ?_⟩
  have := congrArg (fun f => e.inv ≫ f ≫ e.hom) hsum
  simpa [Preadditive.sum_comp, Preadditive.comp_sum] using this

variable [MonoidalCategory C]

/-- The object `⨂_t (V (i t) ⊗ V (σ (i t)))` of a surface with `g` handles. -/
def genusObj {I : Type*} (V : I → C) (σ : I → I) : (g : ℕ) → (Fin g → I) → C
  | 0, _ => 𝟙_ C
  | g + 1, i => genusObj V σ g (Fin.init i) ⊗ (V (i (Fin.last g)) ⊗ V (σ (i (Fin.last g))))

variable [BraidedCategory C]
  [RightRigidCategory C] [RibbonCategory C] [Preadditive C] [Linear R C] [MonoidalPreadditive C]
  [MonoidalLinear R C]

namespace IsModularData

variable {I : Type*} [Fintype I] [DecidableEq I] {V : I → C} {N : I → I → I → ℕ} {σ : I → I}
  {d θ : I → R} {S : I → I → R} (h : IsModularData R V N σ d θ S)
include h

theorem N_comm [Nontrivial R] (i j : I) : N i j = N j i :=
  h.family.isSumOf_unique ((h.fusion i j).congr (β_ (V i) (V j))) (h.fusion j i)

theorem N_eq_unit [Nontrivial R] {o : I} (ho : Nonempty (V o ≅ 𝟙_ C)) (i j : I) :
    N i j o = if σ j = i then 1 else 0 := by
  rw [h.N_symm, h.N_unit ho]

/-- Duality is an involution. -/
theorem dual_dual [Nontrivial R] (i : I) : σ (σ i) = i := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  have h1 := h.N_eq_unit ho (σ i) i
  rw [h.N_comm, h.N_eq_unit ho, if_pos rfl] at h1
  by_contra hne
  rw [if_neg hne] at h1
  exact zero_ne_one h1

/-- `S` is invariant under duality in both slots. -/
theorem S_dual_dual [Nontrivial R] (i j : I) : S (σ i) (σ j) = S i j := by
  apply h.isUnit_dimSq.mul_left_cancel
  have h1 : ∑ b, (∑ a, S (σ i) a * S a b) * S b j = ∑ a, S (σ i) a * ∑ b, S a b * S b j := by
    simp_rw [Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun l _ => Finset.sum_congr rfl fun n _ => by ring
  simp_rw [h.sum_S_mul_S] at h1
  have h2 : ∀ b, (σ b = σ i) = (b = i) := fun b => propext
    ⟨fun e => by rw [← h.dual_dual b, e, h.dual_dual], fun e => by rw [e]⟩
  simp only [h2, ite_mul, zero_mul, mul_ite, mul_zero, Finset.sum_ite_eq, Finset.sum_ite_eq',
    Finset.mem_univ, if_true] at h1
  linear_combination -h1

/-- **One handle**: `Σ_i S_{li} S_{l, σ i} = D²`. -/
theorem sum_S_mul_S_dual [Nontrivial R] (l : I) : ∑ i, S l i * S l (σ i) = ∑ i, d i ^ 2 := by
  have := h.sum_S_mul_S l (σ l)
  rw [if_pos (h.dual_dual l)] at this
  rw [← this]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [h.S_symm l (σ i), ← h.S_dual_dual (σ i) l, h.dual_dual]

/-- **The Verlinde formula with the matrix `S` alone**:
`D² N_{ij}^m = Σ_l S_{li} S_{lj} S_{l, σ m} / d_l`. -/
theorem dimSq_mul_N [Nontrivial R] (i j m : I) : (∑ l, d l ^ 2) * (N i j m : R) =
    ∑ l, S l i * S l j * S l (σ m) * Ring.inverse (d l) := by
  have h2 : ∀ l, S l i * S l j * S l (σ m) * Ring.inverse (d l) =
      ∑ n, (N i j n : R) * (S (σ m) l * S l n) := fun l => by
    rw [h.verlinde l i j, h.S_symm l (σ m), Finset.mul_sum, Finset.sum_mul, Finset.sum_mul]
    exact Finset.sum_congr rfl fun n _ => by
      linear_combination ((N i j n : R) * S l n * S (σ m) l) *
        Ring.mul_inverse_cancel _ (h.family.isUnit_dim (h.dim l))
  have h3 : ∀ n, (σ n = σ m) = (n = m) := fun n => propext
    ⟨fun e => by rw [← h.dual_dual n, e, h.dual_dual], fun e => by rw [e]⟩
  simp_rw [h2]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, h.sum_S_mul_S, h3]
  simp only [mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, if_true]
  exact mul_comm _ _

/-- The value of a circle coloured by a member. -/
theorem openHopf_eq (l i : I) : openHopf (V l) (V i) = (S l i * Ring.inverse (d l)) • 𝟙 (V l) := by
  obtain ⟨s, hs⟩ := (h.family.simple l).2 (openHopf (V l) (V i))
  have hs : openHopf (V l) (V i) = s • 𝟙 (V l) := hs.symm
  have h1 : S l i = s * d l := by
    apply h.family.unit_injective
    show S l i • 𝟙 (𝟙_ C) = (s * d l) • 𝟙 (𝟙_ C)
    rw [← h.hopf, sR_eq_smul_dimR hs, h.dim, smul_smul]
  rw [hs, h1, mul_assoc, Ring.mul_inverse_cancel _ (h.family.isUnit_dim (h.dim l)), mul_one]

/-- The multiplicity of the unit is the average of the circles with the weights `d_l²`. -/
theorem dimSq_mul_unit [Nontrivial R] {o : I} (ho : Nonempty (V o ≅ 𝟙_ C)) {X : C} {n : I → ℕ}
    (hX : IsSumOf V X n) {c : I → R} (hc : ∀ l, openHopf (V l) X = c l • 𝟙 (V l)) :
    (∑ l, d l ^ 2) * (n o : R) = ∑ l, d l ^ 2 * c l := by
  have h1 : ∀ l, d l ^ 2 * c l = ∑ m, (n m : R) * (d l * S l m) := fun l => by
    have h2 := (hc l).symm.trans (openHopf_sum hX (h.openHopf_eq l))
    have h3 : c l = ∑ m, (n m : R) * (S l m * Ring.inverse (d l)) := (h.family.simple l).1 h2
    rw [h3, Finset.mul_sum]
    refine Finset.sum_congr rfl fun m _ => ?_
    have := Ring.mul_inverse_cancel _ (h.family.isUnit_dim (h.dim l))
    linear_combination (d l * n m * S l m) * this
  simp_rw [h1]
  rw [Finset.sum_comm]
  simp_rw [← Finset.mul_sum, h.sum_dim_mul_S ho]
  simp [mul_comm]

/-- A direct sum of members, tensored with a member, is a direct sum of members. -/
theorem exists_isSumOf_tensor [Nontrivial R] {X : C} {n : I → ℕ} (hX : IsSumOf V X n) (j : I) :
    ∃ n', IsSumOf V (X ⊗ V j) n' := by
  obtain ⟨i, r, hir, hsum⟩ := hX
  have hfree : ∀ m, Module.Free R (V m ⟶ X ⊗ V j) := fun m => by
    haveI : ∀ l, Module.Free R (V m ⟶ V l ⊗ V j) := fun l =>
      let ⟨e⟩ := (h.family.nonempty_hom_equiv (h.fusion l j) m).1; Module.Free.of_equiv e.symm
    have hr0 : ∀ l l' (a : Fin (n l)) (b : Fin (n l')), l ≠ l' → i l a ≫ r l' b = 0 :=
      fun l l' a b hl => h.family.hom_eq_zero hl _
    let e : (V m ⟶ X ⊗ V j) ≃ₗ[R] ((l : I) → Fin (n l) → (V m ⟶ V l ⊗ V j)) :=
      { toFun := fun f l a => f ≫ r l a ▷ V j
        map_add' := fun f g => by funext l a; simp [Preadditive.add_comp]
        map_smul' := fun c f => by funext l a; simp [Linear.smul_comp]
        invFun := fun p => ∑ l, ∑ a, p l a ≫ i l a ▷ V j
        left_inv := fun f => by
          have : ∑ l, ∑ a, (r l a ≫ i l a) ▷ V j = 𝟙 (X ⊗ V j) := by
            simp_rw [← sum_whiskerRight, hsum, id_whiskerRight]
          simp_rw [Category.assoc, ← comp_whiskerRight, ← Preadditive.comp_sum, this,
            Category.comp_id]
        right_inv := fun p => by
          funext l a
          simp_rw [Preadditive.sum_comp, Category.assoc, ← comp_whiskerRight]
          rw [Finset.sum_eq_single l, Finset.sum_eq_single a]
          · rw [hir, if_pos rfl, id_whiskerRight, Category.comp_id]
          · intro b _ hb
            rw [hir, if_neg hb, MonoidalPreadditive.zero_whiskerRight, Limits.comp_zero]
          · simp
          · intro l' _ hl
            exact Finset.sum_eq_zero fun b _ => by
              rw [hr0 l' l b a hl, MonoidalPreadditive.zero_whiskerRight, Limits.comp_zero]
          · simp }
    exact Module.Free.of_equiv e.symm
  exact ⟨_, (h.family.isSumOf_finrank (X ⊗ V j)).1⟩

theorem exists_isSumOf_genusObj [Nontrivial R] : ∀ (g : ℕ) (i : Fin g → I),
    ∃ n, IsSumOf V (genusObj V σ g i) n
  | 0, _ => by
    obtain ⟨o, ⟨e⟩⟩ := h.family.unit_mem
    exact ⟨_, ((h.fusion o o).congr (whiskerRightIso e (V o) ≪≫ λ_ (V o) ≪≫ e))⟩
  | g + 1, i => by
    obtain ⟨n, hn⟩ := exists_isSumOf_genusObj g (Fin.init i)
    obtain ⟨n₁, h₁⟩ := h.exists_isSumOf_tensor hn (i (Fin.last g))
    obtain ⟨n₂, h₂⟩ := h.exists_isSumOf_tensor h₁ (σ (i (Fin.last g)))
    exact ⟨n₂, h₂.congr (α_ _ _ _)⟩

/-- The summands of the space of states are free of finite rank. -/
theorem free_genusObj [Nontrivial R] (g : ℕ) (i : Fin g → I) :
    Module.Free R (𝟙_ C ⟶ genusObj V σ g i) ∧ Module.Finite R (𝟙_ C ⟶ genusObj V σ g i) := by
  obtain ⟨n, hn⟩ := h.exists_isSumOf_genusObj g i
  obtain ⟨o, ⟨e⟩⟩ := h.family.unit_mem
  obtain ⟨f⟩ := (h.family.nonempty_hom_equiv hn o).1
  let f' := homCongrLinear (R := R) e.symm (Iso.refl (genusObj V σ g i)) ≪≫ₗ f
  exact ⟨Module.Free.of_equiv f'.symm, Module.Finite.equiv f'.symm⟩

theorem openHopf_genusObj (l : I) : ∀ (g : ℕ) (i : Fin g → I), openHopf (V l) (genusObj V σ g i) =
    (∏ t, S l (i t) * S l (σ (i t)) * Ring.inverse (d l) ^ 2) • 𝟙 (V l)
  | 0, _ => by rw [Fin.prod_univ_zero, one_smul]; exact openHopf_unit _
  | g + 1, i => by
    have h1 := openHopf_tensor_scalar (openHopf_genusObj l g (Fin.init i))
      (openHopf_tensor_scalar (h.openHopf_eq l (i (Fin.last g)))
        (h.openHopf_eq l (σ (i (Fin.last g)))))
    refine h1.trans ?_
    rw [Fin.prod_univ_castSucc]
    congr 1
    simp only [Fin.init]
    ring

/-- **The Verlinde dimension formula**: the ranks of the spaces
`Hom (𝟙, ⨂_t (V (i t) ⊗ V (σ (i t))))` add up to `N_g` with `D² N_g = Σ_l d_l² (D² / d_l²)^g`. -/
theorem genus_formula [Nontrivial R] (g : ℕ) :
    (∑ l, d l ^ 2) *
        ((∑ i : Fin g → I, Module.finrank R (𝟙_ C ⟶ genusObj V σ g i) : ℕ) : R) =
      ∑ l, d l ^ 2 * ((∑ l, d l ^ 2) * Ring.inverse (d l) ^ 2) ^ g := by
  obtain ⟨o, ho⟩ := h.family.unit_mem
  have h1 : ∀ i : Fin g → I, (∑ l, d l ^ 2) *
      (Module.finrank R (𝟙_ C ⟶ genusObj V σ g i) : R) =
        ∑ l, d l ^ 2 * ∏ t, S l (i t) * S l (σ (i t)) * Ring.inverse (d l) ^ 2 := fun i => by
    obtain ⟨n, hn⟩ := h.exists_isSumOf_genusObj g i
    obtain ⟨e⟩ := ho
    obtain ⟨f⟩ := (h.family.nonempty_hom_equiv hn o).1
    have h2 : Module.finrank R (𝟙_ C ⟶ genusObj V σ g i) = n o := by
      simpa using (homCongrLinear (R := R) e.symm (Iso.refl (genusObj V σ g i)) ≪≫ₗ f).finrank_eq
    rw [h2]
    exact h.dimSq_mul_unit ⟨e⟩ hn fun l => h.openHopf_genusObj l g i
  rw [Nat.cast_sum, Finset.mul_sum]
  simp_rw [h1]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [← Finset.mul_sum, ← h.sum_S_mul_S_dual l, Finset.sum_mul, Fintype.sum_pow]

end IsModularData

end MathlibExt
