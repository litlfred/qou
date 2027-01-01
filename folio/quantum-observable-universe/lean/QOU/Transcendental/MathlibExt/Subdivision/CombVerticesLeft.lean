import QOU.Transcendental.MathlibExt.Subdivision.AffineMapVertices

/-!
# Subdivision: `comb_vertices_left`

* `comb_vertices_left`

Archimedean step: T3 `comb_vertices_left`
-/

open CategoryTheory Opposite Simplicial MonoidalCategory

universe u

namespace TopCat

variable {k : Type u} [Ring k] {X Y : TopCat.{u}} {m n l : ℕ}

theorem comb_vertices_left (j : Fin (m + 1)) (v : Fin (m + 1) → simplex.{u} n) :
    comb (vertices m j) v = v j := by
  refine hom_ext_coord fun i => ?_
  rw [comb_apply]
  simp [vertices, ofCoords_apply, Pi.single_apply]

end TopCat
