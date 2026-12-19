import QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsPowThreeMulExpLe
import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

/-!
# `QCltEsseenSmoothing`, step 11 of 28: `norm_smooth_sub_le`

Split from `QOU.Transcendental.Observations.QCltEsseenSmoothing` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 norm_smooth_sub_le
-/

set_option autoImplicit false


namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set
open scoped NNReal
section Frequency

/-- The integrand bound: near `0` from the hypothesis on `P`, far out from `|P| ≤ 1`,
plus the smoothing defect `e^{−t²/2}(1 − e^{−vt²/2}) ≤ (v/2)t² e^{−t²/2}`. -/
theorem norm_smooth_sub_le {P : ℂ} (hP : ‖P‖ ≤ 1) {v : ℝ} (hv : 0 ≤ v) {C T : ℝ} (hC : 0 ≤ C)
    (hT : 0 < T) (t : ℝ)
    (h : |t| ≤ T → ‖P - (Real.exp (-t ^ 2 / 2) : ℂ)‖ ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4)) :
    ‖P * (Real.exp (-(v / 2) * t ^ 2) : ℂ) - (Real.exp (-t ^ 2 / 2) : ℂ)‖
      ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
        + 2 / T ^ 2 * (t ^ 2 * Real.exp (-(v / 2) * t ^ 2))
        + v / 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 1))) := by
  set a := Real.exp (-(v / 2) * t ^ 2) with ha
  set b := Real.exp (-t ^ 2 / 2) with hb
  have ha0 : 0 < a := Real.exp_pos _
  have ha1 : a ≤ 1 := by
    rw [ha, Real.exp_le_one_iff]; nlinarith [sq_nonneg t]
  have hb0 : 0 < b := Real.exp_pos _
  have hb1 : b ≤ 1 := by rw [hb, Real.exp_le_one_iff]; nlinarith [sq_nonneg t]
  have hsplit : P * (a : ℂ) - (b : ℂ) = (P - b) * a + (b : ℂ) * ((a : ℂ) - 1) := by ring
  rw [hsplit]
  refine (norm_add_le _ _).trans ?_
  rw [norm_mul, norm_mul, Complex.norm_real, Complex.norm_real, Real.norm_of_nonneg ha0.le,
    Real.norm_of_nonneg hb0.le]
  have hdef : ‖(a : ℂ) - 1‖ ≤ v / 2 * t ^ 2 := by
    rw [show (a : ℂ) - 1 = ((a - 1 : ℝ) : ℂ) by push_cast; ring, Complex.norm_real,
      Real.norm_eq_abs, abs_of_nonpos (by linarith)]
    have := Real.add_one_le_exp (-(v / 2) * t ^ 2)
    rw [← ha] at this; linarith
  have hb' : b = Real.exp (-t ^ 2 / (2 * 1)) := by rw [hb, mul_one]
  have h2 : b * ‖(a : ℂ) - 1‖ ≤ v / 2 * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 1))) := by
    rw [← hb']
    calc b * ‖(a : ℂ) - 1‖ ≤ b * (v / 2 * t ^ 2) := mul_le_mul_of_nonneg_left hdef hb0.le
      _ = _ := by ring
  have h1 : ‖P - (b : ℂ)‖ * a ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4)))
      + 2 / T ^ 2 * (t ^ 2 * a) := by
    have hA0 : 0 ≤ 2 * C * (t ^ 2 * Real.exp (-t ^ 2 / (2 * 4))) := by positivity
    have hB0 : 0 ≤ 2 / T ^ 2 * (t ^ 2 * a) := by positivity
    by_cases htT : |t| ≤ T
    · have := h htT
      have h3 := abs_pow_three_mul_exp_le t
      have : ‖P - (b : ℂ)‖ * a ≤ C * |t| ^ 3 * Real.exp (-t ^ 2 / 4) := by
        calc ‖P - (b : ℂ)‖ * a ≤ ‖P - (b : ℂ)‖ * 1 :=
              mul_le_mul_of_nonneg_left ha1 (norm_nonneg _)
          _ ≤ _ := by rw [mul_one]; exact this
      nlinarith
    · push_neg at htT
      have hPb : ‖P - (b : ℂ)‖ ≤ 2 := by
        refine (norm_sub_le _ _).trans ?_
        rw [Complex.norm_real, Real.norm_of_nonneg hb0.le]; linarith
      have hT2 : T ^ 2 < t ^ 2 := by
        rw [← sq_abs t]; exact pow_lt_pow_left₀ htT hT.le two_ne_zero
      have : 2 ≤ 2 / T ^ 2 * t ^ 2 := by
        rw [div_mul_eq_mul_div, le_div_iff₀ (by positivity)]; linarith
      calc ‖P - (b : ℂ)‖ * a ≤ 2 * a := mul_le_mul_of_nonneg_right hPb ha0.le
        _ ≤ 2 / T ^ 2 * t ^ 2 * a := mul_le_mul_of_nonneg_right this ha0.le
        _ ≤ _ := by linarith [show 2 / T ^ 2 * t ^ 2 * a = 2 / T ^ 2 * (t ^ 2 * a) by ring]
  linarith

end Frequency

end QOU.Observations.QCltEsseenSmoothing
