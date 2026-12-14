import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.TendstoKashaevDivModel

/-!
# `KashaevConstant`, step 35 of 37: `one_div_sqrt_sqrt_three`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T3 one_div_sqrt_sqrt_three
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem one_div_sqrt_sqrt_three : 1 / Real.sqrt (Real.sqrt 3) = (3 : ℝ) ^ (-(1 : ℝ) / 4) := by
  rw [Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_mul (by norm_num), one_div,
    ← Real.rpow_neg (by norm_num)]
  norm_num

end QOU.Knot.FigureEightVolume
