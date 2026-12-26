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
  rw [qInt_eq_canonical q 3 hq1, qInt_eq_canonical q 2 hq1, ← Real.sqrt_one]
  have h2 : 0 < QOU.QInteger.qIntGeo q 2 ^ 2 := pow_pos (qInt_two_pos q hq) 2
  apply Real.sqrt_lt_sqrt
  · exact div_nonneg (qInt_three_pos q hq).le h2.le
  · rw [div_eq_mul_inv]
    exact contraction_ratio_lt_one q _ hq (inv_mul_cancel₀ h2.ne')

end QOU.Substrate
