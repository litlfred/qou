import QOU.Transcendental.MassTheory.OrthoschemeTiling.CirclePointDot

/-!
# `OrthoschemeTiling`, step 11 of 19: `cos_sub_cos_two_mul_add`

Split from `QOU.Transcendental.MassTheory.OrthoschemeTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `OrthoschemeTiling.lean`.

Archimedean step: T1 cos_sub_cos_two_mul_add
-/

namespace QOU.Archimedean.HyperbolicVolume
open Real MeasureTheory Set
open QOU.Archimedean _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller _root_.IdealTetrahedronConcavity

/-- The elementary product-to-sum step behind every strict incidence below. -/
theorem cos_sub_cos_two_mul_add (x y : ℝ) :
    Real.cos x - Real.cos (2 * y + x) = 2 * Real.sin (y + x) * Real.sin y := by
  simp only [Real.cos_add, Real.sin_add, Real.cos_two_mul, Real.sin_two_mul]
  linear_combination (-2 * Real.cos x) * Real.sin_sq_add_cos_sq y

end QOU.Archimedean.HyperbolicVolume
