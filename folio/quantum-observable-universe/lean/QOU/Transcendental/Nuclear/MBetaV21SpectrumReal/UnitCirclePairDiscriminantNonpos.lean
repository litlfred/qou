import QOU.Transcendental.Nuclear.MBetaV21SpectrumReal.UnitCirclePairDiscriminant
import QOU.Nuclear.MBetaV21Spectrum
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `MBetaV21SpectrumReal`, step 2 of 8: `unitCirclePair_discriminant_nonpos`

Split from `QOU.Transcendental.Nuclear.MBetaV21SpectrumReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 unitCirclePair_discriminant_nonpos
-/

set_option autoImplicit false
set_option linter.dupNamespace false
namespace QOU.QBeta.MBetaV21

theorem unitCirclePair_discriminant_nonpos (α : ℝ) :
    (2 * Real.cos α) ^ 2 - 4 * 1 ≤ 0 := by
  rw [unitCirclePair_discriminant]; nlinarith [sq_nonneg (2 * Real.sin α)]
end QOU.QBeta.MBetaV21
