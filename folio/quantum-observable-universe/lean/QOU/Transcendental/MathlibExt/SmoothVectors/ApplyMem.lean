import QOU.Transcendental.MathlibExt.SmoothVectors.HasFDerivAtOrbit

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 5 of 16: `apply_mem`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.apply_mem`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

variable {π}

omit [CompleteSpace A] in
/-- The smooth vectors are stable under the group. -/
theorem apply_mem {v : H} (hv : v ∈ smoothVectors π) (g : Aˣ) : π g v ∈ smoothVectors π := by
  have h : ContDiffOn ℝ ∞ (fun x : A => orbit π v (x * g)) {x | IsUnit x} :=
    ContDiffOn.comp hv (contDiff_id.mul contDiff_const).contDiffOn fun x hx => hx.mul g.isUnit
  refine h.congr fun x ⟨k, hk⟩ => ?_
  rw [← hk, orbit_coe, ← Units.val_mul, orbit_coe, map_mul]
  rfl

end MathlibExt.SmoothVectors
