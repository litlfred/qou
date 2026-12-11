import QOU.Transcendental.MassTheory.FormCMellinOrder.PlaneRadial

/-!
# `FormCMellinOrder`, step 5 of 14: `plane_linear`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 plane_linear
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Linear energy: `n^{−d}`.** `∫_{ℝ²} e^{−n|p|} dp = 2π/n²`. -/
theorem plane_linear {n : ℝ} (hn : 0 < n) :
    ∫ p : ℝ × ℝ, exp (-(n * planeNorm p)) = 2 * π / n ^ 2 := by
  rw [plane_radial (fun r => exp (-(n * r))), properTime_moment hn]
  ring

end FormCMellinOrder
end QOU.Archimedean
