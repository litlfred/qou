/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import BraidKnotOctonion.HookProductRatio
import BraidKnotOctonion.YoungDiagramCornerReindex
import QOU.Core.BianeTransitionMeasure

/-!
# Kerov's formula: the transition measure counts tableaux

The mass that the transition measure of `μ ⊢ q` puts at the content of an addable cell `s` is
`f^{μ + s} / ((q + 1) f^μ)`, where `f` counts standard tableaux. By the hook length formula the
right side is a ratio of hook products, which is a product over the rows of `μ`; the factors of rows
of equal length telescope, and the factors that remain are the local minima and maxima of `μ`.
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset QOU.Mathlib QOU.BraidKnot QOU.BraidKnot.HookProductRatio

variable (μ : YoungDiagram)

theorem shifted_lt {i j : ℕ} (h : i < j) : shifted μ j < shifted μ i := by
  have := μ.rowLen_anti _ _ h.le
  unfold shifted; omega

theorem shifted_injective : Function.Injective (shifted μ) := fun i j h => by
  rcases lt_trichotomy i j with h1 | h1 | h1
  · exact absurd h (shifted_lt μ h1).ne'
  · exact h1
  · exact absurd h (shifted_lt μ h1).ne

theorem mem_minima_iff (x : ℤ) :
    x ∈ minima μ ↔ ∃ s, IsAddableCell μ s ∧ content s = x := by
  simp only [minima, mem_image, addableCells, mem_filter]
  refine exists_congr fun s => and_congr_left fun _ => ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
  exact QOU.Mathlib.isAddableCell_mem_bound h

theorem mem_maxima_iff (y : ℤ) :
    y ∈ maxima μ ↔ ∃ s, IsCornerCell μ s ∧ content s = y := by
  simp only [maxima, mem_image, removableCells, mem_filter]
  exact Iff.rfl

variable {K : ℕ}

theorem minima_eq (hK : μ.colLen 0 < K) : minima μ =
    (range K).image (shifted μ) \ (range K).image (fun j => shifted μ j - 1) := by
  ext x
  rw [mem_minima_iff, mem_sdiff, mem_image, mem_image]
  constructor
  · rintro ⟨⟨i, j⟩, hs, rfl⟩
    obtain ⟨rfl, hi⟩ := (addable_iff μ i j).1 hs
    refine ⟨⟨i, mem_range.2 ?_, rfl⟩, ?_⟩
    · rcases hi with rfl | hi
      · omega
      · have := (rowLen_pos_iff μ (i - 1)).1 (by omega); omega
    · rintro ⟨l, -, hl⟩
      change shifted μ l - 1 = shifted μ i at hl
      have hli : l < i := by
        by_contra h
        rcases (not_lt.1 h).lt_or_eq with h | rfl
        · have := shifted_lt μ h; omega
        · omega
      have h1 : μ.rowLen i < μ.rowLen (i - 1) := hi.resolve_left (by omega)
      have h2 := μ.rowLen_anti l (i - 1) (by omega)
      unfold shifted at hl; omega
  · rintro ⟨⟨i, hi, rfl⟩, hn⟩
    refine ⟨(i, μ.rowLen i), (addable_iff μ _ _).2 ⟨rfl, ?_⟩, rfl⟩
    refine or_iff_not_imp_left.2 fun h0 => lt_of_not_ge fun h => hn ⟨i - 1, ?_, ?_⟩
    · have := mem_range.1 hi; exact mem_range.2 (by omega)
    · have := μ.rowLen_anti (i - 1) i (by omega)
      simp only [shifted]; omega

theorem insert_maxima_eq (hK : μ.colLen 0 < K) : insert (-(K : ℤ)) (maxima μ) =
    (range K).image (fun j => shifted μ j - 1) \ (range K).image (shifted μ) := by
  have hz : ∀ i, μ.colLen 0 ≤ i → μ.rowLen i = 0 := fun i hi =>
    Nat.eq_zero_of_not_pos fun h => by have := (rowLen_pos_iff μ i).1 h; omega
  ext y
  rw [mem_insert, mem_maxima_iff, mem_sdiff, mem_image, mem_image]
  constructor
  · rintro (rfl | ⟨⟨i, j⟩, hs, rfl⟩)
    · refine ⟨⟨K - 1, mem_range.2 (by omega), ?_⟩, ?_⟩
      · simp only [shifted, hz (K - 1) (by omega)]; omega
      · rintro ⟨l, hl, h⟩
        have := mem_range.1 hl
        unfold shifted at h; omega
    · obtain ⟨h1, h2⟩ := (corner_iff μ i j).1 hs
      refine ⟨⟨i, mem_range.2 ?_, ?_⟩, ?_⟩
      · have := (rowLen_pos_iff μ i).1 (by omega); omega
      · simp only [shifted, content]; omega
      · rintro ⟨l, -, hl⟩
        have hil : i < l := by
          by_contra h
          have := μ.rowLen_anti l i (by omega)
          unfold shifted content at hl; simp only at hl; omega
        have := μ.rowLen_anti (i + 1) l hil
        unfold shifted content at hl; simp only at hl; omega
  · rintro ⟨⟨i, hi, rfl⟩, hn⟩
    have hi := mem_range.1 hi
    rcases Nat.eq_or_lt_of_le (show i + 1 ≤ K by omega) with h | h
    · refine Or.inl ?_
      simp only [shifted, hz i (by omega)]; omega
    · refine Or.inr ⟨(i, μ.rowLen i - 1), (corner_iff μ _ _).2 ?_, ?_⟩
      all_goals
        have h1 : μ.rowLen (i + 1) < μ.rowLen i := by
          refine lt_of_le_of_ne (μ.rowLen_anti _ _ (by omega)) fun he => hn ⟨i + 1, mem_range.2 h, ?_⟩
          simp only [shifted, he]; push_cast; ring
      · omega
      · simp only [shifted, content]; omega

theorem neg_notMem_maxima (hK : μ.colLen 0 < K) : -(K : ℤ) ∉ maxima μ := by
  rw [mem_maxima_iff]
  rintro ⟨⟨i, j⟩, hs, h⟩
  have := (rowLen_pos_iff μ i).1 (by have := ((corner_iff μ i j).1 hs).1; omega)
  unfold content at h; simp only at h; omega

/-- **Kerov's formula.** -/
theorem transitionWeight_content {s : ℕ × ℕ} (hs : IsAddableCell μ s) :
    transitionWeight μ (content s) =
      (numSYT (addCell μ s hs) : ℝ) / (((μ.card : ℝ) + 1) * numSYT μ) := by
  set K := μ.colLen 0 + 1 with hKdef
  have hK : μ.colLen 0 < K := by omega
  set x := shifted μ s.1 with hx
  have hcx : content s = x := by
    obtain ⟨i, j⟩ := s
    obtain ⟨rfl, -⟩ := (addable_iff μ i j).1 hs
    rfl
  set A := (range K).image (shifted μ) with hA
  set B := (range K).image (fun j => shifted μ j - 1) with hB
  have hxmin : x ∈ minima μ := (mem_minima_iff μ x).2 ⟨s, hs, hcx⟩
  rw [minima_eq μ hK] at hxmin
  obtain ⟨hxA, hxB⟩ := mem_sdiff.1 hxmin
  have hr : s.1 ∈ range K := by
    obtain ⟨j, hj, h⟩ := mem_image.1 hxA
    exact shifted_injective μ h ▸ hj
  -- the two products over rows, as products over contents
  have e1 : ∏ j ∈ (range K).erase s.1, ((x : ℝ) - (shifted μ j - 1)) = ∏ b ∈ B, ((x : ℝ) - b) := by
    rw [hB, prod_image fun i _ j _ h => shifted_injective μ (by simpa using h),
      ← mul_prod_erase (range K) _ hr]
    push_cast
    rw [← hx]; ring
  have e2 : ∏ j ∈ (range K).erase s.1, ((x : ℝ) - shifted μ j) = ∏ a ∈ A.erase x, ((x : ℝ) - a) := by
    rw [hA, hx, ← image_erase (shifted_injective μ),
      prod_image fun i _ j _ h => shifted_injective μ h]
  have hmin : minima μ = A \ B := minima_eq μ hK
  have hmax : insert (-(K : ℤ)) (maxima μ) = B \ A := insert_maxima_eq μ hK
  replace hxB : x ∉ B := hxB
  clear_value A B
  have e3 : ∏ b ∈ B, ((x : ℝ) - b) =
      (∏ b ∈ A ∩ B, ((x : ℝ) - b)) * ((x + K) * ∏ y ∈ maxima μ, ((x : ℝ) - y)) := by
    rw [← prod_inter_mul_prod_diff B A, ← hmax, prod_insert (neg_notMem_maxima μ hK), inter_comm B A]
    push_cast; ring
  have e4 : ∏ a ∈ A.erase x, ((x : ℝ) - a) =
      (∏ b ∈ A ∩ B, ((x : ℝ) - b)) * ∏ y ∈ (minima μ).erase x, ((x : ℝ) - y) := by
    have h1 : A.erase x ∩ B = A ∩ B := by
      rw [erase_inter, erase_eq_of_notMem fun h => hxB (mem_inter.1 h).2]
    have h2 : A.erase x \ B = (minima μ).erase x := by
      rw [hmin, erase_sdiff_comm]
    rw [← prod_inter_mul_prod_diff (A.erase x) B, h1, h2]
  have hne : ∏ b ∈ A ∩ B, ((x : ℝ) - b) ≠ 0 := prod_ne_zero_iff.2 fun b hb => by
    rw [sub_ne_zero]
    intro h
    have h' : x = b := by exact_mod_cast h
    exact hxB (h' ▸ (mem_inter.1 hb).2)
  have hxK : ((x : ℝ) + K) ≠ 0 := by
    have : -(K : ℤ) < x := by
      have := mem_range.1 hr
      rw [hx, shifted]; omega
    have h2 : (0 : ℤ) < x + K := by omega
    exact_mod_cast h2.ne'
  -- hook products
  have h1 := HookProductHLF.numSYT_mul_hookProduct μ
  have h2 := HookProductHLF.numSYT_mul_hookProduct (addCell μ s hs)
  have hcard : (addCell μ s hs).card = μ.card + 1 := card_addCell μ s hs
  rw [hcard, Nat.factorial_succ, ← h1] at h2
  have h3 : (hookProduct μ : ℝ) / hookProduct (addCell μ s hs) =
      (∏ j ∈ (range K).erase s.1, ((x : ℝ) - (shifted μ j - 1))) /
        (((x : ℝ) + K) * ∏ j ∈ (range K).erase s.1, ((x : ℝ) - shifted μ j)) := by
    have := congrArg (fun z : ℚ => (z : ℝ)) (hookProduct_ratio μ hs hK)
    push_cast at this
    exact this
  have hf : ∀ ν : YoungDiagram, (numSYT ν : ℝ) ≠ 0 ∧ (hookProduct ν : ℝ) ≠ 0 := fun ν => by
    have h := HookProductHLF.numSYT_mul_hookProduct ν
    have h0 := Nat.factorial_ne_zero ν.card
    rw [← h] at h0
    exact ⟨Nat.cast_ne_zero.2 (left_ne_zero_of_mul h0), Nat.cast_ne_zero.2 (right_ne_zero_of_mul h0)⟩
  have h4 : (numSYT (addCell μ s hs) : ℝ) / (((μ.card : ℝ) + 1) * numSYT μ) =
      (hookProduct μ : ℝ) / hookProduct (addCell μ s hs) := by
    have hq : ((μ.card : ℝ) + 1) ≠ 0 := by positivity
    rw [div_eq_div_iff (mul_ne_zero hq (hf μ).1) (hf _).2]
    have := congrArg (fun z : ℕ => (z : ℝ)) h2
    push_cast at this
    linear_combination this
  rw [h4, h3, e1, e2, e3, e4,
    mul_left_comm ((x : ℝ) + K) (∏ b ∈ A ∩ B, ((x : ℝ) - b)) (∏ y ∈ (minima μ).erase x, ((x : ℝ) - y)),
    mul_div_mul_left _ _ hne, mul_div_mul_left _ _ hxK, transitionWeight, hcx]

theorem content_injOn {s t : ℕ × ℕ} (hs : IsAddableCell μ s) (ht : IsAddableCell μ t)
    (h : content s = content t) : s = t := by
  obtain ⟨i, j⟩ := s
  obtain ⟨i', j'⟩ := t
  obtain ⟨rfl, -⟩ := (addable_iff μ i j).1 hs
  obtain ⟨rfl, -⟩ := (addable_iff μ i' j').1 ht
  obtain rfl := shifted_injective μ h
  rfl

end QOU.Observations.BianeConcentration
