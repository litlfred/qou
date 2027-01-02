/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.HookProductHLF
import BraidKnotOctonion.SYTHookGNWRatio
import HeckeTemperleyLieb.YoungDiagramAddCell

/-!
# How the hook product changes when a cell is added

Let `L_j = μ_j - j` be the shifted row lengths of a Young diagram `μ`, for `j < K`, where row `K - 1`
is empty, and let `s` be an addable cell in row `r`, with content `x = L_r`. Then
`H(μ) / H(μ + s) = (x + K)⁻¹ ∏_{j ≠ r} (x - L_j + 1) / (x - L_j)`.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HookProductRatio

open Finset QOU.Mathlib QOU.Mathlib.SYTBetaLagrange
open QOU.BraidKnot.IdentityI (prodHooks)

/-- The row lengths, padded with empty rows to length `K`. -/
def rows (μ : YoungDiagram) (K : ℕ) : List ℕ := (List.range K).map μ.rowLen

theorem length_rows (μ : YoungDiagram) (K : ℕ) : (rows μ K).length = K := by simp [rows]

theorem getD_rows (μ : YoungDiagram) {K i : ℕ} (h : i < K) : (rows μ K).getD i 0 = μ.rowLen i := by
  simp [rows, List.getD_eq_getElem?_getD, h]

theorem sorted_rows (μ : YoungDiagram) (K : ℕ) : (rows μ K).Pairwise (· ≥ ·) := by
  refine List.pairwise_map.2 (List.pairwise_lt_range.imp fun h => ?_)
  exact μ.rowLen_anti _ _ h.le

theorem colLen_rows (μ : YoungDiagram) {K : ℕ} (hK : μ.colLen 0 ≤ K) (j : ℕ) :
    IdentityI.colLen (rows μ K) j = μ.colLen j := by
  have hc : K = μ.colLen 0 + (K - μ.colLen 0) := by omega
  have h1 : rows μ K = μ.rowLens ++ List.replicate (K - μ.colLen 0) 0 := by
    rw [rows, YoungDiagram.rowLens]
    conv_lhs => rw [hc, List.range_add, List.map_append, List.map_map]
    congr 1
    refine List.eq_replicate_iff.2 ⟨by simp, fun a ha => ?_⟩
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 ha
    refine Nat.eq_zero_of_not_pos fun h => ?_
    have : μ.colLen 0 + i < μ.colLen 0 := (rowLen_pos_iff μ _).1 h
    omega
  rw [h1, IdentityI.colLen, List.filter_append, List.length_append]
  have h2 : (List.replicate (K - μ.colLen 0) 0).filter (fun p => j < p) = [] := by
    simp
  rw [h2, List.length_nil, add_zero]
  exact colLen_rowLens μ j

theorem prodHooks_rows (μ : YoungDiagram) {K : ℕ} (hK : μ.colLen 0 ≤ K) :
    prodHooks (rows μ K) = hookProduct μ := by
  have hprod : ∀ (n : ℕ) (f : ℕ → ℕ), ((List.range n).map f).prod = ∏ i ∈ range n, f i :=
    fun n f => by rw [prod_eq_multiset_prod]; rfl
  have key : ∀ (l : List ℕ), (∀ i < l.length, l.getD i 0 = μ.rowLen i) →
      (∀ j, IdentityI.colLen l j = μ.colLen j) →
      prodHooks l = ∏ i ∈ range l.length, ∏ j ∈ range (μ.rowLen i),
        ((μ.rowLen i - j) + (μ.colLen j - i) - 1) := fun l h1 h2 => by
    rw [prodHooks, hprod]
    refine prod_congr rfl fun i hi => ?_
    simp only [h1 i (mem_range.1 hi), h2, hprod]
  rw [HookProductHLF.hookProduct_eq_hookLengthProduct, hookLengthProduct_eq_prodHooks,
    key _ (fun i hi => getD_rows μ (by rwa [length_rows] at hi)) (colLen_rows μ hK),
    key _ (fun i hi => ?_) (colLen_rowLens μ), length_rows, YoungDiagram.length_rowLens]
  · refine (prod_subset (range_subset_range.2 hK) fun i _ hi => ?_).symm
    have : μ.rowLen i = 0 := Nat.eq_zero_of_not_pos fun h =>
      hi (mem_range.2 ((rowLen_pos_iff μ i).1 h))
    rw [this, prod_range_zero]
  · rw [List.getD_eq_getElem?_getD, List.getElem?_eq_getElem hi, Option.getD_some,
      YoungDiagram.get_rowLens]

/-- The shifted row length. -/
def shifted (μ : YoungDiagram) (j : ℕ) : ℤ := (μ.rowLen j : ℤ) - j

theorem hookProduct_ratio (μ : YoungDiagram) {s : ℕ × ℕ} (hs : IsAddableCell μ s) {K : ℕ}
    (hK : μ.colLen 0 < K) :
    (hookProduct μ : ℚ) / hookProduct (addCell μ s hs) =
      (∏ j ∈ (range K).erase s.1, ((shifted μ s.1 : ℚ) - (shifted μ j - 1))) /
        (((shifted μ s.1 : ℚ) + K) * ∏ j ∈ (range K).erase s.1, ((shifted μ s.1 : ℚ) - shifted μ j)) := by
  obtain ⟨r, c⟩ := s
  obtain ⟨hc, hr⟩ := (addable_iff μ r c).1 hs
  have hrK : r < K := by
    rcases hr with rfl | hr
    · omega
    · have := (rowLen_pos_iff μ (r - 1)).1 (by omega); omega
  set ν := addCell μ (r, c) hs with hν
  have hrow : ∀ i, ν.rowLen i = if i = r then μ.rowLen r + 1 else μ.rowLen i := by
    intro i
    refine eq_of_forall_lt_iff fun j => ?_
    rw [← YoungDiagram.mem_iff_lt_rowLen, mem_addCell]
    split_ifs with h
    · subst h; rw [Prod.mk.injEq, YoungDiagram.mem_iff_lt_rowLen]; omega
    · rw [Prod.mk.injEq, YoungDiagram.mem_iff_lt_rowLen]; omega
  have hνK : ν.colLen 0 ≤ K := by
    by_contra h
    have h1 := (rowLen_pos_iff ν K).2 (by omega)
    rw [hrow, if_neg hrK.ne'] at h1
    have := (rowLen_pos_iff μ K).1 h1
    omega
  set l := rows ν K with hl
  have hlr : l.getD r 0 = μ.rowLen r + 1 := by rw [hl, getD_rows ν hrK, hrow, if_pos rfl]
  have hset : l.set r (l.getD r 0 - 1) = rows μ K := by
    refine List.ext_getElem (by simp [hl, rows]) fun i h1 h2 => ?_
    rw [List.getElem_set]
    simp only [hlr]
    simp only [hl, rows, List.getElem_map, List.getElem_range, hrow]
    by_cases h3 : r = i
    · subst h3; rw [if_pos rfl, Nat.add_sub_cancel]
    · rw [if_neg h3, if_neg (Ne.symm h3)]
  have hlen : l.length = K := length_rows ν K
  have hs1 := sorted_rows ν K
  have hs2 := sorted_rows μ K
  -- factorial and gap ratios
  have hf := betaFactProd_ratio l r (by omega) (by omega)
  have hg := gap_ratio_prod l hs1 r (by omega) (by omega)
  simp only [prod_div_distrib] at hg
  rw [hset] at hf hg
  have hg1 := betaProdGap_cast_pairs l hs1
  have hg2 := betaProdGap_cast_pairs (rows μ K) hs2
  rw [length_rows] at hg2
  rw [hlen] at hg1 hg
  rw [← hg1, ← hg2] at hg
  have hp1 : (hookProduct ν : ℚ) * SYTEnum.betaProdGap l = SYTEnum.betaFactProd l := by
    rw [← prodHooks_rows ν hνK]; exact_mod_cast SYTEnum.prodHooks_mul_betaProdGap l hs1
  have hp2 : (hookProduct μ : ℚ) * SYTEnum.betaProdGap (rows μ K) =
      SYTEnum.betaFactProd (rows μ K) := by
    rw [← prodHooks_rows μ hK.le]; exact_mod_cast SYTEnum.prodHooks_mul_betaProdGap _ hs2
  have hb : betaNat l r = (shifted μ r : ℚ) + K := by
    rw [betaNat_eq, betaNatVal, hlr, hlen, shifted]
    have : ((K - 1 - r : ℕ) : ℚ) = K - 1 - r := by
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega), Nat.cast_one]
    push_cast; rw [this]; ring
  have hbj : ∀ j ∈ (range K).erase r, betaNat l j = (shifted μ j : ℚ) + K - 1 := fun j hj => by
    obtain ⟨hjr, hj⟩ := mem_erase.1 hj
    have hj := mem_range.1 hj
    rw [betaNat_eq, betaNatVal, hl, getD_rows ν hj, hrow, if_neg hjr, ← hl, hlen, shifted]
    have : ((K - 1 - j : ℕ) : ℚ) = K - 1 - j := by
      rw [Nat.cast_sub (by omega), Nat.cast_sub (by omega), Nat.cast_one]
    push_cast; rw [this]; ring
  have e1 : ∏ j ∈ (range K).erase r, (betaNat l r - 1 - betaNat l j) =
      ∏ j ∈ (range K).erase r, ((shifted μ r : ℚ) - shifted μ j) :=
    prod_congr rfl fun j hj => by rw [hb, hbj j hj]; ring
  have e2 : ∏ j ∈ (range K).erase r, (betaNat l r - betaNat l j) =
      ∏ j ∈ (range K).erase r, ((shifted μ r : ℚ) - (shifted μ j - 1)) :=
    prod_congr rfl fun j hj => by rw [hb, hbj j hj]; ring
  rw [e1, e2] at hg
  have hGl : (SYTEnum.betaProdGap l : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.2 (SYTEnum.betaProdGap_pos l hs1).ne'
  have hGm : (SYTEnum.betaProdGap (rows μ K) : ℚ) ≠ 0 :=
    Nat.cast_ne_zero.2 (SYTEnum.betaProdGap_pos _ hs2).ne'
  have hFl : (SYTEnum.betaFactProd l : ℚ) ≠ 0 := by
    rw [betaFactProd_cast]
    exact prod_ne_zero_iff.2 fun i _ => Nat.cast_ne_zero.2 (Nat.factorial_ne_zero _)
  rw [← hp2, ← betaNat_eq, hb] at hf
  have hx : (shifted μ r : ℚ) + K ≠ 0 := fun h => hFl (by rw [hf, h, zero_mul])
  have hH : (hookProduct ν : ℚ) ≠ 0 := fun h => hFl (by rw [← hp1, h, zero_mul])
  have hP2 : ∏ j ∈ (range K).erase r, ((shifted μ r : ℚ) - (shifted μ j - 1)) ≠ 0 := fun h => by
    rw [h, div_zero] at hg
    exact (div_ne_zero hGm hGl) hg
  have hP1 : ∏ j ∈ (range K).erase r, ((shifted μ r : ℚ) - shifted μ j) ≠ 0 := fun h => by
    rw [h, zero_div] at hg
    exact (div_ne_zero hGm hGl) hg
  rw [div_eq_div_iff hGl hP2] at hg
  rw [← hp1] at hf
  change _ = (∏ j ∈ (range K).erase r, _) / (((shifted μ r : ℚ) + K) * ∏ j ∈ (range K).erase r, _)
  rw [div_eq_div_iff hH (mul_ne_zero hx hP1)]
  refine mul_right_cancel₀ (mul_ne_zero hGl hGm) ?_
  linear_combination (-(SYTEnum.betaProdGap l : ℚ) *
    ∏ j ∈ (range K).erase r, ((shifted μ r : ℚ) - shifted μ j)) * hf -
    ((SYTEnum.betaProdGap l : ℚ) * hookProduct ν) * hg

end QOU.BraidKnot.HookProductRatio
