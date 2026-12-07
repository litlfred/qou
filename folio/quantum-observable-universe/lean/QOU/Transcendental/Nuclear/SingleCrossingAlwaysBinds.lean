import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic
import QOU.Core.QStep
import QOU.Core.SingleCrossingAlwaysBinds

/-!
# No single-crossing interface can unbind at the substrate anchor: the archimedean step

The algebraic part of this module lives in `QOU.Core.SingleCrossingAlwaysBinds` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `single_crossing_binds` (kept with it, because their statements or proofs are analytic or use it: `markovZ_sub_heckeH`, `h_lt_markovZ`, `interface_mem_Ioo`, `unbinding_needs_large_q`, `common_factor_cancels_in_ratio`, `reciprocal_factors_scale_ratio`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 single_crossing_binds
-/

namespace QOU.QBeta

open Real

/-- **Every admissible single-crossing interface BINDS.** With `B = -α·log μ` and
`α > 0`, `μ < 1` gives `B > 0`. No choice of `d` avoids it. -/
theorem single_crossing_binds {q d α : ℝ} (hq : 0 < q) (hα : 0 < α)
    (hlo : -heckeH q ≤ d) (hhi : d ≤ 0) (hz : q ^ 3 < q ^ 2 + 1) :
    0 < -α * Real.log (markovZ q + d) := by
  obtain ⟨hpos, hlt⟩ := interface_mem_Ioo hq hlo hhi hz
  have hlog : Real.log (markovZ q + d) < 0 := Real.log_neg hpos hlt
  nlinarith

end QOU.QBeta
