import QOU.Transcendental.MathlibExt.RealizationNormalForm.PushMonoApply

/-!
# RealizationNormalForm: `Interior.push`

* `Interior`: the points in the interior of the simplex.
* `Interior.push`

Archimedean step: T3 `Interior.push`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

/-- The points in the interior of the simplex. -/
def Interior (t : simplex.{u} n) : Prop := ∀ i : Fin (n + 1), t.down.1 i ≠ 0

theorem Interior.push {t : simplex.{u} m} (ht : Interior t) (θ : ⦋m⦌ ⟶ ⦋n⦌)
    (h : Function.Surjective θ.toOrderHom) : Interior (push θ t) := fun i => by
  obtain ⟨j, rfl⟩ := h i
  exact (push_ne_zero_iff θ t _).mpr ⟨j, rfl, ht j⟩

end SSet
