/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.OverlapCount
import MathlibExt.PermutationLengthOverlap
import Mathlib.Analysis.Complex.Norm

/-!
# The second moment of a character value is small

Archimedean step: T3 `norm_sum_sub_le`

For a central function `ψ` on `S_q` that is small on long permutations and nearly multiplicative on
disjoint ones, the average of `ψ(g⁻¹ τ g τ⁻¹)` over `τ` is close to `|ψ(g)|²`. Conjugates of `g` that
move `j ≥ 1` points of `g` have probability `O(q⁻ʲ)`, and the product `g⁻¹ τ g τ⁻¹` then loses at
most `2 (j - 1)` in length, so each such `j` contributes `O(q⁻¹)` relative to `q^{-|g|}`.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset Equiv MathlibExt.PermutationLengthOverlap MathlibExt.OverlapCount

theorem norm_sum_sub_le {q n : ℕ} (hq : 0 < q) {r C δ : ℝ} (hr : 0 < r) (hrq : r ^ 2 * q = 1)
    (hC : 0 ≤ C) (hδ : 0 ≤ δ) {ψ : Perm (Fin q) → ℂ}
    (hψ : ∀ ρ, len ρ ≤ n → ‖ψ ρ‖ ≤ C * r ^ len ρ)
    (hmul : ∀ ρ σ : Perm (Fin q), ρ.Disjoint σ → len (ρ * σ) ≤ n →
      ‖ψ (ρ * σ) - ψ ρ * ψ σ‖ ≤ δ * r ^ len (ρ * σ))
    (hconj : ∀ σ τ : Perm (Fin q), ψ (τ * σ * τ⁻¹) = ψ σ)
    (hinv : ∀ σ : Perm (Fin q), ψ σ⁻¹ = star (ψ σ)) (g : Perm (Fin q)) (hg : 2 * len g ≤ n) :
    ‖∑ τ : Perm (Fin q), (ψ (g⁻¹ * (τ * g * τ⁻¹)) - star (ψ g) * ψ g)‖ ≤
      q.factorial * ((δ + (C + C ^ 2) *
        (∑ j ∈ range n, ((n : ℝ) ^ (j + 1)) ^ 2 * ((j : ℝ) + 1) ^ (j + 1)) / q) *
          r ^ (2 * len g)) := by
  have hq0 : (0 : ℝ) < q := by exact_mod_cast hq
  have hq1 : (1 : ℝ) ≤ q := by exact_mod_cast hq
  have hr1 : r ≤ 1 := by
    by_contra h
    nlinarith [not_le.1 h]
  set R : ℝ := r ^ (2 * len g) with hR
  have hR0 : 0 < R := pow_pos hr _
  let A := g.support
  let ov : Perm (Fin q) → ℕ := fun τ => (A ∩ A.map τ.toEmbedding).card
  have hsupp : ∀ τ : Perm (Fin q), (g⁻¹.support ∩ (τ * g * τ⁻¹).support) =
      A ∩ A.map τ.toEmbedding := fun τ => by
    rw [Perm.support_inv, Perm.support_conj]
  have hAn : A.card ≤ n := (support_card_le g).trans hg
  -- one permutation
  have hterm : ∀ τ : Perm (Fin q), ‖ψ (g⁻¹ * (τ * g * τ⁻¹)) - star (ψ g) * ψ g‖ ≤
      δ * R + (C + C ^ 2) * R * ∑ j ∈ range n, if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0 := by
    intro τ
    have hup : len (g⁻¹ * (τ * g * τ⁻¹)) ≤ 2 * len g := by
      have := len_mul_le g⁻¹ (τ * g * τ⁻¹)
      rw [len_inv, len_conj] at this; omega
    have hlow := le_len_mul g⁻¹ (τ * g * τ⁻¹)
    rw [len_inv, len_conj, hsupp] at hlow
    have hsum0 : 0 ≤ ∑ j ∈ range n, if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0 :=
      sum_nonneg fun j _ => by split_ifs <;> positivity
    have hCC : 0 ≤ C + C ^ 2 := by positivity
    rcases Nat.eq_zero_or_pos (ov τ) with h0 | h0
    · have hdisj : (g⁻¹).Disjoint (τ * g * τ⁻¹) := by
        rw [Perm.disjoint_iff_disjoint_support, disjoint_iff_inter_eq_empty, hsupp]
        exact card_eq_zero.1 h0
      have h1 : len (g⁻¹ * (τ * g * τ⁻¹)) = 2 * len g := by
        have : (A ∩ A.map τ.toEmbedding).card = 0 := h0
        omega
      have h2 := hmul _ _ hdisj (hup.trans hg)
      rw [hinv, hconj, h1] at h2
      exact h2.trans (le_add_of_nonneg_right (mul_nonneg (mul_nonneg hCC hR0.le) hsum0))
    · obtain ⟨i, hi⟩ : ∃ i, ov τ = i + 1 := ⟨ov τ - 1, by omega⟩
      have hin : i < n := by
        have : ov τ ≤ A.card := card_le_card inter_subset_left
        omega
      have hqi : (1 : ℝ) ≤ (q : ℝ) ^ i := one_le_pow₀ hq1
      have hlen : 2 * len g ≤ len (g⁻¹ * (τ * g * τ⁻¹)) + 2 * i := by
        have : (A ∩ A.map τ.toEmbedding).card = i + 1 := hi
        omega
      have hpow : r ^ len (g⁻¹ * (τ * g * τ⁻¹)) ≤ R * (q : ℝ) ^ i := by
        have h3 : (r ^ 2) ^ i * (q : ℝ) ^ i = 1 := by rw [← mul_pow, hrq, one_pow]
        calc r ^ len (g⁻¹ * (τ * g * τ⁻¹)) =
            r ^ (len (g⁻¹ * (τ * g * τ⁻¹)) + 2 * i) * (q : ℝ) ^ i := by
              rw [pow_add, pow_mul r 2 i, mul_assoc (r ^ _), h3, mul_one]
          _ ≤ R * (q : ℝ) ^ i :=
              mul_le_mul_of_nonneg_right (pow_le_pow_of_le_one hr.le hr1 hlen) (by positivity)
      have h4 : ‖ψ (g⁻¹ * (τ * g * τ⁻¹))‖ ≤ C * (R * (q : ℝ) ^ i) :=
        (hψ _ (hup.trans hg)).trans (mul_le_mul_of_nonneg_left hpow hC)
      have h5 : ‖star (ψ g) * ψ g‖ ≤ C ^ 2 * (R * (q : ℝ) ^ i) := by
        rw [norm_mul, norm_star]
        have h6 := hψ g (by omega)
        calc ‖ψ g‖ * ‖ψ g‖ ≤ (C * r ^ len g) * (C * r ^ len g) :=
              mul_le_mul h6 h6 (norm_nonneg _) (by positivity)
          _ = C ^ 2 * (R * 1) := by rw [hR]; ring
          _ ≤ _ := by gcongr
      have h7 : (q : ℝ) ^ i ≤ ∑ j ∈ range n, if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0 := by
        refine le_trans (le_of_eq ?_) (single_le_sum (f := fun j =>
          if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0)
          (fun j _ => by (try dsimp only); split_ifs <;> positivity) (mem_range.2 hin))
        simp [hi]
      calc _ ≤ C * (R * (q : ℝ) ^ i) + C ^ 2 * (R * (q : ℝ) ^ i) :=
            (norm_sub_le _ _).trans (add_le_add h4 h5)
        _ = (C + C ^ 2) * R * (q : ℝ) ^ i := by ring
        _ ≤ (C + C ^ 2) * R * _ := mul_le_mul_of_nonneg_left h7 (by positivity)
        _ ≤ _ := le_add_of_nonneg_left (by positivity)
  -- all permutations
  have hcount : ∀ j ∈ range n, ∑ τ : Perm (Fin q), (if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0) ≤
      q.factorial * (((n : ℝ) ^ (j + 1)) ^ 2 * ((j : ℝ) + 1) ^ (j + 1)) / q := fun j _ => by
    rw [← sum_filter, sum_const, nsmul_eq_mul, le_div_iff₀ hq0, mul_assoc, ← pow_succ]
    have h1 := card_overlap A (j + 1)
    rw [Fintype.card_fin] at h1
    have h2 : (A.card ^ (j + 1)) ^ 2 * (j + 1) ^ (j + 1) * q.factorial ≤
        (n ^ (j + 1)) ^ 2 * (j + 1) ^ (j + 1) * q.factorial := by gcongr
    have h3 := h1.trans h2
    calc _ = (((univ.filter fun σ : Perm (Fin q) =>
          j + 1 ≤ (A ∩ A.map σ.toEmbedding).card).card * q ^ (j + 1) : ℕ) : ℝ) := by push_cast; rfl
      _ ≤ (((n ^ (j + 1)) ^ 2 * (j + 1) ^ (j + 1) * q.factorial : ℕ) : ℝ) := by exact_mod_cast h3
      _ = _ := by push_cast; ring
  calc _ ≤ ∑ τ : Perm (Fin q), (δ * R + (C + C ^ 2) * R *
          ∑ j ∈ range n, if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0) :=
        (norm_sum_le _ _).trans (sum_le_sum fun τ _ => hterm τ)
    _ = q.factorial * (δ * R) + (C + C ^ 2) * R *
          ∑ j ∈ range n, ∑ τ : Perm (Fin q), (if j + 1 ≤ ov τ then (q : ℝ) ^ j else 0) := by
        rw [sum_add_distrib, sum_const, card_univ, Fintype.card_perm, Fintype.card_fin,
          nsmul_eq_mul, ← mul_sum, sum_comm]
    _ ≤ q.factorial * (δ * R) + (C + C ^ 2) * R * ∑ j ∈ range n,
          q.factorial * (((n : ℝ) ^ (j + 1)) ^ 2 * ((j : ℝ) + 1) ^ (j + 1)) / q := by
        gcongr with j hj
        exact hcount j hj
    _ = _ := by
        rw [← sum_div, ← mul_sum]; ring

end QOU.Observations.BianeConcentration
