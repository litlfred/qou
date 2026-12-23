import QOU.Transcendental.MathlibExt.SingularLoops.ContinuousSegPoint

/-!
# SingularLoops: `coordI_eq_of_boundary`

* `coordI_eq_of_boundary`

Archimedean step: T3 `coordI_eq_of_boundary`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem coordI_eq_of_boundary (t : simplex.{u} 1) (i : Fin 2) (h : t.down.1 i = 0) :
    coordI 0 t = 0 ∨ coordI 0 t = 1 := by
  have e := coord_one_dim t
  fin_cases i
  · exact Or.inl (Subtype.ext (congrArg NNReal.toReal h))
  · refine Or.inr (Subtype.ext ?_)
    have h : (t.down.1 1 : ℝ) = 0 := congrArg NNReal.toReal h
    rwa [h, add_zero] at e

end TopCat
