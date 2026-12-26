import QOU.Transcendental.MathlibExt.SingularLoops.CoordIEqOfBoundary

/-!
# SingularLoops: `path_boundary`

* `path_boundary`

Archimedean step: T3 `path_boundary`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem path_boundary (γ : Path z z) (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) :
    γ (coordI 0 t) = z := by
  rcases coordI_eq_of_boundary t i h with h | h
  · rw [h, γ.source]
  · rw [h, γ.target]

end TopCat
