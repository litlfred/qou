/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.JucysMurphyMoments
import MathlibExt.PermutationLengthOverlap

/-!
# Products of star transpositions

The power `J^l` of the last Jucys–Murphy element of `S_{q+1}` is the sum of the products
`(w_1 q)(w_2 q) ⋯ (w_l q)` over all words `w` of length `l` in `{0, …, q - 1}`. If `w` has `d`
different letters and product `π`, then `2 d ≤ l + |π|`, since a new letter raises both `l` and `|π|`
by one. Together with `Σ_w q^{-d(w)} ≤ l!` this bounds the coefficients of `J^l` on average:
`Σ_π J^l(π) r^{|π|} ≤ l! r^{-l}` for `r = q^{-1/2}`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.GelfandZetlinTrace

open Equiv Finset MonoidAlgebra MathlibExt.PermutationLengthOverlap
open QOU.BraidKnot.JucysMurphy (jucysMurphy)

/-- The product of the star transpositions of a word. -/
def starProd {q : ℕ} : (l : ℕ) → (Fin l → Fin q) → Perm (Fin (q + 1))
  | 0, _ => 1
  | l + 1, w => swap (w 0).castSucc (Fin.last q) * starProd l (Fin.tail w)

/-- The number of different letters of a word. -/
def letters {q l : ℕ} (w : Fin l → Fin q) : ℕ := (univ.image w).card

theorem image_cons {q l : ℕ} (i : Fin q) (w : Fin l → Fin q) :
    univ.image (Fin.cons i w : Fin (l + 1) → Fin q) = insert i (univ.image w) := by
  ext x
  simp [Fin.exists_fin_succ, eq_comm]

theorem letters_le {q l : ℕ} (w : Fin l → Fin q) : letters w ≤ l :=
  card_image_le.trans (card_fin l).le

theorem starProd_fixes {q : ℕ} : ∀ (l : ℕ) (w : Fin l → Fin q) (i : Fin q), i ∉ univ.image w →
    starProd l w i.castSucc = i.castSucc
  | 0, _, _, _ => rfl
  | l + 1, w, i, hi => by
    have h0 : i ≠ w 0 := fun h => hi (mem_image.2 ⟨0, mem_univ _, h.symm⟩)
    have h1 : i ∉ univ.image (Fin.tail w) := fun h => by
      obtain ⟨j, -, hj⟩ := mem_image.1 h
      exact hi (mem_image.2 ⟨j.succ, mem_univ _, hj⟩)
    rw [starProd, Perm.mul_apply, starProd_fixes l _ i h1,
      swap_apply_of_ne_of_ne (fun h => h0 (Fin.castSucc_injective q h)) (Fin.castSucc_lt_last i).ne]

theorem len_swap {D : Type} [Fintype D] [DecidableEq D] {a b : D} (h : a ≠ b) : len (swap a b) = 1 := by
  rw [len, Perm.card_support_swap h, (Perm.isCycle_swap h).cycleType, Multiset.card_singleton]

theorem two_mul_letters_le {q : ℕ} : ∀ (l : ℕ) (w : Fin l → Fin q),
    2 * letters w ≤ l + len (starProd l w) ∧ len (starProd l w) ≤ l
  | 0, w => by simp [letters, starProd, len]
  | l + 1, w => by
    obtain ⟨h1, h2⟩ := two_mul_letters_le l (Fin.tail w)
    have hne : (w 0).castSucc ≠ Fin.last q := (Fin.castSucc_lt_last _).ne
    set s := swap (w 0).castSucc (Fin.last q) with hs
    set π := starProd l (Fin.tail w)
    have hls : len s = 1 := len_swap hne
    have h3 : len (s * π) ≤ len s + len π := len_mul_le s π
    have himg : univ.image w = insert (w 0) (univ.image (Fin.tail w)) := by
      rw [← image_cons, Fin.cons_self_tail]
    change 2 * (univ.image w).card ≤ l + 1 + len (s * π) ∧ len (s * π) ≤ l + 1
    refine ⟨?_, by omega⟩
    rw [himg]
    unfold letters at h1
    by_cases hw : w 0 ∈ univ.image (Fin.tail w)
    · rw [insert_eq_of_mem hw]
      have h4 : len (s⁻¹ * (s * π)) ≤ len s⁻¹ + len (s * π) := len_mul_le _ _
      rw [inv_mul_cancel_left, len_inv, hls] at h4
      omega
    · rw [card_insert_of_notMem hw]
      have h5 : (s.support ∩ π.support).card ≤ 1 := by
        refine card_le_one_iff_subset_singleton.2 ⟨Fin.last q, fun x hx => ?_⟩
        obtain ⟨hx1, hx2⟩ := mem_inter.1 hx
        rw [hs, Perm.support_swap hne, mem_insert, mem_singleton] at hx1
        rcases hx1 with rfl | rfl
        · exact absurd (starProd_fixes l _ _ hw) (Perm.mem_support.1 hx2)
        · exact mem_singleton_self _
      have h6 := le_len_mul s π
      omega

/-- `Σ_w q^{-d(w)} ≤ l!`. -/
theorem sum_letters_le {q : ℕ} (hq : 0 < q) {r : ℚ} (hr : r * q = 1) : ∀ l : ℕ,
    ∑ w : Fin l → Fin q, r ^ letters w ≤ l.factorial := by
  have hq0 : (0 : ℚ) < q := by exact_mod_cast hq
  have hr0 : 0 < r := by
    by_contra h
    nlinarith [not_lt.1 h]
  intro l
  induction l with
  | zero => simp [letters]
  | succ l ih =>
    rw [← (Fin.consEquiv fun _ : Fin (l + 1) => Fin q).sum_comp, Fintype.sum_prod_type, sum_comm]
    have hw : ∀ w : Fin l → Fin q, ∑ i : Fin q, r ^ letters (Fin.cons i w : Fin (l + 1) → Fin q) ≤
        ((l + 1 : ℕ) : ℚ) * r ^ letters w := by
      intro w
      have hrew : ∀ i : Fin q, r ^ letters (Fin.cons i w : Fin (l + 1) → Fin q) ≤
          (if i ∈ univ.image w then r ^ letters w else 0) + r ^ letters w * r := fun i => by
        rw [letters, image_cons]
        split_ifs with h
        · rw [insert_eq_of_mem h]; exact le_add_of_nonneg_right (by positivity)
        · rw [card_insert_of_notMem h, pow_succ, zero_add]; exact le_rfl
      refine (sum_le_sum fun i _ => hrew i).trans ?_
      rw [sum_add_distrib, sum_ite_mem, univ_inter, sum_const, sum_const, card_univ, Fintype.card_fin,
        nsmul_eq_mul, nsmul_eq_mul]
      have h1 : ((univ.image w).card : ℚ) ≤ l := by exact_mod_cast letters_le w
      have h2 : 0 < r ^ letters w := by positivity
      have h3 : (q : ℚ) * (r ^ letters w * r) = r ^ letters w := by
        rw [mul_left_comm, mul_comm (q : ℚ) r, hr, mul_one]
      rw [h3]; push_cast
      nlinarith
    calc _ ≤ ∑ w : Fin l → Fin q, ((l + 1 : ℕ) : ℚ) * r ^ letters w := sum_le_sum fun w _ => hw w
      _ = ((l + 1 : ℕ) : ℚ) * ∑ w : Fin l → Fin q, r ^ letters w := by rw [mul_sum]
      _ ≤ ((l + 1 : ℕ) : ℚ) * l.factorial := by gcongr
      _ = _ := by rw [Nat.factorial_succ]; push_cast; ring

/-- `J^l` as a sum over words. -/
theorem jucysMurphy_last_pow {k : Type} [CommRing k] (q : ℕ) : ∀ l : ℕ,
    jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l =
      ∑ w : Fin l → Fin q, single (starProd l w) 1
  | 0 => by simp only [pow_zero, starProd, univ_unique, sum_singleton]; rfl
  | l + 1 => by
    have hJ : jucysMurphy (k := k) (q + 1) (Fin.last q) =
        ∑ i : Fin q, single (swap i.castSucc (Fin.last q)) 1 := by
      have hu : (univ.filter fun j : Fin (q + 1) => j.val < (Fin.last q).val) =
          univ.map (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) := by
        ext j
        simp only [mem_filter, mem_univ, true_and, mem_map]
        refine ⟨fun h => ⟨⟨j.val, h⟩, rfl⟩, ?_⟩
        rintro ⟨i, rfl⟩
        exact i.2
      rw [jucysMurphy, hu, sum_map]; rfl
    rw [pow_succ', jucysMurphy_last_pow q l, hJ, sum_mul_sum,
      ← (Fin.consEquiv fun _ : Fin (l + 1) => Fin q).sum_comp, Fintype.sum_prod_type]
    refine sum_congr rfl fun i _ => sum_congr rfl fun w _ => ?_
    rw [single_mul_single, one_mul]
    rfl

theorem len_incl {q : ℕ} (σ : Perm (Fin q)) : len (incl q σ) = len σ := by
  have h1 : (incl q σ).support.card = σ.support.card := by
    rw [incl, Perm.viaEmbeddingHom_apply, Perm.viaEmbedding]
    convert Perm.card_support_extend_domain (Equiv.ofInjective (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)).injective)
  have h2 : (incl q σ).cycleType = σ.cycleType := by
    rw [incl, Perm.viaEmbeddingHom_apply, Perm.viaEmbedding]
    convert Perm.cycleType_extendDomain (Equiv.ofInjective (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)) (Fin.castSuccEmb : Fin q ↪ Fin (q + 1)).injective)
  rw [len, len, h1, h2]

/-- The coefficient of `σ` in `J^l`. -/
noncomputable def starCoeff (k : Type) [CommRing k] (q l : ℕ) (σ : Perm (Fin q)) : k :=
  (jucysMurphy (k := k) (q + 1) (Fin.last q) ^ l).coeff (incl q σ)

/-- `J^l(σ)` counts the words whose product is `σ`. -/
theorem starCoeff_eq (k : Type) [CommRing k] (q l : ℕ) (σ : Perm (Fin q)) :
    starCoeff k q l σ = ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : k) := by
  rw [starCoeff, jucysMurphy_last_pow, MonoidAlgebra.coeff_sum, Finsupp.finset_sum_apply, card_filter]
  push_cast
  refine sum_congr rfl fun w _ => ?_
  exact Finsupp.single_apply

/-- Regrouping a sum over `S_q` with weights `J^l(σ)` as a sum over words. -/
theorem sum_starCoeff_le {R : Type} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q l : ℕ)
    (a : Perm (Fin q) → R) (c : ℕ → R) (hc : ∀ m, 0 ≤ c m)
    (hab : ∀ σ, len σ ≤ l →
      a σ ≤ c (len σ)) :
    ∑ σ : Perm (Fin q),
        ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : R) * a σ ≤
      ∑ w : Fin l → Fin q, c (len (starProd l w)) := by
  have h1 : ∀ σ : Perm (Fin q),
      ((univ.filter fun w : Fin l → Fin q => starProd l w = incl q σ).card : R) * a σ =
        ∑ w : Fin l → Fin q, if starProd l w = incl q σ then a σ else 0 := fun σ => by
    rw [← sum_filter, sum_const, nsmul_eq_mul]
  simp only [h1]
  rw [sum_comm]
  refine sum_le_sum fun w _ => ?_
  by_cases h : ∃ σ, starProd l w = incl q σ
  · obtain ⟨σ, hσ⟩ := h
    rw [sum_eq_single σ, if_pos hσ, hσ, len_incl]
    · exact hab σ (by rw [← len_incl, ← hσ]; exact (two_mul_letters_le l w).2)
    · exact fun τ _ hτ => if_neg fun h => hτ (incl_injective q (h.symm.trans hσ))
    · exact fun h => absurd (mem_univ _) h
  · push_neg at h
    rw [sum_eq_zero fun σ _ => if_neg (h σ)]
    exact hc _

end QOU.BraidKnot.GelfandZetlinTrace
