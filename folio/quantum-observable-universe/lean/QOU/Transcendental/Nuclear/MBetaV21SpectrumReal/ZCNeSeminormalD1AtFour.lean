import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal.UnitCirclePairDiscriminantNonpos
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 3 of 8: `zC_ne_seminormal_d1_at_four`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zC_ne_seminormal_d1_at_four
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

/-- `Real.sqrt 4` spelling of `zC_at_four_ne_seminormal_d1`. -/
theorem zC_ne_seminormal_d1_at_four :
    Real.sqrt 4 / (4 + 1) ≠ Seminormal.d1 (4 : ℝ) := by
  have h4 : Real.sqrt 4 = 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
  rw [h4]
  exact zC_at_four_ne_seminormal_d1

end QOU.QBeta.MBetaV21
