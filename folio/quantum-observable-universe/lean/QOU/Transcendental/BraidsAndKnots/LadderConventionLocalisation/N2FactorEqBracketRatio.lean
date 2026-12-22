import QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation.HoefsmitBSqEqBracketThreeDivBracketTwoSq
import QOU.Transcendental.BraidsAndKnots.QBetaCategoricalPrecisionLadderReal
import QOU.Core.LadderConventionLocalisation

/-!
# `LadderConventionLocalisation`, step 7 of 8: `N2_factor_eq_bracketRatio`

Split from `QOU.Transcendental.BraidsAndKnots.LadderConventionLocalisation` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 N2_factor_eq_bracketRatio
-/

namespace QOU.BraidKnot

/-- **The `N=2` rung is a function of `q` alone in the D frame** — no free
    parameter. `N2_factor = 1 − ([3]_q/[2]_q²)·ℏ_q⁴`, with the coupling supplied
    by the forced D weights rather than assumed. -/
theorem N2_factor_eq_bracketRatio (q : ℝ) (hq : q ≠ 0) :
    N2_factor q = 1 - ((q ^ 2 + 1 + (q ^ 2)⁻¹) / (q + q⁻¹) ^ 2) * (hbarQ q) ^ 4 := by
  unfold N2_factor
  rw [hoefsmitB_sq_eq_bracketThree_div_bracketTwo_sq q hq]

end QOU.BraidKnot
