import QOU.Transcendental.MathlibExt.ExponentialGrowthRate.TendstoLogNatCastDivAtTop
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

/-!
# `ExponentialGrowthRate`, step 2 of 7: `tendsto_const_div_natCast_atTop`

Split from `QOU.Transcendental.MathlibExt.ExponentialGrowthRate` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_const_div_natCast_atTop
-/

namespace MathlibExt
open Filter Topology

/-- `c / N → 0` along `ℕ`, for a constant `c`. -/
theorem tendsto_const_div_natCast_atTop (c : ℝ) :
    Tendsto (fun N : ℕ => c / (N : ℝ)) atTop (𝓝 0) :=
  tendsto_const_nhds.div_atTop tendsto_natCast_atTop_atTop
end MathlibExt
