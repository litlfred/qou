import QOU.Transcendental.MathlibExt.SmoothVectors.IsOpenIsUnit

/-!
# The smooth vectors of a representation of the group of units of a Banach algebra, step 3 of 16: `contDiffAt_orbit`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectors`.

Archimedean step: T3 `SmoothVectors.contDiffAt_orbit`
-/

namespace MathlibExt.SmoothVectors

open Set Function
open scoped ContDiff Topology

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] (π : Aˣ →* (H →L[ℝ] H))

/-- The smooth vectors. -/
def smoothVectors : Submodule ℝ H where
  carrier := {v | ContDiffOn ℝ ∞ (orbit π v) {x | IsUnit x}}
  zero_mem' := (contDiffOn_const (c := (0 : H))).congr fun x ⟨g, hg⟩ => by
    rw [← hg, orbit_coe, map_zero]
  add_mem' {v w} hv hw := (hv.add hw).congr fun x ⟨g, hg⟩ => by
    rw [← hg, orbit_coe, orbit_coe, orbit_coe, map_add]
  smul_mem' c v hv := (hv.const_smul c).congr fun x ⟨g, hg⟩ => by
    rw [← hg, orbit_coe, orbit_coe, map_smul]

variable {π}

theorem contDiffAt_orbit {v : H} (hv : v ∈ smoothVectors π) (g : Aˣ) :
    ContDiffAt ℝ ∞ (orbit π v) g :=
  hv.contDiffAt ((isOpen_isUnit A).mem_nhds g.isUnit)

end MathlibExt.SmoothVectors
