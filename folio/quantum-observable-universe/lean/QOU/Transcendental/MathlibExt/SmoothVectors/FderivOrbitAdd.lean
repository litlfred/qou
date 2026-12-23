import QOU.Transcendental.MathlibExt.SmoothVectors.FderivCommutator

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 12 of 16: `fderiv_orbit_add`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.fderiv_orbit_add`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

theorem fderiv_orbit_add {v w : H} (hv : v ∈ smoothVectors π) (hw : w ∈ smoothVectors π) :
    fderiv ℝ (orbit π (v + w)) 1 = fderiv ℝ (orbit π v) 1 + fderiv ℝ (orbit π w) 1 := by
  refine (((hasFDerivAt_orbit hv 1).add (hasFDerivAt_orbit hw 1)).congr_of_eventuallyEq ?_).fderiv
  filter_upwards [(isOpen_isUnit A).mem_nhds isUnit_one] with y ⟨k, hk⟩
  rw [← hk, Pi.add_apply, orbit_coe, orbit_coe, orbit_coe, map_add]

end MathlibExt.SmoothVectors
