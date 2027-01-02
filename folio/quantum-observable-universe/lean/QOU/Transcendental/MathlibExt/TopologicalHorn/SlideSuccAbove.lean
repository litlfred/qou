import QOU.Transcendental.MathlibExt.TopologicalHorn.SlideSame

/-!
# TopologicalHorn: `slide_succAbove`

* `slide_succAbove`

Archimedean step: T3 `slide_succAbove`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem slide_succAbove (z : simplex.{u} (n + 1)) (u : ℝ≥0) (i : Fin (n + 1)) :
    (slide k z u).down.1 (k.succAbove i) = z.down.1 (k.succAbove i) - (min u (hornDist k z) : ℝ≥0) := by
  change slideCoord k z u (k.succAbove i) = _
  rw [slideCoord, Fin.insertNth_apply_succAbove]

end TopCat
