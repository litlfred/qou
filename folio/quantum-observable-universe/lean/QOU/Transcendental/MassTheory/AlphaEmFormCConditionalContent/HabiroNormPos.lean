import QOU.Transcendental.MassTheory.AlphaEmTwoLoopBlochSchwinger
import Mathlib.Analysis.PSeries
import QOU.Core.AlphaEmFormCConditionalContent

/-!
# `AlphaEmFormCConditionalContent`, step 1 of 9: `habiroNorm_pos`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T3 habiroNorm_pos
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent

open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- The part of the fixed-point equation that does not involve `δ`. -/
noncomputable def restTerm (q α : ℝ) : ℝ :=
  (q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea) +
    α * habiroNorm q * (1 - (hHecke q) ^ 2 * α)

/-- The unique `δ` compatible with a given `(q, α)`. -/
noncomputable def deltaReq (q α : ℝ) : ℝ :=
  (Real.pi * firstBetti 4 / habiroNorm q) * ((1 / α - restTerm q α) / α ^ 2)

theorem habiroNorm_pos {q : ℝ} (hq : 0 < q) : 0 < habiroNorm q := by
  unfold habiroNorm
  have : 0 < q⁻¹ := inv_pos.2 hq
  positivity

end AlphaEmFormCConditionalContent
end QOU.Archimedean
