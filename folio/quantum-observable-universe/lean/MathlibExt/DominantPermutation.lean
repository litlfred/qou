/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.MixedJacobiTrudiValue
import Mathlib.Algebra.Order.Rearrangement

set_option autoImplicit false

/-!
# A determinant with one dominant permutation

If the entry in row `i` and column `j` is `T ^ e i j` times a power series in `T`, and the sum of the
exponents over the identity is less than the sum over every other permutation, then the determinant is
`T ^ ∑ e i i` times a power series whose constant term is the product of the constant terms on the diagonal
(`dominant`). For exponents `r i + c i * j + j ^ 2` with `c` strictly decreasing the identity dominates
(`identity_dominates`).
-/

namespace MathlibExt.MeridianDeterminant

open Finset Equiv

variable {A B : Type*} [CommRing A] [CommRing B]

theorem prod_zpow_units {ι : Type*} (T : Bˣ) (s : Finset ι) (f : ι → ℤ) :
    ∏ i ∈ s, T ^ f i = T ^ ∑ i ∈ s, f i := by
  induction s using Finset.cons_induction with
  | empty => simp
  | cons a s ha ih => rw [prod_cons, sum_cons, ih, zpow_add]

theorem dominant {n : ℕ} (φ : A →+* B) (T : Bˣ) (t : A) (ht : φ t = T) (m : ℕ → Fin n → B)
    (e : Fin n → ℕ → ℤ) (g : Fin n → ℕ → A) (hm : ∀ j i, m j i = ((T ^ e i j : Bˣ) : B) * φ (g i j))
    (hlt : ∀ σ : Perm (Fin n), σ ≠ 1 → ∑ i, e i i < ∑ i, e i (σ i)) :
    ∃ r, D n m = ((T ^ (∑ i, e i i) : Bˣ) : B) * φ (∏ i, g i i + t * r) := by
  have h : ∀ σ : Perm (Fin n), σ ≠ 1 → ∃ r, (Perm.sign σ : ℤ) • ∏ i, m (σ i) i =
      ((T ^ (∑ i, e i i) : Bˣ) : B) * φ (t * r) := fun σ hσ => by
    obtain ⟨d, hd⟩ : ∃ d : ℕ, ∑ i, e i (σ i) = ∑ i, e i i + (d + 1 : ℕ) :=
      ⟨(∑ i, e i (σ i) - ∑ i, e i i - 1).toNat, by have := hlt σ hσ; omega⟩
    refine ⟨(Perm.sign σ : ℤ) • (t ^ d * ∏ i, g i (σ i)), ?_⟩
    have h1 : ∏ i, ((T ^ e i (σ i) : Bˣ) : B) = ((T ^ (∑ i, e i i) : Bˣ) : B) * (T : B) ^ (d + 1) := by
      rw [← Units.coe_prod, prod_zpow_units, hd, zpow_add, Units.val_mul, zpow_natCast,
        Units.val_pow_eq_pow_val]
    rw [prod_congr rfl fun i _ => hm (σ i) i, prod_mul_distrib, h1, ← map_prod, ← ht, ← map_pow,
      mul_smul_comm, map_zsmul, mul_assoc, ← map_mul, ← mul_smul_comm, ← map_zsmul, pow_succ']
    simp only [zsmul_eq_mul, map_mul, map_intCast]
    ring
  choose! r hr using h
  refine ⟨∑ σ ∈ univ.erase (1 : Perm (Fin n)), r σ, ?_⟩
  rw [D, StandardMonomial.dt_apply, ← add_sum_erase _ _ (mem_univ 1),
    sum_congr rfl fun σ hσ => hr σ (ne_of_mem_erase hσ), ← mul_sum, ← map_sum, ← mul_sum, map_add, mul_add]
  congr 1
  simp only [Perm.sign_one, Units.val_one, one_smul, Perm.coe_one, id]
  rw [prod_congr rfl fun (i : Fin n) _ => hm (i : ℕ) i, prod_mul_distrib, ← Units.coe_prod, prod_zpow_units, map_prod]

/-- The identity is the cheapest permutation for the exponents `r i + c i * j + j ^ 2`. -/
theorem identity_dominates {n : ℕ} (r c : Fin n → ℤ) (hc : StrictAnti c) (σ : Perm (Fin n)) (hσ : σ ≠ 1) :
    ∑ i, (r i + c i * (i : ℕ) + ((i : ℕ) : ℤ) ^ 2) <
      ∑ i, (r i + c i * (σ i : ℕ) + ((σ i : ℕ) : ℤ) ^ 2) := by
  have h2 : ∑ i, ((σ i : ℕ) : ℤ) ^ 2 = ∑ i : Fin n, ((i : ℕ) : ℤ) ^ 2 :=
    Equiv.sum_comp σ fun i : Fin n => ((i : ℕ) : ℤ) ^ 2
  have hi : StrictMono fun i : Fin n => ((i : ℕ) : ℤ) := fun a b h => Int.ofNat_lt.2 h
  have h3 : ∑ i, c i * (i : ℕ) < ∑ i, c i * ((σ i : ℕ) : ℤ) := by
    refine (Antivary.sum_mul_lt_sum_mul_comp_perm_iff (f := c) (g := fun i : Fin n => ((i : ℕ) : ℤ)) (σ := σ)
      (hc.antitone.antivary hi.monotone)).2 fun h => hσ ?_
    have hm : Monotone σ := fun a b hab => by
      rcases hab.eq_or_lt with rfl | hab
      · exact le_rfl
      · by_contra hlt
        have := h (i := b) (j := a) (by simpa using hlt)
        exact absurd (hc hab) (not_lt.2 this)
    exact Equiv.ext fun i => by
      have h4 := Subsingleton.elim ((hm.strictMono_of_injective σ.injective).orderIsoOfSurjective σ σ.surjective)
        (OrderIso.refl (Fin n))
      exact congrFun (congrArg DFunLike.coe h4) i
  simp only [sum_add_distrib, h2]
  linarith

end MathlibExt.MeridianDeterminant
