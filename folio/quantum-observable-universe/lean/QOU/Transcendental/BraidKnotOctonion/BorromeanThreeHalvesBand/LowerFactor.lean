import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.PeakMulLeBorromeanKashaev
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.EtaLe

/-!
# `BorromeanThreeHalvesBand`, the lower factor

Archimedean step: T2 sqrt_div_eight_le_borLower
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

set_option maxHeartbeats 1000000 in
/-- The lower factor at the window `⌊N/8⌋` is at least `√N/8`. -/
theorem sqrt_div_eight_le_borLower {N : ℕ} (hN : 400 ≤ N) :
    √(N : ℝ) / 8 ≤ borLower N (N / 8) := by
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
  -- the window
  set W := N / 8
  have hW1 : 8 * (W : ℝ) ≤ N := by exact_mod_cast (by omega : 8 * W ≤ N)
  have hW2 : (N : ℝ) ≤ 8 * W + 7 := by exact_mod_cast (by omega : N ≤ 8 * W + 7)
  have hWh : (W : ℝ) * h ≤ 0.3927 := by nlinarith
  have hWh2 : 0.36 ≤ ((W : ℝ) + 2) * h := by nlinarith
  have hη := borEta_mem hN
  rw [← hh] at hη
  -- the rate of the lower window
  have hτ : 0 ≤ 2 * ((W : ℝ) + 1) * h + h ∧ 2 * ((W : ℝ) + 1) * h + h ≤ 0.81 := by
    constructor
    · positivity
    · nlinarith
  have hτ2 : (2 * ((W : ℝ) + 1) * h + h) ^ 2 ≤ 0.6561 := by nlinarith [hτ.1, hτ.2]
  have hlam : 2 ≤ borLam N W ∧ borLam N W ≤ 3 := by
    unfold borLam
    rw [← hh, le_div_iff₀ (by linarith), div_le_iff₀ (by linarith)]
    constructor <;> nlinarith [sq_nonneg (2 * ((W : ℝ) + 1) * h + h)]
  have hb : 4 * h ≤ borLowRate N W ∧ borLowRate N W ≤ 6 * h := by
    unfold borLowRate
    rw [← hh]
    constructor <;> nlinarith [hlam.1, hlam.2]
  unfold borLower
  set b := borLowRate N W
  have hb0 : 0 < b := by linarith [hb.1]
  have hx : 1 ≤ b * ((W : ℝ) + 2) := by nlinarith [hb.1]
  have hT : Real.exp (-b * ((W : ℝ) + 2) ^ 2) / (b * ((W : ℝ) + 2)) ≤ 1 := by
    rw [div_le_one (by linarith)]
    refine le_trans (Real.exp_le_one_iff.2 ?_) hx
    nlinarith [sq_nonneg ((W : ℝ) + 2)]
  have hs : 0.4 * r ≤ √(π / b) := by
    refine le_sqrt_of_sq_le ?_
    rw [le_div_iff₀ hb0, mul_pow, hr2]
    nlinarith [hb.2]
  have hE : 0.9 ≤ Real.exp (-(2 * borEta N * W)) := by
    have := Real.add_one_le_exp (-(2 * borEta N * W))
    have : borEta N * W ≤ h ^ 2 * W := mul_le_mul_of_nonneg_right hη.2 (Nat.cast_nonneg _)
    nlinarith
  have : 0.15 * r ≤ √(π / b) - 2 * (Real.exp (-b * ((W : ℝ) + 2) ^ 2) / (b * ((W : ℝ) + 2))) - 3 := by
    linarith
  nlinarith


end QOU.Knot.FigureEightVolume
