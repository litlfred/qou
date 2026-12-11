import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.FormCc2EqHMul

/-!
# `FormCTwoLoopStructure`, step 3 of 12: `gaussian_shift`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 gaussian_shift
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- Translation invariance: `∫ exp(−a(x + s)²) dx = √(π/a)`. -/
theorem gaussian_shift (a s : ℝ) : ∫ x : ℝ, exp (-a * (x + s) ^ 2) = √(π / a) := by
  rw [integral_add_right_eq_self (fun x : ℝ => exp (-a * x ^ 2)) s, integral_gaussian]

end FormCTwoLoopStructure
end QOU.Archimedean
