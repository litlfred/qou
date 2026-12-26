import QOU.Transcendental.MathlibExt.TopologicalHorn.PushDeltaSuccAbove

/-!
# TopologicalHorn: `push_δ_injective`

* `push_δ_injective`

Archimedean step: T3 `push_δ_injective`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem push_δ_injective (i : Fin (n + 2)) :
    Function.Injective (push.{u} (SimplexCategory.δ i)) := fun s t h => hom_ext_coord fun j => by
  rw [← push_δ_succAbove i s j, h, push_δ_succAbove]

end TopCat
