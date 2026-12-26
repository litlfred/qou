import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.BorromeanKashaevBand
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.LowerFactor
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.UpperFactor
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.Centre
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand.PeakErr
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `log ⟨B₃⟩_N = N·8G/2π + (3/2) log N` within a fixed constant

`borromeanKashaev_band` at the window `W = ⌊N/8⌋`, with its functions of `N` replaced by numbers:
for `N ≥ 400` the difference has absolute value at most `5`.

Archimedean step: T2 abs_log_borromean_three_halves_le

The four numerical bounds are one per module under `BorromeanThreeHalvesBand/`.
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- For `N ≥ 400`: `|log ⟨B₃⟩_N - 4N·Cl₂(π/2)/π - (3/2) log N| ≤ 5`. -/
theorem abs_log_borromean_three_halves_le {N : ℕ} (hN : 400 ≤ N) :
    |Real.log (borromeanKashaev N) - 4 * N * Cl_2 (π / 2) / π - 3 / 2 * Real.log N| ≤ 5 := by
  have hπ3 := pi_gt_three
  have hπ4 := pi_lt_d4
  have hNR : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  set h := π / (N : ℝ) with hh
  have h0 : 0 < h := by positivity
  have h1 : h ≤ 0.0079 := by rw [hh, div_le_iff₀ hN0]; linarith
  have hhN : h * N = π := by rw [hh]; field_simp
  have hg1 : 0.693 < Real.log 2 := by linarith [Real.log_two_gt_d9]
  have hg2 : Real.log 2 < 0.694 := by linarith [Real.log_two_lt_d9]
  -- the square root of `N`
  set r := √(N : ℝ) with hr
  have hr2 : r ^ 2 = N := sq_sqrt hN0.le
  have hr20 : 20 ≤ r := le_sqrt_of_sq_le (by linarith)
  have hr0 : 0 < r := by linarith
  -- the window
  set W := N / 8 with hWdef
  have hW1 : 8 * (W : ℝ) ≤ N := by exact_mod_cast (by omega : 8 * W ≤ N)
  have hW2 : (N : ℝ) ≤ 8 * W + 7 := by exact_mod_cast (by omega : N ≤ 8 * W + 7)
  have hWh : (W : ℝ) * h ≤ 0.3927 := by nlinarith
  have hWh2 : 0.36 ≤ ((W : ℝ) + 2) * h := by nlinarith
  have hL : r / 8 ≤ borLower N W := sqrt_div_eight_le_borLower hN
  have hU : r ≤ 4 * borUpper N ∧ borUpper N ≤ 2 * r := borUpper_mem hN
  have hcen := borCentre_mem hN
  have herr := borPeakErr_le hN
  -- the band
  have hτ : 0 ≤ 2 * ((W : ℝ) + 1) * h + h := by positivity
  have hτ' : 2 * ((W : ℝ) + 1) * h + h ≤ 1 := by linarith
  have hτ2 : (2 * ((W : ℝ) + 1) * h + h) ^ 2 ≤ 1 := pow_le_one₀ hτ hτ'
  obtain ⟨hl, hu⟩ := borromeanKashaev_band (N := N) (W := W) (by omega)
    (by unfold borPeak; omega) (by unfold borPeak; omega) (by unfold borPeak; omega)
    (by rw [← hh]; exact lt_of_le_of_lt hτ2 (by norm_num)) (by rw [← hh]; linarith) (by linarith)
  have g1 : -(2 * Real.log 2) ≤ Real.log (borLower N W / (r / 2)) := by
    have : -(2 * Real.log 2) = Real.log (1 / 4) := by
      rw [one_div, Real.log_inv, show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
    rw [this]
    refine Real.log_le_log (by norm_num) ?_
    rw [le_div_iff₀ (by linarith)]; linarith
  have g2 : Real.log (borUpper N / (r / 2)) ≤ 2 * Real.log 2 := by
    have : 2 * Real.log 2 = Real.log 4 := by
      rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; push_cast; ring
    rw [this]
    refine Real.log_le_log (div_pos (by linarith [hU.1]) (by linarith)) ?_
    rw [div_le_iff₀ (by linarith)]; linarith [hU.2]
  rw [abs_le]
  constructor <;> linarith [hcen.1, hcen.2, Real.log_two_gt_d9, Real.log_two_lt_d9]

end QOU.Knot.FigureEightVolume
