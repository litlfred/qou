import QOU.Transcendental.BraidKnotOctonion.KashaevConstant.EventuallyAbsKashaevDivSubOne

/-!
# `KashaevConstant`, step 34 of 37: `tendsto_kashaev_div_model`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstant` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevConstant.lean`.

Archimedean step: T2 tendsto_kashaev_div_model
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

theorem tendsto_kashaev_div_model :
    Tendsto (fun N : ℕ => kashaev N / (kashaevProd N (5 * N / 6) * winG N)) atTop (𝓝 1) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun N => norm_nonneg _) ?_ tendsto_winU
  filter_upwards [eventually_abs_kashaev_div_sub_one] with N h
  simpa [Real.norm_eq_abs] using h

end QOU.Knot.FigureEightVolume
