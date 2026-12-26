import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LogBorTermPeakAddLeGlobal
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# `BorromeanThreeHalvesBand`, the offset `η`

Archimedean step: T2 borEta_mem
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- `0 ≤ η_N ≤ (π/N)²`. -/
theorem borEta_mem {N : ℕ} (hN : 400 ≤ N) :
    0 ≤ borEta N ∧ borEta N ≤ (π / N) ^ 2 := by
  have hπ3 := pi_gt_three
  have hπ4 := pi_lt_d4
  have hNR : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  set h := π / (N : ℝ) with hh
  have h0 : 0 < h := by positivity
  have h1 : h ≤ 0.0079 := by rw [hh, div_le_iff₀ hN0]; linarith
  have hhN : h * N = π := by rw [hh]; field_simp
  have hc := one_sub_sq_div_two_le_cos (x := h)
  have hc0 : 0 < cos h := by nlinarith
  have hc1 := cos_le_one h
  unfold borEta
  rw [← hh, le_sub_iff_add_le, zero_add, le_div_iff₀ hc0, sub_le_iff_le_add, div_le_iff₀ hc0]
  constructor
  · linarith
  · have q1 : h ^ 2 ≤ 1 := by nlinarith
    have q2 := mul_le_mul_of_nonneg_left hc (by positivity : (0 : ℝ) ≤ h ^ 2 + 1)
    nlinarith [mul_nonneg (sq_nonneg h) (sub_nonneg.2 q1)]

end QOU.Knot.FigureEightVolume
