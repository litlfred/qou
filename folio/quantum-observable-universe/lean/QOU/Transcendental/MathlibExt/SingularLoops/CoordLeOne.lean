import QOU.Transcendental.MathlibExt.EdgeLoops
import QOU.Transcendental.MathlibExt.SingularKan

/-!
# SingularLoops: `coord_le_one`

* `coord_le_one`

Archimedean step: T3 `coord_le_one`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem coord_le_one (t : simplex.{u} n) (i : Fin (n + 1)) : t.down.1 i ≤ 1 := by
  have h : ∑ i : Fin (n + 1), t.down.1 i = 1 := sum_eq_one t
  rw [← h]
  exact Finset.single_le_sum (f := fun i => t.down.1 i) (fun i _ => t.down.2 i) (Finset.mem_univ i)

end TopCat
