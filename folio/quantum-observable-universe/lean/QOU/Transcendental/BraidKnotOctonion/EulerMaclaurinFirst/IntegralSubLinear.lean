import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import QOU.Core.KashaevLevelProduct

/-!
# `EulerMaclaurinFirst`, step 2 of 5: `integral_sub_linear`

Split from `QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_sub_linear
-/


namespace QOU.Knot

open Real MeasureTheory


/-- `∫_a^{a+h} (a + h − u) du = h²/2`. -/
theorem integral_sub_linear (a h : ℝ) :
    (∫ u in a..(a + h), (a + h - u)) = h ^ 2 / 2 := by
  have h1 : (∫ u in a..(a + h), (a + h - u))
      = (∫ _u in a..(a + h), (a + h)) - ∫ u in a..(a + h), u := by
    rw [← intervalIntegral.integral_sub intervalIntegrable_const
      intervalIntegral.intervalIntegrable_id]
  rw [h1, intervalIntegral.integral_const, integral_id, smul_eq_mul]
  ring


end QOU.Knot
