/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.CuspChains.Smear

/-!
# Pairing a smeared chain of cusp tuples with an alternating function

Let `F` be a function on tuples of cusps that is invariant under `Γ` and changes its sign under an odd
permutation `σ`. The value of `F` on the smeared chain of `v` minus that of `v ∘ σ` is twice the sum of
`F` against the weights of `v` (`Rounding.pairing_smear`). Over an ordered ring, with weights that are
not negative, the norm of the chain is at most twice the sum of the weights (`Rounding.l1_smear_le`).
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open Finsupp MathlibExt.OrbitChains MathlibExt.Smearing GromovNorm

variable {G Γ S Y : Type} [Group G] [Group Γ] [MulAction G Y] [MulAction Γ Y] [MulAction Γ S]
  {R : Type} [CommRing R] {n : ℕ}

variable (Γ S) in
/-- Permuting the entries, on orbits. -/
def operm (σ : Equiv.Perm (Fin n)) : Tup Γ S n ≃ Tup Γ S n where
  toFun := Quotient.lift (fun s => otup Γ (s ∘ σ)) (by rintro _ _ ⟨g, rfl⟩; exact otup_smul g _)
  invFun := Quotient.lift (fun s => otup Γ (s ∘ σ.symm)) (by rintro _ _ ⟨g, rfl⟩; exact otup_smul g _)
  left_inv x := by
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    show otup Γ ((s ∘ σ) ∘ σ.symm) = otup Γ s
    rw [Function.comp_assoc, σ.self_comp_symm, Function.comp_id]
  right_inv x := by
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    show otup Γ ((s ∘ σ.symm) ∘ σ) = otup Γ s
    rw [Function.comp_assoc, σ.symm_comp_self, Function.comp_id]

theorem operm_otup (σ : Equiv.Perm (Fin n)) (s : Fin n → S) :
    operm Γ S σ (otup Γ s) = otup Γ (s ∘ σ) := rfl

omit [CommRing R] in
theorem inv_out {F : (Fin n → S) → R} (hF : ∀ (g : Γ) s, F (g • s) = F s) (s : Fin n → S) :
    F (otup Γ s).out = F s := by
  obtain ⟨g, hg⟩ := exists_out (Γ := Γ) s
  rw [← hg, hF]

theorem pairing_sec (F : (Fin n → S) → R) (c : Tup Γ S n →₀ R) :
    linearCombination R F (sec R Γ S n c) = c.sum fun x a => a * F x.out := by
  rw [sec, lmapDomain_apply, linearCombination_mapDomain, linearCombination_apply]
  rfl

namespace Rounding

variable {M : InvariantMean G R} (K : Rounding Γ S Y M)

theorem coeff_perm (v : Fin n → Y) (σ : Equiv.Perm (Fin n)) :
    K.coeff (v ∘ σ) = mapDomain (operm Γ S σ) (K.coeff v) := by
  ext x
  obtain ⟨y, rfl⟩ := (operm Γ S σ).surjective x
  obtain ⟨s, rfl⟩ := Quotient.mk''_surjective y
  exact (K.weight_perm v σ s).trans
    (mapDomain_apply_of_injective (operm Γ S σ).injective (K.coeff v) (Quotient.mk'' s)).symm

/-- **The pairing of the smeared chain with an alternating function.** -/
theorem pairing_smear {F : (Fin n → S) → R} (hF : ∀ (g : Γ) s, F (g • s) = F s)
    {σ : Equiv.Perm (Fin n)} (hσ : ∀ s, F (s ∘ σ) = - F s) (v : Fin n → Y) :
    linearCombination R F (K.smear v (v ∘ σ)) = 2 * (K.coeff v).sum fun x a => a * F x.out := by
  have h : ∀ x : Tup Γ S n, F (operm Γ S σ x).out = - F x.out := fun x => by
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    show F (otup Γ (s ∘ σ)).out = - F (otup Γ s).out
    rw [inv_out hF, inv_out hF, hσ]
  rw [smear, map_sub, map_sub, pairing_sec, pairing_sec, K.coeff_perm, sum_mapDomain_index
    (fun _ => zero_mul _) (fun _ _ _ => add_mul _ _ _)]
  simp only [h, mul_neg, Finsupp.sum, Finset.sum_neg_distrib]
  ring

/-- **The norm of the smeared chain.** -/
theorem l1_smear_le [LinearOrder R] [IsStrictOrderedRing R] (hM : ∀ A, 0 ≤ M.m A) (v : Fin n → Y)
    (σ : Equiv.Perm (Fin n)) : l1 (K.smear v (v ∘ σ)) ≤ 2 * (K.coeff v).sum fun _ a => a := by
  have h0 : ∀ v : Fin n → Y, l1 (sec R Γ S n (K.coeff v)) ≤ (K.coeff v).sum fun _ a => a := fun v => by
    refine (l1_mapDomain_le _ _).trans (le_of_eq ?_)
    refine Finsupp.sum_congr fun x _ => abs_of_nonneg ?_
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    exact hM _
  have h1 : ((K.coeff (v ∘ σ)).sum fun _ a => a) = (K.coeff v).sum fun _ a => a := by
    rw [K.coeff_perm, sum_mapDomain_index (fun _ => rfl) fun _ _ _ => rfl]
  rw [smear, map_sub, two_mul]
  have hs : ∀ a b : C R S n, l1 (a - b) ≤ l1 a + l1 b := fun a b => by
    rw [sub_eq_add_neg]
    exact (l1_add_le _ _).trans (by rw [l1_neg])
  refine (hs _ _).trans (add_le_add (h0 v) ((h0 _).trans h1.le))

end Rounding

end MathlibExt.CuspChains
