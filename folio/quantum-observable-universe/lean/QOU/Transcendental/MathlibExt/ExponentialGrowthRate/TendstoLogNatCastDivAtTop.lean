import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

/-!
# `ExponentialGrowthRate`, step 1 of 7: `tendsto_log_natCast_div_atTop`

Split from `QOU.Transcendental.MathlibExt.ExponentialGrowthRate` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_log_natCast_div_atTop
-/

namespace MathlibExt

open Filter Topology

/-- `log N / N → 0` along `ℕ`. The one place `N^p` is shown to be sub-exponential. -/
theorem tendsto_log_natCast_div_atTop :
    Tendsto (fun N : ℕ => Real.log (N : ℝ) / (N : ℝ)) atTop (𝓝 0) :=
  Real.isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp tendsto_natCast_atTop_atTop
end MathlibExt
