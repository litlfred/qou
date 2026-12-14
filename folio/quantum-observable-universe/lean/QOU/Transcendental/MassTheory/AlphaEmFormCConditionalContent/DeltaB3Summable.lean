import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent.DeltaUnique

/-!
# `AlphaEmFormCConditionalContent`, step 6 of 9: `deltaB3_summable`

Split from `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent` so that each module carries one archimedean step
(issue #12834). The file's overview is in `AlphaEmFormCConditionalContent.lean`.

Archimedean step: T2 deltaB3_summable
-/

set_option autoImplicit false
namespace QOU.Archimedean
namespace AlphaEmFormCConditionalContent
open QOU.QInteger (qIntBal)
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm hHecke)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger

/-- The weight-3 defect `ζ(3) − Li₃(q⁻²)` as a single series. -/
noncomputable def deltaB3 (q : ℝ) : ℝ :=
  ∑' n : ℕ, (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3

theorem deltaB3_summable {q : ℝ} (hq : 1 ≤ q) :
    Summable fun n : ℕ => (1 - (q ^ 2)⁻¹ ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 := by
  have hs : Summable fun n : ℕ => 1 / ((n + 1 : ℕ) : ℝ) ^ 3 :=
    (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num))
  refine hs.of_nonneg_of_le (deltaB3_term_nonneg hq) (fun n => ?_)
  apply div_le_div_of_nonneg_right _ (by positivity)
  have : 0 ≤ (q ^ 2)⁻¹ ^ (n + 1) := by positivity
  linarith

end AlphaEmFormCConditionalContent
end QOU.Archimedean
