import QOU.Transcendental.MathlibExt.SmoothVectors.ContDiffOnFderivOrbit

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 9 of 16: `fderiv_mem`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_mem`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

/-- The derivative of a smooth vector in a direction is a smooth vector. -/
theorem fderiv_mem {v : H} (hv : v ∈ smoothVectors π) (x : A) :
    fderiv ℝ (orbit π v) 1 x ∈ smoothVectors π :=
  ((contDiffOn_fderiv_orbit hv).clm_apply
    (contDiff_id.mul contDiff_const).contDiffOn).congr (orbit_fderiv hv x)

end MathlibExt.SmoothVectors
