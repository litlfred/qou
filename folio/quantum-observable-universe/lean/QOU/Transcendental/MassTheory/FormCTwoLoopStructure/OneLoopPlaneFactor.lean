import QOU.Transcendental.MassTheory.FormCTwoLoopStructure.TwoLoopGaussian

/-!
# `FormCTwoLoopStructure`, step 5 of 12: `oneLoop_plane_factor`

Split from `QOU.Transcendental.MassTheory.FormCTwoLoopStructure` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FormCTwoLoopStructure.lean`.

Archimedean step: T3 oneLoop_plane_factor
-/

namespace QOU.Archimedean
namespace FormCTwoLoopStructure

open Real MeasureTheory Set
open QOU.Archimedean.BringSchwingerNormalizationDerivation (habiroNorm)
open QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3 deltaB3_nonneg)

/-- **One loop in the plane.** With momentum measure `dk/(2π)` per coordinate and `d = 2`
coordinates, one Gaussian loop gives `a₀ / a`, `a₀ = 1/(4π)`. -/
theorem oneLoop_plane_factor {a : ℝ} (ha : 0 < a) :
    ((1 / (2 * π)) * ∫ x : ℝ, exp (-a * x ^ 2)) ^ 2 = (1 / (4 * π)) * (1 / a) := by
  rw [integral_gaussian, mul_pow, Real.sq_sqrt (div_pos pi_pos ha).le]
  field_simp
  ring

end FormCTwoLoopStructure
end QOU.Archimedean
