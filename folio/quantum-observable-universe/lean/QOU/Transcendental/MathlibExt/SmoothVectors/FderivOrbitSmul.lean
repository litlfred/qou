import QOU.Transcendental.MathlibExt.SmoothVectors.FderivOrbitAdd

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 13 of 16: `fderiv_orbit_smul`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_orbit_smul`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

theorem fderiv_orbit_smul {v : H} (hv : v ∈ smoothVectors π) (c : ℝ) :
    fderiv ℝ (orbit π (c • v)) 1 = c • fderiv ℝ (orbit π v) 1 := by
  refine (((hasFDerivAt_orbit hv 1).const_smul c).congr_of_eventuallyEq ?_).fderiv
  filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y ⟨k, hk⟩
  rw [← hk, Pi.smul_apply, orbit_coe, orbit_coe, map_smul]

end MathlibExt.SmoothVectors
