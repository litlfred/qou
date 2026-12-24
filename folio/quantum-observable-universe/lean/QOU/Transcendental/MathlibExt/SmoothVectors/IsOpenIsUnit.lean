import QOU.Transcendental.MathlibExt.SmoothVectors.OrbitCoe

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 2 of 16: `isOpen_isUnit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.isOpen_isUnit`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable (A) in
omit [NormedAlgebra ℝ A] in
theorem isOpen_isUnit : IsOpen {x : A | IsUnit x} := Units.isOpen

end MathlibExt.SmoothVectors
