/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Data.Fintype.CardEmbedding
import Mathlib.Data.Fintype.Perm
import Mathlib.Logic.Equiv.Fintype
import Mathlib.Tactic

/-!
# A random permutation rarely moves a small set onto itself

Among the `q!` permutations of a set of `q` elements, those that send some `j` points of a
`k`-element set back into the set are at most a fraction `k ^ (2 j) j ^ j / q ^ j`.
-/

set_option autoImplicit false

namespace MathlibExt.OverlapCount

open Finset Equiv

variable {D : Type*} [Fintype D] [DecidableEq D] {j : ℕ}

/-- Every embedding is carried to every other one by a permutation. -/
theorem exists_perm (a b : Fin j ↪ D) : ∃ σ : Perm D, ∀ i, σ (a i) = b i := by
  let e : {x // x ∈ Set.range a} ≃ {x // x ∈ Set.range b} :=
    (Equiv.ofInjective a a.injective).symm.trans (Equiv.ofInjective b b.injective)
  refine ⟨e.extendSubtype, fun i => ?_⟩
  rw [Equiv.extendSubtype_apply_of_mem e _ ⟨i, rfl⟩]
  have : (⟨a i, ⟨i, rfl⟩⟩ : {x // x ∈ Set.range a}) = Equiv.ofInjective a a.injective i := rfl
  rw [this]
  simp [e]

/-- The permutations with prescribed values at `j` points number `q! / q (q-1) … (q-j+1)`. -/
theorem card_prescribed (a b : Fin j ↪ D) :
    (univ.filter fun σ : Perm D => ∀ i, σ (a i) = b i).card *
      (Fintype.card D).descFactorial j = (Fintype.card D).factorial := by
  have hsame : ∀ c : Fin j ↪ D, (univ.filter fun σ : Perm D => a.trans σ.toEmbedding = c).card =
      (univ.filter fun σ : Perm D => ∀ i, σ (a i) = b i).card := fun c => by
    obtain ⟨τ, hτ⟩ := exists_perm c b
    refine card_bij (fun σ _ => τ * σ) (fun σ hσ => ?_) (fun _ _ _ _ h => mul_left_cancel h)
      fun σ hσ => ⟨τ⁻¹ * σ, ?_, by simp⟩
    · simp only [mem_filter, mem_univ, true_and] at hσ ⊢
      intro i
      rw [Perm.mul_apply, ← hτ i, ← hσ]; rfl
    · simp only [mem_filter, mem_univ, true_and] at hσ ⊢
      ext i
      change τ⁻¹ (σ (a i)) = c i
      rw [hσ i, ← hτ i, Perm.inv_def, Equiv.symm_apply_apply]
  have h := card_eq_sum_card_fiberwise (f := fun σ : Perm D => a.trans σ.toEmbedding)
    (s := univ) (t := univ) fun _ _ => mem_univ _
  rw [sum_congr rfl fun c _ => hsame c, sum_const, card_univ, card_univ, Fintype.card_perm,
    Fintype.card_embedding_eq, Fintype.card_fin, smul_eq_mul] at h
  rw [h, mul_comm]

theorem pow_le_descFactorial {q : ℕ} (hq : j ≤ q) : q ^ j ≤ j ^ j * q.descFactorial j := by
  have h1 : ∀ i ≤ j, q ^ i ≤ j ^ i * q.descFactorial i := fun i => by
    induction i with
    | zero => simp
    | succ i ih =>
      intro hi
      have h2 : q ≤ j * (q - i) := by
        obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le (show i ≤ q by omega)
        obtain ⟨s, rfl⟩ := Nat.exists_eq_add_of_le hi
        rw [Nat.add_sub_cancel_left]
        nlinarith [show 1 ≤ r by omega]
      calc q ^ (i + 1) = q ^ i * q := pow_succ _ _
        _ ≤ (j ^ i * q.descFactorial i) * (j * (q - i)) := Nat.mul_le_mul (ih (by omega)) h2
        _ = _ := by rw [Nat.descFactorial_succ, pow_succ]; ring
  exact h1 j le_rfl

/-- **Rare overlaps.** The permutations `σ` for which `A` and `σ A` share at least `j` points. -/
theorem card_overlap (A : Finset D) (j : ℕ) :
    (univ.filter fun σ : Perm D => j ≤ (A ∩ A.map σ.toEmbedding).card).card *
        Fintype.card D ^ j ≤
      (A.card ^ j) ^ 2 * j ^ j * (Fintype.card D).factorial := by
  by_cases hj : j ≤ Fintype.card D
  swap
  · have : (univ.filter fun σ : Perm D => j ≤ (A ∩ A.map σ.toEmbedding).card) = ∅ := by
      refine filter_eq_empty_iff.2 fun σ _ h => hj (h.trans (card_le_univ _))
    rw [this]; simp
  let P : (Fin j ↪ A) × (Fin j ↪ A) → Finset (Perm D) := fun x =>
    univ.filter fun σ : Perm D => ∀ i, σ (x.1.trans (.subtype _) i) = x.2.trans (.subtype _) i
  have hsub : (univ.filter fun σ : Perm D => j ≤ (A ∩ A.map σ.toEmbedding).card) ⊆
      univ.biUnion P := by
    intro σ hσ
    obtain ⟨S, hS, hSj⟩ := exists_subset_card_eq (mem_filter.1 hσ).2
    let e : Fin j ≃ S := (S.equivFinOfCardEq hSj).symm
    have hA : ∀ i, (e i : D) ∈ A := fun i => (mem_inter.1 (hS (e i).2)).1
    have hB : ∀ i, σ⁻¹ (e i : D) ∈ A := fun i => by
      obtain ⟨y, hy, hyi⟩ := mem_map.1 (mem_inter.1 (hS (e i).2)).2
      have : σ y = e i := hyi
      rwa [← this, Perm.inv_def, Equiv.symm_apply_apply]
    refine mem_biUnion.2 ⟨(⟨fun i => ⟨σ⁻¹ (e i), hB i⟩, fun i i' h => ?_⟩,
      ⟨fun i => ⟨e i, hA i⟩, fun i i' h => ?_⟩), mem_univ _, ?_⟩
    · exact e.injective (Subtype.ext (σ⁻¹.injective (congrArg Subtype.val h)))
    · exact e.injective (Subtype.ext (Subtype.mk.inj h))
    · refine mem_filter.2 ⟨mem_univ _, fun i => ?_⟩
      change σ (σ⁻¹ (e i)) = e i
      simp
  have hemb : Fintype.card (Fin j ↪ A) ≤ A.card ^ j := by
    rw [Fintype.card_embedding_eq, Fintype.card_fin, Fintype.card_coe]
    exact Nat.descFactorial_le_pow _ _
  calc _ ≤ (∑ x, (P x).card) * (j ^ j * (Fintype.card D).descFactorial j) :=
        Nat.mul_le_mul ((card_le_card hsub).trans card_biUnion_le) (pow_le_descFactorial hj)
    _ = ∑ x : (Fin j ↪ A) × (Fin j ↪ A), j ^ j * (Fintype.card D).factorial := by
        rw [sum_mul]
        refine sum_congr rfl fun x _ => ?_
        rw [← card_prescribed (x.1.trans (.subtype _)) (x.2.trans (.subtype _))]
        ring
    _ = Fintype.card (Fin j ↪ A) ^ 2 * (j ^ j * (Fintype.card D).factorial) := by
        rw [sum_const, card_univ, Fintype.card_prod, smul_eq_mul, sq]
    _ ≤ _ := by
        rw [mul_assoc]
        exact Nat.mul_le_mul_right _ (Nat.pow_le_pow_left hemb 2)

end MathlibExt.OverlapCount
