import QOU.Transcendental.MathlibExt.SmoothVectors.FderivOrbitMul

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 7 of 16: `orbit_fderiv`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.orbit_fderiv`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

/-- The orbit map of the derivative of an orbit map. -/
theorem orbit_fderiv {v : H} (hv : v ∈ smoothVectors π) (x : A) :
    EqOn (orbit π (fderiv ℝ (orbit π v) 1 x)) (fun y => fderiv ℝ (orbit π v) y (y * x))
      {x | IsUnit x} := fun y ⟨g, hg⟩ => by
  rw [← hg, orbit_coe]
  exact (fderiv_orbit_mul hv g x).symm

end MathlibExt.SmoothVectors
