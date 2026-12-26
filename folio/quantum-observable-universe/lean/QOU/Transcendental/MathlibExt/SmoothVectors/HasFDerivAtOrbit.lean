import QOU.Transcendental.MathlibExt.SmoothVectors.ContDiffAtOrbit

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 4 of 16: `hasFDerivAt_orbit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.hasFDerivAt_orbit`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

theorem hasFDerivAt_orbit {v : H} (hv : v ∈ smoothVectors π) (g : Aˣ) :
    HasFDerivAt (orbit π v) (fderiv ℝ (orbit π v) g) g :=
  ((contDiffAt_orbit hv g).differentiableAt (by simp)).hasFDerivAt

end MathlibExt.SmoothVectors
