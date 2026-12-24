import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.OneLoopPlaneFactor

/-!
# `FormCTwoLoopStructure`, step 6 of 12: `twoLoop_plane_factor`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 twoLoop_plane_factor
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **Two loops in the plane.** The same normalisation gives `a₀² · (ac − b²)⁻¹`: one
factor `a₀ = 1/(4π)` per independent loop, times the inverse Symanzik polynomial. -/
theorem twoLoop_plane_factor {a b c : ℝ} (ha : 0 < a) (hD : 0 < a * c - b ^ 2) :
    ((1 / (2 * π)) ^ 2 *
        ∫ y : ℝ, ∫ x : ℝ, exp (-(a * x ^ 2 + 2 * b * x * y + c * y ^ 2))) ^ 2 =
      (1 / (4 * π)) ^ 2 * (1 / (a * c - b ^ 2)) := by
  rw [twoLoopGaussian ha hD, mul_pow, div_pow π, Real.sq_sqrt hD.le]
  field_simp
  ring

end FormCTwoLoopStructure
end QOU.Archimedean
