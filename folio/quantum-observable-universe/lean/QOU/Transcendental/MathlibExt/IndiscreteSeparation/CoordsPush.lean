import QOU.Transcendental.MathlibExt.IndiscreteSeparation.ContinuousCoords

/-!
# IndiscreteSeparation: `coords_push`

* `coords_push`

Archimedean step: T3 `coords_push`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K : SSet.{u}} {n m : ℕ}

variable {D : Type u}

theorem coords_push (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (i : Fin (n + 1)) :
    coords (push θ t) i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j = i), coords t j :=
  (congrArg NNReal.toReal (push_apply θ t i)).trans (NNReal.coe_sum _ _)

end SSet
