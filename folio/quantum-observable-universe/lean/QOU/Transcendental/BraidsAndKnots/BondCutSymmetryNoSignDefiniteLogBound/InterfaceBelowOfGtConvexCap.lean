import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.ClassBRescaledSymmetryCoeffLe
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 6 of 7: `interface_below_of_gt_convexCap`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 interface_below_of_gt_convexCap
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-! ## The dichotomy in bond-factor letters -/

/-- **Beating the convex cap forces the interface below *both* like-species
bonds.** If `δ` exceeds `(ln b_pp - ln b_nn)/2` then `b_pn < b_nn`: the p–n bond
factor is strictly smaller than the smaller like-species factor, so it is not a
convex combination of them and is not derived by
`SymmetrySignAmGm.weight_of_convention`. No sign hypothesis is used, so class B
does not change this. -/
theorem interface_below_of_gt_convexCap {bpp bpn bnn : ℝ} (hnn : 0 < bnn)
    (h : (Real.log bpp - Real.log bnn) / 2
          < energySlope (-Real.log bpp) (-Real.log bpn) (-Real.log bnn)) :
    bpn < bnn := by
  have h' : (-Real.log bnn - -Real.log bpp) / 2
      < energySlope (-Real.log bpp) (-Real.log bpn) (-Real.log bnn) := by linarith
  have hlt := (energySlope_gt_convexCap_iff (-Real.log bpp) (-Real.log bpn)
    (-Real.log bnn)).mp h'
  by_contra hcon
  push_neg at hcon
  have := Real.log_le_log hnn hcon
  linarith


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
