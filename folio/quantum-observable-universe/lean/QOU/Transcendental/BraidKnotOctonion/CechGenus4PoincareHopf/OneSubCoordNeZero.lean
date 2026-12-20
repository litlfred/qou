import QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf

/-! Chain step of `QOU.Transcendental.BraidKnotOctonion.CechGenus4PoincareHopf`: `one_sub_coord_ne_zero`. Statement and proof unchanged. -/

open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech.Genus4
open CechGerbe

/-- On `U4 u ⊓ U4 v` with `u ≠ v`, `1 - x.1 u ≠ 0`. -/
theorem one_sub_coord_ne_zero {u v : Fin 19} (huv : u ≠ v) (x : Surf)
    (hu : x ∈ U4 u) (hv : x ∈ U4 v) : 1 - x.1 u ≠ 0 := by
  have hpu : 0 < x.1 u := hu
  have hpv : 0 < x.1 v := hv
  have hle : x.1 u + x.1 v ≤ ∑ w : Fin 19, x.1 w := by
    have hsub : ({u, v} : Finset (Fin 19)) ⊆ Finset.univ := Finset.subset_univ _
    have hsum := Finset.sum_le_sum_of_subset_of_nonneg hsub fun w _ _ => x.2.1 w
    rwa [Finset.sum_pair huv] at hsum
  rw [x.2.2.1] at hle
  linarith

end CentralExtension.Cech.Genus4
