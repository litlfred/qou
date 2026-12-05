import QOU.BraidsAndKnots.QSubstrate
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# `√q₀ > 0` — the one real-power fact about the substrate pin

Split out of `QOU.BraidsAndKnots.QSubstrate` (qou-dk7p, boundary blind spot): that module is
algebra over the pinned `q₀`; this real power is the only analytic statement it carried, so it
sits behind the cut. Same namespace and name as before.
-/

namespace QOU.HeckeAlgebra.QSubstrate

/-- `√q_0 > 0` (immediate from `q_0 > 0`). -/
theorem q_0_sqrt_pos : 0 < q_0 ^ ((1 : ℝ) / 2) := by
  apply Real.rpow_pos_of_pos
  exact lt_trans one_pos q_0_gt_one

end QOU.HeckeAlgebra.QSubstrate
