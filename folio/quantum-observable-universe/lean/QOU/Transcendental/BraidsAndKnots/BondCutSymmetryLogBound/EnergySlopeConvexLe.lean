import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.BondCutSymmetry

/-!
# `BondCutSymmetryLogBound`, step 2 of 4: `energySlope_convex_le`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energySlope_convex_le
-/


namespace QOU.Hecke.BondCutSymmetryLogBound

open QOU.Hecke.BondCutSymmetry

section Real

open Real


/-- **Invariant (1): the convex family bounds the slope.** For every weight in
`[0, 1]`, `δ ≤ (e_nn - e_pp)/2`, with equality at `w = 0` (pure `σ⁻¹`
interface). The *sign* can be flipped by a weight below the crossing; the
*magnitude* cannot exceed half the like-species splitting, whatever the weight. -/
theorem energySlope_convex_le {bpp bnn w : ℝ} (hnn : 0 < bnn) (h : bnn ≤ bpp)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) :
    energySlope (-Real.log bpp) (-Real.log (interface bpp bnn w)) (-Real.log bnn)
      ≤ (Real.log bpp - Real.log bnn) / 2 := by
  have hmem := interface_mem h hw0 hw1
  have hlog : Real.log bnn ≤ Real.log (interface bpp bnn w) :=
    Real.log_le_log hnn hmem.1
  simp only [energySlope_eq_div]
  linarith


end Real
end QOU.Hecke.BondCutSymmetryLogBound
