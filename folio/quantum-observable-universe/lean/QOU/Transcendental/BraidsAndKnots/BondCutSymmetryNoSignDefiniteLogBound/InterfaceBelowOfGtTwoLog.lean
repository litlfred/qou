import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.InterfaceBelowOfGtConvexCap
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 7 of 7: `interface_below_of_gt_two_log`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 interface_below_of_gt_two_log
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-- **The pinned form.** With `b_pp = q²/[2]_q`, `b_nn = q⁻²/[2]_q`, the cap is
exactly `2 ln q` (`half_splitting_pinned`), so any law whose slope exceeds
`2 ln q` — which is what supplying the SEMF `a_A` requires, by
`bondSum_wellMixed_symmetry` — has its interface strictly below `b_nn`. -/
theorem interface_below_of_gt_two_log {q bpn : ℝ} (hq : 0 < q)
    (h : 2 * Real.log q
          < energySlope (-Real.log (q ^ 2 / (q + 1 / q))) (-Real.log bpn)
              (-Real.log ((q ^ 2)⁻¹ / (q + 1 / q)))) :
    bpn < (q ^ 2)⁻¹ / (q + 1 / q) := by
  have hsum : 0 < q + 1 / q := by positivity
  have hbnn : 0 < (q ^ 2)⁻¹ / (q + 1 / q) := by positivity
  refine interface_below_of_gt_convexCap (bpp := q ^ 2 / (q + 1 / q)) hbnn ?_
  rw [show (Real.log (q ^ 2 / (q + 1 / q)) - Real.log ((q ^ 2)⁻¹ / (q + 1 / q))) / 2
        = 2 * Real.log q from half_splitting_pinned hq]
  exact h


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
