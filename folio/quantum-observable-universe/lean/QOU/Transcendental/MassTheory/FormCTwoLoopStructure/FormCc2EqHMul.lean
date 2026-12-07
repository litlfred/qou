import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.FormCc2EqCarrier

/-!
# `FormCTwoLoopStructure`, step 2 of 12: `formCc2_eq_H_mul`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T1 formCc2_eq_H_mul
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **`c₂ = H · μ₁ · Δ_{B₃}`.** One power of `H = [2]_q μ₁`, one bare `μ₁`. -/
theorem formCc2_eq_H_mul (q : ℝ) : formCc2 q = habiroNorm q * mu1 * deltaB3 q := by
  unfold formCc2 habiroNorm mu1
  ring

/-! ## §2 (i) One per-loop factor per independent loop -/

end FormCTwoLoopStructure
end QOU.Archimedean
