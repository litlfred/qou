import QOU.Transcendental.MathlibExt.SingularLoops.CoordIApply

/-!
# SingularLoops: `coord_one_dim`

* `coord_one_dim`

Archimedean step: T3 `coord_one_dim`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem coord_one_dim (t : simplex.{u} 1) : (t.down.1 0 : ℝ) + t.down.1 1 = 1 := by
  have h : ∑ i : Fin 2, t.down.1 i = 1 := t.down.2
  rw [Fin.sum_univ_two] at h
  exact_mod_cast h

end TopCat
