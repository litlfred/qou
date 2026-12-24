import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.RadialTransportComp

/-!
# `FlatCocycle`, step 3 of 6: `isUnit_radialTransport_of_convex`

Split from `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FlatCocycle.lean`.

Archimedean step: T1 isUnit_radialTransport_of_convex
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]

theorem isUnit_radialTransport_of_convex {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A}
    {B : Set E} (hconv : Convex ℝ B) (hfl : IsFlatOn ω ω' B) {x y : E} (hx : x ∈ B)
    (hy : y ∈ B) : IsUnit (radialTransport ω x y) :=
  isUnit_radialTransport (hconv.starConvex hx) hfl hy

end KZHolonomy
