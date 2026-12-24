import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound.ExistsBondRescaleAllEnergiesNeg
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound
import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLeTwoLog
import QOU.BraidsAndKnots.BondCutSymmetryNoSignDefinite
import QOU.Core.BondCutSymmetryNoSignDefiniteLogBound

/-!
# `BondCutSymmetryNoSignDefiniteLogBound`, step 4 of 7: `classB_symmetryCoeff_le_of_convex`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryNoSignDefiniteLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 classB_symmetryCoeff_le_of_convex
-/


namespace QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound

open QOU.Hecke.BondCutSymmetry
open QOU.Hecke.BondCutSymmetryLogBound
open QOU.Hecke.BondCutSymmetryNoSignDefinite

section Real

open Real


/-! ## The `2 ln q` cap holds for class B -/


/-- **Invariant (1) holds for class B: the symmetry coefficient of any convex
interface is at most `(μ/4)·2 ln q`, with no sign hypothesis on any energy.**
Composition of `energySlope_convex_le_two_log` with the generic monotonicity
`symmetryCoeff_le_of_energySlope_le`. On a well-mixed degree-`k` graph
(`μ = k/A`, `bondSum_wellMixed_symmetry`) this is `a_A^eff ≤ (k/2)·E₀·ln q`. -/
theorem classB_symmetryCoeff_le_of_convex {q w μ : ℝ} (hq : 1 ≤ q)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) (hμ : 0 < μ) :
    symmetryCoeff (-Real.log (q ^ 2 / (q + 1 / q)))
        (-Real.log (interface (q ^ 2 / (q + 1 / q)) ((q ^ 2)⁻¹ / (q + 1 / q)) w))
        (-Real.log ((q ^ 2)⁻¹ / (q + 1 / q))) μ
      ≤ 2 * Real.log q * μ / 4 :=
  symmetryCoeff_le_of_energySlope_le hμ (energySlope_convex_le_two_log hq hw0 hw1)


end Real
end QOU.Hecke.BondCutSymmetryNoSignDefiniteLogBound
