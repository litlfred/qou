import QOU.Transcendental.MathlibExt.RealizationNormalForm.PushApply

/-!
# RealizationNormalForm: `push_ne_zero_iff`

* `push_ne_zero_iff`

Archimedean step: T3 `push_ne_zero_iff`
-/

open CategoryTheory Opposite Simplicial

universe u

namespace SSet

open TopCat

variable {K L : SSet.{u}} {n m l : ℕ}

theorem push_ne_zero_iff (θ : ⦋m⦌ ⟶ ⦋n⦌) (t : simplex.{u} m) (i : Fin (n + 1)) :
    (push θ t).down.1 i ≠ 0 ↔ ∃ j : Fin (m + 1), θ.toOrderHom j = i ∧ t.down.1 j ≠ 0 := by
  rw [push_apply, Ne, Finset.sum_eq_zero_iff_of_nonneg fun j _ => t.down.2 j]
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, not_forall, exists_prop]

end SSet
