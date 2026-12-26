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
  continuous_uliftUp.comp (Continuous.subtype_mk (continuous_pi fun _ =>
    (continuous_coord _).comp continuous_subtype_val) _)

end TopCat
