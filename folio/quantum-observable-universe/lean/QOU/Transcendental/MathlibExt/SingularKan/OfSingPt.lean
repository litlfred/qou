import QOU.Transcendental.MathlibExt.SingularKan.OfSingMap

/-!
# SingularKan: `ofSing_pt`

* `singVertex`: the vertex of the singular simplicial set given by a point.
* `ofSing_pt`

Archimedean step: T3 `ofSing_pt`
-/

open CategoryTheory Opposite Simplicial Topology unitInterval NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ}

instance : Subsingleton (simplex.{u} 0) :=
  ⟨fun s t => (eq_bary s fun i j => by rw [Fin.subsingleton_one.elim i j]).trans
    (eq_bary t fun i j => by rw [Fin.subsingleton_one.elim i j]).symm⟩

/-- The vertex of the singular simplicial set given by a point. -/
noncomputable def singVertex {Y : TopCat.{u}} (y : Y) : (toSSet.obj Y) _⦋0⦌ := mkSing (.const _ y)

theorem ofSing_pt {Y : TopCat.{u}} (y : Y) (n : ℕ) (t : simplex.{u} n) :
    ofSing (pt (singVertex y) n) t = y := rfl

end TopCat
