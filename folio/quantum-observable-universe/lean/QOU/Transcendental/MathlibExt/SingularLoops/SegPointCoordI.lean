import QOU.Transcendental.MathlibExt.SingularLoops.CoordISegPoint

/-!
# SingularLoops: `segPoint_coordI`

* `segPoint_coordI`

Archimedean step: T3 `segPoint_coordI`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

theorem segPoint_coordI (t : simplex.{u} 1) : segPoint (coordI 0 t) = t := hom_ext_coord fun i => by
  have h := coord_one_dim t
  fin_cases i
  · rfl
  · exact Subtype.ext (sub_eq_iff_eq_add'.mpr h.symm)

end TopCat
