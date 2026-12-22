import QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound.EnergySlopeConvexLe
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.BraidsAndKnots.BondCutSymmetry

/-!
# `BondCutSymmetryLogBound`, step 3 of 4: `half_splitting_pinned`

Split from `QOU.Transcendental.BraidsAndKnots.BondCutSymmetryLogBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 half_splitting_pinned
-/


namespace QOU.Hecke.BondCutSymmetryLogBound

open QOU.Hecke.BondCutSymmetry

section Real

open Real


/-- With the pinned bonds `b_pp = q²/[2]_q`, `b_nn = q⁻²/[2]_q`, half the
like-species splitting is exactly `2 ln q`: `b_pp/b_nn = q⁴`. -/
theorem half_splitting_pinned {q : ℝ} (hq : 0 < q) :
    (Real.log (q ^ 2 / (q + 1 / q)) - Real.log ((q ^ 2)⁻¹ / (q + 1 / q))) / 2
      = 2 * Real.log q := by
  have hq0 : q ≠ 0 := ne_of_gt hq
  have hsum : 0 < q + 1 / q := by positivity
  have hpp : 0 < q ^ 2 / (q + 1 / q) := by positivity
  have hnn : 0 < (q ^ 2)⁻¹ / (q + 1 / q) := by positivity
  have hratio : q ^ 2 / (q + 1 / q) / ((q ^ 2)⁻¹ / (q + 1 / q)) = q ^ 4 := by
    field_simp
  rw [← Real.log_div (ne_of_gt hpp) (ne_of_gt hnn), hratio, Real.log_pow]
  push_cast
  ring


end Real
end QOU.Hecke.BondCutSymmetryLogBound
