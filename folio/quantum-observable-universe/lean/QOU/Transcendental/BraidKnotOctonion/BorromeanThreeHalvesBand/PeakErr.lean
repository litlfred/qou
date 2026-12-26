import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.AbsLogBorromeanPeakSubLe
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `BorromeanThreeHalvesBand`, the peak error

Archimedean step: T2 borPeakErr_le
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

set_option maxHeartbeats 1000000 in
/-- The error at the peak is small. -/
theorem borPeakErr_le {N : ℕ} (hN : 400 ≤ N) :
    borPeakErr N ≤ 0.02 := by
  have hπ3 := pi_gt_three
  have hπ4 := pi_lt_d4
  have hNR : (400 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  set h := π / (N : ℝ) with hh
  have h0 : 0 < h := by positivity
  have h1 : h ≤ 0.0079 := by rw [hh, div_le_iff₀ hN0]; linarith
  have hhN : h * N = π := by rw [hh]; field_simp
  -- the peak angles
  have hN4 : 4 ≤ N := by omega
  obtain ⟨c1, c2, c3⟩ := borTheta_offsets_alg (p := π) (h := h) (p2 := π / 2)
    (t := 3 * π / 4) hN4 (by linarith) (by ring) (by ring) h0
  have e1 : borTheta N = (borPeak N : ℝ) * h := by unfold borTheta; rw [hh]; ring
  have e2 : borThetaI N = ((2 * borPeak N + 1 - N : ℕ) : ℝ) * h := by
    unfold borThetaI; rw [hh]; ring
  rw [← e1] at c1 c2 c3
  rw [← e2] at c3
  have s1 : 1 / 2 ≤ sin (borTheta N) := half_le_sin (by linarith) (by linarith)
  have s2 : 1 / 2 ≤ sin (borThetaI N) := half_le_sin (by linarith) (by linarith)
  have hNh : 2 * (N : ℝ) / π = 2 / h := by rw [hh]; field_simp
  have ht : ∀ k : ℕ, 100 ≤ k → 1 / 2 ≤ sin ((k : ℝ) * π / N) →
      kashaevTermErr N k ≤ 0.0002 := by
    intro k hk hs
    have hkR : (100 : ℝ) ≤ k := by exact_mod_cast hk
    have a1 : 1 / (144 * (k : ℝ) ^ 2) ≤ 0.000001 := by
      rw [div_le_iff₀ (by positivity)]; nlinarith
    have hsq : h ^ 2 ≤ 0.0000625 := by nlinarith
    have a2 : h ^ 2 / (12 * sin ((k : ℝ) * π / N) ^ 2) ≤ h ^ 2 / 3 := by
      apply div_le_div_of_nonneg_left (by positivity) (by norm_num); nlinarith
    unfold kashaevTermErr
    rw [← hh]
    linarith
  have t1 := ht (borPeak N) (by unfold borPeak; omega) s1
  have t2 := ht (2 * borPeak N + 1 - N) (by unfold borPeak; omega) s2
  have a1 : |borTheta N - 3 * π / 4| ≤ h := by rw [abs_le]; constructor <;> linarith
  have a2 : |borThetaI N - π / 2| ≤ h := by rw [abs_le]; constructor <;> linarith
  have b1 := pow_le_pow_left₀ (abs_nonneg _) a1 3
  have b2 := pow_le_pow_left₀ (abs_nonneg _) a2 3
  have hq : 2 * N / π * (4 * (4 * |borTheta N - 3 * π / 4| ^ 3 / 6)
      + 4 * |borThetaI N - π / 2| ^ 3 / 6) ≤ 20 / 3 * h ^ 2 := by
    rw [hNh]
    calc _ ≤ 2 / h * (4 * (4 * h ^ 3 / 6) + 4 * h ^ 3 / 6) := by gcongr
      _ = 20 / 3 * h ^ 2 := by field_simp; ring
  unfold borPeakErr
  nlinarith

end QOU.Knot.FigureEightVolume
