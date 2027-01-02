import QOU.Transcendental.MathlibExt.TopologicalHorn.PushDeltaInjective

/-!
# TopologicalHorn: `push_dropCoord`

* `dropCoord`: a point of a face, as a point of the simplex of lower dimension.
* `push_dropCoord`

Archimedean step: T3 `push_dropCoord`
-/

open CategoryTheory Opposite Simplicial NNReal

universe u

namespace TopCat

open SSet

variable {n : ℕ} (k : Fin (n + 2))

/-- A point of a face, as a point of the simplex of lower dimension. -/
noncomputable def dropCoord (i : Fin (n + 2)) (z : {z : simplex.{u} (n + 1) // z.down.1 i = 0}) : simplex.{u} n :=
  ofCoords (fun j => z.1.down.1 (i.succAbove j)) (fun j => z.1.down.2 _) <| by
    change ∑ j, _ = 1
    have h : ∑ i : Fin (n + 2), z.1.down.1 i = 1 := sum_eq_one z.1
    rwa [Fin.sum_univ_succAbove _ i, z.2, zero_add] at h

theorem push_dropCoord (i : Fin (n + 2)) (z : {z : simplex.{u} (n + 1) // z.down.1 i = 0}) :
    push (SimplexCategory.δ i) (dropCoord i z) = z.1 := hom_ext_coord fun l => by
  rcases Fin.eq_self_or_eq_succAbove i l with rfl | ⟨j, rfl⟩
  · rw [push_δ_self, z.2]
  · rw [push_δ_succAbove]; rfl

end TopCat
