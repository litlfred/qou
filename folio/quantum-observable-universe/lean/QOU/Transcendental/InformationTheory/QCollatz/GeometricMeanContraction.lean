import QOU.Transcendental.InformationTheory.QCollatz
import QOU.Core.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.Core.CategoricalFoundations
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QCollatz`, step 3 of 4: `geometric_mean_contraction`

Split from `QOU.Transcendental.InformationTheory.QCollatz` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 geometric_mean_contraction
-/

namespace QOU.Substrate

/-- The geometric mean contraction per cycle: `√([3]_q/[2]_q²) < 1`. -/
-- Ref: [collatz1937]
theorem geometric_mean_contraction (q : ℝ) (hq : q > 0) (hq1 : q ≠ 1) :
    Real.sqrt (qIntGeo q 3 / qIntGeo q 2 ^ 2) < 1 := by
  rw [← Real.sqrt_one]
  apply Real.sqrt_lt_sqrt
  · apply div_nonneg (le_of_lt (qInt_three_pos q hq hq1))
    have := qInt_two_pos q hq hq1; positivity
  · exact contraction_ratio_lt_one q hq hq1
end QOU.Substrate
