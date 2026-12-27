import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 2 of 7: `energySlope_bondRescale`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energySlope_bondRescale
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-- **Rescaling all three bond factors by a common `c > 0` leaves `δ`
unchanged.** `ln (c·b) = ln c + ln b`, so every energy shifts by `-ln c` and the
generic `energySlope_energyShift` applies. -/
theorem energySlope_bondRescale {bpp bpn bnn c : ℝ}
    (hpp : 0 < bpp) (hpn : 0 < bpn) (hnn : 0 < bnn) (hc : 0 < c) :
    energySlope (-Real.log (c * bpp)) (-Real.log (c * bpn)) (-Real.log (c * bnn))
      = energySlope (-Real.log bpp) (-Real.log bpn) (-Real.log bnn) := by
  rw [Real.log_mul (ne_of_gt hc) (ne_of_gt hpp),
      Real.log_mul (ne_of_gt hc) (ne_of_gt hpn),
      Real.log_mul (ne_of_gt hc) (ne_of_gt hnn)]
  simp only [energySlope_eq_div]
  ring


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
