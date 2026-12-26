import QOU.Transcendental.MathlibExt.SingularLoops.CoordLeOne

/-!
# SingularLoops: `coordI_apply`

* `coordI`: a coordinate, as a point of the interval.
* `coordI_apply`

Archimedean step: T3 `coordI_apply`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} {Z : TopCat.{u}} {z : Z}

/-- A coordinate, as a point of the interval. -/
def coordI (i : Fin (n + 1)) : C(simplex.{u} n, I) :=
  ⟨fun t => ⟨t.down.1 i, NNReal.coe_nonneg _, coord_le_one t i⟩,
    Continuous.subtype_mk (NNReal.continuous_coe.comp (continuous_coord i)) _⟩

theorem coordI_apply (i : Fin (n + 1)) (t : simplex.{u} n) : (coordI i t : ℝ) = t.down.1 i := rfl

end TopCat
