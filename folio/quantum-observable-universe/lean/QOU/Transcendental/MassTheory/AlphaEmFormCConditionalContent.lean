import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaB3One

/-!
# What the Form C conditional (`AlphaEmTwoLoopBlochSchwingerClass`) actually asserts: the archimedean step

The algebraic part of this module lives in `QOU.Core.AlphaEmFormCConditionalContent` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `habiroNorm_pos` (kept with it, because their statements or proofs are analytic or use it: `restTerm`, `deltaReq`, `fixedPoint_iff_delta`, `class_iff`, `class_of_deltaReq_nonneg`, `delta_unique`, `deltaB3`, `deltaB3_summable`, `deltaB3_nonneg`, `deltaB3_one`, `FormCPinned`, `formCPinned_iff`). Every declaration whose statement and proof are algebraic lives in Core.

The earlier steps of this file are a chain of modules under `AlphaEmFormCConditionalContent/`, one
archimedean step each (issue #12834).

Archimedean step: T3 formCPinned_iff
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- **Form C, pinned.** The carrier with `δ` *defined* as the weight-3 defect rather
than supplied. By `class_iff` this is the single equation
`deltaB3 q = deltaReq q α`; that equation is the content of the Form C reading, and
it is open (no derivation of the two-loop coefficient is in the corpus). -/
def FormCPinned (q α : ℝ) : Prop :=
  AlphaEmTwoLoopBlochSchwingerClass q (deltaB3 q) α

theorem formCPinned_iff {q α : ℝ} (hq : 1 < q) (hα : 0 < α) :
    FormCPinned q α ↔ deltaB3 q = deltaReq q α := by
  unfold FormCPinned
  rw [class_iff]
  exact ⟨fun h => h.2.2.2, fun h => ⟨hq, deltaB3_nonneg hq.le, hα, h⟩⟩

end AlphaEmFormCConditionalContent
end QOU.Archimedean
