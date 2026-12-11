import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.BallRadiusPos

/-!
# `FlatCocycle`, step 5 of 6: `ball_subset`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatCocycle.lean`.

Archimedean step: T1 ball_subset
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
variable {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

theorem ball_subset (hD : IsOpen D) (x : D) : ball x.1 (ballRadius hD x) ⊆ D :=
  (Metric.isOpen_iff.mp hD x.1 x.2).choose_spec.2

end KZHolonomy
