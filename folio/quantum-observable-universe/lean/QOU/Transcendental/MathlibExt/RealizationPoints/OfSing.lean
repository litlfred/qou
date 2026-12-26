import QOU.Transcendental.MathlibExt.Subdivision
import Mathlib.AlgebraicTopology.SimplicialSet.Degenerate
import Mathlib.Topology.Category.TopCat.Adjunctions

/-!
# RealizationPoints: `ofSing`

* `ofSing`: a simplex of the singular simplicial set, as a map.
* `charMap`: the characteristic map of a simplex.
* `pointOf`: the point of the realization with simplex `x` and coordinates `t`.
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m : ℕ}

/-- A simplex of the singular simplicial set, as a map. -/
def ofSing {Y : TopCat.{u}} (s : (toSSet.obj Y) _⦋n⦌) : simplex.{u} n ⟶ Y := s.down

/-- The characteristic map of a simplex. -/
noncomputable def charMap (x : K _⦋n⦌) : simplex.{u} n ⟶ toTop.obj K :=
  ((sSetTopAdj.unit.app K).app (op ⦋n⦌) x).down

/-- The point of the realization with simplex `x` and coordinates `t`. -/
noncomputable def pointOf (x : K _⦋n⦌) (t : simplex.{u} n) : toTop.obj K := charMap x t

end SSet
