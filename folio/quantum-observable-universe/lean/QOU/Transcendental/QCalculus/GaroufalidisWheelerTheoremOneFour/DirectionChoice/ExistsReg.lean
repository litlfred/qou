/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Core.GaroufalidisWheeler.LevelsAndLines
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneFour.BasePoints.LineIntegralEq

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.4: `exists_reg`

Choice of the direction of the line.

Archimedean step: T3 `exists_reg`
-/

set_option linter.unusedSectionVars false

open Complex Metric Set Filter Topology Complex.Faddeev

namespace QOU.QCalculus.GaroufalidisWheelerTheoremOneFour

attribute [local irreducible] extension

variable {ι : Type*} [Fintype ι] [LinearOrder ι]

/-- every apparent pole hyperplane has a good point over each `τ` -/
theorem exists_reg [Nonempty ι] {τ : ℂ} (h : 0 < τ.im) {k : PlaneIdx ι} (hk : ¬ TruePole k) :
    ∃ d : ℂ, ∃ y : LineParam ι, LineRegular d ((y, τ) : StateParam ι) ∧ planeMap k ((y, τ) : StateParam ι) = planeConst k := by
  have hτ0 : τ ≠ 0 := by rintro rfl; simp at h
  have hr : (Fintype.card ι : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hs : ∀ d : ℂ, (d * d / τ).im ≠ 0 → ∀ (z : ℂ) (B : ι → ℂ), ∃ s : ℝ, (d * (z + ∑ i, (1 + τ + s * d - B i)) / τ).im < 0 := fun d hd z B => by
    obtain ⟨s, hs⟩ := pick_s ((d * (z + ∑ i, (1 + τ - B i)) / τ).im) (mul_ne_zero hr hd)
    refine ⟨s, lt_of_eq_of_lt ?_ hs⟩
    have : ∑ i, (1 + τ + s * d - B i) = ∑ i, (1 + τ - B i) + Fintype.card ι * (s * d) := by
      rw [show (Fintype.card ι : ℂ) * (s * d) = ∑ _i : ι, (s * d) by simp, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring
    rw [this, show d * (z + (∑ i, (1 + τ - B i) + Fintype.card ι * (s * d))) / τ =
      d * (z + ∑ i, (1 + τ - B i)) / τ + ((s * (Fintype.card ι : ℝ) : ℝ) : ℂ) * (d * d / τ) by push_cast; ring, add_im, im_ofReal_mul]; ring
  rcases k with ⟨⟨⟨i, j⟩, hij⟩ | _ | _, m, n⟩ | k
  · simp only at hij
    obtain ⟨d, d1, d2, d3, d4⟩ := pick_d h (u := 1) (v := 1) (by norm_num)
    rw [ofReal_one, one_mul] at d3
    by_cases hl : 0 ≤ (d * (starRingEnd ℂ) (m + n * τ)).im
    · obtain ⟨s, hs⟩ := hs d d4 (1 + τ) (Pi.single j (-(m + n * τ)))
      refine ⟨d, _, reg_of h d1 d2 d3 hs fun i' => ?_, ?_⟩
      · by_cases h1 : i' = j
        · subst h1; rw [Pi.single_eq_same, map_neg, mul_neg, neg_im]; linarith
        · simp [Pi.single_eq_of_ne h1]
      · rw [planeMap_eq_iff]; simp [linForm, planeForm, planeM, planeN, hij.ne]
    · obtain ⟨s, hs⟩ := hs d d4 (1 + τ) (Pi.single i (m + n * τ))
      refine ⟨d, _, reg_of h d1 d2 d3 hs fun i' => ?_, ?_⟩
      · by_cases h1 : i' = i
        · subst h1; rw [Pi.single_eq_same]; exact (not_le.1 hl).le
        · simp [Pi.single_eq_of_ne h1]
      · rw [planeMap_eq_iff]; simp [linForm, planeForm, planeM, planeN, hij.ne']
  · obtain ⟨d, d1, d2, d3, d4⟩ := pick_d h (u := m) (v := n) (fun rawIntegrand => hk ⟨by exact_mod_cast rawIntegrand.1, by exact_mod_cast rawIntegrand.2⟩)
    obtain ⟨s, hs⟩ := hs d d4 (m + n * τ) 0
    refine ⟨d, _, reg_of h d1 d2 (by simpa using d3) hs fun i' => by simp, ?_⟩
    rw [planeMap_eq_iff]; simp [linForm, planeForm, planeM, planeN]
  · obtain ⟨d, d1, d2, d3, d4⟩ := pick_d h (u := -m) (v := -n) (fun rawIntegrand => hk ⟨by exact_mod_cast neg_nonpos.1 rawIntegrand.1, by exact_mod_cast neg_nonpos.1 rawIntegrand.2⟩)
    obtain ⟨s, hs⟩ := hs d d4 (-(m + n * τ)) 0
    have e1 : (d * (m + n * τ) / τ).im < 0 := by
      have : d * (((-m : ℝ) : ℂ) + ((-n : ℝ) : ℂ) * τ) / τ = -(d * (m + n * τ) / τ) := by push_cast; ring
      push_cast at d3 this; rw [this, neg_im] at d3; linarith
    refine ⟨d, (m + n * τ - ∑ i : ι, (1 + τ + s * d - (0 : ι → ℂ) i), _, 0), reg_of h d1 d2 (s := s) ?_ ?_ fun i' => by simp, ?_⟩
    · rw [← neg_neg (m + n * τ - _), neg_sub, sub_eq_neg_add, mul_neg, neg_div, neg_im]; exact neg_pos.2 hs
    · rw [sub_add_cancel]; exact e1
    · rw [planeMap_eq_iff]; simp [linForm, planeForm, planeM, planeN]
  · exact absurd trivial hk

end QOU.QCalculus.GaroufalidisWheelerTheoremOneFour
