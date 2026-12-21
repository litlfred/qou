import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `one_sub_coord_ne_zero`, stated for any valid `TriSurface`. -/

set_option autoImplicit false

open CategoryTheory Opposite TopologicalSpace

namespace CentralExtension.Cech.TriSurface

variable {nV nE nF : ℕ} (S : TriSurface nV nE nF) [NeZero nF] [hS : S.Valid]

open CechGerbe

/-- On `S.openStar u ⊓ S.openStar v` with `u ≠ v`, `1 - x.1 u ≠ 0`. -/
theorem one_sub_coord_ne_zero {u v : Fin nV} (huv : u ≠ v) (x : S.Surf)
    (hu : x ∈ S.openStar u) (hv : x ∈ S.openStar v) : 1 - x.1 u ≠ 0 := by
  have hpu : 0 < x.1 u := hu
  have hpv : 0 < x.1 v := hv
  have hle : x.1 u + x.1 v ≤ ∑ w : Fin nV, x.1 w := by
    have hsub : ({u, v} : Finset (Fin nV)) ⊆ Finset.univ := Finset.subset_univ _
    have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub fun w _ _ => x.2.1 w
    rwa [Finset.sum_pair huv] at hsum
  rw [x.2.2.1] at hle
  linarith

end CentralExtension.Cech.TriSurface
