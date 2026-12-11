import QOU.Transcendental.MassTheory.FormCMellinOrder.ThermalWindingPower

/-!
# `FormCMellinOrder`, step 12 of 14: `oneLoop_scaling`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 oneLoop_scaling
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **One loop, `d = 2`.** `(∫ e^{−n a x²} dx)² = π/(n a)`: one power of `n`. -/
theorem oneLoop_scaling {n a : ℝ} (hn : 0 < n) (ha : 0 < a) :
    (∫ x : ℝ, exp (-(n * a) * x ^ 2)) ^ 2 = π / (n * a) := by
  rw [integral_gaussian, Real.sq_sqrt (div_pos pi_pos (by positivity)).le]

end FormCMellinOrder
end QOU.Archimedean
