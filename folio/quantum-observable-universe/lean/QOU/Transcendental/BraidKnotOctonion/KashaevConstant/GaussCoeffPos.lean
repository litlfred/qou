import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoNMulGaussCoeff

/-!
# `KashaevConstant`, step 3 of 37: `gaussCoeff_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 gaussCoeff_pos
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- `a_N > 0` once `N ≥ 6`. -/
theorem gaussCoeff_pos {N : ℕ} (hN : 6 ≤ N) : 0 < kashaevGaussCoeff N (5 * N / 6) := by
  have hpi := Real.pi_pos
  have hNR : (6 : ℝ) ≤ N := by exact_mod_cast hN
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  have h := abs_le.mp hθ_
  have hπN : π / N ≤ π / 6 := div_le_div_of_nonneg_left hpi.le (by norm_num) hNR
  apply kashaevGaussCoeff_pos (by omega)
  · have := h.1; unfold saddleAngle at this; linarith
  · obtain ⟨_, h2⟩ := argmax_angle_mem hN; linarith

end QOU.Knot.FigureEightVolume
