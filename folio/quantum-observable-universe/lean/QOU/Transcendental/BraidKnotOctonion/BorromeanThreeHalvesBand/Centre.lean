import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.AbsLogBorromeanPeakSubLe
import QOU.Transcendental.BraidKnotOctonion.KashaevArgmax
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# `BorromeanThreeHalvesBand`, the centre

Archimedean step: T2 borCentre_mem
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-- The centre of the band is bounded. -/
theorem borCentre_mem {N : ℕ} (hN : 400 ≤ N) :
    -1.5 ≤ borCentre N ∧ borCentre N ≤ 2.2 := by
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
  have hcot : ∀ θ : ℝ, 1 / 2 ≤ sin θ → |cos θ / sin θ| ≤ 2 := by
    intro θ hθ
    rw [abs_div, abs_of_pos (by linarith : 0 < sin θ), div_le_iff₀ (by linarith)]
    linarith [abs_cos_le_one θ]
  have k1 := abs_le.1 (hcot _ s1)
  have k2 := abs_le.1 (hcot _ s2)
  have hd2 : (borTheta N - 3 * π / 4) ^ 2 ≤ h ^ 2 := sq_le_sq' (by linarith) (by linarith)
  have hNh : 2 * (N : ℝ) / π = 2 / h := by rw [hh]; field_simp
  have hlog : ∀ s : ℝ, 1 / 2 ≤ s → s ≤ 1 → ∃ l, Real.log (2 * N * s) = Real.log N + l ∧
      0 ≤ l ∧ l ≤ Real.log 2 := by
    intro s hs hs'
    refine ⟨Real.log (2 * s), ?_, Real.log_nonneg (by linarith),
      Real.log_le_log (by linarith) (by linarith)⟩
    rw [← Real.log_mul hN0.ne' (by positivity)]; ring_nf
  obtain ⟨l1, q1, q2, q3⟩ := hlog _ s1 (sin_le_one _)
  obtain ⟨l2, q4, q5, q6⟩ := hlog _ s2 (sin_le_one _)
  have hq : 2 * (2 * N / π) * (borTheta N - 3 * π / 4) ^ 2 ≤ 4 * h := by
    rw [hNh]
    calc 2 * (2 / h) * (borTheta N - 3 * π / 4) ^ 2 ≤ 2 * (2 / h) * h ^ 2 := by gcongr
      _ = 4 * h := by field_simp; ring
  have hq0 : 0 ≤ 2 * (2 * N / π) * (borTheta N - 3 * π / 4) ^ 2 := by positivity
  have e6 : π / (6 * (N : ℝ)) = h / 6 := by rw [hh]; field_simp
  unfold borCentre
  rw [q1, q4, e6]
  set X := 4 * (cos (borTheta N) / sin (borTheta N)) - cos (borThetaI N) / sin (borThetaI N)
  have x1 : h / 6 * (-10) ≤ h / 6 * X :=
    mul_le_mul_of_nonneg_left (by linarith [k1.1, k2.2]) (by linarith)
  have x2 : h / 6 * X ≤ h / 6 * 10 :=
    mul_le_mul_of_nonneg_left (by linarith [k1.2, k2.1]) (by linarith)
  constructor <;> linarith

end QOU.Knot.FigureEightVolume
