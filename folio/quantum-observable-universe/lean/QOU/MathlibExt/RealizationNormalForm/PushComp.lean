import QOU.Transcendental.MathlibExt.RealizationPoints
import Mathlib.Data.Finset.Sort

/-!
# RealizationNormalForm: `push`

* `push`: the map of topological simplices of a monotone map.
* `push_comp`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The map of topological simplices of a monotone map. -/
noncomputable abbrev push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) : simplex.{u} n :=
  SimplexCategory.toTop.map θ t

theorem push_comp (θ : ⦋m⦌ ⟶ ⦋n⦌) (η : ⦋l⦌ ⟶ ⦋m⦌) (t : simplex.{u} l) :
    push (η ≫ θ) t = push θ (push η t) :=
  ConcreteCategory.congr_hom (SimplexCategory.toTop.map_comp η θ) t

end SSet
