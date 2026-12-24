import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3Summable

/-!
# `AlphaEmFormCConditionalContent`, step 7 of 9: `deltaB3_nonneg`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T3 deltaB3_nonneg
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

theorem deltaB3_nonneg {q : ℝ} (hq : 1 ≤ q) : 0 ≤ deltaB3 q :=
  tsum_nonneg (deltaB3_term_nonneg hq)

end AlphaEmFormCConditionalContent
end QOU.Archimedean
