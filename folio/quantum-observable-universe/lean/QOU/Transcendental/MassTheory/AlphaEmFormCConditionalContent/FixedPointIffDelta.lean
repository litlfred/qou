import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.HabiroNormPos

/-!
# `AlphaEmFormCConditionalContent`, step 2 of 9: `fixedPoint_iff_delta`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T3 fixedPoint_iff_delta
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- The fixed-point equation pins `δ`: it holds iff `δ = deltaReq q α`. -/
theorem fixedPoint_iff_delta {q δ α : ℝ} (hq : 0 < q) (hα : α ≠ 0) :
    IsTwoLoopBringFixedPoint (q * qIntBal q 9 * qIntBal q 10) 4 q ((hHecke q) ^ 2)
        (habiroNorm q * (δ / (Real.pi * firstBetti 4))) α ↔
      δ = deltaReq q α := by
  have hH : habiroNorm q ≠ 0 := (habiroNorm_pos hq).ne'
  have hb : Real.pi * firstBetti 4 ≠ 0 :=
    (mul_pos Real.pi_pos firstBetti_four_pos).ne'
  have hα2 : α ^ 2 ≠ 0 := pow_ne_zero _ hα
  have hb4 : firstBetti 4 ≠ 0 := firstBetti_four_pos.ne'
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  unfold IsTwoLoopBringFixedPoint deltaReq
  rw [show (q * qIntBal q 9 * qIntBal q 10 + (2 * 4) / bringSurfaceArea) +
        α * habiroNorm q * (1 - (hHecke q) ^ 2 * α) = restTerm q α from rfl]
  constructor
  · intro h
    rw [h]
    field_simp
    ring
  · intro h
    rw [h]
    field_simp
    ring

end AlphaEmFormCConditionalContent
end QOU.Archimedean
