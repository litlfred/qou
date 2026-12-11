import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.TwoLoopPlaneFactor

/-!
# `FormCTwoLoopStructure`, step 7 of 12: `slot_iff_factorizes`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 slot_iff_factorizes
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

open QOU.MassTheory.EmTwoLoopMeasureConnected in
/-- **(i) as a cumulant statement.** With graph value `θ = [2]_q Δ_{B₃} ≠ 0`, a two-loop
measure with one-loop weight `μ₁` realises `c₂` iff it is the product measure. -/
theorem slot_iff_factorizes {q : ℝ} (hq : 1 < q) (μ₂ : ℝ) (hΔ : deltaB3 q ≠ 0) :
    ((q + q⁻¹) * deltaB3 q) * (LoopMeasure.mk mu1 μ₂).μ₂ = formCc2 q ↔
      Factorizes (LoopMeasure.mk mu1 μ₂) := by
  have hq0 : 0 < q := lt_trans one_pos hq
  have h2 : q + q⁻¹ ≠ 0 := by positivity
  unfold Factorizes formCc2
  simp only
  constructor
  · intro h
    have hθ : (q + q⁻¹) * deltaB3 q ≠ 0 := mul_ne_zero h2 hΔ
    apply mul_left_cancel₀ hθ
    linear_combination h
  · intro h; rw [h]; ring

/-! ## §4 (iii) Δ_{B₃} as a Mellin-order-2 proper-time transform -/

end FormCTwoLoopStructure
end QOU.Archimedean
