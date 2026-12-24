import QOU.Transcendental.MassTheory.FormCTwoLoopStructure
import Mathlib.Analysis.SpecialFunctions.PolarCoord
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.Prod

/-!
# `FormCMellinOrder`, step 1 of 14: `mellin_moment`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 mellin_moment
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-! ## §1 Mellin order ↔ power of the Bose index -/

/-- `∫₀^∞ s^{k−1} e^{−rs} ds = Γ(k) / r^k`. -/
theorem mellin_moment {k r : ℝ} (hk : 0 < k) (hr : 0 < r) :
    ∫ s in Ioi (0 : ℝ), s ^ (k - 1) * exp (-(r * s)) = Real.Gamma k / r ^ k := by
  rw [Real.integral_rpow_mul_exp_neg_mul_Ioi hk hr, div_rpow zero_le_one hr.le, one_rpow]
  ring

end FormCMellinOrder
end QOU.Archimedean
