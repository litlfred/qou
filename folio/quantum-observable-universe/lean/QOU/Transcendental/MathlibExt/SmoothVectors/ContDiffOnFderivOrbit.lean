import QOU.Transcendental.MathlibExt.SmoothVectors.OrbitFderiv

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 8 of 16: `contDiffOn_fderiv_orbit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.contDiffOn_fderiv_orbit`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

theorem contDiffOn_fderiv_orbit {v : H} (hv : v ∈ smoothVectors π) :
    ContDiffOn ℝ ∞ (fderiv ℝ (orbit π v)) {x | IsUnit x} :=
  ContDiffOn.fderiv_of_isOpen hv (isOpen_isUnit A) (by simp)

end MathlibExt.SmoothVectors
