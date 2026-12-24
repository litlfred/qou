import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.ClassIff

/-!
# `AlphaEmFormCConditionalContent`, step 4 of 9: `class_of_deltaReq_nonneg`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T3 class_of_deltaReq_nonneg
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- **Any `α` in range satisfies the class**, with `δ := deltaReq q α`. -/
theorem class_of_deltaReq_nonneg {q α : ℝ} (hq : 1 < q) (hα : 0 < α)
    (hδ : 0 ≤ deltaReq q α) : AlphaEmTwoLoopBlochSchwingerClass q (deltaReq q α) α :=
  (class_iff q _ α).2 ⟨hq, hδ, hα, rfl⟩

end AlphaEmFormCConditionalContent
end QOU.Archimedean
