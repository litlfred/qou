import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 1 of 8: `unitCirclePair_discriminant`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 unitCirclePair_discriminant
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

/-- Characteristic discriminant `(2 cos α)² - 4 = -(2 sin α)²`. -/
theorem unitCirclePair_discriminant (α : ℝ) :
    (2 * Real.cos α) ^ 2 - 4 * 1 = -(2 * Real.sin α) ^ 2 := by
  have h := Real.sin_sq_add_cos_sq α
  nlinarith [h]
end QOU.QBeta.MBetaV21
