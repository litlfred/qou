import MathlibExt.KanComplex.Fibration
import MathlibExt.KanComplex.FibrationLow
import QOU.Transcendental.MathlibExt.TopologicalHorn

/-!
# SingularKan: `ofSing_mkSing`

* `mkSing`: a singular simplex, from a continuous map.
* `ofSing_mkSing`

Archimedean step: T3 `ofSing_mkSing`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

/-- A singular simplex, from a continuous map. -/
noncomputable def mkSing {Y : TopCat.{u}} (f : C(simplex.{u} n, Y)) : (toSSet.obj Y) _⦋n⦌ := ⟨ofHom f⟩

theorem ofSing_mkSing {Y : TopCat.{u}} (f : C(simplex.{u} n, Y)) (t : simplex.{u} n) :
    ofSing (mkSing f) t = f t := rfl

end TopCat
