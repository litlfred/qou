import QOU.Transcendental.MathlibExt.TopologicalHorn.ContinuousSlide

/-!
# TopologicalHorn: `slide_of_min`

* `slide_of_min`

Archimedean step: T3 `slide_of_min`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

theorem slide_of_min {z : simplex.{u} (n + 1)} {u : ℝ≥0} (h : min u (hornDist k z) = 0) :
    slide k z u = z := hom_ext_coord fun i => by
  rcases Fin.eq_self_or_eq_succAbove k i with rfl | ⟨j, rfl⟩
  · rw [slide_same, h, NNReal.coe_zero, mul_zero, add_zero]
  · rw [slide_succAbove, h, NNReal.coe_zero, sub_zero]

end TopCat
