import QOU.Transcendental.MathlibExt.TopologicalHorn.PushDropCoord

/-!
# TopologicalHorn: `continuous_dropCoord`

* `continuous_dropCoord`

Archimedean step: T3 `continuous_dropCoord`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem continuous_dropCoord (i : Fin (n + 2)) : Continuous (dropCoord.{u} i) :=
  by
  refine continuous_simplex_iff.mpr fun j => ?_
  exact (continuous_coord (i.succAbove j)).comp
    (continuous_subtype_val (p := fun z : simplex.{u} (n + 1) => z.down.1 i = 0))

end TopCat
