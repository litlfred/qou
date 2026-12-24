import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.AbsSinSubSinLePrime

/-!
# `KashaevConstant`, step 7 of 37: `abs_gaussTilt_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 abs_gaussTilt_le
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- The tilt `L_N = log(2 sin θ*)` is `O(1/N)`. -/
theorem abs_gaussTilt_le {N : ℕ} (hN : 12 ≤ N) :
    |kashaevTilt N (5 * N / 6)| ≤ 8 * π / N := by
  have hpi := Real.pi_pos
  have hNR : (12 : ℝ) ≤ N := by exact_mod_cast hN
  have hN0 : (0 : ℝ) < N := by linarith
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have hθ := hθ_
  have hs : |Real.sin (saddleAngle N) - 1 / 2| ≤ π / N := by
    rw [← sin_five_pi_div_six]
    exact (abs_sin_sub_sin_le' _ _).trans hθ
  have hπN : π / N ≤ π / 12 := div_le_div_of_nonneg_left hpi.le (by norm_num) hNR
  set y := 2 * Real.sin (saddleAngle N) with hy
  have hy1 : |y - 1| ≤ 2 * π / N := by
    rw [hy, show 2 * Real.sin (saddleAngle N) - 1 = 2 * (Real.sin (saddleAngle N) - 1 / 2) by ring,
      abs_mul, abs_two]
    rw [mul_div_assoc]; linarith
  have hpi4 := Real.pi_lt_d2
  have hyh : 1 / 4 ≤ y := by
    have := (abs_le.mp hy1).1
    have : 2 * π / N ≤ 2 * π / 12 := div_le_div_of_nonneg_left (by positivity) (by norm_num) hNR
    linarith
  have hy0 : 0 < y := by linarith
  have hup := Real.log_le_sub_one_of_pos hy0
  have hlo := Real.one_sub_inv_le_log_of_pos hy0
  have hL : kashaevTilt N (5 * N / 6) = Real.log y := by
    simp only [kashaevTilt, hy, saddleAngle]
  rw [hL, abs_le]
  have h1 := abs_le.mp hy1
  constructor
  · have : 1 - y⁻¹ = (y - 1) / y := by field_simp
    rw [this] at hlo
    have hz : 0 ≤ 2 * π / N := by positivity
    have : -(4 * (2 * π / N)) ≤ (y - 1) / y := by
      rw [le_div_iff₀ hy0]; nlinarith [h1.1, h1.2]
    have e : 8 * π / N = 4 * (2 * π / N) := by ring
    rw [e]; linarith
  · have e : 8 * π / N = 4 * (2 * π / N) := by ring
    have : 0 ≤ 2 * π / N := by positivity
    rw [e]; linarith [h1.2]

end QOU.Knot.FigureEightVolume
