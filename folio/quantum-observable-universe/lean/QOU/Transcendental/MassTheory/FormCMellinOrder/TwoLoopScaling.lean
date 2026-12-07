import QOU.Transcendental.MassTheory.FormCMellinOrder.OneLoopScaling

/-!
# `FormCMellinOrder`, step 13 of 14: `twoLoop_scaling`

Split from `QOU.Transcendental.MassTheory.FormCMellinOrder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCMellinOrder.lean`.

Archimedean step: T3 twoLoop_scaling
-/

namespace QOU.Archimedean
namespace FormCMellinOrder

open Real MeasureTheory Set
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Archimedean.FormCTwoLoopStructure (properTime_moment exp_two_log twoLoopGaussian)

/-- **Two loops, `d = 2`.** With the Schwinger form scaled by `n`,
`(∫∫ e^{−n(a x² + 2bxy + c y²)})² = π² / (n² (ac − b²))`: two powers of `n`, `n^{−dL/2}`. -/
theorem twoLoop_scaling {n a b c : ℝ} (hn : 0 < n) (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    (∫ y : ℝ, ∫ x : ℝ, exp (-(n * a * x ^ 2 + 2 * (n * b) * x * y + n * c * y ^ 2))) ^ 2 =
      π ^ 2 / (n ^ 2 * (a * c - b ^ 2)) := by
  have hD' : 0 < (n * a) * (n * c) - (n * b) ^ 2 := by
    have : (n * a) * (n * c) - (n * b) ^ 2 = n ^ 2 * (a * c - b ^ 2) := by ring
    rw [this]; positivity
  rw [twoLoopGaussian (by positivity) hD', div_pow, Real.sq_sqrt hD'.le]
  congr 1
  ring

end FormCMellinOrder
end QOU.Archimedean
