import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorromeanKashaevLePeakMul
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.EtaLe
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `BorromeanThreeHalvesBand`, the upper factor

Archimedean step: T2 borUpper_mem
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

set_option maxHeartbeats 1000000 in
/-- The upper factor lies between `√N/4` and `2√N`. -/
theorem borUpper_mem {N : ℕ} (hN : 400 ≤ N) :
    √(N : ℝ) ≤ 4 * borUpper N ∧ borUpper N ≤ 2 * √(N : ℝ) := by
  have hπ3 := pi_gt_three
  have hπ4 := pi_lt_d4
  have hNR : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  set h := π / (N : ℝ) with hh
  have h0 : 0 < h := by positivity
  have h1 : h ≤ 0.0079 := by rw [hh, div_le_iff₀ hN0]; linarith
  have hhN : h * N = π := by rw [hh]; field_simp
  -- the square root of `N`
  set r := √(N : ℝ) with hr
  have hr2 : r ^ 2 = N := sq_sqrt hN0.le
  have hr20 : 20 ≤ r := le_sqrt_of_sq_le (by linarith)
  have hr0 : 0 < r := by linarith
  have hη := borEta_mem hN
  rw [← hh] at hη
  unfold borUpper borUpRate
  rw [← hh]
  have hE1 : 1 ≤ Real.exp (2 * borEta N * N) := Real.one_le_exp (by nlinarith [hη.1])
  have hE2 : Real.exp (2 * borEta N * N) ≤ 1.1 := by
    have a0 : 0 ≤ 2 * borEta N * N := mul_nonneg (by linarith [hη.1]) hN0.le
    have a1 : borEta N * N ≤ h ^ 2 * N := mul_le_mul_of_nonneg_right hη.2 hN0.le
    have a2 : h ^ 2 * N = h * π := by rw [sq, mul_assoc, hhN]
    have a3 : h * π ≤ 0.0079 * 3.1416 := mul_le_mul h1 hπ4.le (by linarith) (by norm_num)
    have a : 2 * borEta N * N ≤ 0.05 := by linarith
    have := Real.abs_exp_sub_one_le (x := 2 * borEta N * N) (by rw [abs_of_nonneg a0]; linarith)
    rw [abs_of_nonneg (by linarith), abs_of_nonneg a0] at this
    linarith
  have ha0 : 0 < 2 * (2 - 3 * h) * h := mul_pos (by linarith) h0
  have hs : √(π / (2 * (2 - 3 * h) * h)) ≤ 0.6 * r := by
    rw [sqrt_le_left (by positivity), div_le_iff₀ ha0, mul_pow, hr2]
    nlinarith
  have hs' : 0.5 * r ≤ √(π / (2 * (2 - 3 * h) * h)) := by
    refine le_sqrt_of_sq_le ?_
    rw [le_div_iff₀ ha0, mul_pow, hr2]
    nlinarith
  have hT0 : 0 ≤ N * Real.exp (-(2 * h) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))) := by
    positivity
  have hT : N * Real.exp (-(2 * h) * ((borWin N : ℝ) * ((borWin N : ℝ) + 1))) ≤ 4 := by
    have hw : (N : ℝ) ≤ 12 * (borWin N : ℝ) + 11 := by
      exact_mod_cast (by unfold borWin; omega : N ≤ 12 * borWin N + 11)
    set w := (borWin N : ℝ)
    have hw1 : 0.08 * (N : ℝ) ≤ w := by linarith
    have hx : 0.038 * (N : ℝ) ≤ 2 * h * (w * (w + 1)) := by
      have : 0.0064 * (N : ℝ) ^ 2 ≤ w * (w + 1) := by nlinarith
      calc 0.038 * (N : ℝ) ≤ 2 * (h * N) * (0.0064 * N) := by rw [hhN]; nlinarith
        _ = 2 * h * (0.0064 * (N : ℝ) ^ 2) := by ring
        _ ≤ _ := by gcongr
    set x := 2 * h * (w * (w + 1))
    have hx0 : 0 ≤ x := by linarith
    have hq := Real.quadratic_le_exp_of_nonneg hx0
    rw [show -(2 * h) * (w * (w + 1)) = -x by ring, Real.exp_neg, ← div_eq_mul_inv,
      div_le_iff₀ (Real.exp_pos x)]
    nlinarith
  constructor <;> nlinarith

end QOU.Knot.FigureEightVolume
