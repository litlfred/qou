import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.ProperTimeTerm

/-!
# `FormCTwoLoopStructure`, step 10 of 12: `exp_two_log`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 exp_two_log
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- `e^{−n · 2 log q} = (q²)⁻¹ⁿ` for `q > 0`. -/
theorem exp_two_log {q : ℝ} (hq : 0 < q) (n : ℕ) :
    exp (-((n : ℝ) * (2 * Real.log q))) = (q ^ 2)⁻¹ ^ n := by
  rw [show -((n : ℝ) * (2 * Real.log q)) = (n : ℝ) * (-(2 * Real.log q)) by ring,
    Real.exp_nat_mul, show -(2 * Real.log q) = Real.log ((q ^ 2)⁻¹) by
      rw [Real.log_inv, Real.log_pow]; push_cast; ring,
    Real.exp_log (by positivity)]

end FormCTwoLoopStructure
end QOU.Archimedean
