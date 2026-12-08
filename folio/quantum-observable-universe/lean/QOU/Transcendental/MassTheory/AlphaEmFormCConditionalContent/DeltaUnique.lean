import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.ClassOfDeltaReqNonneg

/-!
# `AlphaEmFormCConditionalContent`, step 5 of 9: `delta_unique`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T1 delta_unique
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- At fixed `(q, α)`, the class determines `δ` uniquely. -/
theorem delta_unique {q δ δ' α : ℝ} (h : AlphaEmTwoLoopBlochSchwingerClass q δ α)
    (h' : AlphaEmTwoLoopBlochSchwingerClass q δ' α) : δ = δ' :=
  ((class_iff q δ α).1 h).2.2.2.trans ((class_iff q δ' α).1 h').2.2.2.symm

end AlphaEmFormCConditionalContent
end QOU.Archimedean
