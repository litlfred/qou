import QOU.Transcendental.MathlibExt.IndiscreteSeparation.CoordsPush

/-!
# IndiscreteSeparation: `sum_coords_push`

* `sum_coords_push`

Archimedean step: T3 `sum_coords_push`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem sum_coords_push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (S : Finset (Fin (n + 1))) :
    ∑ i ∈ S, coords (push θ t) i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j ∈ S), coords t j := by
  simp only [coords_push]
  refine Eq.trans ?_ (Finset.sum_fiberwise_of_maps_to (t := S) (g := fun j => θ.toOrderHom j)
    (fun j hj => (Finset.mem_filter.mp hj).2) _)
  refine Finset.sum_congr rfl fun i hi => Finset.sum_congr ?_ fun _ _ => rfl
  ext j
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  exact ⟨fun h => ⟨h ▸ hi, h⟩, fun h => h.2⟩

end SSet
