import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.IsUnitRadialTransportOfConvex

/-!
# `FlatCocycle`, step 4 of 6: `ballRadius_pos`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatCocycle.lean`.

Archimedean step: T3 ballRadius_pos
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

variable {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

/-- A radius at each point of an open set, with the ball inside the set. -/
noncomputable def ballRadius (hD : IsOpen D) (x : D) : ℝ :=
  (Metric.isOpen_iff.mp hD x.1 x.2).choose

theorem ballRadius_pos (hD : IsOpen D) (x : D) : 0 < ballRadius hD x :=
  (Metric.isOpen_iff.mp hD x.1 x.2).choose_spec.1

end KZHolonomy
