import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.HalfSplittingPinned
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.BondCutSymmetry

/-!
# `BondCutSymmetryLogBound`, step 4 of 4: `energySlope_convex_le_two_log`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energySlope_convex_le_two_log
-/


namespace QOU.Hecke.BondCutSymmetryLogBound

open QOU.Hecke.BondCutSymmetry

section Real

open Real


/-- **Invariant (1), pinned: `δ ≤ 2 ln q` for every convex interface weight.**
At `q₀` the bound is `0.2087`, attained at `w = 0`; the corpus sits at
`-0.0218`. Through `bondSum_wellMixed_symmetry` the symmetry coefficient of
*any* convex interface on a degree-`k` well-mixed graph is at most
`(k/2)·ln q` per unit `E₀` — one order of magnitude below the SEMF target. -/
theorem energySlope_convex_le_two_log {q w : ℝ} (hq : 1 ≤ q)
    (hw0 : 0 ≤ w) (hw1 : w ≤ 1) :
    energySlope (-Real.log (q ^ 2 / (q + 1 / q)))
        (-Real.log (interface (q ^ 2 / (q + 1 / q)) ((q ^ 2)⁻¹ / (q + 1 / q)) w))
        (-Real.log ((q ^ 2)⁻¹ / (q + 1 / q)))
      ≤ 2 * Real.log q := by
  have hq0 : 0 < q := by linarith
  have hsum : 0 < q + 1 / q := by positivity
  have hnn : 0 < (q ^ 2)⁻¹ / (q + 1 / q) := by positivity
  have hle : (q ^ 2)⁻¹ / (q + 1 / q) ≤ q ^ 2 / (q + 1 / q) := by
    apply div_le_div_of_nonneg_right _ hsum.le
    have h1 : (1 : ℝ) ≤ q ^ 2 := by nlinarith
    calc (q ^ 2)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ h1
      _ ≤ q ^ 2 := h1
  calc _ ≤ (Real.log (q ^ 2 / (q + 1 / q)) - Real.log ((q ^ 2)⁻¹ / (q + 1 / q))) / 2 :=
        energySlope_convex_le hnn hle hw0 hw1
    _ = 2 * Real.log q := half_splitting_pinned hq0


end Real
end QOU.Hecke.BondCutSymmetryLogBound
