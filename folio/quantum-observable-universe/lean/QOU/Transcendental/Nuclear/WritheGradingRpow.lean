import Mathlib.Analysis.SpecialFunctions.Pow.Real
import QOU.Core.SingleCrossingAlwaysBinds

/-!
# The writhe grading cannot unbind: the real-power instance

The generic statements `nonneg_writhe_cannot_unbind` and `t3_grading_cannot_unbind_pp` are in
`QOU.Core.SingleCrossingAlwaysBinds`, stated for any power operation `pw` valued in `[0,1]`. This file
supplies the real instance.

Archimedean step: T3 nonneg_writhe_cannot_unbind_rpow
-/

namespace QOU.QBeta

/-- Real powers `c ^ e` with `0 ≤ c ≤ 1`, `0 ≤ e` lie in `[0,1]`: the instance of the generic hypothesis. -/
theorem nonneg_writhe_cannot_unbind_rpow {μ c e : ℝ}
    (hc0 : 0 ≤ c) (hc1 : c ≤ 1) (he : 0 ≤ e)
    (hμ0 : 0 < μ) (hμ1 : μ < 1) :
    μ * Real.rpow c e < 1 :=
  nonneg_writhe_cannot_unbind (pw := Real.rpow)
    (fun c e hc0 hc1 he => ⟨Real.rpow_nonneg hc0 e, Real.rpow_le_one hc0 hc1 he⟩) hc0 hc1 he hμ0 hμ1

end QOU.QBeta
