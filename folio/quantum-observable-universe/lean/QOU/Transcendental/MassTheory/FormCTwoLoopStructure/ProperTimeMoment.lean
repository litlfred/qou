import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.SlotIffFactorizes

/-!
# `FormCTwoLoopStructure`, step 8 of 12: `properTime_moment`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 properTime_moment
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- `∫₀^∞ s e^{−rs} ds = 1/r²` (`Γ(2) = 1`). -/
theorem properTime_moment {r : ℝ} (hr : 0 < r) :
    ∫ s in Ioi (0 : ℝ), s * exp (-(r * s)) = 1 / r ^ 2 := by
  have h := Real.integral_rpow_mul_exp_neg_mul_Ioi (a := 2) (by norm_num) hr
  have hG : Real.Gamma 2 = 1 := by
    rw [show (2 : ℝ) = 1 + 1 by norm_num, Real.Gamma_add_one one_ne_zero, Real.Gamma_one]
    norm_num
  rw [hG, mul_one] at h
  rw [← show ((1 / r) ^ (2 : ℝ)) = 1 / r ^ 2 by
    rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]; ring, ← h]
  refine setIntegral_congr_fun measurableSet_Ioi (fun s hs => ?_)
  rw [show (2 : ℝ) - 1 = 1 by norm_num, Real.rpow_one]

end FormCTwoLoopStructure
end QOU.Archimedean
