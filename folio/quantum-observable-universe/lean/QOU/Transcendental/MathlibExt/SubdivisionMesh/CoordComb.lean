import QOU.Transcendental.MathlibExt.Subdivision
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Instances.NNReal.Lemmas
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# SubdivisionMesh: `coord_comb`

* `coord`: the coordinates of a point of the simplex, as real numbers.
* `coord_comb`

Archimedean step: T3 `coord_comb`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace TopCat

variable {k : Type u} [Ring k] {m n l : ℕ}

/-- The coordinates of a point of the simplex, as real numbers. -/
def coord (x : simplex.{u} n) (i : Fin (n + 1)) : ℝ := (x.down.1 i : NNReal)

theorem coord_comb (t : simplex.{u} m) (v : Fin (m + 1) → simplex.{u} n) (i : Fin (n + 1)) :
    coord (comb t v) i = ∑ j, coord t j * coord (v j) i := by
  simp only [coord, comb_apply, NNReal.coe_sum, NNReal.coe_mul]

end TopCat
