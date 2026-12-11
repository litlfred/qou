import QOU.Core.KashaevSaddleFloor
import QOU.Core.KashaevWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand.Vol41MemSharpLevelCut
/-!
# `KashaevConstant`, step 1 of 37: `tendsto_saddleAngle`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_saddleAngle
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

/-! ## The saddle angle -/

theorem tendsto_saddleAngle : Tendsto saddleAngle atTop (𝓝 (5 * π / 6)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_
    ((tendsto_const_div_atTop_nhds_zero_nat π))
  filter_upwards [eventually_gt_atTop 0] with N hN
  have hθ_ : |saddleAngle N - 5 * π / 6| ≤ π / N := by
    have hNR_ : (0 : ℝ) < N := by exact_mod_cast hN
    have h_ := QOU.Core.saddleAngle_abs_le_inv (R := ℝ) N (θ := saddleAngle N)
      (iN := (N : ℝ)⁻¹) (s := 1 / 6) Real.pi_pos.le
      (by unfold saddleAngle; rw [div_eq_mul_inv]) (inv_mul_cancel₀ hNR_.ne')
      (by positivity) (by norm_num) (by norm_num)
    rwa [show 5 * π * (1 / 6) = 5 * π / 6 by ring, show π * (N : ℝ)⁻¹ = π / N by ring] at h_
  exact hθ_

end QOU.Knot.FigureEightVolume
