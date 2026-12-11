import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.FixedPointIffDelta

/-!
# `AlphaEmFormCConditionalContent`, step 3 of 9: `class_iff`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T3 class_iff
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- **The class is a formula for `δ`.** -/
theorem class_iff (q δ α : ℝ) :
    AlphaEmTwoLoopBlochSchwingerClass q δ α ↔
      1 < q ∧ 0 ≤ δ ∧ 0 < α ∧ δ = deltaReq q α := by
  constructor
  · intro h
    have hq : 0 < q := lt_trans one_pos h.one_lt_q
    exact ⟨h.one_lt_q, h.delta_B3_nonneg, h.alpha_pos,
      (fixedPoint_iff_delta hq h.alpha_pos.ne').1 h.two_loop_self_consistent⟩
  · rintro ⟨hq1, hδ, hα, hdef⟩
    have hq : 0 < q := lt_trans one_pos hq1
    exact ⟨hq1, hδ, hα, (fixedPoint_iff_delta hq hα.ne').2 hdef⟩

end AlphaEmFormCConditionalContent
end QOU.Archimedean
