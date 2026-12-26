import QOU.MathlibExt.RealizationNormalForm.PushComp

/-!
# RealizationNormalForm: `push_apply`

* `push_apply`

Archimedean step: T3 `push_apply`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem push_apply (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m)
    (i : Fin (n + 1)) : (push θ t).down.1 i =
      ∑ j ∈ Finset.univ.filter (fun j : Fin (m + 1) => θ.toOrderHom j = i), t.down.1 j := by
  refine (SimplexCategory.coe_toTopMap θ t.down i).trans ?_
  refine Finset.sum_congr ?_ fun _ _ => rfl
  ext j
  simp only [Finset.mem_filter]
  exact Iff.rfl

end SSet
