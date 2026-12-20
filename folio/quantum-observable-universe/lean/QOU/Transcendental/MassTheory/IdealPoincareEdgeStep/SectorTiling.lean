/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-!
# Sectors around an edge tile the plane once

Looking down an edge of an ideal triangulation (normalised to the vertical geodesic over
`0`), the tetrahedra around it are, near the edge, wedges over plane sectors
`sector a b = {z | Im(e^{−ia} z) > 0, Im(e^{−ib} z) < 0}` between the directions `e^{ia}` and
`e^{ib}`. If the directions turn by `φ₀ < φ₁ < ⋯ < φ_N = φ₀ + 2π`, each step less than `π`
(the dihedral angles, summing to `2π`), the open sectors are pairwise disjoint, and every
`z ≠ 0` lies in the closure of one of them. This is the planar heart of the edge step of
Poincaré's polyhedron theorem (milestone P2).

Archimedean (ℝ): `exp`, `sin`, `arg`, `π` — §7c.

Archimedean step: T3 sector_tiling

-- Ref: [ratcliffe] §11.2 (the cycle condition at an edge); [maskit1971]
-/

namespace QOU.Archimedean.IdealPoincareEdgeStep

open Real Complex

/-- The open sector between the directions `e^{ia}` and `e^{ib}`. -/
def sector (a b : ℝ) : Set ℂ :=
  {z | 0 < ((starRingEnd ℂ) (exp (a * I)) * z).im ∧ ((starRingEnd ℂ) (exp (b * I)) * z).im < 0}

/-- **The sectors of an edge cycle tile the plane once.** -/
theorem sector_tiling {N : ℕ} (φ : ℕ → ℝ) (hmono : ∀ s < N, φ s < φ (s + 1))
    (hlt : ∀ s < N, φ (s + 1) - φ s < π) (hsum : φ N = φ 0 + 2 * π) :
    (∀ s < N, ∀ s' < N, s ≠ s' → Disjoint (sector (φ s) (φ (s + 1))) (sector (φ s') (φ (s' + 1))))
      ∧ ∀ z : ℂ, z ≠ 0 → ∃ s < N, 0 ≤ ((starRingEnd ℂ) (exp (φ s * I)) * z).im ∧
        ((starRingEnd ℂ) (exp (φ (s + 1) * I)) * z).im ≤ 0 := by
  -- `Im(e^{−ia} z) = |z| sin(ψ − a)` for any argument lift `ψ` of `z`
  have him : ∀ (z : ℂ) (a ψ : ℝ), z = ‖z‖ * exp (ψ * I) →
      ((starRingEnd ℂ) (exp (a * I)) * z).im = ‖z‖ * Real.sin (ψ - a) := by
    intro z a ψ hz
    conv_lhs => rw [hz]
    rw [← exp_conj, map_mul, conj_ofReal, conj_I, show (a : ℂ) * -I = (-a : ℝ) * I by
      push_cast; ring]
    rw [show exp ((-a : ℝ) * I) * (‖z‖ * exp (ψ * I)) = ‖z‖ * exp ((ψ - a : ℝ) * I) by
      rw [show ((ψ - a : ℝ) : ℂ) * I = (-a : ℝ) * I + ψ * I by push_cast; ring, Complex.exp_add]; ring]
    rw [im_ofReal_mul, exp_ofReal_mul_I_im]
  -- monotonicity along the cycle
  have hmono' : ∀ s t, s ≤ t → t ≤ N → φ s ≤ φ t := by
    intro s t hst htN
    induction t, hst using Nat.le_induction with
    | base => exact le_rfl
    | succ t hst ih => exact (ih (by omega)).trans (hmono t (by omega)).le
  have hsmono : ∀ s t, s < t → t ≤ N → φ s < φ t := by
    intro s t hst htN
    exact lt_of_lt_of_le (hmono s (by omega)) (hmono' (s + 1) t hst htN)
  -- the argument lift of `z` into `[φ₀, φ₀ + 2π)`
  have hlift : ∀ z : ℂ, z ≠ 0 → ∃ ψ, φ 0 ≤ ψ ∧ ψ < φ 0 + 2 * π ∧ z = ‖z‖ * exp (ψ * I) := by
    intro z hz
    refine ⟨toIcoMod two_pi_pos (φ 0) (arg z), (toIcoMod_mem_Ico _ _ _).1,
      (toIcoMod_mem_Ico _ _ _).2, ?_⟩
    obtain ⟨m, hm⟩ : ∃ m : ℤ, toIcoMod two_pi_pos (φ 0) (arg z) = arg z - m • (2 * π) :=
      ⟨toIcoDiv two_pi_pos (φ 0) (arg z), rfl⟩
    rw [hm, zsmul_eq_mul]
    push_cast
    rw [show ((arg z : ℂ) - m * (2 * π)) * I = arg z * I - m * (2 * π * I) by ring,
      Complex.exp_sub, exp_int_mul_two_pi_mul_I, div_one]
    exact (norm_mul_exp_arg_mul_I z).symm
  -- membership in a sector, read on the lift
  have hmem : ∀ s < N, ∀ z ψ, z ≠ 0 → φ 0 ≤ ψ → ψ < φ 0 + 2 * π → z = ‖z‖ * exp (ψ * I) →
      z ∈ sector (φ s) (φ (s + 1)) → φ s < ψ ∧ ψ < φ (s + 1) := by
    intro s hs z ψ hz h0 h1 hzψ hzs
    have hn : 0 < ‖z‖ := norm_pos_iff.mpr hz
    obtain ⟨hA, hB⟩ := hzs
    rw [him z _ ψ hzψ] at hA hB
    have hA' : 0 < Real.sin (ψ - φ s) := pos_of_mul_pos_right hA hn.le
    have hB' : Real.sin (ψ - φ (s + 1)) < 0 := by
      by_contra hc; push_neg at hc; nlinarith [mul_nonneg hn.le hc]
    have hs0 : φ 0 ≤ φ s := hmono' 0 s (Nat.zero_le _) hs.le
    have hs1 : φ (s + 1) ≤ φ 0 + 2 * π := hsum ▸ hmono' (s + 1) N (by omega) le_rfl
    have hss : φ s < φ (s + 1) := hmono s hs
    have hd := hlt s hs
    -- `sin x > 0` on `(−2π, 2π)` only for `x ∈ (−2π, −π) ∪ (0, π)`
    have hApos : ψ - φ s ∈ Set.Ioo 0 π ∨ ψ - φ s < -π := by
      by_cases h1' : 0 < ψ - φ s
      · left; refine ⟨h1', ?_⟩
        by_contra h2; push_neg at h2
        have : Real.sin (ψ - φ s) ≤ 0 := by
          rw [← Real.sin_sub_two_pi]
          exact Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) (by linarith)
        linarith
      · right
        by_contra h2; push_neg at h2
        have : Real.sin (ψ - φ s) ≤ 0 := Real.sin_nonpos_of_nonpos_of_neg_pi_le (by linarith) h2
        linarith
    have hBneg : ψ - φ (s + 1) ∈ Set.Ioo (-π) 0 ∨ π < ψ - φ (s + 1) := by
      by_cases h1' : ψ - φ (s + 1) < 0
      · left; refine ⟨?_, h1'⟩
        by_contra h2; push_neg at h2
        have : 0 ≤ Real.sin (ψ - φ (s + 1)) := by
          rw [← Real.sin_add_two_pi]
          exact sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
        linarith
      · right
        by_contra h2; push_neg at h2
        have : 0 ≤ Real.sin (ψ - φ (s + 1)) := sin_nonneg_of_nonneg_of_le_pi (by linarith) h2
        linarith
    rcases hApos with ⟨ha1, ha2⟩ | ha <;> rcases hBneg with ⟨hb1, hb2⟩ | hb
    · exact ⟨by linarith, by linarith⟩
    · exfalso; linarith
    · exfalso; linarith
    · exfalso; linarith
  refine ⟨fun s hs s' hs' hne => ?_, fun z hz => ?_⟩
  · rw [Set.disjoint_left]
    intro z hz1 hz2
    have hz0 : z ≠ 0 := by
      rintro rfl; simp [sector] at hz1
    obtain ⟨ψ, h0, h1, hzψ⟩ := hlift z hz0
    obtain ⟨a1, a2⟩ := hmem s hs z ψ hz0 h0 h1 hzψ hz1
    obtain ⟨b1, b2⟩ := hmem s' hs' z ψ hz0 h0 h1 hzψ hz2
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · have := hmono' (s + 1) s' h hs'.le; linarith
    · have := hmono' (s' + 1) s h hs.le; linarith
  · obtain ⟨ψ, h0, h1, hzψ⟩ := hlift z hz
    have hn : 0 ≤ ‖z‖ := norm_nonneg z
    -- the last vertex direction not beyond `ψ`
    have hex : ∃ s, s < N ∧ φ s ≤ ψ ∧ ψ < φ (s + 1) := by
      let P := fun s => φ s ≤ ψ
      have hP0 : P 0 := h0
      let S := (Finset.range N).filter P
      have hS : S.Nonempty := ⟨0, by
        simp only [S, Finset.mem_filter, Finset.mem_range]
        exact ⟨Nat.pos_of_ne_zero (by rintro rfl; simp at hsum), hP0⟩⟩
      refine ⟨S.max' hS, ?_, ?_, ?_⟩
      · exact Finset.mem_range.mp (Finset.mem_filter.mp (S.max'_mem hS)).1
      · exact (Finset.mem_filter.mp (S.max'_mem hS)).2
      · by_contra hc; push_neg at hc
        have hlt' : S.max' hS + 1 < N := by
          rcases Nat.lt_or_ge (S.max' hS + 1) N with h | h
          · exact h
          · exfalso
            have hmN : S.max' hS + 1 = N :=
              le_antisymm (Finset.mem_range.mp (Finset.mem_filter.mp (S.max'_mem hS)).1) h
            rw [hmN, hsum] at hc; linarith
        have hmem' : S.max' hS + 1 ∈ S := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hlt', hc⟩
        have := S.le_max' _ hmem'
        omega
    obtain ⟨s, hs, hs1, hs2⟩ := hex
    refine ⟨s, hs, ?_, ?_⟩
    · rw [him z _ ψ hzψ]
      exact mul_nonneg hn (sin_nonneg_of_nonneg_of_le_pi (by linarith) (by
        have := hlt s hs; linarith))
    · rw [him z _ ψ hzψ]
      exact mul_nonpos_of_nonneg_of_nonpos hn (Real.sin_nonpos_of_nonpos_of_neg_pi_le
        (by linarith) (by have := hlt s hs; linarith))

end QOU.Archimedean.IdealPoincareEdgeStep
