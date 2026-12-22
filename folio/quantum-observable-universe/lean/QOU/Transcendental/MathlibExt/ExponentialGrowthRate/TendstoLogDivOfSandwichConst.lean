import QOU.Transcendental.MathlibExt.ExponentialGrowthRate.TendstoLogDivOfSandwich
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Topology.Algebra.Order.Field

/-!
# `ExponentialGrowthRate`, step 6 of 7: `tendsto_log_div_of_sandwich_const`

Split from `QOU.Transcendental.MathlibExt.ExponentialGrowthRate` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 tendsto_log_div_of_sandwich_const
-/

namespace MathlibExt
open Filter Topology

/-- The constant-factor case: a bound that costs only a fixed factor — an oscillatory
sum kept inside a half-plane, say — costs nothing at all in the growth rate. -/
theorem tendsto_log_div_of_sandwich_const {S m : ℕ → ℝ} {L c : ℝ} (hcpos : 0 < c)
    (hm : ∀ᶠ N : ℕ in atTop, 0 < m N)
    (hlo : ∀ᶠ N : ℕ in atTop, m N ≤ S N)
    (hhi : ∀ᶠ N : ℕ in atTop, S N ≤ c * m N)
    (hmlog : Tendsto (fun N : ℕ => Real.log (m N) / (N : ℝ)) atTop (𝓝 L)) :
    Tendsto (fun N : ℕ => Real.log (S N) / (N : ℝ)) atTop (𝓝 L) :=
  tendsto_log_div_of_sandwich hm (Eventually.of_forall fun _ => hcpos) hlo hhi
    (by simpa using tendsto_const_div_natCast_atTop (Real.log c)) hmlog

end MathlibExt
